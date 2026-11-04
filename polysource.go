package main

import (
	"bytes"
	_ "embed"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io/fs"
	"log"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"time"

	"github.com/fsnotify/fsnotify"
	"github.com/klauspost/compress/zstd"
)

// Input

type PolyProject struct {
	ProjectName string `json:"ProjectName"`
	MainWorld   string `json:"MainWorld"`
}

type PolyWorld struct {
	Version            string            `json:"Version"`
	Objects            []PolyObject      `json:"Objects"`
	NonInstanceObjects []json.RawMessage `json:"NonInstanceObjects"`
}

type PolyObject struct {
	Name       string         `json:"Name"`
	ClassName  string         `json:"ClassName"`
	ID         string         `json:"ID"`
	Properties map[string]any `json:"Properties"`
	Children   []PolyObject   `json:"Children"`
}

// Output

type Node struct {
	Name      string   `json:"name"`
	ClassName string   `json:"className"`
	FilePaths []string `json:"filePaths,omitempty"`
	Children  []Node   `json:"children,omitempty"`
}

const (
	ProgramName = "polysource"

	SourcemapUsage = "  " + ProgramName + " [flags] <project-dir>\t\tgenerate sourcemap (default)"
	DefsUsage      = "  " + ProgramName + " defs <project-dir>\t\twrite def.new.luau, a patched Polytoria definition file"

	LuauFolderPath = ".poly/luau/"
	NewDefFileName = "def.new.luau"

	WorldFileExt = ".poly"
	MetaFileExt  = ".meta"

	ProjectFileName   = "project.ptproj"
	SourcemapFileName = "sourcemap.json"

	WriteFilePerm = 0o644

	RetryTimeMs = 50 * time.Millisecond
)

//go:embed def.new.luau
var newDefs []byte

var errIncomplete = errors.New("file incomplete")

var zstdDecoder = sync.OnceValues(func() (*zstd.Decoder, error) {
	return zstd.NewReader(nil, zstd.WithDecoderConcurrency(0))
})

var version = "dev"

func main() {
	args := os.Args[1:]

	if len(args) > 0 && (args[0] == "-version" || args[0] == "--version") {
		fmt.Println(ProgramName, version)
		os.Exit(0)
	}

	if len(args) > 0 && args[0] == "defs" {
		if err := runDefs(args[1:]); err != nil {
			log.Fatal(err)
		}
		return
	}

	if err := runSourcemap(args); err != nil {
		log.Fatal(err)
	}
}

func runDefs(args []string) error {
	flagSet := flag.NewFlagSet("polysource defs", flag.ExitOnError)
	flagSet.Usage = func() {
		fmt.Fprintln(os.Stderr, "usage:")
		fmt.Fprintln(os.Stderr, DefsUsage)
		fmt.Fprintln(os.Stderr)
		flagSet.PrintDefaults()
	}
	flagSet.Parse(args)

	root, err := resolveRoot(flagSet)
	if err != nil {
		return err
	}
	return generateDefs(root)
}

func runSourcemap(args []string) error {
	flagSet := flag.NewFlagSet("polysource", flag.ExitOnError)
	worldFlag := flagSet.String("world", "", "generate for a specific world file instead of the project's MainWorld")
	watchFlag := flagSet.Bool("watch", false, "watch project files and regenerate")
	flagSet.Usage = func() {
		fmt.Fprintln(os.Stderr, "usage:")
		fmt.Fprintln(os.Stderr, SourcemapUsage)
		fmt.Fprintln(os.Stderr, DefsUsage)
		fmt.Fprintln(os.Stderr)
		flagSet.PrintDefaults()
	}
	flagSet.Parse(args)

	root, err := resolveRoot(flagSet)
	if err != nil {
		return err
	}

	var worldFile string
	if *worldFlag != "" {
		worldFile = *worldFlag
		if !strings.HasSuffix(worldFile, WorldFileExt) {
			worldFile += WorldFileExt
		}
	} else {
		project, err := readProjectFile(root, ProjectFileName)
		if err != nil {
			return err
		}
		worldFile = project.MainWorld
	}

	if *watchFlag {
		return watchWorld(root, worldFile)
	}

	return generate(root, worldFile)
}

func resolveRoot(flagSet *flag.FlagSet) (string, error) {
	if len(flagSet.Args()) == 1 {
		abs, err := filepath.Abs(flagSet.Args()[0])
		if err != nil {
			return "", fmt.Errorf("resolve root: %w", err)
		}
		return abs, nil
	} else {
		flagSet.Usage()
		os.Exit(2)
		return "", nil
	}
}

func generateDefs(root string) error {
	dstPath := filepath.Join(root, LuauFolderPath, NewDefFileName)

	wrote, err := writeIfChanged(dstPath, newDefs)
	if err != nil {
		return fmt.Errorf("write defs: %w", err)
	}
	if wrote {
		fmt.Printf("wrote %s\nadd \"./%s\" to luau-lsp.types.definitionFiles in your editor's settings\n", dstPath, filepath.Join(LuauFolderPath, NewDefFileName))
	} else {
		fmt.Println("already up to date\nnothing to do")
	}

	return nil
}

func readProjectFile(root, filename string) (PolyProject, error) {
	data, err := os.ReadFile(filepath.Join(root, filename))
	if err != nil {
		return PolyProject{}, fmt.Errorf("read %s: %w", filename, err)
	}

	var s PolyProject
	if err := json.Unmarshal(data, &s); err != nil {
		return PolyProject{}, fmt.Errorf("parse %s: %w", filename, err)
	}

	return s, nil
}

func watchWorld(root string, path string) error {
	watcher, err := fsnotify.NewWatcher()
	if err != nil {
		return fmt.Errorf("create watcher: %w", err)
	}
	defer watcher.Close()

	dstPath := filepath.Join(root, path)

	err = watcher.Add(dstPath)
	if err != nil {
		return fmt.Errorf("watch %s: %w", dstPath, err)
	}

	if err := generate(root, path); err != nil {
		fmt.Fprintln(os.Stderr, "error:", err)
	}
	fmt.Println("listening for changes in " + dstPath)

	retry := time.NewTimer(time.Hour)
	retry.Stop()
	defer retry.Stop()

	for {
		select {
		case <-watcher.Events:
		drain:
			for {
				select {
				case <-watcher.Events:
				default:
					break drain
				}
			}

			if err := generate(root, path); err != nil {
				if errors.Is(err, errIncomplete) {
					retry.Reset(RetryTimeMs)
					continue
				} else {
					fmt.Fprintln(os.Stderr, "error:", err)
				}
			}
			retry.Stop()
		case <-retry.C:
			if err := generate(root, path); err != nil {
				fmt.Fprintln(os.Stderr, "retry error:", err)
			}
		case err := <-watcher.Errors:
			return fmt.Errorf("watcher: %w", err)
		}
	}
}

func generate(root string, path string) error {
	world, err := readWorldFile(root, path)
	if err != nil {
		return err
	}

	metas, err := scanMetaFiles(root)
	if err != nil {
		return err
	}

	sourcemap := toSourcemap(world, strings.TrimSuffix(filepath.Base(path), WorldFileExt), metas)

	return emitSourcemap(root, sourcemap)
}

func readWorldFile(root, filename string) (PolyWorld, error) {
	compressedData, err := os.ReadFile(filepath.Join(root, filename))
	if err != nil {
		return PolyWorld{}, fmt.Errorf("read %s: %w", filename, err)
	}

	var data []byte
	if len(compressedData) == 0 {
		return PolyWorld{}, fmt.Errorf("read %s: %w", filename, errIncomplete)
	}
	if compressedData[0] == '{' {
		data = compressedData
	} else {
		decoder, err := zstdDecoder()
		if err != nil {
			return PolyWorld{}, fmt.Errorf("create zstd decoder: %w", err)
		}

		data, err = decoder.DecodeAll(compressedData, nil)
		if err != nil {
			return PolyWorld{}, fmt.Errorf("decompress %s: %w", filename, err)
		}
	}

	var s PolyWorld
	if err := json.Unmarshal(data, &s); err != nil {
		return PolyWorld{}, fmt.Errorf("parse %s: %w (%w)", filename, errIncomplete, err)
	}

	return s, nil
}

func scanMetaFiles(root string) (map[string]string, error) {
	var metas = make(map[string]string)

	err := filepath.WalkDir(root, func(path string, d fs.DirEntry, err error) error {
		if err != nil {
			return err
		}
		if d.IsDir() || !strings.HasSuffix(d.Name(), MetaFileExt) {
			return nil
		}

		data, err := os.ReadFile(path)
		if err != nil {
			fmt.Fprintf(os.Stderr, "warn: skipping %s: %v\n", d.Name(), err)
			return nil
		}

		var meta struct {
			ID string `json:"id"`
		}
		if len(data) == 0 || json.Unmarshal(data, &meta) != nil {
			return fmt.Errorf("%s: %w", d.Name(), errIncomplete)
		}

		relPath, err := filepath.Rel(root, path)
		if err != nil {
			return err
		}

		metas[meta.ID] = filepath.ToSlash(strings.TrimSuffix(relPath, MetaFileExt))

		return nil
	})
	return metas, err
}

func toSourcemap(world PolyWorld, worldname string, metas map[string]string) Node {
	node := Node{
		Name:      worldname,
		ClassName: "DataModel",
	}

	if len(world.Objects) == 0 {
		return node
	}

	children := world.Objects[0].Children

	node.Children = make([]Node, len(children))
	for i := range children {
		node.Children[i] = toNode(&children[i], metas)
	}
	return node
}

func toNode(object *PolyObject, metas map[string]string) Node {
	node := Node{
		Name:      object.Name,
		ClassName: object.ClassName,
	}

	if raw, exists := object.Properties["LinkedScript"]; exists {
		id, ok := raw.(string)
		switch {
		case !ok:
			fmt.Fprintf(os.Stderr, "warn: %s has non-string LinkedScript %#v\n", node.Name, raw)
		case metas[id] == "":
			fmt.Fprintf(os.Stderr, "warn: %s links to unknown script id %s\n", node.Name, id)
		default:
			node.FilePaths = append(node.FilePaths, metas[id])
		}
	}

	node.Children = make([]Node, len(object.Children))
	for i := range object.Children {
		node.Children[i] = toNode(&object.Children[i], metas)
	}
	return node
}

func emitSourcemap(root string, sourcemap Node) error {
	out, err := json.MarshalIndent(sourcemap, "", "    ")
	if err != nil {
		return err
	}

	dstPath := filepath.Join(root, SourcemapFileName)

	wrote, err := writeIfChanged(dstPath, out)
	if err != nil {
		return fmt.Errorf("write sourcemap: %w", err)
	}
	if wrote {
		fmt.Printf("wrote %s\n", dstPath)
	} else {
		fmt.Println("sourcemap up to date")
	}

	return nil
}

func writeIfChanged(path string, data []byte) (wrote bool, err error) {
	old, err := os.ReadFile(path)
	if err != nil && !errors.Is(err, os.ErrNotExist) {
		return false, err
	}
	if bytes.Equal(data, old) {
		return false, nil
	}
	return true, os.WriteFile(path, data, WriteFilePerm)
}
