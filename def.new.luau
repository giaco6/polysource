-- Made by arlocomotive (https://github.com/arlocomotive)

--- json is a module which allows for scripts to interface with JSON data representation by converting it to a table and vice versa.
declare json: {
	--- Parses a JSON string back into a Luau table.
	parse: (string?) -> any,
	--- Converts a Luau table into a JSON string.
	serialize: (any?) -> string,
	--- Creates a JSON null value for use in serialization.
	null: () -> string,
	--- Returns if the given value is a JSON null value.
	isNull: (string?) -> boolean,
}

--- guid is a module that allows for the creation of globally unique identifiers.
declare guid: {
	--- Creates a new guid.
	new: () -> string,
	--- Creates a new empty guid.
	empty: () -> string,
}

declare _POLY_VERSION: string

declare _POLY_2: boolean

declare _LOCALTEST: boolean

declare _CLIENT: boolean?

declare _SERVER: boolean?

declare function warn<T...>(...: T...)

declare function wait(seconds: number?): number

declare function spawn<T...>(callback: (T...) -> ...any, ...: T...)

declare function tick(): number

declare function time(): number

-- Removed require() definition so luau-lsp's own takes over.

declare world: World & DataModel -- Added DataModel to make the sourcemap work.

declare script: Script

declare Environment: Environment

declare Lighting: Lighting

declare Players: Players

declare ScriptService: ScriptService

declare Hidden: Hidden

declare ServerHidden: ServerHidden

declare PlayerDefaults: PlayerDefaults

declare PlayerGUI: PlayerGUI

declare Chat: ChatService

declare Filter: FilterService

declare Camera: Camera

declare Assets: AssetsService

declare Input: InputService

declare Achievements: AchievementsService

declare Tween: TweenService

declare CoreUI: CoreUIService

declare Stats: Stats

declare Teams: Teams

declare Datastore: DatastoreService

declare Http: HttpService

declare Insert: InsertService

declare Purchases: PurchasesService

declare Capture: CaptureService

declare Presence: PresenceService

declare Creator: CreatorService

declare CreatorContext: CreatorContextService

declare IO: IOService

declare Addons: CreatorAddons

declare Selections: CreatorSelections

declare History: CreatorHistory

declare CreatorGUI: CreatorGUI

declare Preferences: PreferencesService

declare Hooks: HookService

declare Worlds: WorldsService

--- PTSignalConnection represents a signal for this connection
declare extern type PTSignalConnection with
  --- Disconnect this signal
	function Disconnect(self)
end

--- A signal which scripts can subscribe to
export type PTSignal<T... = ...any> = {
	--- Connect a function to this signal
	Connect: (self: PTSignal<T...>, callback: (T...) -> ()) -> PTSignalConnection,
	--- Disconnect a function from this signal
	Disconnect: (self: PTSignal<T...>, callback: (T...) -> ()) -> (),
	--- Listen to this signal only once
	Once: (self: PTSignal<T...>, callback: (T...) -> ()) -> PTSignalConnection,
	--- Wait until this signal's emitted
	Wait: (self: PTSignal<T...>) -> T...,
}

declare extern type Enum with end

declare extern type CameraMode extends Enum with end

declare extern type CharacterModelState extends Enum with end

declare extern type CharacterAttachment extends Enum with end

declare extern type HttpRequestMethod extends Enum with end

declare extern type GrabbablePermissionMode extends Enum with end

declare extern type UIMode extends Enum with end

declare extern type SkyboxPreset extends Enum with end

declare extern type AmbientSource extends Enum with end

declare extern type MeshCollisionType extends Enum with end

declare extern type PartShape extends Enum with end

declare extern type PartMaterial extends Enum with end

declare extern type ParticleSimulationSpace extends Enum with end

declare extern type ParticleEmissionShape extends Enum with end

declare extern type ParticleOrientation extends Enum with end

declare extern type ForceMode extends Enum with end

declare extern type PlayerMovementMode extends Enum with end

declare extern type PlayerRotationMode extends Enum with end

declare extern type BuiltInAudioPreset extends Enum with end

declare extern type FontPreset extends Enum with end

declare extern type GradientImageFill extends Enum with end

declare extern type MeshAnimationType extends Enum with end

declare extern type ImageType extends Enum with end

declare extern type CtrlLockCursor extends Enum with end

declare extern type ClientPlatform extends Enum with end

declare extern type TweenTransition extends Enum with end

declare extern type TweenDirection extends Enum with end

declare extern type DominantAxis extends Enum with end

declare extern type AspectRatioScaleType extends Enum with end

declare extern type UIMaskMode extends Enum with end

declare extern type UILayoutAlignment extends Enum with end

declare extern type ImageStretchMode extends Enum with end

declare extern type UIScrollMode extends Enum with end

declare extern type BorderMode extends Enum with end

declare extern type FontWeight extends Enum with end

declare extern type FontStyle extends Enum with end

declare extern type KeyCode extends Enum with end

declare extern type BlendMode extends Enum with end

declare extern type GraphicsPreset extends Enum with end

declare extern type RenderingMethod extends Enum with end

declare extern type ShadowQuality extends Enum with end

declare extern type MsaaScale extends Enum with end

declare extern type SoundAttenuationMode extends Enum with end

declare extern type HorizontalAlignment extends Enum with end

declare extern type VerticalAlignment extends Enum with end

declare extern type TextTrimming extends Enum with end

declare extern type TextureFilter extends Enum with end

declare extern type AddonPermission extends Enum with end

declare extern type CreatorToolMode extends Enum with end

declare extern type PromptStyle extends Enum with end

declare extern type PromptExclusivity extends Enum with end

declare Enums: {
	--[[
	Example

	Control how the camera behaves from a ClientScript.
	```lua
	-- ClientScript
	local cam: Camera = Environment.CurrentCamera

	cam.Mode = Enums.CameraMode.Follow
	cam.MaxDistance = 30
	cam.FollowLerp = true
	```
	]]
	CameraMode: {
		--- Camera follows the target player
		Follow: CameraMode,
		--- Free-fly camera that the player moves with the movement keys (including up and down)
		Free: CameraMode,
		--- Camera is fully controlled by scripts
		Scripted: CameraMode,
	},
	--[[
	Example

	Set a character's animation state and read it back.
	```lua
	-- ServerScript
	local character: CharacterModel = script.Parent

	character:SetState(Enums.CharacterModelState.Running)

	if character.CurrentState == Enums.CharacterModelState.Running then
		print("The character is running")
	end
	```
	]]
	CharacterModelState: {
		--- Character is standing still
		Idle: CharacterModelState,
		--- Character is walking
		Walking: CharacterModelState,
		--- Character is running
		Running: CharacterModelState,
		--- Character is jumping
		Jumping: CharacterModelState,
		--- Character is climbing
		Climbing: CharacterModelState,
	},
    --[[
	Example

	Choose which body part an accessory attaches to.
	```lua
	-- ServerScript
	local accessory: Accessory = script.Parent

	accessory.TargetAttachment = Enums.CharacterAttachment.Head

	wait(5)

	accessory.TargetAttachment = Enums.CharacterAttachment.HandRight
	```
	]]
	CharacterAttachment: {
		--- Head attachment point
		Head: CharacterAttachment,
		--- Upper torso attachment point
		UpperTorso: CharacterAttachment,
		--- Lower torso attachment point
		LowerTorso: CharacterAttachment,
		--- Left shoulder attachment point
		ShoulderLeft: CharacterAttachment,
		--- Right shoulder attachment point
		ShoulderRight: CharacterAttachment,
		--- Left elbow attachment point
		ElbowLeft: CharacterAttachment,
		--- Right elbow attachment point
		ElbowRight: CharacterAttachment,
		--- Left hand attachment point
		HandLeft: CharacterAttachment,
		--- Right hand attachment point
		HandRight: CharacterAttachment,
		--- Left leg attachment point
		LegLeft: CharacterAttachment,
		--- Right leg attachment point
		LegRight: CharacterAttachment,
		--- Left knee attachment point
		KneeLeft: CharacterAttachment,
		--- Right knee attachment point
		KneeRight: CharacterAttachment,
		--- Left foot attachment point
		FootLeft: CharacterAttachment,
		--- Right foot attachment point
		FootRight: CharacterAttachment,
	},
    --[[
	Example

	Send a POST request from the server.
	```lua
	-- ServerScript
	local request = HttpRequestData.New()
	request.URL = "https://api.example.com/items"
	request.Method = Enums.HttpRequestMethod.Post
	request.Headers = {
		["Content-Type"] = "application/json",
	}
	request.Body = '{"name":"sword","price":100}'

	local response = Http:RequestAsync(request)
	print(response.StatusCode)
	```
	]]
	HttpRequestMethod: {
		--- HTTP GET request
		Get: HttpRequestMethod,
		--- HTTP POST request
		Post: HttpRequestMethod,
		--- HTTP PUT request
		Put: HttpRequestMethod,
		--- HTTP DELETE request
		Delete: HttpRequestMethod,
		--- HTTP PATCH request
		Patch: HttpRequestMethod,
	},
	--[[
	Example

	Control who is allowed to grab an object.
	```lua
	local grabbable: Grabbable = script.Parent

	grabbable.PermissionMode = Enums.GrabbablePermissionMode.Scripted
	grabbable.PermissionPredicate = function(player: Player)
		return player.IsAdmin
	end
	```
	]]
	GrabbablePermissionMode: {
		--- No one can grab the object
		None: GrabbablePermissionMode,
		--- Anyone can grab the object
		Everyone: GrabbablePermissionMode,
		--- Grab permissions are controlled by scripts
		Scripted: GrabbablePermissionMode,
	},
	--[[
	Example

	Render an `InteractionPrompt` in 3D space instead of the default UI mode.
	```lua
	local prompt: InteractionPrompt = script.Parent
	prompt.UIMode = Enums.UIMode.GUI3D
	```
	]] 
	UIMode: {
		--- Shows the standard interaction prompt
		Default: UIMode,
		--- Hides the standard prompt and instead shows child `GUI3D` objects while the prompt is visible
		GUI3D: UIMode,
	},
	--[[
	Example

	Set the place skybox to one of the built-in presets.
	```lua
	-- ServerScript
	Lighting.Skybox = Enums.SkyboxPreset.Night2
	```
	]]
	SkyboxPreset: {
		--- Daytime sky, variant 1
		Day1: SkyboxPreset,
		--- Daytime sky, variant 2
		Day2: SkyboxPreset,
		--- Daytime sky, variant 3
		Day3: SkyboxPreset,
		--- Daytime sky, variant 4
		Day4: SkyboxPreset,
		--- Daytime sky, variant 5
		Day5: SkyboxPreset,
		--- Daytime sky, variant 6
		Day6: SkyboxPreset,
		--- Daytime sky, variant 7
		Day7: SkyboxPreset,
		--- Morning sky, variant 1
		Morning1: SkyboxPreset,
		--- Morning sky, variant 2
		Morning2: SkyboxPreset,
		--- Morning sky, variant 3
		Morning3: SkyboxPreset,
		--- Morning sky, variant 4
		Morning4: SkyboxPreset,
		--- Night sky, variant 1
		Night1: SkyboxPreset,
		--- Night sky, variant 2
		Night2: SkyboxPreset,
		--- Night sky, variant 3
		Night3: SkyboxPreset,
		--- Night sky, variant 4
		Night4: SkyboxPreset,
		--- Night sky, variant 5
		Night5: SkyboxPreset,
		--- Sunset sky, variant 1
		Sunset1: SkyboxPreset,
		--- Sunset sky, variant 2
		Sunset2: SkyboxPreset,
		--- Sunset sky, variant 3
		Sunset3: SkyboxPreset,
		--- Sunset sky, variant 4
		Sunset4: SkyboxPreset,
		--- Sunset sky, variant 5
		Sunset5: SkyboxPreset,
	},
	--[[
	Example

	Choose where ambient lighting comes from.
	```lua
	-- ServerScript
	Lighting.AmbientSource = Enums.AmbientSource.Color
	Lighting.AmbientColor = Color.New(0.3, 0.35, 0.4)
	```
	]]
	AmbientSource: {
	    --- Ambient light is taken from the skybox
		Skybox: AmbientSource,
		--- Ambient light is a flat color, set by `AmbientColor`
		Color: AmbientSource,
	},
	--[[
	Example

	Choose the collision shape used by a mesh.
	```lua
	local mesh: Mesh = script.Parent

	local asset = PTMeshAsset.New()
	asset.AssetID = 12345
	mesh.Asset = asset
	mesh.CollisionType = Enums.MeshCollisionType.Convex
	```
	]]
	MeshCollisionType: {
		--- Simple bounding box collision
		Bounds: MeshCollisionType,
		--- Convex hull collision shape
		Convex: MeshCollisionType,
		--- Exact mesh collision (most accurate, most expensive)
		Exact: MeshCollisionType,
	},
	--[[
	Example

	Change the geometry of a Part by assigning a shape.
	```lua
	local part: Part = script.Parent
	part.Shape = Enums.PartShape.Sphere
	```
	]]
	PartShape: {
		--- Standard rectangular brick shape
		Brick: PartShape,
		--- Round sphere shape
		Sphere: PartShape,
		--- Cylindrical shape
		Cylinder: PartShape,
		--- Cone shape
		Cone: PartShape,
		--- Triangular wedge shape
		Wedge: PartShape,
		--- Corner wedge shape
		Corner: PartShape,
		--- Beveled edge shape
		Bevel: PartShape,
		--- Concave corner shape
		Concave: PartShape,
		--- Truss beam shape
		Truss: PartShape,
		--- Open frame shape
		Frame: PartShape,
		--- One-eighth sphere corner shape
		Octant: PartShape,
		--- Donut ring shape
		Torus: PartShape,
		--- Beveled corner wedge shape
		BeveledCorner: PartShape,
		--- Inward concave corner shape
		ConcaveCorner: PartShape,
	    --- Triangular corner shape
		TriangleCorner: PartShape,
		--- Triangular concave corner shape
		TriangleConcaveCorner: PartShape,
	},
	--[[
	Example

	Assign a material to a `Part` to change its visual look and feel.
	```lua
	local part: Part = script.Parent
	part.Material = Enums.PartMaterial.Metal
	```
	]]
	PartMaterial: {
		--- Smooth, glossy plastic material
		SmoothPlastic: PartMaterial,
		--- Rough brick material
		Brick: PartMaterial,
		--- Rough concrete material
		Concrete: PartMaterial,
		--- Soft dirt material
		Dirt: PartMaterial,
		--- Soft fabric material
		Fabric: PartMaterial,
		--- Natural grass material
		Grass: PartMaterial,
		--- Slippery ice material
		Ice: PartMaterial,
		--- Smooth polished marble material
		Marble: PartMaterial,
		--- Smooth metallic material
		Metal: PartMaterial,
		--- Grid-patterned metal material
		MetalGrid: PartMaterial,
		--- Plate-patterned metal material
		MetalPlate: PartMaterial,
		--- Glowing neon material
		Neon: PartMaterial,
		--- Wooden plank material
		Planks: PartMaterial,
		--- Standard plastic material
		Plastic: PartMaterial,
		--- Plywood sheet material
		Plywood: PartMaterial,
		--- Rusted iron material
		RustyIron: PartMaterial,
		--- Loose sand material
		Sand: PartMaterial,
		--- Rough sandstone material
		Sandstone: PartMaterial,
		--- Soft snow material
		Snow: PartMaterial,
		--- Hard stone material
		Stone: PartMaterial,
		--- Natural wood material
		Wood: PartMaterial,
	},
    --[[
	Example

	Choose whether `Particles` follow the emitter or stay in place when it moves.
	```lua
	local particles: Particles = script.Parent
	particles.SimulationSpace = Enums.ParticleSimulationSpace.World
	```
	]]
	ParticleSimulationSpace: {
	    --- Particles move with the emitter's transform
		Local: ParticleSimulationSpace,
		--- Particles are simulated in world space
		World: ParticleSimulationSpace,
	},
	--[[
	Example

	Choose where particles are emitted from within a `Particles` effect.
	```lua
	local particles: Particles = script.Parent
	particles.EmissionShape = Enums.ParticleEmissionShape.Ring
	particles.EmissionShapeScale = Vector3.New(2, 2, 1)
	```
	]]
	ParticleEmissionShape: {
		--- Particles emit from a single point
		Point: ParticleEmissionShape,
		--- Particles emit from within a sphere volume
		Sphere: ParticleEmissionShape,
		--- Particles emit from the surface of a sphere
		SphereSurface: ParticleEmissionShape,
		--- Particles emit from within a box volume
		Box: ParticleEmissionShape,
		--- Particles emit from a ring shape
		Ring: ParticleEmissionShape,
	},
	--[[
	Example
	Control how `Particles` orient themselves relative to the camera.
	```lua
	local particles: Particles = script.Parent
	particles.Orientation = Enums.ParticleOrientation.FaceCamera
	```
	]]
	ParticleOrientation: {
		--- Particles always face the camera
		FaceCamera: ParticleOrientation,
		--- Particles face the camera but keep Y-axis fixed
		FaceCameraFixedY: ParticleOrientation,
	},
	--[[
	Example

	Apply forces to unanchored parts using different force modes.
	```lua
	local part: Part = script.Parent
	part.Anchored = false

	part:AddForce(Vector3.New(0, 50, 0), Enums.ForceMode.Force)
	-- The position is an offset from the center of mass, not a world position
	part:AddForceAtPosition(Vector3.New(0, 0, 20), Vector3.New(0, 0.5, 0), Enums.ForceMode.Impulse)
	```
	]]
	ForceMode: {
		--- Applies the force for the current physics step only, accounting for mass. Call it every physics step for a sustained push
		Force: ForceMode,
		--- Adds a constant force that keeps applying every step from then on, accounting for mass. Further calls add to it
		Acceleration: ForceMode,
		--- Applies an instant impulse, accounting for mass
		Impulse: ForceMode,
		--- Ignores mass. `AddForce`, `AddTorque` and `AddForceAtPosition` set the velocity (or angular velocity) to the given value; `AddRelativeForce` and `AddRelativeTorque` add to it
		VelocityChange: ForceMode,
	},
	--[[
	Example

	Switch a player between standard controls and fully script-driven movement.
	```lua
	-- ServerScript
	Players.PlayerAdded:Connect(function(player: Player)
		player.MovementMode = Enums.PlayerMovementMode.Scripted
	end)
	```
	]]
	PlayerMovementMode: {
		--- Player uses standard movement controls
		Default: PlayerMovementMode,
		--- Player movement is fully controlled by scripts
		Scripted: PlayerMovementMode,
	},
	--[[
	Example

	Lock a player's character to always face their movement direction.
	```lua
	-- ServerScript
	Players.PlayerAdded:Connect(function(player: Player)
		player.RotationMode = Enums.PlayerRotationMode.Movement
	end)
	```
	]]
	PlayerRotationMode: {
		--- Default behavior. Automatically switches between rotating to face movement direction or the camera when the player is Ctrl Locked or in first person
		Automatic: PlayerRotationMode,
		--- The player always rotates to face the direction of the camera
		CameraLocked: PlayerRotationMode,
		--- The player always rotates to face their movement direction
		Movement: PlayerRotationMode,
		--- The player rotates to face their movement direction, but still locks to the camera while in first person
		MovementCtrlLockOnly: PlayerRotationMode,
	},
	--[[
	Example

	Play one of the built-in audio presets through a Sound.
	```lua
	-- ServerScript
	local audio = BuiltInAudioAsset.New()
	audio.AudioPreset = Enums.BuiltInAudioPreset.Explosion

	local sound = Instance.New("Sound", script.Parent)
	sound.Audio = audio
	sound:Play()
	```
	]]
	BuiltInAudioPreset: {
		--- Built-in jump sound effect
		Jump: BuiltInAudioPreset,
		--- Built-in explosion sound effect
		Explosion: BuiltInAudioPreset,
	},
	--[[
	Used by BuiltInFontAsset.FontPreset. Italic faces exist for SourceSans, Montserrat, RobotoMono, Rubik, JetBrainsMono, Unageo, Poppins, ComicNeue and DSEG7; for other presets FontStyle.Italic falls back to the normal face. Poppins has all nine weights as separate files, ComicNeue has Light, Regular and Bold, and Kalam has Light, Regular and Bold. Most other presets are variable fonts that honor FontWeight, while PressStart2P, Papyrus, ComicSansMS, BetterVCR, ModrntUrban, DSEG7, Anton and BebasNeue only have a regular weight.
    
	Example

    Use a built-in font preset on a label.
	```lua
	local font = BuiltInFontAsset.New()
	font.FontPreset = Enums.FontPreset.PressStart2P
	font.FontWeight = Enums.FontWeight.Regular

	local label = Instance.New("UILabel", script.Parent)
	label.Text = "Score: 100"
	label.FontAsset = font
	```
	]]
	FontPreset: {
		--- A clean sans-serif font suitable for general UI text.
		SourceSans: FontPreset,
		--- A pixelated retro font inspired by classic video games.
		PressStart2P: FontPreset,
		--- A modern geometric sans-serif font.
		Montserrat: FontPreset,
		--- A monospaced font ideal for code or terminal display.
		RobotoMono: FontPreset,
		--- A rounded sans-serif font with a friendly appearance.
		Rubik: FontPreset,
		--- A geometric sans-serif font with clean letterforms.
		Poppins: FontPreset,
		--- A serif font with classic, elegant letterforms.
		Domine: FontPreset,
		--- A rounded sans-serif font with a playful, bold style.
		Fredoka: FontPreset,
		--- A casual, comic-style font for informal text.
		ComicNeue: FontPreset,
		--- A futuristic geometric sans-serif font.
		Orbitron: FontPreset,
		--- @deprecated -- Replaced by `IMFellEnglish`
		--- A distinctive, hand-drawn style font.
		Papyrus: FontPreset,
        --- A distinctive, hand-drawn style font.
	    IMFellEnglish: FontPreset,
		--- A widely recognized casual comic-style font.
		ComicSansMS: FontPreset,
		--- A developer-focused monospaced font with coding ligatures.
		JetBrainsMono: FontPreset,
		--- A retro VCR-style display font. 
		BetterVCR: FontPreset,
		--- A geometric sans-serif font.
		Unageo: FontPreset,
		--- A modern urban-style display font.
		ModrntUrban: FontPreset,
		--- A seven-segment digital display font.
		DSEG7: FontPreset,
		--- A bold, condensed sans-serif display font.
		Anton: FontPreset,
		--- A tall, all-caps condensed sans-serif font.
		BebasNeue: FontPreset,
		--- A handwritten-style font.
		Kalam: FontPreset,
		--- A casual handwritten script font.
		Caveat: FontPreset,
		--- A modern geometric sans-serif font.
		Sora: FontPreset,
	},
	--[[
	Example

    Create a radial gradient image.
	```lua
	local gradient = GradientImageAsset.New()
	gradient.Series = ColorSeries.New(Color.New(1, 0, 0), Color.New(0, 0, 1))
	gradient.Width = 128
	gradient.Height = 128
	gradient.Fill = Enums.GradientImageFill.Radial
	gradient.FillFrom = Vector2.New(0.5, 0.5)
	gradient.FillTo = Vector2.New(0.5, 0.5)
	```
	]]
	GradientImageFill: {
		--- Linear gradient fill
		Linear: GradientImageFill,
		--- Radial gradient fill
		Radial: GradientImageFill,
		--- Square gradient fill
		Square: GradientImageFill,
	},
	--[[
	Example

	Configure how a mesh animation plays.
	```lua
	local animation = PTMeshAnimationAsset.New()
	animation.AssetID = 54321
	animation.AnimationType = Enums.MeshAnimationType.PingPong

	animation.Loaded:Wait()
	print("Mesh animation ready")
	```
	]]
	MeshAnimationType: {
		--- Plays through once without looping
		Normal: MeshAnimationType,
		--- Loops the animation continuously
		Looped: MeshAnimationType,
		--- Plays forward then backward repeatedly
		PingPong: MeshAnimationType,
		--- Plays once as an overlay on the current animation, affecting only the tracks it animates
		OneShot: MeshAnimationType,
		--- Like `OneShot`, but layered after the other animation states so it is applied on top of them. The misspelling `Impluse` is the real engine name
		OneShotImpluse: MeshAnimationType,
	},
	--[[
	Example

	Show a user's avatar using the right image type.
	```lua
	local avatar = PTImageAsset.New()
	avatar.ImageID = 654321
	avatar.ImageType = Enums.ImageType.UserAvatar

	local image = Instance.New("UIImage", script.Parent)
	image.Image = avatar
	```
	]]
	ImageType: {
		--- Standard asset image
		Asset: ImageType,
		--- Thumbnail preview of an asset
		AssetThumbnail: ImageType,
		--- Thumbnail preview of a world
		WorldThumbnail: ImageType,
		--- Full user avatar image
		UserAvatar: ImageType,
		--- User avatar headshot image
		UserAvatarHeadshot: ImageType,
		--- Guild icon image
		GuildIcon: ImageType,
		--- Guild banner image
		GuildBanner: ImageType,
		--- Place icon image
		PlaceIcon: ImageType,
	},
	--[[
	Example

	Pick the cursor shown while the player is ctrl-locked.
	```lua
	CoreUI.CtrlLockCursor = Enums.CtrlLockCursor.Tactical
	```
	]]
	CtrlLockCursor: {
	    --- No cursor is shown while the camera is Ctrl locked
		None: CtrlLockCursor,
		--- Chevron-shaped cursor (the default)
		Chevron: CtrlLockCursor,
		--- Classic crosshair cursor
		Stereotypical: CtrlLockCursor,
		--- Classic crosshair cursor with a center dot
		StereotypicalDot: CtrlLockCursor,
		--- Tactical-style crosshair cursor
		Tactical: CtrlLockCursor,
		--- A single dot cursor
		Dot: CtrlLockCursor,
		--- Tactical-style crosshair cursor with a center dot
		TacticalDot: CtrlLockCursor,
		--- Plus-shaped cursor
		Plus: CtrlLockCursor,
		--- Intended as an X-shaped cursor, but the engine currently draws the same image as `Plus`
		X: CtrlLockCursor,
	},
    --[[
	Example

	Check which platform the player is on.
	```lua
	local player: Player = Players.LocalPlayer

	if player.UserPlatform == Enums.ClientPlatform.Mobile then
		print("Showing mobile controls")
	end
	```
	]]
	ClientPlatform: {
	    --- The player joined from the desktop client
		Desktop: ClientPlatform,
		--- The player joined from the mobile client
		Mobile: ClientPlatform,
		--- The player is using VR. The 2.0 client currently only reports `Desktop` or `Mobile`
		VR: ClientPlatform,
	},
	--[[
	Example

	Choose the transition curve of a tween created with `Tween:NewTween()`.
	```lua
	local tween = Tween:NewTween()
	tween:SetTrans(Enums.TweenTransition.Elastic)
	```
	]]
	TweenTransition: {
	    --- Constant speed, no easing
		Linear: TweenTransition,
		--- Gentle easing following a sine curve
		Sine: TweenTransition,
		--- Strong easing following a fifth-power curve
		Quint: TweenTransition,
		--- Strong easing following a fourth-power curve
		Quart: TweenTransition,
		--- Mild easing following a quadratic curve
		Quad: TweenTransition,
		--- Very sharp easing following an exponential curve
		Expo: TweenTransition,
		--- Oscillates with growing swings like an elastic band
		Elastic: TweenTransition,
		--- Moderate easing following a cubic curve
		Cubic: TweenTransition,
		--- Easing following a circular curve
		Circ: TweenTransition,
		--- Bounces with growing height like a dropped ball
		Bounce: TweenTransition,
		--- Pulls back slightly before moving, or overshoots the target before settling
		Back: TweenTransition,
		--- Winds up with small oscillations like a spring
		Spring: TweenTransition,
	},
	--[[
	Example

	Choose the easing direction of a tween created with `Tween:NewTween()`.
	```lua
	local tween = Tween:NewTween()
	tween:SetDirection(Enums.TweenDirection.OutIn)
	```
	]]
	TweenDirection: {
	    --- Easing is applied at the start: slow at first, then speeds up
		In: TweenDirection,
		--- Easing is applied at the end: fast at first, then slows down
		Out: TweenDirection,
		--- Easing is applied at both ends: slow at the start and the end, fastest in the middle
		InOut: TweenDirection,
		--- The reverse of `InOut`: fast at the start and the end, slowest in the middle
		OutIn: TweenDirection,
	},
	--[[
	Example

	Choose which axis is prioritized when a UI element scales to keep its aspect ratio.
	```lua
	local restraint = Instance.New("UIAspectRatioRestraint", script.Parent)
	restraint.AspectRatio = 4 / 3
	restraint.DominantAxis = Enums.DominantAxis.Height
	restraint.ScaleType = Enums.AspectRatioScaleType.FitContainer
	```
	]]
	DominantAxis: {
		--- The width is kept and the height is derived from it using the aspect ratio
		Width: DominantAxis,
		--- The height is kept and the width is derived from it using the aspect ratio
		Height: DominantAxis,
	},
	--[[
	Example

	Keep a UI element at a fixed aspect ratio.
	```lua
	local restraint = Instance.New("UIAspectRatioRestraint", script.Parent)
	restraint.AspectRatio = 4 / 3
	restraint.DominantAxis = Enums.DominantAxis.Width
	restraint.ScaleType = Enums.AspectRatioScaleType.FitMaxSize
	```
	]]
	AspectRatioScaleType: {
		--- Fits the element within the container bounds
		FitContainer: AspectRatioScaleType,
		--- Shrinks the element to fit within its own configured size while keeping the aspect ratio
		FitMaxSize: AspectRatioScaleType,
		--- No aspect ratio limit is applied
		NoLimit: AspectRatioScaleType,
	},
	--[[
	Example

	Clip child UI elements to the bounds of a parent such as `UIView`.
	```lua
	local view: UIView = script.Parent
	view.MaskMode = Enums.UIMaskMode.ClipAndDraw
	```
	]]
	UIMaskMode: {
		--- No masking is applied
		Disabled: UIMaskMode,
		--- Content outside bounds is clipped, but no background is drawn
		ClipOnly: UIMaskMode,
		--- Content is clipped and the element's background is drawn
		ClipAndDraw: UIMaskMode,
	},
	--[[
	Example

	Align child elements inside a layout container such as `UIVLayout`.
	```lua
	local layout: UIVLayout = Instance.New("UIVLayout", script.Parent)
	layout.ChildAlignment = Enums.UILayoutAlignment.Center
	```
	]]
	UILayoutAlignment: {
		--- Aligns children to the start of the layout axis
		Start: UILayoutAlignment,
		--- Aligns children to the center of the layout axis
		Center: UILayoutAlignment,
		--- Aligns children to the end of the layout axis
		End: UILayoutAlignment,
	},
	--[[
	Example

	Control how an image fills its element.
	```lua
	local asset = PTImageAsset.New()
	asset.ImageID = 123456
	asset.ImageType = Enums.ImageType.Asset

	local image = Instance.New("UIImage", script.Parent)
	image.Image = asset
	image.StretchMode = Enums.ImageStretchMode.Covered
	```
	]]
	ImageStretchMode: {
	    --- Image stretches to fill the element bounds
		Stretch: ImageStretchMode,
		--- Image is scaled to fit inside the element while preserving its aspect ratio, and centered
		Centered: ImageStretchMode,
		--- Image covers the element bounds while maintaining aspect ratio
		Covered: ImageStretchMode,
	},
	--[[
	Example

	Control when scrollbars appear in a `UIScrollView`.
	```lua
	local scroll: UIScrollView = script.Parent
	scroll.HorizontalScrollMode = Enums.UIScrollMode.Auto
	scroll.VerticalScrollMode = Enums.UIScrollMode.AlwaysShow
	```
	]]
	UIScrollMode: {
		--- Scrolling is disabled
		Disabled: UIScrollMode,
		--- Scrollbar appears automatically when content overflows
		Auto: UIScrollMode,
		--- Scrollbar is always visible
		AlwaysShow: UIScrollMode,
		--- Content is scrollable but scrollbar is never shown
		NeverShow: UIScrollMode,
	},
	--[[
	Example

	Draw a border that expands outward from the edge of a `UIView`.
	```lua
	local view: UIView = script.Parent
	view.BorderMode = Enums.BorderMode.Outline
	view.BorderWidth = 4
	view.BorderColor = Color.New(1, 1, 1)
	```
	]]
	BorderMode: {
	    --- The border is drawn entirely inside the edge of the UI
		Inset: BorderMode,
		--- The border is drawn centered on the edge of the UI
		Middle: BorderMode,
		--- The border is drawn entirely outside the edge of the UI
		Outline: BorderMode,
	},
	--[[
	Example

	Use a bolder weight for headings.
	```lua
	local font = BuiltInFontAsset.New()
	font.FontPreset = Enums.FontPreset.Poppins
	font.FontWeight = Enums.FontWeight.Bold

	local label = Instance.New("UILabel", script.Parent)
	label.Text = "Bold heading"
	label.FontAsset = font
	```
	]]
	FontWeight: {
		--- Weight 100
		Thin: FontWeight,
		--- Weight 200
		ExtraLight: FontWeight,
		--- Weight 300
		Light: FontWeight,
		--- Weight 400 (default)
		Regular: FontWeight,
		--- Weight 500
		Medium: FontWeight,
		--- Weight 600
		SemiBold: FontWeight,
		--- Weight 700
		Bold: FontWeight,
		--- Weight 800
		ExtraBold: FontWeight,
		--- Weight 900
		Black: FontWeight,
	},
	--[[
	Example

	Apply an italic style to a built-in font.
	```lua
	local font = BuiltInFontAsset.New()
	font.FontPreset = Enums.FontPreset.SourceSans
	font.FontStyle = Enums.FontStyle.Italic

	local label = Instance.New("UILabel", script.Parent)
	label.Text = "Italic text"
	label.FontAsset = font
	```
	]]
	FontStyle: {
		--- Upright face (default)
		Normal: FontStyle,
		--- Italic face, if the font preset has one; otherwise the normal face is used
		Italic: FontStyle,
	},
	--[[
	Example

	Bind buttons to keyboard and gamepad keys.
	```lua
	-- ClientScript
	local jump = Input:GetButton("Jump")
	jump.Buttons:AddButton(InputButton.New(Enums.KeyCode.Space))
	jump.Buttons:AddButton(InputButton.New(Enums.KeyCode.GamepadA))

	local spacebar = InputButton.New(Enums.KeyCode.Space)
	print("Bound key:", spacebar.KeyCode)
	```
	]]
	KeyCode: {
		--- None
		None: KeyCode,
		--- Space
		Space: KeyCode,
		--- Exaclam
		Exclam: KeyCode,
		--- Quoted Bl
		QuotedBl: KeyCode,
		--- Numbersign
		Numbersign: KeyCode,
		--- Dollar
		Dollar: KeyCode,
		--- Percent
		Percent: KeyCode,
		--- Ampersand
		Ampersand: KeyCode,
		--- Apostrophe
		Apostrophe: KeyCode,
		--- Paren Left
		ParenLeft: KeyCode,
		--- Paren Right
		Parenright: KeyCode,
		--- Asterisk
		Asterisk: KeyCode,
		--- Plus
		Plus: KeyCode,
		--- Comma
		Comma: KeyCode,
		--- Minus
		Minus: KeyCode,
		--- Period
		Period: KeyCode,
		--- Slash
		Slash: KeyCode,
		--- Key0
		Key0: KeyCode,
		--- Key1
		Key1: KeyCode,
		--- Key2
		Key2: KeyCode,
		--- Key3
		Key3: KeyCode,
		--- Key4
		Key4: KeyCode,
		--- Key5
		Key5: KeyCode,
		--- Key6
		Key6: KeyCode,
		--- Key7
		Key7: KeyCode,
		--- Key8
		Key8: KeyCode,
		--- Key9
		Key9: KeyCode,
		--- Colon
		Colon: KeyCode,
		--- Semicolon
		Semicolon: KeyCode,
		--- Less
		Less: KeyCode,
		--- Equal
		Equal: KeyCode,
		--- Greater
		Greater: KeyCode,
		--- Question
		Question: KeyCode,
		--- At
		At: KeyCode,
		--- A
		A: KeyCode,
		--- B
		B: KeyCode,
		--- C
		C: KeyCode,
		--- D
		D: KeyCode,
		--- E
		E: KeyCode,
		--- F
		F: KeyCode,
		--- G
		G: KeyCode,
		--- H
		H: KeyCode,
		--- I
		I: KeyCode,
		--- J
		J: KeyCode,
		--- K
		K: KeyCode,
		--- L
		L: KeyCode,
		--- M
		M: KeyCode,
		--- N
		N: KeyCode,
		--- O
		O: KeyCode,
		--- P
		P: KeyCode,
		--- Q
		Q: KeyCode,
		--- R
		R: KeyCode,
		--- S
		S: KeyCode,
		--- T
		T: KeyCode,
		--- U
		U: KeyCode,
		--- V
		V: KeyCode,
		--- W
		W: KeyCode,
		--- X
		X: KeyCode,
		--- Y
		Y: KeyCode,
		--- Z
		Z: KeyCode,
		--- Bracket Left
		BracketLeft: KeyCode,
		--- Backslash
		Backslash: KeyCode,
		--- Bracket Right
		BracketRight: KeyCode,
		--- Asciicircum
		Asciicircum: KeyCode,
		--- Underscore
		Underscore: KeyCode,
		--- Quote Left
		QuoteLeft: KeyCode,
		--- Brace Left
		BraceLeft: KeyCode,
		--- Bar
		Bar: KeyCode,
		--- Brace Right
		BraceRight: KeyCode,
		--- Asciitilde
		Asciitilde: KeyCode,
		--- Yen
		Yen: KeyCode,
		--- Section
		Section: KeyCode,
		--- Gamepad A
		GamepadA: KeyCode,
		--- Gamepad B
		GamepadB: KeyCode,
		--- Gamepad X
		GamepadX: KeyCode,
		--- Gamepad Y
		GamepadY: KeyCode,
		--- Gamepad Back
		GamepadBack: KeyCode,
		--- Gamepad Guide
		GamepadGuide: KeyCode,
		--- Gamepad Start
		GamepadStart: KeyCode,
		--- Gamepad Left Stick
		GamepadLeftStick: KeyCode,
		--- Gamepad Right Stick
		GamepadRightStick: KeyCode,
		--- Gamepad Left Shoulder
		GamepadLeftShoulder: KeyCode,
		--- Gamepad Right Shoulder
		GamepadRightShoulder: KeyCode,
		--- Gamepad Dpad Up
		GamepadDpadUp: KeyCode,
		--- Gamepad Dpad Down
		GamepadDpadDown: KeyCode,
		--- Gamepad Dpad Left
		GamepadDpadLeft: KeyCode,
		--- Gamepad Dpad Right
		GamepadDpadRight: KeyCode,
		--- Gamepad Misc1
		GamepadMisc1: KeyCode,
		--- Gamepad Paddle1
		GamepadPaddle1: KeyCode,
		--- Gamepad Paddle2
		GamepadPaddle2: KeyCode,
		--- Gamepad Paddle3
		GamepadPaddle3: KeyCode,
		--- Gamepad Paddle4
		GamepadPaddle4: KeyCode,
		--- Gamepad Touchpad
		GamepadTouchpad: KeyCode,
		--- Mouse Left
		MouseLeft: KeyCode,
		--- Mouse Right
		MouseRight: KeyCode,
		--- Mouse Middle
		MouseMiddle: KeyCode,
		--- Mouse Wheel Up
		MouseWheelUp: KeyCode,
		--- Mouse Wheel Down
		MouseWheelDown: KeyCode,
		--- Mouse Wheel Left
		MouseWheelLeft: KeyCode,
		--- Mouse Wheel Right
		MouseWheelRight: KeyCode,
		--- Mouse Xbutton1
		MouseXbutton1: KeyCode,
		--- Mouse Xbutton2
		MouseXbutton2: KeyCode,
		--- Gamepad Axis Left X
		GamepadAxisLeftX: KeyCode,
		--- Gamepad Axis Left Y
		GamepadAxisLeftY: KeyCode,
		--- Gamepad Axis Right X
		GamepadAxisRightX: KeyCode,
		--- Gamepad Axis Right Y
		GamepadAxisRightY: KeyCode,
		--- Gamepad Axis Trigger Left
		GamepadAxisTriggerLeft: KeyCode,
		--- Gamepad Axis Trigger Right
		GamepadAxisTriggerRight: KeyCode,
		--- Mouse Axis X
		MouseAxisX: KeyCode,
		--- Mouse Axis Y
		MouseAxisY: KeyCode,
		--- Special
		Special: KeyCode,
		--- Escape
		Escape: KeyCode,
		---  Tab
		Tab: KeyCode,
		--- Backtab
		Backtab: KeyCode,
		--- Backspace
		Backspace: KeyCode,
		--- Enter
		Enter: KeyCode,
		--- Kp Enter
		KpEnter: KeyCode,
		--- Insert
		Insert: KeyCode,
		--- Delete
		Delete: KeyCode,
		--- Pause
		Left: KeyCode,
		--- Up
		Up: KeyCode,
		--- Right
		Right: KeyCode,
		--- Down
		Down: KeyCode,
		--- Page Up
		PageUp: KeyCode,
		--- Page Down
		PageDown: KeyCode,
		--- Shift
		Shift: KeyCode,
		--- Ctrl
		Ctrl: KeyCode,
		--- Meta
		Meta: KeyCode,
		--- Alt
		Alt: KeyCode,
		--- Caps Lock
		CapsLock: KeyCode,
		--- Num Lock
		NumLock: KeyCode,
		--- Scroll Lock
		ScrollLock: KeyCode,
		--- F1
		F1: KeyCode,
		--- F2
		F2: KeyCode,
		--- F3
		F3: KeyCode,
		--- F4
		F4: KeyCode,
		--- F5
		F5: KeyCode,
		--- F6
		F6: KeyCode,
		--- F7
		F7: KeyCode,
		--- F8
		F8: KeyCode,
		--- F9
		F9: KeyCode,
		--- F10
		F10: KeyCode,
		--- F11
		F11: KeyCode,
		--- F12
		F12: KeyCode,
		--- F13
		F13: KeyCode,
		--- F14
		F14: KeyCode,
		--- F15
		F15: KeyCode,
		--- F16
		F16: KeyCode,
		--- F17
		F17: KeyCode,
		--- F18
		F18: KeyCode,
		--- F19
		F19: KeyCode,
		--- F20
		F20: KeyCode,
		--- F21
		F21: KeyCode,
		--- F22
		F22: KeyCode,
		--- F23
		F23: KeyCode,
		--- F24
		F24: KeyCode,
		--- Menu
		Menu: KeyCode,
		--- Hyper
		Hyper: KeyCode,
		--- Kp Multiply
		KpMultiply: KeyCode,
		--- Kp Divide
		KpDivide: KeyCode,
		--- Kp Subtract
		KpSubtract: KeyCode,
		--- Kp Period
		KpPeriod: KeyCode,
		--- Kp Add
		KpAdd: KeyCode,
		--- Kp0
		Kp0: KeyCode,
		--- Kp1
		Kp1: KeyCode,
		--- Kp2
		Kp2: KeyCode,
		--- Kp3
		Kp3: KeyCode,
        --- Kp4
		Kp4: KeyCode,
		--- Kp5
		Kp5: KeyCode,
		--- Kp6
		Kp6: KeyCode,
		--- Kp7
		Kp7: KeyCode,
		--- Kp8
		Kp8: KeyCode,
		--- Kp9
		Kp9: KeyCode,
		--- Unknown
		Unknown: KeyCode,
	},
	--[[
	Example

	Blend shadow layers differently to change how they interact with what is behind them.
	```lua
	local shadow = Instance.New("UIShadow", script.Parent)

	local layer = ShadowLayer.New()
	layer.Color = Color.New(0, 0, 0, 0.4)
	layer.Radius = 10
	layer.BlendMode = Enums.BlendMode.Multiply

	shadow.Layers = { layer }
	```
	]]
	BlendMode: {
		--- Standard alpha blending
		Mix: BlendMode,
		--- Additive blending, brightens colors behind
		Add: BlendMode,
		--- Subtractive blending, darkens colors behind
		Subtract: BlendMode,
		--- Multiplicative blending
		Multiply: BlendMode,
	},
	--[[
	Example

	Read the user's graphics preset and react to changes.
	```lua
	local preset = Preferences:Get("graphics.preset")
	print("Current graphics preset:", preset)

	Preferences.SettingChanged:Connect(function(settingName: string, setTo: any)
		if settingName == "graphics.preset" then
			if setTo == Enums.GraphicsPreset.Photo then
				print("Photo mode is active")
			else
				print("Graphics preset changed to", setTo)
			end
		end
	end)
    ```
	]]
	GraphicsPreset: {
		--- Render scale 0.75, no anti-aliasing, shadows off, no post-processing
		Low: GraphicsPreset,
		--- Full render scale, 2x MSAA, medium shadows, glow, SSAO and normal maps
		Medium: GraphicsPreset,
		--- 4x MSAA, high shadows, plus screen-space reflections (SSR)
		High: GraphicsPreset,
		--- 8x MSAA, ultra shadows, plus screen-space indirect lighting (SSIL)
		Ultra: GraphicsPreset,
		--- Everything in Ultra plus SDFGI global illumination
		Photo: GraphicsPreset,
		--- Individual settings were changed by hand; selecting it applies no preset values
		Custom: GraphicsPreset,
	},
	--[[
	Example

	Read the user's rendering method preference and compare it against a specific value.
	```lua
	local method = Preferences:Get("graphics.rendering_method")
	if method == Enums.RenderingMethod.Performance then
		print("Running in performance rendering mode")
	end
	```
	]]
	RenderingMethod: {
		--- Forward+ renderer, the most feature-rich option
		Standard: RenderingMethod,
		--- Mobile renderer, a lighter-weight option
		Performance: RenderingMethod,
		--- OpenGL compatibility renderer, for older hardware
		Compatibility: RenderingMethod,
	    --- Does not force a renderer; the engine default is used (the default setting)
		Auto: RenderingMethod,
	},
	--[[
	Example

	Read the user's shadow quality preference and compare it against a specific value.
	```lua
	local shadows = Preferences:Get("graphics.shadow_quality")
	if shadows == Enums.ShadowQuality.High then
		print("High quality shadows enabled")
	end
	```
	]]
	ShadowQuality: {
		--- Shadows are disabled
		Off: ShadowQuality,
		--- Low shadow quality
		Low: ShadowQuality,
		--- Medium shadow quality
		Medium: ShadowQuality,
		--- High shadow quality
		High: ShadowQuality,
		--- Highest shadow quality
		Ultra: ShadowQuality,
	},
	--[[
	Example

	Read the user's MSAA anti-aliasing level and react to changes.
	```lua
	local msaa = Preferences:Get("graphics.msaa")
	print("Current MSAA level:", msaa)

	Preferences.SettingChanged:Connect(function(settingName: string, setTo: any)
		if settingName == "graphics.msaa" then
			if setTo == Enums.MsaaScale.X4 then
				print("4x MSAA is enabled")
			end
		end
	end)
	```
	]]
	MsaaScale: {
		--- No multisample anti-aliasing
		Disabled: MsaaScale,
		--- 2x multisample anti-aliasing
		X2: MsaaScale,
		--- 4x multisample anti-aliasing
		X4: MsaaScale,
		--- 8x multisample anti-aliasing
		X8: MsaaScale,
	},
	--[[
	Example

	Control how a `Sound` fades out over distance.
	```lua
	local sound: Sound = script.Parent
	sound.PlayInWorld = true
	sound.AttenuationMode = Enums.SoundAttenuationMode.Linear
	```
	]]
	SoundAttenuationMode: {
		--- Sound volume does not change with distance
		Disabled: SoundAttenuationMode,
		--- Volume falls off with inverse distance
		Linear: SoundAttenuationMode,
		--- Volume falls off with the inverse square of the distance
		Squared: SoundAttenuationMode,
		--- Volume falls off logarithmically with distance
		Logarithmic: SoundAttenuationMode,
	},
    --[[
	Example

	Center text inside a label.
	```lua
	local label = Instance.New("UILabel", script.Parent)
	label.Text = "Welcome!"
	label.HorizontalAlignment = Enums.HorizontalAlignment.Center
	```
	]]
	HorizontalAlignment: {
		--- Left
		Left: HorizontalAlignment,
		--- Center
		Center: HorizontalAlignment,
		--- Right
		Right: HorizontalAlignment,
	},
	--[[
	Example

	Center text vertically inside a `UILabel`.
	```lua
	local label: UILabel = script.Parent
	label.VerticalAlignment = Enums.VerticalAlignment.Middle
	```
	]]
	VerticalAlignment: {
		--- Top
		Top: VerticalAlignment,
		--- Middle
		Middle: VerticalAlignment,
		--- Bottom
		Bottom: VerticalAlignment,
	},
    --[[
	Example

	Trim overflowing text in a `UILabel` with an ellipsis.
	```lua
	local label: UILabel = script.Parent
	label.Text = "This is a very long label"
	label.TextTrimming = Enums.TextTrimming.WordEllipsis
	```
	]]
	TextTrimming: {
	    --- Text is not trimmed, may overflow
		None: TextTrimming,
		--- Text is trimmed at character boundaries
		Character: TextTrimming,
		--- Text is trimmed at word boundaries
		Word: TextTrimming,
		--- Text is trimmed at character boundaries with an ellipsis
		CharacterEllipsis: TextTrimming,
		--- Text is trimmed at word boundaries with an ellipsis
		WordEllipsis: TextTrimming,
	},
	--[[
	Example

	Keep pixel art crisp by disabling smoothing on a `UIImage`.
	```lua
	local image: UIImage = script.Parent
	image.TextureFilter = Enums.TextureFilter.NearestNoMipmaps
	```
	]]
	TextureFilter: {
	    --- Nearest-neighbor filtering with mipmaps (pixelated)
		Nearest: TextureFilter,
		--- Nearest-neighbor filtering without mipmaps
		NearestNoMipmaps: TextureFilter,
		--- Linear (bilinear) filtering with mipmaps (smooth)
		Linear: TextureFilter,
		--- Linear filtering without mipmaps
		LinearNoMipmaps: TextureFilter,
	},
	--[[
	Example

	Request IO permissions for an addon before accessing its files.
	```lua
	-- In an addon's script (creator context)
	local addon = Addons:Register("my-building-tools")

	AddonObject.RequestPermissions({
		Enums.AddonPermission.IORead,
		Enums.AddonPermission.IOWrite,
	})
	```
	]]
	AddonPermission: {
		IORead: AddonPermission,
		IOWrite: AddonPermission,
	},
	--[[
	Example

	React to the active creator tool in a creator-only script.
	```lua
	-- Creator-only script
	local ui = Creator.Interface

	if ui.ToolMode == Enums.CreatorToolMode.Move then
		print("Move tool is active")
	end
	```
	]]
	CreatorToolMode: {
		--- Selection tool, no transform gizmo is shown
		Select: CreatorToolMode,
		--- Shows the move gizmo on the selection
		Move: CreatorToolMode,
		--- Shows the rotate gizmo on the selection
		Rotate: CreatorToolMode,
		--- Shows the scale gizmo on the selection
		Scale: CreatorToolMode,
		--- Clicking a part sets its color to `TargetPartColor`
		Paint: CreatorToolMode,
		--- Clicking a part sets its material to `TargetPartMaterial`
		Brush: CreatorToolMode,
	},
	--[[
	Example

	Switch an InteractionPrompt to a different built-in style.
	```lua 
	local prompt: InteractionPrompt = script.Parent
	prompt.Style = Enums.PromptStyle.Style1
	```
	]]
	PromptStyle: {
	    --- The original prompt look
		Classic: PromptStyle,
		--- The first alternative prompt look
		Style1: PromptStyle,
		--- The second alternative prompt look
		Style2: PromptStyle,
	},
	--[[
	Example

	Let a prompt stay visible even when other prompts are nearby.
	```lua
	local prompt: InteractionPrompt = script.Parent
	prompt.Exclusivity = Enums.PromptExclusivity.AlwaysShow
	```
	]]
	PromptExclusivity: {
		--- Only the best prompt for each trigger key is shown at once
		OnePerButton: PromptExclusivity,
		--- Only one prompt is shown at a time, even if the prompts use different keys
		OneGlobally: PromptExclusivity,
		--- The prompt is shown whenever it can be, regardless of other prompts
		AlwaysShow: PromptExclusivity,
	}
}

--- Shared table of object. This class provides a table which any scripts can modify.
declare extern type ScriptSharedTable with
    --- Clear the shared table
	function Clear(self)
	--- Remove the key from shared table
	function Remove(self, key: string)
	--- Clear all keys with the prefix
	function ClearPrefix(self, prefix: string)
	--- Clear all keys with the suffix
	function ClearSuffix(self, suffix: string)
	function __iter(self): ((any) -> (any, any), nil, nil)
	[any]: any
end

declare extern type Bounds with
    --- Indicates the center point of the bounds.
	read Center: Vector3
	--- Determines the size of the bounds.
	Size: Vector3
	--- Indicates the extents of the bounds.
	read Extents: Vector3
	--- The origin point
	read Start: Vector3
	--- The ending point
	End: Vector3
	--- Indicates the volume of the bounds.
	read Volume: number
	function __eq(self, b: Bounds): boolean
	function __tostring(self): string
	--- Calculates the closest point on the bounds to the specified point.
	function ClosestPoint(self, point: Vector3): Vector3
	--- Returns whether the bounds contain the specified point.
	function Contains(self, point: Vector3): boolean
	--- Expands the bounds by the specified amount.
	function Encapsulate(self, point: Vector3): Bounds
	--- Expands the bounds by the specified amount.
	function Expand(self, amount: number): Bounds
	--- Determines whether the bounds intersect with another bounds.
	function Intersects(self, other: Bounds): boolean
	--- Returns the overlap of the two bounds.
	function Intersection(self, other: Bounds): Bounds
	--- Sets the minimum and maximum points of the bounds.
	function SetMinMax(self, min: Vector3, max: Vector3): Bounds
	--- Calculates the distance from the bounds to the specified point.
	function Distance(self, point: Vector3): number
	--- Calculates the squared distance from the bounds to the specified point.
	function SqrDistance(self, point: Vector3): number
end

--- Represents a bounding box in 3D space.
declare Bounds: {
	--- Creates a new Bounds object with the specified position and size.
	New: (() -> Bounds) & ((position: Vector3, size: Vector3) -> Bounds),
	--- Calculates the closest point on the bounds to the specified point.
	ClosestPoint: (bounds: Bounds, point: Vector3) -> Vector3,
	--- Returns whether the bounds contain the specified point.
	Contains: (bounds: Bounds, point: Vector3) -> boolean,
	--- Expands the bounds by the specified amount.
	Encapsulate: (bounds: Bounds, point: Vector3) -> Bounds,
	--- Expands the bounds by the specified amount.
	Expand: (bounds: Bounds, amount: number) -> Bounds,
	--- Determines whether the bounds intersect with another bounds.
	Intersects: (bounds: Bounds, other: Bounds) -> boolean,
	--- Returns the overlap of the two bounds.
	Intersection: (bounds: Bounds, other: Bounds) -> Bounds,
	--- Sets the minimum and maximum points of the bounds.
	SetMinMax: (bounds: Bounds, min: Vector3, max: Vector3) -> Bounds,
	--- Calculates the distance from the bounds to the specified point.
	Distance: (bounds: Bounds, point: Vector3) -> number,
	--- Calculates the squared distance from the bounds to the specified point.
	SqrDistance: (bounds: Bounds, point: Vector3) -> number,
}

declare extern type Color with
    --- Red color component
	R: number
	--- Green color component
	G: number
	--- Blue color component
	B: number
	--- Alpha (opacity) color component
	A: number
	function __add(self, b: Color): Color
	function __sub(self, b: Color): Color
	function __mul(self, b: any): any
	function __eq(self, b: Color): boolean
	function __tostring(self): string
	--- Converts a Color value to its hexadecimal string representation.
	function ToHex(self): string
	--- Linearly interpolates colors a and b by t.
	function Lerp(self, b: Color, t: number): Color
end

--- Color is a data type that represents a color.
--- 
--- The alpha property is between 0 and 1. 0 is fully transparent and 1 is fully visible.
declare Color: {
	--- @readonly
	--- Shorthand for Color.New(0, 0, 0, 0).
	Transparent: Color,
	--- @readonly
	--- Shorthand for Color.New(0, 0, 0, 1).
	Black: Color,
	--- @readonly
	--- Shorthand for Color.New(0.5).
	Gray: Color,
	--- @readonly
	--- Shorthand for Color.New(1).
	White: Color,
	--- @readonly
    --- Shorthand for Color.New(1, 0, 0).
	Red: Color,
	--- @readonly
	--- Shorthand for Color.New(1, 1, 0).
	Yellow: Color,
	--- @readonly
	--- Shorthand for Color.New(0, 1, 0).
	Green: Color,
	--- @readonly
	--- Shorthand for Color.New(0, 1, 1).
	Cyan: Color,
	--- @readonly
	--- Shorthand for Color.New(0, 0, 1).
	Blue: Color,
	--- @readonly
	--- Shorthand for Color.New(1, 0, 1).
	Magenta: Color,
	--- Creates a new Color with the set R, G, B and A values
	New: (() -> Color) & ((d: number) -> Color) & ((r: number, g: number, b: number) -> Color) & ((r: number, g: number, b: number, a: number) -> Color),
	--- Returns a random color with an alpha value of 1.
	Random: () -> Color,
	--- Creates a new Color from the specified RGBA value.
	FromRGB: (r: number, g: number, b: number, a: number?) -> Color,
	--- Creates a new Color from the specified hex value.
	FromHex: (hex: string) -> Color,
	--- Converts a Color value to its hexadecimal string representation.
	ToHex: (c: Color) -> string,
	--- Creates a new Color from the specified HSV value.
	FromHSV: (h: number, s: number, v: number, a: number?) -> Color,
	--- Linearly interpolates colors a and b by t.
	Lerp: (a: Color, b: Color, t: number) -> Color,
}

declare extern type Quaternion with
    --- The X component of the quaternion.
	X: number
	--- The Y component of the quaternion.
	Y: number
	--- The Z component of the quaternion.
	Z: number
	--- The W component of the quaternion.
	W: number
	function __add(self, b: Quaternion): Quaternion
	function __sub(self, b: Quaternion): Quaternion
	function __sub(self, v: Vector3): Quaternion
	function __mul(self, b: Quaternion): Quaternion
	function __mul(self, v: Vector3): Vector3
	function __eq(self, b: Quaternion): boolean
	function __tostring(self): string
	--- Calculates the angle between two quaternions.
	function Angle(self, b: Quaternion): number
	--- Calculates the dot product of two quaternions.
	function Dot(self, b: Quaternion): number
	--- Converts a quaternion to Euler angles represented as a Vector3.
	function ToEuler(self): Vector3
	--- Calculates the inverse of a quaternion.
	function Inverse(self): Quaternion
	--- Linearly interpolates between two quaternions.
	function Lerp(self, b: Quaternion, t: number): Quaternion
	--- Linearly interpolates between two quaternions without clamping the interpolant.
	function LerpUnclamped(self, b: Quaternion, t: number): Quaternion
	--- Normalizes the given quaternion.
	function Normalize(self): Quaternion
	--- Rotates a rotation from towards to by maxDegreesDelta.
	function RotateTowards(self, to: Quaternion, maxDegreesDelta: number): Quaternion
	--- Spherically interpolates between two quaternions.
	function Slerp(self, b: Quaternion, t: number): Quaternion
	--- Spherically interpolates between two quaternions without clamping the interpolant.
	function SlerpUnclamped(self, b: Quaternion, t: number): Quaternion
end

--- Represents a quaternion used for rotations.
declare Quaternion: {
    --- @readonly 
	--- The identity rotation.
	Identity: Quaternion,
	--- Creates a new Quaternion object with the specified components.
	New: (() -> Quaternion) & ((x: number, y: number, z: number, w: number) -> Quaternion),
	--- Calculates the angle between two quaternions.
	Angle: (a: Quaternion, b: Quaternion) -> number,
	--- Creates a rotation which rotates angle degrees around axis.
	AngleAxis: (angle: number, axis: Vector3) -> Quaternion,
	--- Calculates the dot product of two quaternions.
	Dot: (a: Quaternion, b: Quaternion) -> number,
	--- Creates a quaternion from Euler angles specified by a Vector3.
	Euler: ((x: number, y: number, z: number) -> Quaternion) & ((euler: Vector3) -> Quaternion),
	--- Converts a quaternion to Euler angles represented as a Vector3.
	ToEuler: (euler: Quaternion) -> Vector3,
    --- Creates a rotation which rotates angle degrees around axis.
	FromToRotation: (fromDirection: Vector3, toDirection: Vector3) -> Quaternion,
	--- Calculates the inverse of a quaternion.
	Inverse: (rotation: Quaternion) -> Quaternion,
	--- Linearly interpolates between two quaternions.
	Lerp: (a: Quaternion, b: Quaternion, t: number) -> Quaternion,
	--- Linearly interpolates between two quaternions without clamping the interpolant.
	LerpUnclamped: (a: Quaternion, b: Quaternion, t: number) -> Quaternion,
	--- Creates a rotation with the specified forward and upwards directions.
	LookRotation: ((forward: Vector3) -> Quaternion) & ((forward: Vector3, upwards: Vector3) -> Quaternion),
	--- Normalizes the given quaternion.
	Normalize: (quaternion: Quaternion) -> Quaternion,
	--- Rotates a rotation from towards to by maxDegreesDelta.
	RotateTowards: (from: Quaternion, to: Quaternion, maxDegreesDelta: number) -> Quaternion,
	--- Spherically interpolates between two quaternions.
	Slerp: (a: Quaternion, b: Quaternion, t: number) -> Quaternion,
	--- Spherically interpolates between two quaternions without clamping the interpolant.
	SlerpUnclamped: (a: Quaternion, b: Quaternion, t: number) -> Quaternion,
}

declare extern type Variant with
    --- @readonly
    --- The value of the variant.
	read Value: any
	function __tostring(self): string
end


--- Variant is a container that can store any type of value.
declare Variant: {
	--- Returns a new Variant
	New: (() -> Variant) & ((value: any) -> Variant),
}


declare extern type Vector2 with
    --- The X component of the vector.
	X: number
	--- The Y component of the vector.
	Y: number
	--- The length of the vector.
	read Magnitude: number
	--- The normalized version of the vector.
	read Normalized: Vector2
	--- The squared length of the vector.
	read SqrMagnitude: number
	function __add(self, b: Vector2): Vector2
	function __sub(self, b: Vector2): Vector2
	function __mul(self, b: Vector2): Vector2
	function __mul(self, scalar: number): Vector2
	function __div(self, b: number): Vector2
	function __mod(self, b: Vector2): Vector2
	function __unm(self): Vector2
	function __pow(self, b: Vector2): Vector2
	function __eq(self, b: Vector2): boolean
	function __lt(self, b: Vector2): boolean
	function __le(self, b: Vector2): boolean
	function __len(self): number
	function __tostring(self): string
	--- Returns the angle in degrees between from and to.
	function Angle(self, to: Vector2): number
	--- Returns the cross product of lhs and rhs.
	function Cross(self, rhs: Vector2): number
	--- Returns the distance between a and b.
	function Distance(self, b: Vector2): number
	--- Returns the dot product of lhs and rhs.
	function Dot(self, rhs: Vector2): number
	--- Returns a new vector that is the linear interpolation between a and b by t.
	function Lerp(self, b: Vector2, t: number): Vector2
	--- Returns a vector that is made from the largest components of two vectors.
	function Max(self, rhs: Vector2): Vector2
	--- Returns a vector that is made from the smallest components of two vectors.
	function Min(self, rhs: Vector2): Vector2
	--- Calculate a position between the points specified by current and target, moving no farther than the distance specified by maxDistanceDelta.
	function MoveTowards(self, target: Vector2, maxDistanceDelta: number): Vector2
	--- Returns a new Vector2 that is the normalized version of the given vector.
	function Normalize(self): Vector2
	--- Returns the projection of a vector onto another vector.
	function Project(self, onNormal: Vector2): Vector2
	--- Returns the reflection of a vector off the plane defined by a normal.
	function Reflect(self, inNormal: Vector2): Vector2
	--- Spherically interpolates between two vectors.
	function Slerp(self, b: Vector2, t: number): Vector2
	--- Returns a new Vector2 with all components rounded down.
	function Floor(self): Vector2
	--- Returns a new Vector2 with all components rounded up.
	function Ceil(self): Vector2
	--- Returns a new Vector2 with all components rounded to the nearest integer.
	function Round(self): Vector2
	--- Returns a new Vector2 with all components as absolute values.
	function Abs(self): Vector2
	--- Returns a new Vector2 with all components as sign values.
	function Sign(self): Vector2
	--- Clamps a Vector2 within a range.
	function Clamp(self, min: Vector2, max: Vector2): Vector2
	--- Projects a vector onto a plane defined by a normal.
	function ProjectOnPlane(self, planeNormal: Vector2): Vector2
	--- Rotates the vector by the specified angle in radians. A positive angle rotates counter-clockwise, so rotating `Vector2.Right` by `math.pi / 2` gives approximately `(0, 1)`.
	function Rotated(self, angle: number): Vector2
	--- Limits the length of the vector to the specified value.
	function LimitLength(self, length: number): Vector2
	--- Converts components from radians to degrees.
	function RadToDeg(self): Vector2
	--- Converts components from degrees to radians.
	function DegToRad(self): Vector2
end

--- Vector2 is a 2D vector with an x and y component.
declare Vector2: {
	--- @readonly
	--- Shorthand for Vector2.New(0, -1).
	Down: Vector2,
	--- @readonly
	--- Shorthand for Vector2.New(-1, 0).
	Left: Vector2,
	--- @readonly
	--- Shorthand for Vector2.New(1, 1).
	One: Vector2,
	--- @readonly
	--- Shorthand for Vector2.New(0, 0).
	Zero: Vector2,
	--- @readonly
	--- Shorthand for Vector2.New(1, 0).
	Right: Vector2,
	--- @readonly
	--- Shorthand for Vector2.New(0, 1).
	Up: Vector2,
	--- Returns a new Vector2 with the given x and y components.
	New: (() -> Vector2) & ((d: number) -> Vector2) & ((x: number, y: number) -> Vector2),
	--- Returns the angle in degrees between from and to.
	Angle: (from: Vector2, to: Vector2) -> number,
	--- Returns the cross product of lhs and rhs.
	Cross: (lhs: Vector2, rhs: Vector2) -> number,
	--- Returns the distance between a and b.
	Distance: (a: Vector2, b: Vector2) -> number,
	--- Returns the dot product of lhs and rhs.
	Dot: (lhs: Vector2, rhs: Vector2) -> number,
	--- Returns a new vector that is the linear interpolation between a and b by t.
	Lerp: (a: Vector2, b: Vector2, t: number) -> Vector2,
	--- Returns a vector that is made from the largest components of two vectors.
	Max: (lhs: Vector2, rhs: Vector2) -> Vector2,
	--- Returns a vector that is made from the smallest components of two vectors.
	Min: (lhs: Vector2, rhs: Vector2) -> Vector2,
	--- Calculate a position between the points specified by current and target, moving no farther than the distance specified by maxDistanceDelta.
	MoveTowards: (current: Vector2, target: Vector2, maxDistanceDelta: number) -> Vector2,
	--- Returns a new Vector2 that is the normalized version of the given vector.
	Normalize: (value: Vector2) -> Vector2,
	--- Returns the projection of a vector onto another vector.
	Project: (vector: Vector2, onNormal: Vector2) -> Vector2,
	--- Returns the reflection of a vector off the plane defined by a normal.
	Reflect: (inDirection: Vector2, inNormal: Vector2) -> Vector2,
	--- Spherically interpolates between two vectors.
	Slerp: (a: Vector2, b: Vector2, t: number) -> Vector2,
	--- Returns a new Vector2 with all components rounded down.
	Floor: (val: Vector2) -> Vector2,
	--- Returns a new Vector2 with all components rounded up.
	Ceil: (val: Vector2) -> Vector2,
	--- Returns a new Vector2 with all components rounded to the nearest integer.
	Round: (val: Vector2) -> Vector2,
	--- Returns a new Vector2 with all components as absolute values.
	Abs: (val: Vector2) -> Vector2,
	--- Returns a new Vector2 with all components as sign values.
	Sign: (val: Vector2) -> Vector2,
	--- Clamps a Vector2 within a range.
	Clamp: (val: Vector2, min: Vector2, max: Vector2) -> Vector2,
	--- Projects a vector onto a plane defined by a normal.
	ProjectOnPlane: (vector: Vector2, planeNormal: Vector2) -> Vector2,
	--- Rotates the vector around the specified axis by the given angle in radians, using the right-hand rule. axis should be normalized. For example, rotating `(1, 0, 0)` around `Vector3.Up` by `math.pi / 2` gives approximately `(0, 0, -1)`.
	Rotated: (val: Vector2, angle: number) -> Vector2,
	--- Limits the length of the vector to the specified value.
	LimitLength: (val: Vector2, length: number) -> Vector2,
	--- Converts components from radians to degrees.
	RadToDeg: (val: Vector2) -> Vector2,
	--- Converts components from degrees to radians.
	DegToRad: (val: Vector2) -> Vector2,
}

declare extern type Vector3 with
    --- The X component of the vector.
	X: number
	--- The Y component of the vector.
	Y: number
	--- The Z component of the vector.
	Z: number
	--- The length of the vector.
	read Magnitude: number
	--- The normalized version of the vector.
	read Normalized: Vector3
	--- The squared length of the vector.
	read SqrMagnitude: number
	function __add(self, b: Vector3): Vector3
	function __sub(self, b: Vector3): Vector3
	function __sub(self, q: Quaternion): Vector3
	function __mul(self, b: Vector3): Vector3
	function __mul(self, scalar: number): Vector3
	function __mul(self, q: Quaternion): Vector3
	function __div(self, b: number): Vector3
	function __mod(self, b: Vector3): Vector3
	function __unm(self): Vector3
	function __pow(self, b: Vector3): Vector3
	function __eq(self, b: Vector3): boolean
	function __lt(self, b: Vector3): boolean
	function __le(self, b: Vector3): boolean
	function __len(self): number
	function __tostring(self): string
	--- Returns the angle in degrees between from and to.
	function Angle(self, to: Vector3): number
	--- Returns the cross product of lhs and rhs.
	function Cross(self, rhs: Vector3): Vector3
	--- Returns the distance between a and b.
	function Distance(self, b: Vector3): number
	--- Returns the dot product of lhs and rhs.
	function Dot(self, rhs: Vector3): number
	--- Returns a new Vector3 that is the linear interpolation between a and b by t.
	function Lerp(self, b: Vector3, t: number): Vector3
	--- Returns a vector that is made from the largest components of two vectors.
	function Max(self, rhs: Vector3): Vector3
	--- Returns a vector that is made from the smallest components of two vectors.
	function Min(self, rhs: Vector3): Vector3
	--- Calculate a position between the points specified by current and target, moving no farther than the distance specified by maxDistanceDelta.
	function MoveTowards(self, target: Vector3, maxDistanceDelta: number): Vector3
	--- Returns a new Vector3 that is the normalized version of the given vector.
	function Normalize(self): Vector3
	--- Returns the projection of a vector onto another vector.
	function Project(self, onNormal: Vector3): Vector3
	--- Projects a vector onto a plane defined by a normal.
	function ProjectOnPlane(self, planeNormal: Vector3): Vector3
	--- Returns the reflection of a vector off the plane defined by a normal.
	function Reflect(self, inNormal: Vector3): Vector3
	--- Returns the signed angle in degrees between from and to.
	function SignedAngle(self, to: Vector3, axis: Vector3): number
	--- Spherically interpolates between two vectors.
	function Slerp(self, b: Vector3, t: number): Vector3
	--- Returns a new Vector3 with all components rounded down.
	function Floor(self): Vector3
	--- Returns a new Vector3 with all components rounded up.
	function Ceil(self): Vector3
	--- Returns a new Vector3 with all components rounded to the nearest integer.
	function Round(self): Vector3
	--- Returns a new Vector3 with all components as absolute values.
	function Abs(self): Vector3
	--- Returns a new Vector3 with all components as sign values.
	function Sign(self): Vector3
	--- Rotates the vector around the specified axis by the given angle in radians, using the right-hand rule. axis should be normalized. For example, rotating `(1, 0, 0)` around `Vector3.Up` by `math.pi / 2` gives approximately `(0, 0, -1)`.
	function Rotated(self, axis: Vector3, angle: number): Vector3
	--- Limits the length of the vector to the specified value.
	function LimitLength(self, length: number): Vector3
	--- Clamps a Vector3 within a range.
	function Clamp(self, min: Vector3, max: Vector3): Vector3
	--- Converts components from radians to degrees.
	function RadToDeg(self): Vector3
	--- Converts components from degrees to radians.
	function DegToRad(self): Vector3
end

--- Vector3 is a 3D vector with an x, y and z component.
declare Vector3: {
	--- @readonly
	--- Shorthand for Vector3.New(0, 0, -1).
	Forward: Vector3,
	--- @readonly
	--- Shorthand for Vector3.New(0, 0, 1).
	Back: Vector3,
	--- @readonly
	--- Shorthand for Vector3.New(0, -1, 0).
	Down: Vector3,
	--- @readonly
	--- Shorthand for Vector3.New(-1, 0, 0).
	Left: Vector3,
	--- @readonly
	--- Shorthand for Vector3.New(1, 1, 1).
	One: Vector3,
	--- @readonly
	--- Shorthand for Vector3.New(0, 0, 0).
	Zero: Vector3,
	--- @readonly
	--- Shorthand for Vector3.New(1, 0, 0).
	Right: Vector3,
	--- @readonly
	--- Shorthand for Vector3.New(0, 1, 0).
	Up: Vector3,
	--- Returns a new Vector3 with the given values
	New: (() -> Vector3) & ((d: number) -> Vector3) & ((x: number, y: number) -> Vector3) & ((x: number, y: number, z: number) -> Vector3) & ((v: Vector2) -> Vector3),
	--- Returns the angle in degrees between from and to.
	Angle: (from: Vector3, to: Vector3) -> number,
	--- Returns the cross product of lhs and rhs.
	Cross: (lhs: Vector3, rhs: Vector3) -> Vector3,
	--- Returns the distance between a and b.
	Distance: (a: Vector3, b: Vector3) -> number,
	--- Returns the dot product of lhs and rhs.
	Dot: (lhs: Vector3, rhs: Vector3) -> number,
	--- Returns a new Vector3 that is the linear interpolation between a and b by t.
	Lerp: (a: Vector3, b: Vector3, t: number) -> Vector3,
	--- Returns a vector that is made from the largest components of two vectors.
	Max: (lhs: Vector3, rhs: Vector3) -> Vector3,
	--- Returns a vector that is made from the smallest components of two vectors.
	Min: (lhs: Vector3, rhs: Vector3) -> Vector3,
	--- Calculate a position between the points specified by current and target, moving no farther than the distance specified by maxDistanceDelta.
	MoveTowards: (current: Vector3, target: Vector3, maxDistanceDelta: number) -> Vector3,
	--- Returns a new Vector3 that is the normalized version of the given vector.
	Normalize: (value: Vector3) -> Vector3,
	--- Returns the projection of a vector onto another vector.
	Project: (vector: Vector3, onNormal: Vector3) -> Vector3,
	--- Projects a vector onto a plane defined by a normal.
	ProjectOnPlane: (vector: Vector3, planeNormal: Vector3) -> Vector3,
	--- Returns the reflection of a vector off the plane defined by a normal.
	Reflect: (inDirection: Vector3, inNormal: Vector3) -> Vector3,
    --- Returns the signed angle in degrees between from and to.
	SignedAngle: (from: Vector3, to: Vector3, axis: Vector3) -> number,
	--- Spherically interpolates between two vectors.
	Slerp: (a: Vector3, b: Vector3, t: number) -> Vector3,
    --- Returns a new Vector3 with all components rounded down.
	Floor: (val: Vector3) -> Vector3,
	--- Returns a new Vector3 with all components rounded up.
	Ceil: (val: Vector3) -> Vector3,
	--- Returns a new Vector3 with all components rounded to the nearest integer.
	Round: (val: Vector3) -> Vector3,
	--- Returns a new Vector3 with all components as absolute values.
	Abs: (val: Vector3) -> Vector3,
	--- Returns a new Vector3 with all components as sign values.
	Sign: (val: Vector3) -> Vector3,
	--- Rotates the vector around the specified axis by the given angle in radians, using the right-hand rule. axis should be normalized. For example, rotating `(1, 0, 0)` around `Vector3.Up` by `math.pi / 2` gives approximately `(0, 0, -1)`.
	Rotated: (val: Vector3, axis: Vector3, angle: number) -> Vector3,
	--- Limits the length of the vector to the specified value.
	LimitLength: (val: Vector3, length: number) -> Vector3,
	--- Clamps a Vector3 within a range.
	Clamp: (val: Vector3, min: Vector3, max: Vector3) -> Vector3,
	--- Converts components from radians to degrees.
	RadToDeg: (val: Vector3) -> Vector3,
	--- Converts components from degrees to radians.
	DegToRad: (val: Vector3) -> Vector3,
}

--- NetworkedObject is a base class for all object that's synchronized by the network.
declare extern type NetworkedObject with
    --- Name of this object
	Name: string
	--- Class name of this object
	read ClassName: string
	--- A shared table accessible by scripts.
	read Shared: ScriptSharedTable
	--- Returns networked ID of this object. Networked ID are always unique per network session.
	read NetworkedObjectID: string
	--- Returns object ID of this object. Object ID originates from the .poly file.
	read ObjectID: string
	--- Returns true if this object exists in network, false if this object is spawned by the local client.
	read ExistInNetwork: boolean
	--- Fires when a property of this object has changed
	read PropertyChanged: PTSignal<string>
	--- Fires when this object has been renamed
	read Renamed: PTSignal
	--- Fires when object enters the tree
	read TreeEntered: PTSignal
	--- Fires when object exit the tree (via reparent or delete)
	read TreeExited: PTSignal
	--- Fires when this object is being destroyed
	read Destroying: PTSignal
	--- Returns whether or not the instance is the specified class, this also checks for inheritance.
	function IsA(self, className: string): boolean
	--- Clones the instance
	function Clone(self, parent: NetworkedObject?): NetworkedObject
	--- Destroys the instance (same as Delete method)
	function Destroy(self, time: number?)
	--- Deletes the instance (same as Destroy method)
	function Delete(self, time: number?)
	function __tostring(self): string
end

declare extern type Instance extends NetworkedObject with
    --- Defines the parent of this instance in the hierarchy.
	Parent: Instance
	--- Determine if children is editable, this is to be used if this instance is a Linked model. Only used in creator.
	EditableChildren: boolean
	--- Tags associated with this instance.
	Tags: { string }
	--- Determines if this instance should be saved during the saving process. Useful for addons that wants to create a temporary instance.
	Archivable: boolean
	--- Fires when child has been added to this instance
	read ChildAdded: PTSignal<Instance>
	--- Fires when child has been removed from this instance (either via reparent or delete)
	read ChildRemoved: PTSignal<Instance>
	--- Fires when child is being deleted from this instance
	read ChildDeleting: PTSignal<Instance>
	--- Fires when child has been deleted from this instance
	read ChildDeleted: PTSignal<Instance>
	--- Fires when given a tag.
	read TagAdded: PTSignal<string>
    --- Fires when a tag is removed.
	read TagRemoved: PTSignal<string>
	--- Gets all descendants of this instance.
	function GetDescendants(self): { Instance }
	--- Finds a child of this instance by name.
	function FindChild(self, name: string): Instance
	--- Wait for children to be added.
	function WaitChild(self, name: string, timeoutSec: number?): Instance
	--- Finds a child of this instance by class name.
	function FindChildByClass(self, className: string): Instance
	--- Find first child with the specified tag
	function FindChildWithTag(self, tag: string): Instance
	--- Finds a descendant of this instance by path.
	function FindDescendant(self, path: string): Instance
	--- Get children with the specified tag
	function GetChildrenWithTag(self, tag: string): { Instance }
	--- Get descendants with the specified tag
	function GetDescendantsWithTag(self, tag: string): { Instance }
	--- Find ancestor by the specified class name
	function FindAncestorByClass(self, className: string): Instance
	--- Find child by its index (index for this function starts from 0)
	function FindChildByIndex(self, index: number): Instance
	--- Move children to specified index (index for this function starts from 0)
	function MoveChild(self, child: Instance, index: number)
	--- Gets all children of this instance.
	function GetChildren(self): { Instance }
	--- Gets all children of this instance that are of the specified class.
	function GetChildrenOfClass(self, className: string): { Instance }
	--- Determines if this instance is an ancestor of the given instance.
	function IsAncestorOf(self, instance: Instance): boolean
	--- Determines if this instance is a descendant of the given instance.
	function IsDescendantOf(self, instance: Instance): boolean
	--- Determines if this instance is a descendant of the given class.
	function IsDescendantOfClass(self, className: string): boolean
	--- Adds a tag to this instance.
	function AddTag(self, tag: string)
	--- Removes a tag from this instance.
	function RemoveTag(self, tag: string)
	--- Checks if this instance has the specified tag.
	function HasTag(self, tag: string): boolean
	--- Reparent this instance to another instance
	function Reparent(self, to: Instance)
	--- Gets the parent of this instance.
	function GetParent(self): Instance
	--- Sets the parent of this instance.
	function SetParent(self, newParent: Instance)
	[any]: any
end

--- Instance is the base class of all classes. Every class derives from it and has all properties, events and functions Instance has.
declare Instance: {
	--- Creates a new instance of the specified class.
	New: (className: string, parent: Instance?) -> Instance,
}

--- WIP class
declare extern type Animator extends Instance with
    --- Determines the currently playing animation name
	CurrentAnimation: string
	--- Play animation
	function PlayAnimation(self, animationKey: string)
	--- Play one-shot animation
	function PlayOneShotAnimation(self, animationKey: string)
	--- Stop current animation
	function StopAnimation(self)
	--- Stop one-shot animation
	function StopOneShotAnimation(self)
end

--- WIP class
declare Animator: {
	New: (parent: NetworkedObject?) -> Animator,
}

--- BindableEvent is an event that can be called to communicate between scripts in the same boundary.
declare extern type BindableEvent extends Instance with
    --- Fires when this event has been invoked
	read Invoked: PTSignal
	--- Invoke this event with parameters
	function Invoke(self, ...: any)
end

--- BindableEvent is an event that can be called to communicate between scripts in the same boundary.
declare BindableEvent: {
	New: (parent: NetworkedObject?) -> BindableEvent,
}

--- BodyPosition are objects that apply a force to their parent until they reach the target position.
declare extern type BodyPosition extends Instance with
    --- Determines the target position that the body applies forces to get to.
	TargetPosition: Vector3
	--- Determines how much force the body applies.
	Force: number
	--- Determines how close the body has to be to the target position to stop applying forces to it.
	AcceptanceDistance: number
end

--- BodyPosition are objects that apply a force to their parent until they reach the target position.
declare BodyPosition: {
	New: (parent: NetworkedObject?) -> BodyPosition,
}

--- BodyRotation are objects that apply a force to their parent until they reach the target rotation.
declare extern type BodyRotation extends Instance with
    --- Determines the target rotation that the body applies forces to get to.
	TargetRotation: Vector3
	--- Determines how much force the body applies.
	Force: number
	--- Determines how close the body has to be to the target rotation to stop applying forces to it.
	AcceptanceAngle: number
	--- Sets target rotation to the given quaternion.
	function SetQuaternion(self, quaternion: Quaternion)
end

--- BodyRotation are objects that apply a force to their parent until they reach the target rotation.
declare BodyRotation: {
	New: (parent: NetworkedObject?) -> BodyRotation,
}

--- Clothing represents a clothing that can be applied to a PolytorianModel
declare extern type Clothing extends Instance with
    --- The clothing texture to use
	Image: ImageAsset
end

--- Clothing represents a clothing that can be applied to a PolytorianModel
declare Clothing: {
	New: (parent: NetworkedObject?) -> Clothing,
}

--- Dynamic is the base class where all objects with a position, rotation and scale derive from.
declare extern type Dynamic extends Instance with
    --- The position of the object.
	Position: Vector3
	--- The rotation of the object.
	Rotation: Vector3
	--- The size of the object.
	Size: Vector3
	--- The position of the object relative to its parent.
	LocalPosition: Vector3
	--- The rotation of the object relative to its parent.
	LocalRotation: Vector3
	--- The size of the object relative to its parent.
	LocalSize: Vector3
	--- The rotation of the object represented as a quaternion.
	Quaternion: Quaternion
	--- The local rotation of the object represented as a quaternion.
	LocalQuaternion: Quaternion
	--- Determines whether the object can be selected in the Creator.
	Locked: boolean
	--- The forward direction vector of the object.
	read Forward: Vector3
	--- The right direction vector of the object.
	read Right: Vector3
	--- The up direction vector of the object.
	read Up: Vector3
	--- Orients the object to look at a target.
	function LookAt(self, target: any)
	--- Orients the object to look at a target with a specified up vector.
	function LookAt(self, target: any, up: Vector3)
	--- Moves the transform in the direction and distance of translation.
	function Translate(self, translation: Vector3)
	--- Rotates the object around a point and axis by the specified angle.
	function RotateAround(self, point: Vector3, axis: Vector3, angle: number)
	--- Rotates the object by the specified Euler angles.
	function Rotate(self, eulerAngles: Vector3)
	--- Gets the bounding box of the object.
	function GetBounds(self): Bounds
end

--- Dynamic is the base class where all objects with a position, rotation and scale derive from.
declare Dynamic: {
	New: (parent: NetworkedObject?) -> Dynamic,
}

--- Accessory represents an attachable object that can be equipped by a CharacterModel.
declare extern type Accessory extends Dynamic with
    --- Specifies the character attachment point
	TargetAttachment: CharacterAttachment
end

--- Accessory represents an attachable object that can be equipped by a CharacterModel.
declare Accessory: {
	New: (parent: NetworkedObject?) -> Accessory,
}

--- Camera is a class that represents the local player's camera.
declare extern type Camera extends Dynamic with
    --- The forward direction vector of the camera.
	read Forward: Vector3
	--- Determines or returns the camera's current mode.
	Mode: CameraMode
	--- Determines or returns the camera's field of view.
	FOV: number
	--- Determines whether or not the camera should clip through walls.
	ClipThroughWalls: boolean
	--- The camera's minimum distance from the target in Follow mode.
	MinDistance: number
	--- Determines camera's maximum distance from the target in Follow mode.
	MaxDistance: number
	--- Determines the distance between the camera and the target when the camera is in Follow mode.
	Distance: number
	--- Determines the scroll move speed of the camera.
	ScrollSensitivity: number
	--- Determines whether or not the camera should render in orthographic (2D) mode or not (3D).
	Orthographic: boolean
	--- Determines whether or not to use lerping in Follow mode.
	FollowLerp: boolean
	--- Determines the lerp speed of the camera when lerping is enabled.
	LerpSpeed: number
	--- Determines the half-size of the camera when in orthographic mode.
	OrthographicSize: number
	--- Determines the minimum distance from the camera for objects to render.
	Near: number
	--- Determines the maximum distance from the camera for objects to render.
	Far: number
	--- Determines the camera's offset from its position.
	PositionOffset: Vector3
	--- Determines the camera's offset from its rotation.
	RotationOffset: Vector3
	--- Returns whether or not the camera is in first person.
	read IsFirstPerson: boolean
	--- Determine if camera can be ctrl locked.
	CanLock: boolean
	--- Multipler for camera sensitivity
	SensitivityMultiplier: number
	--- Current sensitivity of the camera
	read Sensitivity: number
	--- Determines the horizontal movement speed of the camera in Follow mode.
	HorizontalSpeed: number
	--- Determines the vertical move speed of the camera.
	VerticalSpeed: number
	--- Determines the lerp amount when scrolling
	ScrollLerpSpeed: number
	--- Determine if camera is in Ctrl lock mode
	CtrlLocked: boolean
	--- Determine if camera should always be in locked mode
	AlwaysLocked: boolean
	--- The target of Follow mode
	Target: Dynamic
	--- Fires when camera has entered first person
	read FirstPersonEntered: PTSignal
	--- Fires when camera has exited first person
	read FirstPersonExited: PTSignal
	--- Check if position is in the camera's view.
	function IsPositionInView(self, pos: Vector3): boolean
	--- Check if position is behind the camera's view.
	function IsPositionBehind(self, pos: Vector3): boolean
	--- Cast a ray from the camera at the specified ViewportPoint (Vector2 with components with values in range of 0 - 1 describing how far a point is to the right and to the top of the screen) into the game world
	function ViewportPointToRay(self, pos: Vector2, ignoreList: { Instance }?, maxDistance: number?): RayResult?
	--- Cast a ray from the camera at screen point into the game world
	function ScreenPointToRay(self, pos: Vector2, ignoreList: { Instance }?, maxDistance: number?): RayResult?
	--- Transforms `pos` from viewport space into screen space.
	function ViewportToScreenPoint(self, pos: Vector2): Vector2
	--- Transforms `pos` from viewport space into world space.
	function ViewportToWorldPoint(self, pos: Vector2): Vector3
	--- Transforms `pos` from world space into viewport space.
	function WorldToViewportPoint(self, pos: Vector3): Vector2
	--- Transforms `pos` from world space into screen space.
	function WorldToScreenPoint(self, pos: Vector3): Vector2
	--- Transforms `pos` from screen space into viewport space.
	function ScreenToViewportPoint(self, pos: Vector2): Vector2
	--- Transforms `pos` from screen space into world space.
	function ScreenToWorldPoint(self, pos: Vector2): Vector3
end

--- Camera is a class that represents the local player's camera.
declare Camera: {
	New: (parent: NetworkedObject?) -> Camera,
}

--- Base class for Character Models
declare extern type CharacterModel extends Dynamic with
    --- Current state of this character.
	CurrentState: CharacterModelState
	--- Current state animation speed of this character.
	CurrentSpeed: number
	--- The animator for this character
	Animator: Animator
	--- Determines or gets the visibility of the character
	Visible: boolean
	--- Plays the idle animation on this character.
	function PlayIdle(self)
	--- Plays the walking animation on this character.
	function PlayWalk(self)
	--- Plays the running animation on this character.
	function PlayRun(self)
	--- Plays the jumping animation on this character.
	function PlayJump(self)
	--- Plays the climbing animation on this character.
	function PlayClimb(self)
	--- Sets the animation playback speed.
	function SetAnimSpeed(self, speed: number)
	--- Sets the character's animation state.
	function SetState(self, newState: CharacterModelState)
	--- Get attachment dynamic from this character
	function GetAttachment(self, attachmentEnum: CharacterAttachment): Dynamic
end

--- Base class for Character Models
declare CharacterModel: {
	New: (parent: NetworkedObject?) -> CharacterModel,
}

--- a PolytorianModel is a CharacterModel that represents the default Polytoria Character.
declare extern type PolytorianModel extends CharacterModel with
    --- The head color
	HeadColor: Color
	--- The torso color
	TorsoColor: Color
	--- The left arm color
	LeftArmColor: Color
	--- The right arm color
	RightArmColor: Color
	--- The left leg color
	LeftLegColor: Color
	--- The right leg color
	RightLegColor: Color
	--- @deprecated -- Obsolete, use 'FaceImage' instead
	FaceID: number
	--- The face image to use
	FaceImage: ImageAsset
	--- The body mesh to use. The mesh must be in Polytoria Body rig format.
	BodyMesh: MeshAsset
	--- Returns true if this character is ragdolling.
	read Ragdolling: boolean
	--- Returns the current global ragdoll position. If not ragdolling, Returns `Vector3.Zero`.
	read RagdollPosition: Vector3
	--- Returns the current global ragdoll rotation. If not ragdolling, Returns `Vector3.Zero`.
	read RagdollRotation: Vector3
	--- Fires when ragdoll starts.
	read RagdollStarted: PTSignal
	--- Fires when ragdoll stops.
	read RagdollStopped: PTSignal
	--- Start ragdoll
	function StartRagdoll(self, force: Vector3?)
	--- Stop ragdoll
	function StopRagdoll(self)
	--- Get an attachment from this character.
	function GetAttachment(self, attachmentEnum: CharacterAttachment): Dynamic
	--- Load an appearance.
	function LoadAppearance(self, userID: number, loadTool: boolean?)
	--- Clear current appearance.
	function ClearAppearance(self)
end

--- a PolytorianModel is a CharacterModel that represents the default Polytoria Character.
declare PolytorianModel: {
	New: (parent: NetworkedObject?) -> PolytorianModel,
}

--- Decals are objects that can have an image texture and are wrapped around other objects.
declare extern type Decal extends Dynamic with
    --- The image texture applied to the decal.
	Image: ImageAsset
	--- Energy multiplier for the decal.
	Energy: number
	--- The color tint applied to the decal.
	Color: Color
end

--- Decals are objects that can have an image texture and are wrapped around other objects.
declare Decal: {
	New: (parent: NetworkedObject?) -> Decal,
}

--- Explosion is a deadly explosion killing players and applying force to parts at the given position.
declare extern type Explosion extends Dynamic with
    --- Determines the radius of this explosion
	Radius: number
	--- Determines the force of this explosion that will be applied to affected hits
	Force: number
	--- Determines if this explosion should affect anchored parts or not
	AffectAnchored: boolean
	--- Damage that is applied to the player
	Damage: number
	--- Determines if welds are broken by this explosion
	AffectWelds: boolean
	UseEffects: boolean
	--[[
	A predicate function deciding whether this part should be accepted or not

	Example:
	```lua
	explosion.AffectPredicate = function(hit)
        -- always explode
        return true
    end
    ```
	]]
	AffectPredicate: (hit: Instance) -> boolean
	--- Fires when this explosion affects an instance
	read Touched: PTSignal<Instance>
end

--- Explosion is a deadly explosion killing players and applying force to parts at the given position.
declare Explosion: {
	New: (parent: NetworkedObject?) -> Explosion,
}

--- GUI3D is a class that allows GUI to be displayed in a 3D space.
declare extern type GUI3D extends Dynamic with
    --- Determines if this GUI3D should be affected by lighting.
	Shaded: boolean
	--- Determines if this GUI3D always faces the camera.
	FaceCamera: boolean
	--- Determines if the background should be transparent. Recommended to be set to false if transparent background is not needed.
	Transparent: boolean
	--- Absolute size of this GUI3D
	read AbsoluteSize: Vector2
end

--- GUI3D is a class that allows GUI to be displayed in a 3D space.
declare GUI3D: {
	New: (parent: NetworkedObject?) -> GUI3D,
}

--- Image3D are objects that can have an image texture and are placed in the world.
declare extern type Image3D extends Dynamic with
    --- Specifies the image of the Image3D.
	Image: ImageAsset
	--- @deprecated -- Obsolete, use 'Image' instead
	ImageID: string
	--- @deprecated -- Obsolete, use 'Image' instead
	ImageType: ImageType
	--- The scale of the texture on the Image3D.
	TextureScale: Vector2
	--- The offset of the texture on the Image3D.
	TextureOffset: Vector2
	--- Determines the color of the Image3D.
	Color: Color
	--- Determines whether or not the Image3D should cast shadows.
	CastShadows: boolean
	--- Determines whether or not the Image3D should be affected by lighting.
	Shaded: boolean
	--- Determines whether or not the Image3D should always face the camera.
	FaceCamera: boolean
	--- Determines whether the image renders on both sides.
	DoubleSided: boolean
	--- Determines the texture filter mode.
	TextureFilter: TextureFilter
	--- Determines whether the Image3D renders on top of other objects, ignoring depth testing.
	AlwaysOnTop: boolean
end

--- Image3D are objects that can have an image texture and are placed in the world.
declare Image3D: {
	New: (parent: NetworkedObject?) -> Image3D,
}

--- Light is an abstract base class for all light objects in the world.
declare extern type Light extends Dynamic with
    --- Determines whether the light is enabled.
	Enabled: boolean
	--- Sets the color of the light.
	Color: Color
	--- Sets the brightness of the light.
	Brightness: number
	--- Sets the size of the light.
	LightSize: number
	--- Sets the specular intensity of the light.
	Specular: number
	--- Enables or disables shadows cast by the light.
	Shadows: boolean
end

--- PointLight is a type of light that emits light in all directions from a single point.
declare extern type PointLight extends Light with
    --- The range of the point light's illumination.
	Range: number
end

--- PointLight is a type of light that emits light in all directions from a single point.
declare PointLight: {
	New: (parent: NetworkedObject?) -> PointLight,
}

--- SpotLight is a source of light emitting in a specific direction and angle that can be placed in the world.
declare extern type SpotLight extends Light with
    --- The maximum distance the light can reach.
	Range: number
	--- The angle of the spotlight's cone.
	Angle: number
end

--- SpotLight is a source of light emitting in a specific direction and angle that can be placed in the world.
declare SpotLight: {
	New: (parent: NetworkedObject?) -> SpotLight,
}

--- SunLight is the main directional light source representing the sun in the game world.
declare extern type SunLight extends Light with
end

--- Marker3D is a object that allows marking a specific point in world. This will hint an axis gizmo in local test and creator.
declare extern type Marker3D extends Dynamic with
    --- Length of this Marker
	Length: number
	--- Determines if this marker should appear on top of everything else in 3D.
	AppearOnTop: boolean
	--- Determines if this marker should be visible in development.
	VisibleInDev: boolean
	--- Determines if this marker should be visible
	Visible: boolean
end

--- Marker3D is a object that allows marking a specific point in world. This will hint an axis gizmo in local test and creator.
declare Marker3D: {
	New: (parent: NetworkedObject?) -> Marker3D,
}

--- Model is an instance that can hold other instances, and which transform affects its children.
declare extern type Model extends Dynamic with
end

--- Model is an instance that can hold other instances, and which transform affects its children.
declare Model: {
	New: (parent: NetworkedObject?) -> Model,
}

--- Particles represents a particle system that can be used to create various visual effects.
declare extern type Particles extends Dynamic with
    --- Determines if particles should be emitting.
	Playing: boolean
	--- Determines the speed multiplier for the particle system. Defaults to 1. While the system is paused this reads 0.
	SpeedScale: number
	--- The image used for the particles.
	Image: ImageAsset
	--- Determines the texture filter mode.
	TextureFilter: TextureFilter
	--- The color gradient used for the particles.
	Color: ColorSeries
	--- Determines the lifetime of a particle.
	Lifetime: NumberRange
	--- Determines the number of particles emitted.
	Amount: number
	--- Determines how burst-like the emission is. `0` means continuous emission, `1` means all particles emit at once. Defaults to `0`.
	Explosiveness: number
	--- Determines the gravity effect applied to the particles.
	Gravity: Vector3
	--- Determines the velocity direction
	VelocityDirection: Vector3
	--- Determines the initial velocity
	InitialVelocity: NumberRange
	--- Determines the starting rotation.
	StartRotation: NumberRange
	--- Determines the initial angular velocity range of particles.
	AngularVelocity: NumberRange
	--- Determines how the angular velocity changes over the lifetime of a particle.
	AngularVelocityOverLifetime: NumberSeries
	--- Determines the linear acceleration range applied to particles.
	LinearAcceleration: NumberRange
	--- Determines how linear acceleration changes over the lifetime of a particle.
	LinearAccelerationOverLifetime: NumberSeries
	--- Determines the radial acceleration range applied to particles, pushing them outward from center.
	RadialAcceleration: NumberRange
	--- Determines how radial acceleration changes over the lifetime of a particle.
	read RadialAccelerationOverLifetime: NumberSeries
	--- Determines the tangential acceleration range applied to particles, rotating them around the center.
	TangentialAcceleration: NumberRange
	--- Determines how tangential acceleration changes over the lifetime of a particle.
	read TangentialAccelerationOverLifetime: NumberSeries
	--- Determines how tangential acceleration changes over the lifetime of a particle.
	OrbitalVelocity: NumberRange
	--- Determines how orbital velocity changes over the lifetime of a particle.
	read OrbitalVelocityOverLifetime: NumberSeries
	--- Determines the damping range applied to particle velocity, slowing them down over time.
	Damping: NumberRange
	--- Determines how damping changes over the lifetime of a particle.
	read DampingOverLifetime: NumberSeries
	--- Determines the scale range based on particle velocity.
	ScaleOverVelocity: NumberRange
	--- Determines how the scale-over-velocity curve is shaped over time.
	read ScaleOverVelocityCurve: NumberSeries
	--- Enables or disables turbulence noise for particle movement.
	TurbulenceEnabled: boolean
	--- Determines how much turbulence affects particles.
	TurbulenceInfluence: NumberRange
	--- Determines how turbulence influence changes over the lifetime of a particle.
	read TurbulenceOverLifetime: NumberSeries
	--- Determines the scale of the turbulence noise.
	TurbulenceNoiseScale: number
	--- Determines the strength of the turbulence noise.
	TurbulenceNoiseStrength: number
	--- Determines the speed at which the turbulence noise moves.
	TurbulenceNoiseSpeed: Vector3
	--- Determines the spread angle of the velocity
	Spread: number
	--- Determines how flat the spread angle should be
	Flatness: number
	--- Determine the initial scale range
	Scale: NumberRange
	--- Determines how the particle scale changes over its lifetime.
	ScaleOverLifetime: NumberSeries
	--- Determine the hue variation
	HueVariation: NumberRange
	--- Determines the blend mode of the particle.
	BlendMode: BlendMode
	--- Determines whether the particles are shaded.
	Shaded: boolean
	--- Determines the emission shape of this particle
	EmissionShape: ParticleEmissionShape
	--- Determines the emission shape's scale
	EmissionShapeScale: Vector3
	--- Whether the particles are simulated in world or local space.
	SimulationSpace: ParticleSimulationSpace
	--- Determines the orientation mode of this particle.
	Orientation: ParticleOrientation
	--- Returns true if the particle is playing.
	read IsPlaying: boolean
	--- Returns true if the particle is paused.
	read IsPaused: boolean
	--- Returns true if the particle has stopped.
	read IsStopped: boolean
	--- Starts playing the particle system, as well as unpausing the currently paused particle system.
	function Play(self)
    --- Pauses all particles at the current position that they are at. Stop or play the particle system to unpause it.
	function Pause(self)
    --- Stops playing the particle system.
	function Stop(self)
	--- Clears all particles immediately. Whether the system is emitting is kept.
	function Clear(self)
	--- Emits a specified number of particles immediately.
	function Emit(self, count: number)
end

--- Missing Documentation
declare extern type Highlight extends Instance with
    --- Missing Documentation
    OutlineColor: Color
    --- Missing Documentation
    FillColor: Color
    --- Missing Documentation
    OutlineSize: number
    --- Missing Documentation
    AlwaysOnTop: boolean
    --- Missing Documentation
    Enabled: boolean
    --- Missing Documentation
    IgnoreTransparent: boolean
end

--- Missing Documentation
declare Highlight: {
    New: (parent: NetworkedObject?) -> Highlight,
}

--- Particles represents a particle system that can be used to create various visual effects.
declare Particles: {
	New: (parent: NetworkedObject?) -> Particles,
}

--- Physical represents an object affected by physics in the world.
declare extern type Physical extends Dynamic with
    --- Determines whether this object is affected by physics.
	Anchored: boolean
	--- Determines whether this object can collide with other objects.
	CanCollide: boolean
	--- Determines what collision layers this object belongs to.
	CollisionLayers: number
	--- Determines what collision layers this object can collide with.
	CollisionMask: number
	--- Determines the linear velocity of this object.
	Velocity: Vector3
	--- Determines the angular velocity of this object.
	AngularVelocity: Vector3
	--- Fires when this object has collide with other object
	read Touched: PTSignal<Physical>
	--- Fires when this object has stopped colliding with other object
	read TouchEnded: PTSignal<Physical>
	--- Fires when cursor is hovered on this object. Only fired locally
	read MouseEnter: PTSignal
	--- Fires when cursor leaves this object. Only fired locally
	read MouseExit: PTSignal
	--- Fires when this object has been clicked by a player
	read Clicked: PTSignal<Player>
	--- Sets the network authority of this object to the specified player.
	function SetNetworkAuthority(self, plr: Player)
	--- Sets whether this object belongs to the specified collision layer. layer must be between 1 and 32, otherwise an error is thrown.
	function SetCollisionLayer(self, layer: number, value: boolean)
	--- Sets whether this object can collide with the specified collision layer. layer must be between 1 and 32, otherwise an error is thrown.
	function SetCollisionMask(self, layer: number, value: boolean)
	--- Returns whether this object belongs to the specified collision layer. layer must be between 1 and 32, otherwise an error is thrown.
	function GetCollisionLayer(self, layer: number): boolean
	--- Returns whether this object can collide with the specified collision layer. layer must be between 1 and 32, otherwise an error is thrown.
	function GetCollisionMask(self, layer: number): boolean
	--- Get all objects that are currently in contact with this object.
	function GetTouching(self): { Physical }
	--- Moves the part by the specified vector while keeping physics in mind.
	function MovePosition(self, position: Vector3)
	--- Rotates the part by the specified Euler angles while keeping physics in mind.
	function MoveRotation(self, rotation: Vector3)
	--- Add force to this physical
	function AddForce(self, force: Vector3, mode: ForceMode?)
	--- Add torque to this physical
	function AddTorque(self, force: Vector3, mode: ForceMode?)
	--- Add force at position to this physical
	function AddForceAtPosition(self, force: Vector3, position: Vector3, mode: ForceMode?)
	--- Add relative force to this physical
	function AddRelativeForce(self, force: Vector3, mode: ForceMode?)
	--- Add relative torque to this physical
	function AddRelativeTorque(self, torque: Vector3, mode: ForceMode?)
end

--- InteractionPrompt is a object that allows players to interact with objects.
declare extern type InteractionPrompt extends Physical with
    --- Determines the UI display mode of the prompt. Can be Default or GUI3D. With GUI3D the built-in prompt graphic is hidden, and any GUI3D children of the prompt are shown and hidden together with the prompt instead.
	UIMode: UIMode
	--- The style of the prompt
	Style: PromptStyle
	--- Determines how this prompt competes with other visible prompts on the local player's screen. Defaults to `OnePerButton`.
	Exclusivity: PromptExclusivity
	--- The key that triggers the prompt with a keyboard and mouse. Defaults to `KeyCode.E`.
	KeyCode: KeyCode
	--- The gamepad button that triggers the prompt when the player is using a gamepad. Defaults to `KeyCode.GamepadX`.
	GamepadKeyCode: KeyCode
	--- Determines whether the prompt is enabled.
	Enabled: boolean
	--- Determines whether the prompt is hidden by default and requires a script to show it with ShowFor. Defaults to false.
	HideByDefault: boolean
	--- Title text
	Title: string
	--- Subtitle text
	Subtitle: string
	--- Determines the size of the prompt.
	Scale: number
	--- Determines the maximum distance from the prompt to the player for the prompt to be visible.
	MaxDistance: number
	--- Determines the facing/aim-angle threshold used to decide if the player is looking closely enough at the prompt for it to register as "facing." The prompt is faced when the dot product of the camera's forward direction and the direction from the camera to the prompt is at least this value, so 1 requires looking straight at it. Defaults to 0.5.
	LineOfSightThreshold: number
	--- Determines the time for the interaction button to be held down for the prompt to be interacted with.
	ActivationTime: number
	--- Determines if parent needs to be hovered over for the prompt to be visible.
	UseParentForVisibility: boolean
	--- Determines if the player should be facing the interaction prompt for it to be shown.
	RequireFacing: boolean
    --- Players that this interaction prompt is hidden for.
	HiddenFor: { Player }
	--- Progress of the prompt interaction, between 0 and 1.
	Progress: number
	--- Fires when prompt is interacted with
	read Interacted: PTSignal<Player>
	--- Fires when a player lets go of the prompt after `Interacted` has fired for them. Fires on the server and, for the local player, in a ClientScript.
	TriggerEnded: PTSignal<Player>
	--- Fires when a player starts holding the prompt down. Only fires for prompts with an `ActivationTime` above `0`. Fires on the server and, for the local player, in a ClientScript.
	HoldBegan: PTSignal<Player>
	--- Fires when a player stops holding the prompt down, whether they completed the interaction or let go early. Only fires for prompts with an `ActivationTime` above `0`. Fires on the server and, for the local player, in a ClientScript.
	HoldEnded: PTSignal<Player>
	--- Fires on the local player's client when the prompt becomes visible to them. Listen to it in a ClientScript.
	PromptShown: PTSignal
	--- Fires on the local player's client when the prompt stops being visible to them. Listen to it in a ClientScript.
	PromptHidden: PTSignal
	--- Hides the prompt for a player.
	function HideFor(self, plr: Player)
	--- Unhides the prompt for a player.
	function ShowFor(self, plr: Player)
	--- Starts holding the prompt down for the local player, as if its key was pressed. Use it from a ClientScript to drive a prompt from your own `GUI3D` or UI button, and call `InputHoldEnd` to release it.
	function InputHoldBegin(self): nil
	--- Releases a hold started with `InputHoldBegin`.
	function InputHoldEnd(self): nil
end

--- InteractionPrompt is a object that allows players to interact with objects.
declare InteractionPrompt: {
	New: (parent: NetworkedObject?) -> InteractionPrompt,
}

declare extern type NPC extends Physical with
    --- Determines the linear velocity of this NPC.
	Velocity: Vector3
	--- @deprecated -- Obsolete, use 'Character.HeadColor' instead
	HeadColor: Color
	--- @deprecated -- Obsolete, use 'Character.TorsoColor' instead
	TorsoColor: Color
	--- @deprecated -- Obsolete, use 'Character.LeftArmColor' instead
	LeftArmColor: Color
	--- @deprecated -- Obsolete, use 'Character.RightArmColor' instead
	RightArmColor: Color
	--- @deprecated -- Obsolete, use 'Character.LeftLegColor' instead
	LeftLegColor: Color
	--- @deprecated -- Obsolete, use 'Character.RightLegColor' instead
	RightLegColor: Color
	--- @deprecated -- Obsolete, use 'Character.FaceImage' instead
	FaceID: number
	--- The offset to the seat at which the NPC is positioned when sitting.
	SeatOffset: Vector3
	--- The current health of the NPC.
	Health: number
	--- The maximum health of the NPC.
	MaxHealth: number
	--- Determines the jump power of the NPC.
	JumpPower: number
	--- Determines the walking speed of the NPC.
	WalkSpeed: number
	--- Determines whether the NPC uses a nametag.
	UseNametag: boolean
	--- Determines the offset position of the NPC's nametag.
	NametagOffset: Vector3
	--- Determines the visibility radius of the NPC's nametag.
	NametagVisibleRadius: number
	--- Determines the display name of the NPC.
	DisplayName: string
	--- Determines the sound played when the NPC jumps.
	JumpSound: Sound
	--- Indicates whether the NPC is currently sitting.
	read IsSitting: boolean
	--- Indicates whether the NPC is currently dead.
	read IsDead: boolean
	--- Indicates the tool currently held by the NPC.
	read HoldingTool: Tool
	--- Indicates the seat in which the NPC is currently sitting.
	read SittingIn: Seat
	--- The character model associated with the NPC.
	read Character: CharacterModel
	--- The up direction used for the NPC's movement and gravity.
    Vertical: Vector3
	--- Determines the instance the NPC should walk towards.
	MoveTarget: Dynamic
	--- Indicates if NPC is standing on ground.
	read IsOnGround: boolean
	--- Indicates if NPC is on the ceiling.
	read IsOnCeiling: boolean
	--- Indicates the distance to the navigation destination.
	read NavDestinationDistance: number
	--- Indicates whether the NPC has reached its navigation destination.
	read NavDestinationReached: boolean
	--- Indicates whether the navigation destination is valid.
	read NavDestinationValid: boolean
	--- Triggered when the NPC dies.
	read Died: PTSignal
	--- Fires when the NPC's health changes.
	read HealthChanged: PTSignal<number, number>
	--- Fires when the NPC jumps.
	read Jumped: PTSignal
	--- Fires when the NPC is no longer on ground.
	read LeftGround: PTSignal
	--- Fires when the NPC sits on a seat.
	read Seated: PTSignal<Seat>
	--- Fires when the NPC exits from a seat.
	read Unseated: PTSignal<Seat>
	--- Triggered when the NPC lands on the ground after a jump or fall.
	read Landed: PTSignal
	--- Triggered when the NPC finishes navigating to a destination.
	read NavFinished: PTSignal
	--- Move this NPC while respecting collisions.
	function Move(self, velo: Vector3)
	--- Kills the NPC.
	function Kill(self)
	--- Try to detect stairs and step up. Returns true if the NPC has stepped up.
	function TryStepUp(self): boolean
	--- Makes the NPC jump.
	function Jump(self)
	--- Makes the NPC sit on a specified seat.
	function Sit(self, seat: Seat)
	--- Unsits the NPC from the current seat.
	function Unsit(self, addForce: boolean?)
	--- Equips the NPC with a specified tool.
	function EquipTool(self, tool: Tool)
	--- Unequips the currently equipped tool from the NPC.
	function DropTool(self)
	--- Loads the appearance of the NPC based on a user ID.
	function LoadAppearance(self, userID: number)
	--- Clears the NPC's current appearance.
	function ClearAppearance(self)
	--- Determines the position the NPC should walk towards.
	function SetNavDestination(self, pos: Vector3)
    --- Respawns the NPC.
	function Respawn(self)
	--- Applies damage to the NPC.
	function TakeDamage(self, dmg: number)
	--- Heals the NPC by a specified amount.
	function Heal(self, amount: number)
end

--- NPC (non-player character) is an object similar to a Player but that can be controlled by code. Like players, it can walk and jump, and its body part colors can be customized.
declare NPC: {
	New: (parent: NetworkedObject?) -> NPC,
}

--- Player represents a user playing the game.
declare extern type Player extends NPC with
    --- The unique ID of the player.
	read UserID: number
	--- Determines whether the player can move.
	CanMove: boolean
	--- Determines the sprinting speed of the player.
	SprintSpeed: number
	--- Determines the current stamina of the player.
	Stamina: number
	--- Determines the maximum stamina of the player.
	MaxStamina: number
	--- Determines whether the player uses stamina.
	UseStamina: boolean
	--- Determines the rate at which the player's stamina regenerates.
	StaminaRegen: number
	--- Determines the rate at which the player's stamina depletes while sprinting.
	StaminaBurn: number
	--- Determines the time the player has to wait before respawning.
	RespawnTime: number
	--- Determines whether the inventory is kept when respawning.
	KeepInventory: boolean
	--- Determines whether the player uses head turning.
	UseHeadTurning: boolean
	--- Determines whether the player uses bubble chat.
	UseBubbleChat: boolean
	--- Determines whether the player's appearance is automatically loaded.
	AutoLoadAppearance: boolean
	--- If true, animation will not stop when player starts moving
	AllowAnimationWhileMoving: boolean
	--- Player's assigned team
	Team: Team
	--- Determine the movement mode for the player.
	MovementMode: PlayerMovementMode
	--- Determine the rotation mode for the player.
	RotationMode: PlayerRotationMode
	--- The physical object currently being grabbed by the player, or nil if the player is not grabbing anything.
	read Grabbing: Physical
	--- The amount of network latency (ping) the player is experiencing.
	read NetworkPing: number
	--- Determines whether the player is an administrator.
	read IsAdmin: boolean
	--- Determines whether the player is the creator of the game.
	read IsCreator: boolean
	--- Role class of the player.
	read UserRoleClass: string
	--- Determines the chat color of the player.
	ChatColor: Color
	--- @deprecated -- Obsolete, use 'Input.IsInputFocused' instead
	read IsInputFocused: boolean
	--- Determines whether the player is the local player.
	read IsLocal: boolean
	--- Determines whether the player is currently climbing.
	read IsClimbing: boolean
	--- Determines the truss the player is currently climbing.
	read ClimbingTruss: Truss
	--- Determines the platform the player is using.
	read UserPlatform: ClientPlatform
	--- The inventory of the player.
	read Inventory: Inventory
	--- @deprecated -- Obsolete, use 'Inventory' instead
	read Backpack: Inventory
	--- Fires when this player chats
	read Chatted: PTSignal<string>
	--- Fires when stat value has changed
	read StatChanged: PTSignal<Stat, any>
	--- Fires when player has been assigned a team
	read TeamChanged: PTSignal<Team>
    --- Fires when this player has respawned
	read Respawned: PTSignal
	--- Fires when this player starts grabbing a physical object
	read Grabbed: PTSignal<Physical>
	--- Fires when this player stops grabbing a physical object
	read Ungrabbed: PTSignal<Physical>
	--- Makes the player jump.
	function Jump(self)
	--- Kicks the player from the game with the specified reason.
	function Kick(self, reason: string)
	@[deprecated { use = "PurchasesService.OwnsItemAsync" }]
	function OwnsItem(self, assetId: number, callback: (...any) -> ())
	--- Unequips the currently equipped tool of the player.
	function UnequipTool(self)
	--- Respawns the player.
	function Respawn(self)
	--- Resets the player's appearance to the default.
	function ResetAppearance(self)
end

--- RigidBody is the base class for object affected by physics, and can also be used as a container for other physics objects.
declare extern type RigidBody extends Physical with
    --- Determines the linear velocity of this object.
	Velocity: Vector3
	--- Determines the angular velocity of this object.
	AngularVelocity: Vector3
	--- Determines how much this object is affected by gravity.
	GravityScale: number
	--- @deprecated -- Obsolete, use 'GravityScale' instead
	UseGravity: boolean
	--- Determines the mass of the entity.
	Mass: number
	--- Determines the friction of the entity.
	Friction: number
	--- Determines the drag (air resistance) of the entity.
	Drag: number
	--- Determines the angular drag of the entity.
	AngularDrag: number
	--- Determines the bounciness of the entity.
	Bounciness: number
	--- Determines if this object can be rotated.
	LockRotation: boolean
end

--- RigidBody is the base class for object affected by physics, and can also be used as a container for other physics objects.
declare RigidBody: {
	New: (parent: NetworkedObject?) -> RigidBody,
}

--- Entity represents a physics object that's related to building blocks (inherited by Part and Mesh)
declare extern type Entity extends RigidBody with
    --- The color of the entity.
	Color: Color
	--- Determines whether the entity casts shadows.
	CastShadows: boolean
	--- Determines whether the part can be used as a spawn location or not.
	IsSpawn: boolean
end

--- Represents a part that can have custom mesh applied to it, the mesh may be from the Polytoria Store (Hats, Tools and Heads) or user-uploaded meshes.
declare extern type Mesh extends Entity with
    --- The mesh asset used by this Mesh.
	Asset: MeshAsset
	--- @deprecated -- Obsolete, use 'Asset' instead
	AssetID: number
	--- Whether to keep the offset of the mesh or recenter it.
	IncludeOffset: boolean
	--- The type of collision shape to apply to the mesh.
	CollisionType: MeshCollisionType
	--- Determines the texture filter mode applied to the mesh. Defaults to Linear.
	TextureFilter: TextureFilter
	--- Whether to play the mesh's animation automatically when the mesh is loaded.
	PlayAnimationOnStart: boolean
	--- Whether to use the color of the part this mesh is attached to.
	UsePartColor: boolean
	--- The color of the mesh.
	Color: Color
	--- Whether the mesh casts shadows.
	CastShadows: boolean
	--- Indicates the name of the current animation playing on the mesh.
	read CurrentAnimation: string
	--- Indicates whether an animation is currently playing on the mesh.
	read IsAnimationPlaying: boolean
	--- Indicates whether this mesh is currently being loaded.
	read Loading: boolean
	--- Fires when this mesh has been loaded.
	read Loaded: PTSignal
	--- Plays the specified animation on the mesh.
	function PlayAnimation(self, animationName: string, speed: number?, loop: boolean?)
	--- Stops the specified animation on the mesh.
	function StopAnimation(self, animationName: string?)
	--- Gets a list of all animations available on the mesh.
	function GetAnimations(self): { string }
	--- Gets the animation info.
	function GetAnimationInfo(self): { MeshAnimationInfo }
end

--- Represents a part that can have custom mesh applied to it, the mesh may be from the Polytoria Store (Hats, Tools and Heads) or user-uploaded meshes.
declare Mesh: {
	New: (parent: NetworkedObject?) -> Mesh,
}

--- Parts represent the basic building blocks of the world.
declare extern type Part extends Entity with
    --- Determines the shape of the part.
	Shape: PartShape
	--- Determines the material of the part.
	Material: PartMaterial
	--- Determines the color of the part.
	Color: Color
	--- Determines whether the part casts shadows.
	CastShadows: boolean
end

--- Parts represent the basic building blocks of the world.
declare Part: {
	New: (parent: NetworkedObject?) -> Part,
}

--- Seats are parts the player can sit on.
declare extern type Seat extends Part with
    --- Indicates who is currently occupying the seat.
	Occupant: NPC
	--- Determines whether players are allowed to sit on this seat.
	CanPlayerSit: boolean
	--- Determines whether NPCs are allowed to sit on this seat.
	CanNPCSit: boolean
	--- Determines whether the occupant's direction is locked to the seat's direction when sitting. Defaults to `true`.
	SitDirectionLocked: boolean
	--- Fires when an occupant sits on the seat.
	read Sat: PTSignal<NPC>
	--- Fires when an occupant leaves the seat.
	read Vacated: PTSignal<NPC>
end

--- Seats are parts the player can sit on.
declare Seat: {
	New: (parent: NetworkedObject?) -> Seat,
}

--- Trusses are parts that can be climbed by the player.
declare extern type Truss extends Part with
    --- The speed at which the player can climb the truss.
	ClimbSpeed: number
	--- Determines whether the truss is climbable.
	Climbable: boolean
end

--- Trusses are parts that can be climbed by the player.
declare Truss: {
	New: (parent: NetworkedObject?) -> Truss,
}

--- Tools are objects that can be held by the player.
declare extern type Tool extends RigidBody with
    --- Determines whether the tool can be dropped by the player.
	Droppable: boolean
	--- The icon for this tool, appears in inventory.
	IconImage: ImageAsset
	--- Determines the cooldown before a dropped tool can be picked up.
	DropEquipCooldown: number
	--- Determines who is currently holding this tool. 
	Holder: NPC
	--- Fires when this tool has been equipped
	read Equipped: PTSignal
	--- Fires when this tool has been unequipped
	read Unequipped: PTSignal
	--- Fires when this tool has been activated (via mouse press or `Tool:Activate`)
	read Activated: PTSignal
	--- Fires when this tool has been deactivated (via mouse release or `Tool:Deactivate`)
	read Deactivated: PTSignal
	--- Activates the tool, similarly to pressing the mouse button.
	function Activate(self)
	--- Deactivates the tool, similarly to releasing the mouse button.
	function Deactivate(self)
	--- Plays the specified animation on the holder of the tool.
	function PlayAnimation(self, animationName: string)
end

--- Tools are objects that can be held by the player.
declare Tool: {
	New: (parent: NetworkedObject?) -> Tool,
}

--- Sounds are objects that can be placed in the world and play audio.
declare extern type Sound extends Dynamic with
    --- The audio asset to be played by the sound.
	Audio: AudioAsset
	--- @deprecated -- Obsolete, use 'Audio' instead
	SoundID: number
	--- The volume level of the sound.
	Volume: number
	--- The pitch level of the sound.
	Pitch: number
	--- The left-right pan level of the sound.
	Pan: number
	--- Determines whether the sound should start playing automatically when loaded.
	Autoplay: boolean
	--- Determines whether the sound should loop when it reaches the end.
	Loop: boolean
	--- Determines what position the sound should loop back to.
	LoopStart: number
	--- Determines whether the sound should be played in the 3D world space.
	PlayInWorld: boolean
	--- Determines whether the sound should be paused
	Paused: boolean
	--- The maximum distance at which the sound can be heard.
	MaxDistance: number
	--- Determines how a sound should get quieter when further away.
	AttenuationMode: SoundAttenuationMode
	--- Indicates the current playback position of the sound in seconds.
	Time: number
	--- Indicates whether the sound is currently playing.
	read Playing: boolean
	--- Indicates whether the sound is currently loading.
	read Loading: boolean
	--- The total length of the sound in seconds.
	read Length: number
	--- Fires when this sound has loaded
	read Loaded: PTSignal
	--- Fires when this sound has finished playback
	read Finished: PTSignal
	--- Starts playing the sound.
	function Play(self)
	--- Plays the sound once at the specified volume without affecting the current playback.
	function PlayOneShot(self, volume: number?)
	--- Pause the sound if it is currently playing.
	function Pause(self)
	--- Stops the sound if it is currently playing.
	function Stop(self)
	--- Returns the current peak volume level of the sound as a linear value. Only meaningful when `PlayInWorld` is `false`, since only those sounds play on their own audio bus.
	function GetPeakVolume(self): number
end

--- Sounds are objects that can be placed in the world and play audio.
declare Sound: {
	New: (parent: NetworkedObject?) -> Sound,
}

--- Text3D is a class that represents 3D text in the game world.
declare extern type Text3D extends Dynamic with
    --- The text content displayed.
	Text: string
	--- The size of the font used for the text.
	FontSize: number
	--- The color of the text.
	Color: Color
	--- The width of the text outline.
	OutlineWidth: number
	--- The color of the text outline.
	OutlineColor: Color
	--- Determines whether the text should always be facing the camera.
	FaceCamera: boolean
	--- Determines the horizontal alignment of the text.
	HorizontalAlignment: HorizontalAlignment
    --- Determines the vertical alignment of the text.
	VerticalAlignment: VerticalAlignment
	--- The font asset used for the text.
	FontAsset: FontAsset
	--- @deprecated -- Obsolete, use 'FontAsset' instead
	Font: FontPreset
	--- Determines whether the text should be parsed as rich text.
	UseRichText: boolean
	--- Determines whether the text should be affected by lighting.
	Shaded: boolean
	--- Determines whether the text renders on top of other objects, ignoring depth testing.
	AlwaysOnTop: boolean
end

declare Text3D: {
	New: (parent: NetworkedObject?) -> Text3D,
}

--- VoiceBox is an object that can output speech bubbles.
declare extern type VoiceBox extends Dynamic with
    --- Creates a speech bubble with the given message
	function Speak(self, msg: string)
end

--- VoiceBox is an object that can output speech bubbles.
declare VoiceBox: {
	New: (parent: NetworkedObject?) -> VoiceBox,
}

--- Environment is the primary object intended for storing active objects in the place.
declare extern type Environment extends Instance with
    --- Determines the current camera which the player is using to view the world.
	CurrentCamera: Camera
	--- The direction and strength of gravity in the world.
	Gravity: Vector3
	--- The height at which unanchored parts are destroyed when they fall below it.
	PartDestroyHeight: number
	--- etermines whether or not to automatically build a navigation mesh for NPC pathfinding. This property is disabled by default so there are no performance issues with larger maps.
	AutoGenerateNavMesh: boolean
	--- @deprecated -- Obsolete, use 'Lighting.Skybox' instead
	Skybox: SkyboxPreset
	--- @deprecated -- Obsolete, use 'Lighting.FogEnabled' instead
	FogEnabled: boolean
	--- @deprecated -- Obsolete, use 'Lighting.FogColor' instead
	FogColor: Color
	--- @deprecated -- Obsolete, use 'Lighting.FogStartDistance' instead
	FogStartDistance: number
	--- @deprecated -- Obsolete, use 'Lighting.FogEndDistance' instead
	FogEndDistance: number
	--- Casts a ray from origin with a specified direction and returns a RayResult for the first hit object.
	function Raycast(self, origin: Vector3, direction: Vector3, maxDistance: number?, ignoreList: { Instance }?): RayResult?
	--- Casts a ray from origin with a specified direction and returns a RayResult array for all hit objects.
	function RaycastAll(self, origin: Vector3, direction: Vector3, maxDistance: number?, ignoreList: { Instance }?): { RayResult }
	--- Returns a list of instances intersecting with the sphere in the given position and radius.
	function OverlapSphere(self, origin: Vector3, radius: number, ignoreList: { Instance }?): { Instance }
	--- Returns a list of instances intersecting with the box in the given position, size and rotation.
	function OverlapBox(self, pos: Vector3, size: Vector3, rot: Vector3, ignoreList: { Instance }?): { Instance }
	@[deprecated { use = "Explosion.New" }]
	function CreateExplosion(self, position: Vector3, radius: number?, force: number?, affectAnchored: boolean?, callback: (...any) -> ()?, damage: number?)
	--- Rebuilds the navigation mesh which determines the empty space where NPCs can pathfind in.
	function RebuildNavMesh(self)
	--- Returns a point on the navigation mesh at the given position.
	function GetPointOnNavMesh(self, toPoint: Vector3): Vector3
end

--- Folder is similar to a model, used for storing objects in the place.
declare extern type Folder extends Instance with
end

--- Folder is similar to a model, used for storing objects in the place.
declare Folder: {
	New: (parent: NetworkedObject?) -> Folder,
}

--- Grabbable represents a object that can be dragged by user. It can be parented to Physical to give user ability to drag that object.
declare extern type Grabbable extends Instance with
    --- Determines the force used to drag this object.
	Force: number
	--- Determines how far this object can be dragged.
	MaxRange: number
	--- Determines the max range that this object can be grabbed from.
	MaxGrabbableRange: number
	--- Determines if dragging this object should affect physics.
	UseDragForce: boolean
	--- Determines the permission mode for this grabber
	PermissionMode: GrabbablePermissionMode
	--- Returns the current dragger
	read Dragger: Player
	--[[
	A predicate function deciding whether this player can grab this object. `PermissionMode` must be set to `GrabbablePermissionMode.Scripted`

	Example usage:
	```lua
	grabbable.PermissionMode = Enums.GrabbablePermissionMode.Scripted
    grabbable.PermissionPredicate = function(player: Player)
        return player.Name == "Player1"
    end
	```
	]]
	PermissionPredicate: (player: Player) -> boolean
	--- Fires when this object has been grabbed
	read Grabbed: PTSignal<Player>
	--- Fires when this object has been released
	read Released: PTSignal<Player>
end

--- Grabbable represents a object that can be dragged by user. It can be parented to Physical to give user ability to drag that object.
declare Grabbable: {
	New: (parent: NetworkedObject?) -> Grabbable,
}

declare extern type GUI extends Instance with
    --- Determines whether the GUI is visible or not.
	Visible: boolean
	--- Determines the ZIndex (layer) of the GUI.
	ZIndex: number
	--- When enabled, the GUI space will not include the top inset.
	AvoidCoreUI: boolean
end

--- GUI is a class that is used to create a GUI.
declare GUI: {
	New: (parent: NetworkedObject?) -> GUI,
}

--- Base class for hiddens
declare extern type HiddenBase extends Instance with
end

--- Hidden is a object used for hiding instances.
declare extern type Hidden extends HiddenBase with
end

--- Inventory is a container for Tools, equippable by player.
declare extern type Inventory extends HiddenBase with
end

--- PlayerDefaults is a service used for storing the default values of the Player when created.
declare extern type PlayerDefaults extends HiddenBase with
    --- The default maximum health of the player.
	MaxHealth: number
    --- The default walking speed of the player.
	WalkSpeed: number
	--- The default sprinting speed of the player.
	SprintSpeed: number
	--- The default jump power of the player.
	JumpPower: number
	--- The default time the player has to wait before respawning.
	RespawnTime: number
	--- The default chat color of the player.
	ChatColor: Color
	--- Determines if the chat has colored player names.
	ChatColorsEnabled: boolean
	--- Determines whether the player can move by default.
	CanMove: boolean
	--- The rate at which the player's stamina depletes while sprinting.
	StaminaBurn: number
	--- Determines whether the player uses stamina.
	UseStamina: boolean
	--- Legacy value for stamina.
	StaminaEnabled: boolean
	--- Determines the default stamina of players.
	Stamina: number
	--- Determines the default maximum stamina of players.
	MaxStamina: number
	--- Determines the rate at which the player's stamina regenerates.
	StaminaRegen: number
	--- Determines whether the inventory is kept when respawning.
	KeepInventory: boolean
	--- Determines whether the player uses head turning by default.
	UseHeadTurning: boolean
	--- Determines whether the player uses bubble chat by default.
	UseBubbleChat: boolean
	--- Determines whether the player's appearance is automatically loaded by default.
	AutoLoadAppearance: boolean
	--- Determines whether the player's equippable appearance tool should be loaded.
	LoadAppearanceTools: boolean
	--- Determine the movement mode for the player.
	MovementMode: PlayerMovementMode
	--- Resets the specified player back to their default values.
	function LoadDefaults(self)
end

--- ServerHidden, similar to Hidden, is a container for objects that are meant to be hidden. Unlike Hidden, ServerHidden won't replicate its contents to clients and can only be accessed by the server.
declare extern type ServerHidden extends HiddenBase with
end

--- A temporary container. All class that were instantiated from `Instance.New` will have this class as their first parent.
declare extern type Temporary extends ServerHidden with
end

--- Lighting is responsible for controlling the state of the lighting in the place. It provides many different options for creators to enhance and fine-tune the visuals of their worlds.
declare extern type Lighting extends Instance with
    --- Sets the skybox to one of the preset skyboxes.
	Skybox: SkyboxPreset
	--- Determines the source of ambient lighting in the place.
	AmbientSource: AmbientSource
	--- Sets the ambient color of the lighting in the place.
	AmbientColor: Color
	--- Enables or disables fog in the place.
	FogEnabled: boolean
	--- Sets the color of the fog in the place.
	FogColor: Color
	--- Sets the distance from the camera at which fog begins to appear.
	FogStartDistance: number
	--- Sets the distance from the camera at which fog stops appearing.
	FogEndDistance: number
	--- @deprecated -- Obsolete, use 'SunLight.Brightness' instead
	SunBrightness: number
	--- @deprecated -- Obsolete, use 'SunLight.Color' instead
	SunColor: Color
	--- @deprecated -- Obsolete, use 'SunLight.Shadows' instead
	Shadows: boolean
end

--- Base class for lighting modifiers
declare extern type LightingModifier extends Instance with
end

--- ColorAdjustModifier is a LightingModifier that allows the adjustment of lighting
declare extern type ColorAdjustModifier extends LightingModifier with
    --- Determines the brightness adjustment.
	Brightness: number
	--- Determines the contrast adjustment.
	Contrast: number
	--- Determines the saturation adjustment.
	Saturation: number
	--- Determines the tint color.
	TintColor: Color
end

--- ColorAdjustModifier is a LightingModifier that allows the adjustment of lighting
declare ColorAdjustModifier: {
	New: (parent: NetworkedObject?) -> ColorAdjustModifier,
}

--- Default instance that's created when instance is invalid.
declare extern type MissingInstance extends Instance with
end

--- NetworkEvents are events that can be called to communicate between server and client. NetMessages are the class used for sharing data between server and client when sending NetworkEvents.
declare extern type NetworkEvent extends Instance with
    --- Determines if this network event should send messages reliably. Recommended to be off if you're passing lot of data that doesn't need to arrive reliably.
	Reliable: boolean
	--- Fires when server receives message from client
	read InvokedServer: PTSignal<Player, NetMessage>
	--- Fires when client receives message from server
	read InvokedClient: PTSignal<NetMessage>
	--- Sends a message to the server.
	function InvokeServer(self, msg: NetMessage?, _: any?)
	--- Sends a message to a specific client.
	function InvokeClient(self, msg: NetMessage?, player: Player?)
	--- Sends a message to all connected clients.
	function InvokeClients(self, msg: NetMessage?)
end

--- NetworkEvents are events that can be called to communicate between server and client. NetMessages are the class used for sharing data between server and client when sending NetworkEvents.
declare NetworkEvent: {
	New: (parent: NetworkedObject?) -> NetworkEvent,
}

--- PlayerGUI is a class that contains all custom GUIs.
declare extern type PlayerGUI extends Instance with
end

--- Players is the container class for all Player instances.
declare extern type Players extends Instance with
    --- The player who is currently playing the game.
	read LocalPlayer: Player
	--- Determines whether or not collisions between players are enabled.
	PlayerCollisionEnabled: boolean
	--- Determines whether or not server should trust the client for adjusting player's properties. Enabling this is recommended.
	UseServerAuthority: boolean
	--- The number of players currently in the game.
	read PlayersCount: number
	--- Fires when player has connected
	read PlayerAdded: PTSignal<Player>
	--- Fires when player has disconnected
	read PlayerRemoved: PTSignal<Player>
	--- Returns a table containing all the players currently in the game.
	function GetPlayers(self): { Player }
	--- Returns the player with the specified username.
	function GetPlayer(self, username: string): Player
	--- Returns the player with the specified user ID.
	function GetPlayerByID(self, userID: number): Player
end

--- Scripts are abstract base classes representing Lua code that can be executed in the game.
declare extern type Script extends Instance with
    --- The source code of the script as a string.
	Source: string
	--- Determine if this script should be enabled. Note that setting it to false during runtime won't stop the script immediately, rather it would stop any running threads when it hits any yield function.
	IsEnabled: boolean
	--- A linked script asset associated with this script.
	LinkedScript: FileLinkAsset
	--- Indicates whether the script is running in compatibility mode.
	Compatibility: boolean
	--- Calls a function in the script with the given arguments.
	function Call(self, funcName: string, ...: any)
	--- Calls a function in the script asynchronously with the given arguments.
	function CallAsync(self, funcName: string, ...: any)
	--- Link script with the target file path
	function LinkWithScriptFile(self, scriptPath: string)
end

--- ClientScript is a script that runs locally for each player. It can only see what the player can see.
declare extern type ClientScript extends Script with
end

--- ClientScript is a script that runs locally for each player. It can only see what the player can see.
declare ClientScript: {
	New: (parent: NetworkedObject?) -> ClientScript,
}

--- ModuleScripts are specialized scripts to hold data that can be accessed by other scripts using the require() function. It is important to define and return a table in a ModuleScript. When the place starts, the server and the client will run the ModuleScript once and store the result for other scripts to retrieve with require().
declare extern type ModuleScript extends Script with
end

--- ModuleScripts are specialized scripts to hold data that can be accessed by other scripts using the require() function. It is important to define and return a table in a ModuleScript. When the place starts, the server and the client will run the ModuleScript once and store the result for other scripts to retrieve with require().
declare ModuleScript: {
	New: (parent: NetworkedObject?) -> ModuleScript,
}

--- ServerScript is a script that runs on the server.
declare extern type ServerScript extends Script with
end

--- ServerScript is a script that runs on the server.
declare ServerScript: {
	New: (parent: NetworkedObject?) -> ServerScript,
}

--- Sky is an abstract base class representing the sky in the game world.
declare extern type Sky extends Instance with
end

--- GradientSky is a class that is used to set a gradient skybox in the world.
declare extern type GradientSky extends Sky with
    --- Determines the color emitting off the sun.
	SunDiscColor: Color
	--- Determines the multiplier of the sun.
	SunDiscMultiplier: number
	--- Determines the exponent of the sun.
	SunDiscExponent: number
	--- Determines the color of the sun halo.
	SunHaloColor: Color
	--- Determines the exponent of the sun halo.
	SunHaloExponent: number
	--- Determines the contribution of the sun halo.
	SunHaloContribution: number
	--- Determines the horizon line's color.
	HorizonLineColor: Color
	--- Determines the horizon line's exponent.
	HorizonLineExponent: number
	--- Determines how much the horizon line contributes.
	HorizonLineContribution: number
	--- Determines the top color of the gradient.
	SkyGradientTop: Color
	--- Determines the bottom color of the gradient.
	SkyGradientBottom: Color
	--- Determines the gradient's exponent.
	SkyGradientExponent: number
end

--- GradientSky is a class that is used to set a gradient skybox in the world.
declare GradientSky: {
	New: (parent: NetworkedObject?) -> GradientSky,
}

--- ImageSky is a class that is used to set a custom image skybox in the world. You can set the images used for the individual sides of the skybox by changing the image properties. Any image from the library can be used for the skybox.
declare extern type ImageSky extends Sky with
    --- The image of the top side of the skybox.
	TopImage: ImageAsset
	--- The image of the bottom side of the skybox.
	BottomImage: ImageAsset
	--- The image of the left side of the skybox.
	LeftImage: ImageAsset
	--- The image of the right side of the skybox.
	RightImage: ImageAsset
	--- The image of the front side of the skybox.
	FrontImage: ImageAsset
	--- The image of the back side of the skybox.
	BackImage: ImageAsset
	--- Determines the texture filter mode.
	TextureFilter: TextureFilter
	--- @deprecated -- Obsolete, use 'TopImage' instead
	TopId: number
	--- @deprecated -- Obsolete, use 'BottomImage' instead
	BottomId: number
	--- @deprecated -- Obsolete, use 'LeftImage' instead
	LeftId: number
	--- @deprecated -- Obsolete, use 'RightImage' instead
	RightId: number
	--- @deprecated -- Obsolete, use 'FrontImage' instead
	FrontId: number
	--- @deprecated -- Obsolete, use 'BackImage' instead
	BackId: number
end

--- ImageSky is a class that is used to set a custom image skybox in the world. You can set the images used for the individual sides of the skybox by changing the image properties. Any image from the library can be used for the skybox.
declare ImageSky: {
	New: (parent: NetworkedObject?) -> ImageSky,
}

--- ProceduralSky is a type of sky that generates its appearance procedurally based on the position of the sun and its properties.
declare extern type ProceduralSky extends Sky with
    --- The size of the sun in the sky.
	SunSize: number
	--- The tint color of the sky.
	SkyTint: Color
	--- The color of the horizon in the sky. 
	HorizonColor: Color
	--- The color of the ground in the sky.
	GroundColor: Color
	--- The exposure level of the sky.
	Exposure: number
end

--- ProceduralSky is a type of sky that generates its appearance procedurally based on the position of the sun and its properties.
declare ProceduralSky: {
	New: (parent: NetworkedObject?) -> ProceduralSky,
}

--- Stat is an object that represents a player stat to which players can be assigned to have their own number or string values.
declare extern type Stat extends Instance with
    --- The display name for this stat.
	DisplayName: string
	--- Determines whether the stat is visible.
	Visible: boolean
	--- Returns the display name of the stat. If DisplayName is specified, it returns DisplayName; otherwise, it returns Name.
	function GetDisplayName(self): string
	--- Set the value stat of player to number
	function Set(self, player: Player, val: number)
	--- Set the value stat of player to string
	function Set(self, player: Player, val: string)
	--- Get the value stat of player
	function Get(self, player: Player): any
	--- Get the total value for team
	function GetTotalForTeam(self, team: Team): number
	--- Gets the display value for a player. If the value is a number, it is automatically converted to K/M/S format (e.g., 1K+, 12.3K+).
	function GetDisplayValue(self, plr: Player): string
end

--- Stat is an object that represents a player stat to which players can be assigned to have their own number or string values.
declare Stat: {
	New: (parent: NetworkedObject?) -> Stat,
}

--- Stats is a collection of Stat objects used to manage player stats.
declare extern type Stats extends Instance with
    --- Gets all Stat objects
	function GetStats(self): { Stat }
	--- Gets all visible Stat objects
	function GetVisibleStats(self): { Stat }
end

--- Team is an object that represents a player team to which players can be assigned.
declare extern type Team extends Instance with
    --- Display name for this team
	DisplayName: string
	--- Color for this team
	Color: Color
	--- Returns the display name of the team. If DisplayName is specified, it returns DisplayName; otherwise, it returns Name.
	function GetDisplayName(self): string
	--- Get all players assigned to this team. 
	function GetPlayers(self): { Player }
end

--- Team is an object that represents a player team to which players can be assigned.
declare Team: {
	New: (parent: NetworkedObject?) -> Team,
}

--- Teams is a collection of Team objects used to manage player teams.
declare extern type Teams extends Instance with
    --- Get all the teams
	function GetTeams(self): { Team }
end

--- UIAspectRatioRestraint restrains the size of the parent UI element to match a specific aspect ratio.
declare extern type UIAspectRatioRestraint extends Instance with
    --- Determines which axis should be prioritized when scaling the UI element.
	DominantAxis: DominantAxis
	--- Determines how the UI element should be scaled.
	ScaleType: AspectRatioScaleType
	--- Target aspect ratio of the UI element.
	AspectRatio: number
end

--- UIAspectRatioRestraint restrains the size of the parent UI element to match a specific aspect ratio.
declare UIAspectRatioRestraint: {
	New: (parent: NetworkedObject?) -> UIAspectRatioRestraint,
}

--- UICorner modifies the parent UI element to add rounded corners.
declare extern type UICorner extends Instance with
    --- Corner radius. When set, all specific corner radiuses are updated.
	CornerRadius: UIScale
	--- Top left corner radius.
	TopLeftRadius: UIScale
	--- Top right corner radius.
	TopRightRadius: UIScale
	--- Bottom left corner radius.
	BottomLeftRadius: UIScale
	--- Bottom right corner radius.
	BottomRightRadius: UIScale
end

--- UICorner modifies the parent UI element to add rounded corners.
declare UICorner: {
	New: (parent: NetworkedObject?) -> UICorner,
}

--- UIField is the abstract base class of all UI classes.
declare extern type UIField extends Instance with
    --- The offset of the UI element in pixels.
	PositionOffset: Vector2
	--- The position of the UI element relative to its parent.
	PositionRelative: Vector2
	--- The rotation of the UI element in degrees.
	Rotation: number
	--- The size offset of the UI element in pixels.
	SizeOffset: Vector2
	--- The size of the UI element relative to its parent.
	SizeRelative: Vector2
	--- Determines whether the UI element clips its descendants.
	ClipDescendants: boolean
	--- The pivot point of the UI element.
	PivotPoint: Vector2
	--- The scale of the UI element.
	Scale: Vector2
	--- Determines whether the UI element is visible.
	Visible: boolean
	--- Determines the mask mode of the UI element.
	MaskMode: UIMaskMode
	--- Determines if the UI field should be ignored by mouse input
	IgnoreMouse: boolean
	--- Determines the ZIndex value of this UI field.
	ZIndex: number
	--- The absolute position of the UI element in pixels.
	read AbsolutePosition: Vector2
	--- The absolute size of the UI element in pixels.
	read AbsoluteSize: Vector2
	--- Indicates whether the UI element is visible in the UI hierarchy.
	read IsVisibleInTree: boolean
	--- Fires when user's cursor hovers on this UI
	read MouseEnter: PTSignal
	--- Fires when user's cursor leaves this UI
	read MouseExit: PTSignal
	--- Fires when user hold down mouse on this UI
	read MouseDown: PTSignal
	--- Fires when user release mouse on this UI
	read MouseUp: PTSignal
	--- Fires when this UI transform has been changed
	read TransformChanged: PTSignal
	--- Fires when this UI visibility has been changed
	read VisibilityChanged: PTSignal
end

--- UIField is the abstract base class of all UI classes.
declare UIField: {
	New: (parent: NetworkedObject?) -> UIField,
}

--- Base class for all UI containers
declare extern type UIContainer extends UIField with
end

--- UIGridLayout is a class that arranges all of it's children in a grid layout
declare extern type UIGridLayout extends UIContainer with
    --- The spacing between each item.
	Spacing: number
	--- The number of columns for this grid layout.
	Columns: number
end

--- UIGridLayout is a class that arranges all of it's children in a grid layout
declare UIGridLayout: {
	New: (parent: NetworkedObject?) -> UIGridLayout,
}

--- UIHVLayout is an abstract class that provides horizontal and vertical layout functionality for UI elements.
declare extern type UIHVLayout extends UIContainer with
    --- The spacing between child elements in the layout.
	Spacing: number
	--- Determines the alignment of child elements within the layout.
	ChildAlignment: UILayoutAlignment
end

--- UIFlowLayout is a class that aligns all of it's children horizontally or vertically and wraps them around at the borders.
declare extern type UIFlowLayout extends UIHVLayout with
end

--- UIHFlow is a class that aligns all of it's children horizontally and wraps them around at the borders.
declare extern type UIHFlow extends UIFlowLayout with
end

--- UIHFlow is a class that aligns all of it's children horizontally and wraps them around at the borders.
declare UIHFlow: {
	New: (parent: NetworkedObject?) -> UIHFlow,
}

--- UIVFlow is a class that aligns all of it's children vertically and wraps them around at the borders.
declare extern type UIVFlow extends UIFlowLayout with
end

--- UIVFlow is a class that aligns all of it's children vertically and wraps them around at the borders.
declare UIVFlow: {
	New: (parent: NetworkedObject?) -> UIVFlow,
}

--- UIHLayout is a class that aligns all of it's children horizontally.
declare extern type UIHLayout extends UIHVLayout with
end

--- UIHLayout is a class that aligns all of it's children horizontally.
declare UIHLayout: {
	New: (parent: NetworkedObject?) -> UIHLayout,
}

--- UIVLayout is a class that aligns all of its children vertically.
declare extern type UIVLayout extends UIHVLayout with
end

--- UIVLayout is a class that aligns all of its children vertically.
declare UIVLayout: {
	New: (parent: NetworkedObject?) -> UIVLayout,
}

--- UIScrollView is a class that allows the user to scroll content within a view.
declare extern type UIScrollView extends UIContainer with
    --- Determines the horizontal scroll mode of the scroll view.
	HorizontalScrollMode: UIScrollMode
	--- Determines the vertical scroll mode of the scroll view.
	VerticalScrollMode: UIScrollMode
end

--- UIScrollView is a class that allows the user to scroll content within a view.
declare UIScrollView: {
	New: (parent: NetworkedObject?) -> UIScrollView,
}

--- UIImage is a class that can be used to display images.
declare extern type UIImage extends UIField with
    --- The image asset used for the image.
	Image: ImageAsset
	--- @deprecated -- Obsolete, use 'Image' instead
	ImageID: string
	--- @deprecated -- Obsolete, use 'Image' instead
	ImageType: ImageType
	--- Determines UV scale of the image.
	TextureScale: Vector2
	--- Determines UV offset of the image.
	TextureOffset: Vector2
	--- The color applied to the image.
	Color: Color
	--- Determines how the image is stretched within the view.
	StretchMode: ImageStretchMode
	--- Determine the image filter mode.
	TextureFilter: TextureFilter
	--- Determines if the image is flipped horizontally.
	FlipHorizontal: boolean
	--- Determines if the image is flipped vertically.
	FlipVertical: boolean
	--- Indicates whether the image is currently loading.
	read Loading: boolean
end

--- UIImage is a class that can be used to display images.
declare UIImage: {
	New: (parent: NetworkedObject?) -> UIImage,
}

--- UIView is a class that displays a rectangle in your place's UI.
declare extern type UIView extends UIField with
    --- Determines the border color of the UI.
	BorderColor: Color
	--- Determines the color of the UI.
	Color: Color
	--- Determines where borders are placed.
	BorderMode: BorderMode
	--- Determines the width of the border of the UI.
	BorderWidth: number
	--- Determines the corner radius of the UI.
	CornerRadius: number
end

--- UIView is a class that displays a rectangle in your place's UI.
declare UIView: {
	New: (parent: NetworkedObject?) -> UIView,
}

--- UILabel is a class that can be used to display text.
declare extern type UILabel extends UIView with
    --- The text of the label.
	Text: string
	--- The color of the text.
	TextColor: Color
	--- The width of the text outline.
	OutlineWidth: number
	--- The color of the text outline.
	OutlineColor: Color
	--- Determines the horizontal alignment of the text.
	HorizontalAlignment: HorizontalAlignment
	--- Determines the vertical alignment of the text.
	VerticalAlignment: VerticalAlignment
	--- The font size of the text.
	FontSize: number
	--- Overrides font size and scales the text to fit the container.
	AutoSize: boolean
	--- Determines the maximum font size of the text when AutoSize is enabled.
	MaxAutoSize: number
	--- Determines whether the text uses rich text formatting.
	UseRichText: boolean
	--- The font asset used for the text.
	FontAsset: FontAsset
	--- @deprecated -- Obsolete, use 'FontAsset' instead
	Font: FontPreset
	--- Text trimming mode for this label.
	TextTrimming: TextTrimming
	--- Determines if the text should be wrapped at borders.
	TextWrapped: boolean
end

--- UILabel is a class that can be used to display text.
declare UILabel: {
	New: (parent: NetworkedObject?) -> UILabel,
}

--- UIButton is a class that represents a clickable button UI element.
declare extern type UIButton extends UILabel with
    --- Fires when user click on this button
	read Clicked: PTSignal
end

--- UIButton is a class that represents a clickable button UI element.
declare UIButton: {
	New: (parent: NetworkedObject?) -> UIButton,
}

--- UITextInput is a class that allows the user to enter text.
declare extern type UITextInput extends UIView with
    --- The text of the label.
	Text: string
	--- The color of the text.
	TextColor: Color
	--- Determines how text is justified.
	JustifyText: HorizontalAlignment
	--- The font size of the label.
	FontSize: number
	--- Overrides font size and scales the text to fit the container.
	AutoSize: boolean
	--- Determines the maximum font size of the text when AutoSize is enabled.
	MaxAutoSize: number
	--- Determine if this text input can be typed in multi-line.
	MultiLine: boolean
	--- The placeholder text displayed when the input is empty.
	Placeholder: string
	--- The color of the placeholder text.
	PlaceholderColor: Color
	--- The color of the text when the input is read-only.
	ReadOnlyColor: Color
	--- Determine if this text input is read-only.
	ReadOnly: boolean
	--- The font asset used for the text.
	FontAsset: FontAsset
	--- @deprecated -- Obsolete, use 'FontAsset' instead
	Font: FontPreset
	-- Fires when user submitted the text
	read Submitted: PTSignal<string>
	--- Fires when user changed the text
	read Changed: PTSignal<string>
	--- Fires when user focuses on this input field
	read FocusEnter: PTSignal
	--- Fires when user defocused from this input field
	read FocusExit: PTSignal
	--- Forces the local player to focus on the text input.
	function Focus(self)
end

--- UITextInput is a class that allows the user to enter text.
declare UITextInput: {
	New: (parent: NetworkedObject?) -> UITextInput,
}

--- UIViewport is a UI object that allows displaying 3D content on 2D UI
declare extern type UIViewport extends UIField with
end

--- UIViewport is a UI object that allows displaying 3D content on 2D UI
declare UIViewport: {
	New: (parent: NetworkedObject?) -> UIViewport,
}

--- UIShadow modifies the parent UI element to add shadow layers.
declare extern type UIShadow extends Instance with
    --- Shadows placed behind the UI.
	Layers: { ShadowLayer }
end

--- UIShadow modifies the parent UI element to add shadow layers.
declare UIShadow: {
	New: (parent: NetworkedObject?) -> UIShadow,
}

--- UIStroke modifies the parent UI element by changing the stroke.
declare extern type UIStroke extends Instance with
    --- Thickness of the stroke.
	Thickness: UIScale
	--- Color of the stroke.
	Color: Color
end

--- UIStroke modifies the parent UI element by changing the stroke.
declare UIStroke: {
	New: (parent: NetworkedObject?) -> UIStroke,
}

--- ValueBase is an abstract base class for objects that hold a value.
declare extern type ValueBase extends Instance with
	read Changed: PTSignal
end

--- BoolValue is a ValueBase that stores a boolean.
declare extern type BoolValue extends ValueBase with
	Value: boolean
end

--- BoolValue is a ValueBase that stores a boolean.
declare BoolValue: {
	New: (parent: NetworkedObject?) -> BoolValue,
}

--- ColorValue is an object that holds a Color value.
declare extern type ColorValue extends ValueBase with
    --- The value of this object.
	Value: Color
end

--- ColorValue is an object that holds a Color value.
declare ColorValue: {
	New: (parent: NetworkedObject?) -> ColorValue,
}

--- InstanceValue is an object that holds an Instance value.
declare extern type InstanceValue extends ValueBase with
    --- The value of this object.
	Value: Instance
end

--- InstanceValue is an object that holds an Instance value.
declare InstanceValue: {
	New: (parent: NetworkedObject?) -> InstanceValue,
}

--- IntValue is an object that holds an integer value.
declare extern type IntValue extends ValueBase with
    --- The value of this object.
	Value: number
end

--- IntValue is an object that holds an integer value.
declare IntValue: {
	New: (parent: NetworkedObject?) -> IntValue,
}

--- NumberValue is an object that holds a number value.
declare extern type NumberValue extends ValueBase with
    --- The value of this object.
	Value: number
end

--- NumberValue is an object that holds a number value.
declare NumberValue: {
	New: (parent: NetworkedObject?) -> NumberValue,
}

--- QuaternionValue is an object that holds a Quaternion value.
declare extern type QuaternionValue extends ValueBase with
    --- The value of this object.
	Value: Quaternion
end

--- QuaternionValue is an object that holds a Quaternion value.
declare QuaternionValue: {
	New: (parent: NetworkedObject?) -> QuaternionValue,
}

--- RangeValue is an object that holds a NumberRange value.
declare extern type RangeValue extends ValueBase with
    --- The value of this object.
	Value: NumberRange
end

--- RangeValue is an object that holds a NumberRange value.
declare RangeValue: {
	New: (parent: NetworkedObject?) -> RangeValue,
}

--- StringValue is an object that holds a string value.
declare extern type StringValue extends ValueBase with
    --- The value of this object.
	Value: string
end

--- StringValue is an object that holds a string value.
declare StringValue: {
	New: (parent: NetworkedObject?) -> StringValue,
}

--- VariantValue is an object that holds a Variant value.
declare extern type VariantValue extends ValueBase with
    --- The value of this object.
	Value: Variant
end

--- VariantValue is an object that holds a Variant value.
declare VariantValue: {
	New: (parent: NetworkedObject?) -> VariantValue,
}

--- Vector2Value is an object that holds a Vector2 value.
declare extern type Vector2Value extends ValueBase with
    --- The value of this object.
	Value: Vector2
end

--- Vector2Value is an object that holds a Vector2 value.
declare Vector2Value: {
	New: (parent: NetworkedObject?) -> Vector2Value,
}

--- Vector3Value is an object that holds a Vector3 value.
declare extern type Vector3Value extends ValueBase with
    --- The value of this object.
	Value: Vector3
end

--- Vector3Value is an object that holds a Vector3 value.
declare Vector3Value: {
	New: (parent: NetworkedObject?) -> Vector3Value,
}

--- Welds represent joins between two physics objects.
declare extern type Weld extends Instance with
    --- First physics object in the weld.
	Part0: Instance
	--- Second physics object in the weld.
	Part1: Instance
	--- Determines whether the weld is enabled.
	Enabled: boolean
	--- Breaks the weld by setting `Enabled` to false and clearing `Part0` and `Part1`.
	function Break(self)
end

--- Welds represent joins between two physics objects.
declare Weld: {
	New: (parent: NetworkedObject?) -> Weld,
}

--- World is the root object in the Polytoria instance tree. It is the object from which everything is descended.
declare extern type World extends Instance with
    --- Returns true if this current session is being tested locally
	read IsLocalTest: boolean
	--- Returns true if this world is being ran from a 1.0 world file.
	read IsLegacyWorld: boolean
	--- The ID of the current Polytoria world.
	read WorldID: number
	--- The server ID of the current instance.
	read ServerID: number
	--- The uptime of this game in seconds.
	read UpTime: number
	--- A synchronized clock that represents the server's current time.
	read ServerTime: number
	--- @deprecated -- Obsolete, use 'Players.PlayersCount' instead
	read PlayersConnected: number
	--- The total number of instances currently loaded.
	read InstanceCount: number
	--- @deprecated -- Obsolete, use 'InstanceCount' instead
	read LocalInstanceCount: number
	--- Fires every frame after the world has been rendered. The `delta` parameter is the time between the last frame and the current.
	read Rendered: PTSignal<number>
    --- Retrieves a networked object by its network ID. Yields until the object exists (up to 5 seconds), then waits up to another 5 seconds for its properties to become ready. If the object appears but is not ready in time, it is still returned; returns nil if no object with that ID appears.
	function GetNetworkedObject(self, networkID: string): NetworkedObject
	--- Returns the current frames per second of the process running the script.
	function GetFPS(self): number
end

--- Service for managing achievements
declare extern type AchievementsService extends Instance with
    --- Determine if the achievement sound effect should play when user receives an achievement
	UseAchievementSound: boolean
	--- Determine if achievement toast should show when user receives an achievement
	NotifyAchievements: boolean
	--- Fires when the local player got an achievement
	read GotAchievement: PTSignal<number>
	--- Award achievement to the target user asynchronously.
	function AwardAsync(self, userID: number, achievementID: number)
	--- Check if the target user has the achievement, asynchronously.
	function HasAchievementAsync(self, userID: number, achievementID: number): boolean
end

--- Service for managing/loading assets
declare extern type AssetsService extends Instance with
	@[deprecated { reason = "Use the class's corresponding .New static instead" }]
	function NewAsset(self, assetClassName: string): BaseAsset
	@[deprecated { use = "PTImageAsset.New" }]
	function NewPTImage(self, imgID: number): PTImageAsset
	@[deprecated { use = "PTAudioAsset.New" }]
	function NewPTAudio(self, audioID: number): PTAudioAsset
	@[deprecated { use = "PTMeshAsset.New" }]
	function NewPTMesh(self, assetID: number): PTMeshAsset
	--- Retrieve `FileLinkAsset` with the specified path
	function GetFileLinkByPath(self, path: string): FileLinkAsset
	--- Retrieve `FileLinkAsset` with the specified ID
	function GetFileLinkByID(self, id: string): FileLinkAsset
end

--- Service for capturing photos
declare extern type CaptureService extends Instance with
    --- Returns whether the capture is on cooldown.
	read OnCooldown: boolean
	--- Determines if user/scripts can take a picture.
	CanCapture: boolean
	--- Default capture overlay for all captures
	DefaultCaptureOverlay: UIField
	--- Attaches a spectator camera at dynamic for use with spectator mode.
	SpectatorAttach: Dynamic
	--- Take a photo at dynamic
	function TakePhotoAtDynamic(self, dyn: Dynamic, photoSize: Vector2?, overlay: UIField?)
	--- Take photo at `pos` for position and `rot` for rotation, optional `photoSize` defines the size, and optional UI `overlay` can be passed to include it in the result photo.
	function TakePhotoAt(self, pos: Vector3, rot: Vector3, photoSize: Vector2?, overlay: UIField?)
end

--- Chat is a static class used for various actions regarding the chat.
declare extern type ChatService extends Instance with
    --[[
    A callback function that filters chat messages before they are processed by the server, and displayed to other players. 
    ```lua
    Chat.ChatPredicate = function(plr: Player, msg: string)
        if msg == "miau" then
            Chat:UnicastMessage("no miau allowed", plr)
            return false
        end
        return true
    end
    ```
    ]]
	ChatPredicate: (plr: Player, msg: string) -> boolean
	--- Fires when new chat message has been received from player
	read NewChatMessage: PTSignal<Player, string>
	--- Fires when new message has been received from either `BroadcastMessage` or `UnicastMessage`
	read MessageReceived: PTSignal<string>
	--- Fires when message has been declined by the server
	read MessageDeclined: PTSignal
	--- Sends a chat message to all players.
	function BroadcastMessage(self, msg: string)
	--- Sends a chat message to a specific player.
	function UnicastMessage(self, msg: string, plr: Player)
end

--- CoreUI is a static class that allows for the toggling of certain core GUI.
declare extern type CoreUIService extends Instance with
	--- @readonly
	--- Determines the top inset of the UI.
	TopInset: number
	--- Determines what cursor is used when the player is ctrl-locked.
	CtrlLockCursor: CtrlLockCursor
	--- Determines the maximum distance at which chat bubbles are rendered.
	ChatBubbleRenderDistance: number
	--- Determines whether or not the user card (in the upper right hand corner above the leaderboard) is visible.
	UseUserCard: boolean
	--- Determines whether or not the chat box is visible.
	UseChat: boolean
	--- Determines whether or not the player's health bar is visible.
	UseHealthBar: boolean
	--- Determines whether or not the player list/leaderboard is visible.
	UseLeaderboard: boolean
	--- Determines whether or not the hot bar is visible.
	UseHotbar: boolean
	--- Determines whether or not the backpack is togglable.
	UseBackpack: boolean
	--- Determines whether or not the menu button is visible.
	UseMenuButton: boolean
	--- Determines whether or not the emote wheel is visible. 
	UseEmoteWheel: boolean
	--- Determines whether or not the player can respawn.
	CanRespawn: boolean
end

--- Datastore (not to be confused with the Datastore data type) is a service used for storing data between place sessions.
declare extern type DatastoreService extends Instance with
    --- Attempts to get a Datastore object from the Datastore service.
	function GetDatastore(self, key: string): Datastore
end

--- FilterService is a service which processes and filter user inputs
declare extern type FilterService extends Instance with
end

--- FilterService is a service which processes and filter user inputs
declare FilterService: {
	--- Filter a string
	Filter: (input: string) -> string,
}

--- HookService is a collection of events that fire periodically.
declare extern type HookService extends Instance with
    --- Fires every frame.
	read Updated: PTSignal<number>
	--- Fires before the world is rendered.
	read PreRendered: PTSignal<number>
	--- Fires after the world is rendered.
	read PostRendered: PTSignal<number>
	--- Fires on a physics update.
	read PhysicsUpdated: PTSignal<number>
end

--- Http is a service used for HTTP communications and requests.
declare extern type HttpService extends Instance with
    --- Send a request using the `HttpRequestData`
	function RequestAsync(self, data: HttpRequestData): HttpResponseData
	--- Sends a GET request to the specified URL.
	function GetAsync(self, url: string, headers: { [string]: string }?): string
	--- Sends a POST request to the specified URL.
	function PostAsync(self, url: string, body: string, headers: { [string]: string }?): string
	--- Sends a PUT request to the specified URL.
	function PutAsync(self, url: string, body: string, headers: { [string]: string }?): string
	--- Sends a DELETE request to the specified url.
	function DeleteAsync(self, url: string, body: string, headers: { [string]: string }?): string
	--- Sends a PATCH request to the specified url.
	function PatchAsync(self, url: string, body: string, headers: { [string]: string }?): string
	--- Sends a GET request to the specified url, and return the response as buffer.
	function GetBufferAsync(self, url: string, headers: { [string]: string }?): buffer
	--- Sends a POST request to the specified url, and return the response as buffer.
	function PostBufferAsync(self, url: string, body: string, headers: { [string]: string }?): buffer
	--- Sends a PUT request to the specified url, and return the response as buffer.
	function PutBufferAsync(self, url: string, body: string, headers: { [string]: string }?): buffer
	--- Sends a DELETE request to the specified url, and return the response as buffer.
	function DeleteBufferAsync(self, url: string, body: string, headers: { [string]: string }?): buffer
	--- Sends a PATCH request to the specified url, and return the response as buffer.
	function PatchBufferAsync(self, url: string, body: string, headers: { [string]: string }?): buffer
	@[deprecated { use = "GetAsync" }]
	function Get(self, url: string, callback: (...any) -> ()?, headers: { [string]: string }?)
	@[deprecated { use = "PostAsync" }]
	function Post(self, url: string, body: string, callback: (...any) -> ()?, headers: { [string]: string }?)
	@[deprecated { use = "PutAsync" }]
	function Put(self, url: string, body: string, callback: (...any) -> ()?, headers: { [string]: string }?)
	@[deprecated { use = "DeleteAsync" }]
	function Delete(self, url: string, body: string, callback: (...any) -> ()?, headers: { [string]: string }?)
	@[deprecated { use = "PatchAsync" }]
	function Patch(self, url: string, body: string, callback: (...any) -> ()?, headers: { [string]: string }?)
end

--- InputService is a class used for retrieving user input data, such as the mouse and keyboard.
declare extern type InputService extends Instance with
    --- Indicates whether the game window is currently focused.
	read IsWindowFocused: boolean
	--- Indicates whether the input device is a touchscreen.
	read IsTouchscreen: boolean
	--- Indicates whether the game is currently focused.
	read IsGameFocused: boolean
	--- Indicates whether an input is currently focused.
	read IsInputFocused: boolean
	--- Indicates whether a gamepad is currently connected.
	read IsGamepadConnected: boolean
	--- Indicates whether the game menu is currently opened.
	read IsMenuOpened: boolean
	--- Determines whether the cursor is currently locked.
	CursorLocked: boolean
	--- Determines whether the cursor is currently visible.
	CursorVisible: boolean
	--- Change in mouse position since the last frame.
	read MouseDelta: Vector2
	--- Indicates the current position of the mouse cursor.
	read MousePosition: Vector2
	--- Indicates the width of the screen.
	read ScreenWidth: number
	--- Indicates the height of the screen.
	read ScreenHeight: number
	--- Fires when the mouse is moved
	read MouseMoved: PTSignal<Vector2>
	--- Fires when the game has been focused
	read GameFocused: PTSignal
	--- Fires when the game has been unfocused
	read GameUnfocused: PTSignal
	--- Fires when gamepad is connected
	read GamepadConnected: PTSignal
	--- Fires when gamepad has been disconnected
	read GamepadDisconnected: PTSignal
	--- Fires when key has been pressed
	read KeyDown: PTSignal<KeyCode, boolean>
	--- Fires when key has been released
	read KeyUp: PTSignal<KeyCode, boolean>
	--- Fires when analog input has been changed
	read AxisValueChanged: PTSignal<KeyCode, number>
	--- Vibrates the gamepad
	function StartGamepadVibration(self, weakMagnitude: number, strongMagnitude: number, duration: number)
	--- Stops vibrating the gamepad
	function StopGamepadVibration(self)
	--- Returns the 3D world-space position corresponding to the current mouse cursor location.
	function GetMouseWorldPosition(self, ignoreList: { Instance }?): Vector3
	--- Returns the current Vector2 value of the action.
	function GetVector2(self, actionName: string): InputActionVector2
	--- Returns true if the specified button is being held down.
	function GetButton(self, actionName: string): InputActionButton
	--- Returns the value of the specified axis.
	function GetAxis(self, actionName: string): InputActionAxis
	--- Bind a new Button Input Action
	function BindButton(self, name: string): InputActionButton
	--- Bind new Axis Input Action
	function BindAxis(self, name: string): InputActionAxis
    --- Bind new Vector2 Input Action
	function BindVector2(self, name: string): InputActionVector2
end

--- Insert is a class used for inserting user-generated models into your game via scripts.
declare extern type InsertService extends Instance with
	@[deprecated { use = "ModelAsync" }]
	function Model(self, id: number, callback: (...any) -> ()?)
	--- Inserts a Default NPC
	function DefaultNPC(self): NPC
	--- Initialize default NPC with the DefaultCharacter and sounds
	function InitializeDefaultNPC(self, npc: NPC)
	--- Inserts a Default PolytorianModel
	function DefaultCharacter(self): PolytorianModel
	--- Inserts a model with the specified ID.
	function ModelAsync(self, id: number): Instance
	--- Inserts clothing with the specified ID.
	function ClothingAsync(self, id: number): Clothing
	--- Inserts an accessory with the specified ID.
	function AccessoryAsync(self, id: number): Accessory
	--- Inserts a new tool with the specified ID
	function ToolAsync(self, id: number): Tool
end

--- Class for interacting with IO in project, only usable with scripts with the respective permission.
declare extern type IOService extends Instance with
    --- Reads the buffer file from the given path.
	function ReadBytesFromPath(self, path: string): buffer
	--- Reads the text file data from the given path.
	function ReadTextFromPath(self, path: string): string
	--- Writes buffer data to the file in the project.
	function WriteBytesToPath(self, path: string, bytes: buffer)
	--- Writes the text file data to the path.
	function WriteTextToPath(self, path: string, txt: string)
	--- Lists all files in the project.
	function ListProjectFiles(self): { string }
	--- Reads the file data from the linked ID.
	function ReadBytesFromID(self, id: string): buffer
	--- Gets the file path from the linked ID.
	function GetPathFromID(self, indexID: string): string
end

--- PreferencesService is a service that allows scripts to access some of the user preferences
declare extern type PreferencesService extends Instance with
    --- The user's camera sensitivity setting (`general.camera_sensitivity`). Reads the local client's settings, so use it from a ClientScript.
	read CameraSensitivity: number
	--- The user's UI scale setting (`display.ui_scale`). Reads the local client's settings, so use it from a ClientScript.
	read UiScale: number
	--- Fired when a user preference setting is changed.
	read SettingChanged: PTSignal<string, any>
	--- Gets the value of a user preference by its setting key, such as `general.master_volume`, `display.ui_scale`, `graphics.preset` or `graphics.post_processing.glow`. 
	--- 
	---Throws `Setting key '<name>' is not registered.` if the key does not exist. Reads the local client's settings, so use it from a ClientScript.
	function Get(self, name: string): any
end

--- PresenceService is a service that allows ClientScripts to set the active status of the player. Which will be used to display in supported integrations.
declare extern type PresenceService extends Instance with
    --- Current activity status.
	State: string
	--- Activity cover image.
	CoverImage: PTImageAsset
	--- Reset the running timer for this activity.
	function ResetTimer(self)
end

--- Service responsible for handling in-game purchases and ownership verification.
declare extern type PurchasesService extends Instance with
    --- Prompt the purchase prompt to player
	function PromptAsync(self, player: Player, assetID: number): boolean
	--- Checks asynchronously if the specified player owns the asset with the given asset ID.
	function OwnsItemAsync(self, player: Player, assetID: number): boolean
end

--- ScriptService is a service used for storing scripts and local scripts. It is also responsible for managing their execution within the game.
declare extern type ScriptService extends Instance with
end

--- WIP Class
declare extern type SocialService extends Instance with
end

--- TweenService is a service for managing tweens
declare extern type TweenService extends Instance with
    --- Creates a new tween object
	---
    --- Note: Tween will run automatically after one frame, you must use it's function right after creating it.
	function NewTween(self): TweenObject
end

--- !! WIP Class, WorldsService is a service that is used to join players to other worlds. This class is currently unavailable in public servers. **This is not recommended for use at this time.**
declare extern type WorldsService extends Instance with
    --- Request a new server with worldPath
	function NewServerAsync(self, worldPath: string): string
    --- Request a new server with data
	function NewServerAsync(self, data: NewServerRequestData): string
	--- Join a player to a public server of the specified world
	function JoinWorldAsync(self, plr: Player, to: string)
	--- Join a party of player to a public server of the specified world
	function JoinWorldPartyAsync(self, plrs: { Player }, to: string)
	--- Join a player to a private server of the specified world
	function JoinPrivateAsync(self, plr: Player, accessID: string)
	--- Join a party of player to a private server of the specified world
	function JoinPrivatePartyAsync(self, players: { Player }, accessID: string)
end

--- Service for managing addons
declare extern type CreatorAddons extends Instance with
    --- Register an addon
	function Register(self, identifier: string): AddonObject
end

--- CreatorContextService is a service that manage per game specific tools, such as Selections and History. This class is only available in the creator.
declare extern type CreatorContextService extends Instance with
end

--- CreatorGUI is an object that allows GUI to overlay on top of the viewport in the creator. This class is only available in the creator.
declare extern type CreatorGUI extends Instance with
end

--- CreatorHistory is a class that manages history (undo-redo) of this game instance. This class is only available in the creator.
declare extern type CreatorHistory extends Instance with
    --- Creates new action
	function NewAction(self, title: string)
	--- Add do callback
	function AddDoCallback(self, callback: (...any) -> ())
	--- Add undo callback
	function AddUndoCallback(self, callback: (...any) -> ())
	--- Commit the current action
	function CommitAction(self)
end

--- CreatorSelections is an object that manages selections in the game instance. This class is only available in the creator.
declare extern type CreatorSelections extends Instance with
    --- Fires when an instance has been selected
	read Selected: PTSignal<Instance>
	--- Fires when an instance has been deselected
	read Deselected: PTSignal<Instance>
	--- Select an instance
	function Select(self, instance: Instance)
	--- Select all children of the instance
	function SelectChild(self, instance: Instance)
	--- Get all selected instances
	function GetSelected(self): { Instance }
	--- Deselect the instance
	function Deselect(self, instance: Instance)
	--- Deselect all, then select the instance
	function SelectOnly(self, instance: Instance)
	--- Deselect all instances
	function DeselectAll(self)
	--- Check if instance has been selected
	function HasSelected(self, instance: Instance): boolean
end

--- Base class for all assets
declare extern type BaseAsset extends NetworkedObject with
end

--- Represents a link to a file path in the file system
declare extern type FileLinkAsset extends BaseAsset with
    --- The ID of the file
	LinkedID: string
end

--- Represents a link to a file path in the file system
declare FileLinkAsset: {
	New: (parent: NetworkedObject?) -> FileLinkAsset,
}

--- Base class for resource based assets
declare extern type ResourceAsset extends BaseAsset with
    --- Indicates whether the asset is currently loading.
	read Loading: boolean
	--- Fires when this asset has loaded
	read Loaded: PTSignal
end

--- Abstract class for audio
declare extern type AudioAsset extends ResourceAsset with
end

--- Audio asset that's built-in with the client
declare extern type BuiltInAudioAsset extends AudioAsset with
    --- The target audio to use
	AudioPreset: BuiltInAudioPreset
end

--- Audio asset that's built-in with the client
declare BuiltInAudioAsset: {
	New: (parent: NetworkedObject?) -> BuiltInAudioAsset,
}

--- Audio asset which is loaded from Polytoria
declare extern type PTAudioAsset extends AudioAsset with
    --- The audio ID to load
	AudioID: number
end

--- Audio asset which is loaded from Polytoria
declare PTAudioAsset: {
	New: (parent: NetworkedObject?) -> PTAudioAsset,
	--- Creates a new `PTAudioAsset` with `AudioID` already set to `id`, so it queues a load right away.
	FromID: (id:number) -> PTAudioAsset
}

--- Base class for font assets
declare extern type FontAsset extends ResourceAsset with
end

--- Font asset that's built-in with the client
declare extern type BuiltInFontAsset extends FontAsset with
    --- Target font to use
	FontPreset: FontPreset
	--- Font weight for this font
	FontWeight: FontWeight
	--- Font style for this font
	FontStyle: FontStyle
end

--- Font asset that's built-in with the client
declare BuiltInFontAsset: {
	New: (parent: NetworkedObject?) -> BuiltInFontAsset,
}

--- Base class for image assets
declare extern type ImageAsset extends ResourceAsset with
end

--- GradientImageAsset is a class that provides gradient image that can be dynamically changed.
declare extern type GradientImageAsset extends ImageAsset with
    --- The color series for this gradient
	Series: ColorSeries
	--- Determines the width of this image
	Width: number
	--- Determines the height of this image
	Height: number
	--- Determines the fill mode of the gradient
	Fill: GradientImageFill
	--- Determines the starting point of the gradient
	FillFrom: Vector2
	--- Determines the ending point of the gradient
	FillTo: Vector2
end

--- GradientImageAsset is a class that provides gradient image that can be dynamically changed.
declare GradientImageAsset: {
	New: (parent: NetworkedObject?) -> GradientImageAsset,
}

declare extern type PTImageAsset extends ImageAsset with
    --- Asset ID of this image
	ImageID: number
	--- Image type of this image
	ImageType: ImageType
end

declare PTImageAsset: {
	New: (parent: NetworkedObject?) -> PTImageAsset,
	--- Creates a new `PTImageAsset` with `ImageID` already set to `id`, so it queues a load right away. The image type is left at its default; set `ImageType` if the ID is not an asset.
	FromID: (id: number) -> PTImageAsset
}

--- !! WIP Class, Base class for animation loaded from meshes
declare extern type MeshAnimationAsset extends ResourceAsset with
    --- Animation type of this mesh
	AnimationType: MeshAnimationType
end

--- PTMeshAnimationAsset is an animation asset where animation is loaded from Polytoria mesh.
declare extern type PTMeshAnimationAsset extends MeshAnimationAsset with
    --- Asset ID for this mesh animation
	AssetID: number
end

--- PTMeshAnimationAsset is an animation asset where animation is loaded from Polytoria mesh.
declare PTMeshAnimationAsset: {
	New: (parent: NetworkedObject?) -> PTMeshAnimationAsset,
	--- Creates a new `PTMeshAnimationAsset` with `AssetID` already set to `id`, so it queues a load right away.
	FromID: (id: number) -> PTMeshAnimationAsset
}

--- Base class for mesh assets
declare extern type MeshAsset extends ResourceAsset with
end

--- A mesh asset that's loaded from Polytoria.
declare extern type PTMeshAsset extends MeshAsset with
    --- Asset ID of this mesh
	AssetID: number
end

--- A mesh asset that's loaded from Polytoria.
declare PTMeshAsset: {
	New: (parent: NetworkedObject?) -> PTMeshAsset,
	--- Creates a new `PTMeshAsset` with `AssetID` already set to `id`, so it queues a load right away.
	FromID: (id: number) -> PTMeshAsset
}

--- Color series is a data type that represents a collection of color and points, also known as gradient.
declare extern type ColorSeries with
    --- Returns the point count of this color series.
	read PointCount: number
	--- Clear this ColorSeries
	function Clear(self)
	--- Sets the color at the specified point in the color series.
	function SetColor(self, point: number, color: Color)
	--- Removes the point at the specified index from the color series.
	function RemovePoint(self, point: number)
	--- Get all offsets
	function GetOffsets(self): { number }
	--- Get all colors
	function GetColors(self): { Color }
	--- Sets the offset at the specified point in the color series.
	function SetOffset(self, point: number, offset: number)
	--- Gets the color at the specified point in the color series.
	function GetColor(self, point: number): Color
	--- Gets the offset at the specified point in the color series.
	function GetOffset(self, point: number): number
	--- Add color point to the series with an offset.
	function AddPoint(self, offset: number, color: Color): number
	--- Interpolates between colors in the series based on the parameter t.
	function Lerp(self, t: number): Color
end

--- Color series is a data type that represents a collection of color and points, also known as gradient.
declare ColorSeries: {
	--- Creates a color series from a color range
	New: (() -> ColorSeries) & ((min: Color, max: Color) -> ColorSeries),
}

--- Datastore is an object that represent datastore connection.
declare extern type Datastore with
    --- The key identifying this Datastore connection.
	read Key: string
	--- Retrieves a value from the datastore asynchronously using the specified key.
	function GetAsync(self, key: string): any
	--- Stores a value in the datastore asynchronously using the specified key.
	function SetAsync(self, key: string, value: any)
	--- Removes a value from the datastore asynchronously using the specified key.
	function RemoveAsync(self, key: string)
	--- Disconnect this datastore connection, this should be called when you finish using the datastore.
	function Disconnect(self)
end

--- HttpRequestData represents the data required to construct an HTTP request
declare extern type HttpRequestData with
    --- The target endpoint of the HTTP request.
	URL: string
	--- The HTTP method used for the request.
	Method: HttpRequestMethod
	--- The payload sent with the request.
	Body: string
	--- A table of HTTP headers to include with the request, represented as key-value pairs.
	Headers: { [string]: string }
end

--- HttpRequestData represents the data required to construct an HTTP request
declare HttpRequestData: {
	New: () -> HttpRequestData,
}

--- HttpResponseData represents the result of an HTTP request.
declare extern type HttpResponseData with
    --- Indicates whether the HTTP request completed successfully.
	read Success: boolean
	--- The HTTP status code returned by the server.
	read StatusCode: number
	--- A table containing the HTTP response headers returned by the server, represented as key-value pairs.
	read Headers: { [string]: string }
	--- The response payload returned by the server as a string.
	read Body: string
	--- The response payload returned by the server as a buffer.
	read Buffer: buffer
end

--- A collection of Input Buttons
declare extern type InputButtonCollection with
    --- Adds a new input button.
	function AddButton(self, btn: InputButton)
	--- Removes existing input button.
	function RemoveButton(self, btn: InputButton)
	--- Gets all input buttons.
	function GetButtons(self): { InputButton }
end

--- Base class for input action
declare extern type InputAction with
end

--- InputActionVector2 is a class that represents input action of Vector2 type.
declare extern type InputActionVector2 extends InputAction with
    --- Collection of up inputs.
	Up: InputButtonCollection
	--- Collection of down inputs.
	Down: InputButtonCollection
	--- Collection of left inputs.
	Left: InputButtonCollection
	--- Collection of right inputs.
	Right: InputButtonCollection
	--- The value of this input
	read Value: Vector2
end

--- InputActionButton is a class that represents input action of button type.
declare extern type InputActionButton extends InputAction with
    --- Collection of button inputs.
	Buttons: InputButtonCollection
	--- Returns true if any of the buttons in the collection is currently being pressed.
	IsPressed: boolean
	--- Returns the current analog input of the button.
	Weight: number
	--- Fires when this button has been pressed
	read Pressed: PTSignal
	--- Fires when this button has been released
	read Released: PTSignal
end

--- InputActionAxis is a class that represents input action of axis type.
declare extern type InputActionAxis extends InputAction with
    --- Collection of negative inputs
	Negative: InputButtonCollection
	--- Collection of positive inputs
	Positive: InputButtonCollection
	--- The value of the input
	read Value: number
end

--- InputButton is a class that represents a button KeyCode
declare extern type InputButton with
    --- Key code for this button
	KeyCode: KeyCode
	function __eq(self, b: InputButton): boolean
end

declare InputButton: {
	--- Creates a new button with this keycode.
	New: (() -> InputButton) & ((key: KeyCode) -> InputButton),
}

--- Represents a network message used for communication between clients and servers.
declare extern type NetMessage with
    --- Adds a string value to the message with the specified key.
	function AddString(self, key: string, value: string)
	--- Adds an integer value to the message with the specified key.
	function AddInt(self, key: string, value: number)
	--- Adds a boolean value to the message with the specified key.
	function AddBool(self, key: string, value: boolean)
	--- Adds a number value to the message with the specified key.
	function AddNumber(self, key: string, value: number)
	--- Adds a Vector2 value to the message with the specified key.
	function AddVector2(self, key: string, value: Vector2)
	--- Adds a Vector3 value to the message with the specified key.
	function AddVector3(self, key: string, value: Vector3)
	--- Adds a Color value to the message with the specified key.
	function AddColor(self, key: string, value: Color)
	--- Adds a Quaternion value to the message with the specified key.
	function AddQuaternion(self, key: string, value: Quaternion)
	--- Adds a Variant value to the message with the specified key.
	function AddVariant(self, key: string, value: Variant)
	--- Adds an Instance value to the message with the specified key.
	function AddInstance(self, key: string, value: Instance)
	--- Adds an Buffer value to the message with the specified key.
	function AddBuffer(self, key: string, buffer: buffer)
	--- Gets a string value from the message with the specified key.
	function GetString(self, key: string): string
	--- Gets an integer value from the message with the specified key.
	function GetInt(self, key: string): number?
	--- Gets a number value from the message with the specified key.
	function GetNumber(self, key: string): number?
	--- Gets a boolean value from the message with the specified key.
	function GetBool(self, key: string): boolean?
	--- Gets a Vector2 value from the message with the specified key.
	function GetVector2(self, key: string): Vector2?
	--- Gets a Vector3 value from the message with the specified key.
	function GetVector3(self, key: string): Vector3?
	--- Gets a Color value from the message with the specified key.
	function GetColor(self, key: string): Color?
	--- Gets a Quaternion value from the message with the specified key.
	function GetQuaternion(self, key: string): Quaternion?
	--- Gets a Variant value from the message with the specified key.
	function GetVariant(self, key: string): Variant?
	--- Gets an Instance value from the message with the specified key.
	function GetInstance(self, key: string): Instance
	--- Gets an Buffer value from the message with the specified key.
	function GetBuffer(self, key: string): buffer
end

--- Represents a network message used for communication between clients and servers.
declare NetMessage: {
	--- Creates a new NetMessage instance.
	New: () -> NetMessage,
}

--- NewServerRequestData represents the request data for a new server instance, to be used with WorldsService.
declare extern type NewServerRequestData with
    --- Target world path.
	WorldPath: string
	--- How much player slot should the new server allocates for.
	MaxPlayers: number
end

--- NewServerRequestData represents the request data for a new server instance, to be used with WorldsService.
declare NewServerRequestData: {
	--- Creates a new `NewServerRequestData`
	New: () -> NewServerRequestData,
}

--- NumberRange is a data type that represents a range between two numbers, defined by a minimum and maximum value.
declare extern type NumberRange with
    --- Determines the minimum value of the range.
	Min: number
	--- Determines the maximum value of the range.
	Max: number
	--- Linearly interpolates between the minimum and maximum values of the range based on the parameter t, which is typically between 0 and 1.
	function Lerp(self, t: number): number
end

--- NumberRange is a data type that represents a range between two numbers, defined by a minimum and maximum value.
declare NumberRange: {
	--- Creates a new NumberRange object with the specified minimum and maximum values.
	New: (from: number, to: number) -> NumberRange,
}

--- Number series is a data type that represents a collection of numbers and points.
declare extern type NumberSeries with
    --- Returns the point count of this number series.
	read PointCount: number
	--- Clear this NumberSeries
	function Clear(self)
	--- Sets the value at the specified point in the number series.
	function SetValue(self, point: number, value: number)
	--- Removes the point at the specified index from the number series.
	function RemovePoint(self, point: number)
	--- Get all offsets
	function GetOffsets(self): { number }
	--- Get all numbers
	function GetValues(self): { number }
	--- Sets the offset at the specified point in the number series.
	function SetOffset(self, point: number, offset: number)
	--- Gets the value at the specified point in the number series.
	function GetValue(self, point: number): number
	--- Gets the offset at the specified point in the number series.
	function GetOffset(self, point: number): number
	--- Add number point to the series with an offset.
	function AddPoint(self, offset: number, value: number): number
	--- Interpolates between numbers in the series based on the parameter t.
	function Lerp(self, t: number): number
end

--- Number series is a data type that represents a collection of numbers and points.
declare NumberSeries: {
	--- Creates a number series from a range.
	New: (() -> NumberSeries) & ((min: number, max: number) -> NumberSeries),
}

--- ShadowLayer represents a shadow placed behind a UI element.
declare extern type ShadowLayer with
    --- The color of the shadow.
	Color: Color
	--- The offset of the shadow.
	Offset: Vector2
	--- Determines how much the shadow is blurred.
	Radius: number
	--- Determines how big the shadow is.
	Spread: number
	--- Determines how the shadow is blended.
	BlendMode: BlendMode
end

--- ShadowLayer represents a shadow placed behind a UI element.
declare ShadowLayer: {
	New: () -> ShadowLayer,
}

--- UIScale is a measurement made from an offset in pixels and a scale based off it's size.
declare extern type UIScale with
    --- The offset in pixels.
	Offset: number
	--- The scale relative to the parent size.
	Scale: number
	--- Calculates the pixel size of the UIScale.
	function Compute(self, parentSize: number): number
end

--- CreatorService is the class that manages the creator. This class is only available in the creator.
declare extern type CreatorService with
    --- Returns true if local test is active
	read LocalTestActive: boolean
	--- Fires when local testing starts
	read LocalTestStarted: PTSignal
	--- Fires when local testing ends
	read LocalTestStopped: PTSignal
end

--- CreatorService is the class that manages the creator. This class is only available in the creator.
declare CreatorService: {
	--- @readonly
	--- The interface
	Interface: CreatorInterface,
	--- @readonly
	--- Current active game
	CurrentGame: World,
}

--- CreatorInterface represent the user interface of the creator. This class is only available in the creator.
declare extern type CreatorInterface with
    --- Returns the target tool mode
	read ToolMode: CreatorToolMode
    --- Returns the target part color
	read TargetPartColor: Color
	--- Returns the target part material
	read TargetPartMaterial: PartMaterial
	--- Returns whenever the move snapping is enabled by the user
	read MoveSnapEnabled: boolean
	--- Returns the move snapping value
	read MoveSnapping: number
	--- Returns the move snapping value defined by the user
	read UserMoveSnapping: number
	--- Returns whenever the rotate snapping is enabled by the user
	read RotateSnapEnabled: boolean
	--- Returns the rotate snapping value
	read RotateSnapping: number
	--- Returns the rotate snapping value defined by the user
	read UserRotateSnapping: number
end

--- RayResult is a data type that contains data about a raycast result.
declare extern type RayResult with
    --- The origin point of the ray.
	Origin: Vector3
	--- The direction vector of the ray.
	Direction: Vector3
	--- The position where the ray hit an object.
	Position: Vector3
	--- The surface normal at the point where the ray hit.
	Normal: Vector3
	--- The distance from the ray's origin to the hit point.
	Distance: number
	--- The instance that was hit by the ray.
	Instance: Instance
end

--- MeshAnimationInfo contains the animation information for meshes.
declare extern type MeshAnimationInfo with
    --- The name of this animation
	Name: string
	--- The length of this animation
	Length: number
	--- Indicates the playing state of this animation.
	IsPlaying: boolean
end

--- An object that represents tween
declare extern type TweenObject with
    --- Determines if this tween is looped
	Looped: boolean
	--- Determines if this tween will run all the tweens in parallel
	Parallel: boolean
	--- Determines the speed scale of this tween
	SpeedScale: number
	--- Determines the tween direction.
	Direction: TweenDirection
	--- Determines the tween transition.
	Transition: TweenTransition
	--- Returns whether or not this tween is running
	read IsRunning: boolean
	--- Returns the elapsed time of this tween
	read ElapsedTime: number
	--- Fires when this tween has finished
	read Finished: PTSignal
	--- Fires when this tween has been canceled
	read Canceled: PTSignal
	--- Set the direction of this tween. This function returns a `TweenObject` which means you can stack it with other functions.
	function SetDirection(self, dir: TweenDirection): TweenObject
	--- Set the transition of this tween. This function returns a `TweenObject` which means you can stack it with other functions.
	function SetTrans(self, trans: TweenTransition): TweenObject
	--- Tweens the position of a Dynamic.
	function TweenPosition(self, target: Dynamic, destination: Vector3, time: number)
	--- Tweens the rotation of a Dynamic.
	function TweenRotation(self, target: Dynamic, destination: Vector3, time: number)
    --- Tweens the size of a Dynamic.
	function TweenSize(self, target: Dynamic, destination: Vector3, time: number)
	--- Tweens a color between two specified values.
	function TweenColor(self, from: Color, to: Color, time: number, callback: (val: Color) -> ())
	--- Tweens a number between two specified values.
	function TweenNumber(self, from: number, to: number, time: number, callback: (val: number) -> ())
	--- Tweens a Vector2 between two specified values.
	function TweenVector2(self, from: Vector2, to: Vector2, time: number, callback: (val: Vector2) -> ())
	--- Tweens a Vector3 between two specified values.
	function TweenVector3(self, from: Vector3, to: Vector3, time: number, callback: (Vector3) -> ())
	--- Tweens a Quaternion between two specified values.
	function TweenQuaternion(self, from: Quaternion, to: Quaternion, time: number, callback: (val: Quaternion) -> ())
	--- Play this tween
	function Play(self)
	--- Pause this tween
	function Pause(self)
	--- Stop this tween
	function Stop(self)
    --- Creates a delay in the tween.
	function Interval(self, sec: number)
	--- Chain a tween if parallel is set to true
	function Chain(self): TweenObject
	--- Cancel this tween
	function Cancel(self, callFinished: boolean?)
end

--- AddonObject represents an addon in the creator. This object serves as the main interface for addon developers to interact with the addon system.
declare extern type AddonObject with
    --- The identifier for this addon.
	read Identifier: string
	--- The display name of the addon. This name will appear in the tools menu.
	AddonName: string
	--- Determines the addon icon.
	AddonIcon: PTImageAsset
	--- Fires when cleanup has been requested by the creator, this is usually fired when updating the addon.
	read CleanupReceived: PTSignal
	--- Create a new tool item with text.
	function CreateToolItem(self, txt: string): AddonToolItem
end

--- AddonObject represents an addon in the creator. This object serves as the main interface for addon developers to interact with the addon system.
declare AddonObject: {
	--- Prompt the user to request for permissions
	RequestPermissions: (perms: { AddonPermission }) -> (),
}

--- AddonToolItem represents a tool item in the tools menu of the addon.
declare extern type AddonToolItem with
    --- Fires when this tool item has been pressed
	read Pressed: PTSignal
end

