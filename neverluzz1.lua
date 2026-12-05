-- // Neverlos:by d1fy — FULL COMPLETE SCRIPT (No Key System + Screenshot GUI & Watermark + Fixed Config System + All Features)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local InsertService = game:GetService("InsertService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

for _, name in ipairs({
	"NeverlosByD1fy_FullGui",
	"NeverlosByD1fy_VisualGui",
	"NeverlosByD1fy_Gui",
	"NL_Komaru_Replica",
	"DofiMenuGui"
}) do
	local old = playerGui:FindFirstChild(name)
	if old then old:Destroy() end
end

local oldFolder = Workspace:FindFirstChild("Neverlos_WorldVisuals")
if oldFolder then oldFolder:Destroy() end

local BRAND_NAME = "komaru.cc"
local CUSTOM_MODEL_ASSET_ID = 116926833176436

local ColorPresets = {
	["Red"]     = Color3.fromRGB(255, 65, 85),
	["Accent"]  = Color3.fromRGB(165, 200, 255),
	["Blue"]    = Color3.fromRGB(65, 145, 255),
	["Cyan"]    = Color3.fromRGB(80, 230, 255),
	["Purple"]  = Color3.fromRGB(185, 125, 255),
	["Green"]   = Color3.fromRGB(90, 240, 150),
	["Gold"]    = Color3.fromRGB(255, 205, 85),
	["White"]   = Color3.fromRGB(245, 248, 255),
	["Rainbow"] = "RAINBOW"
}
local ColorOrder = {"Red", "Accent", "Blue", "Cyan", "Purple", "Green", "Gold", "White", "Rainbow"}

local SkyboxThemes = {
	["Night Blue"] = {
		Top = Color3.fromRGB(12, 24, 58),
		Mid = Color3.fromRGB(24, 58, 128),
		Bot = Color3.fromRGB(10, 14, 26),
		Sun = Color3.fromRGB(150, 205, 255)
	},
	["Crimson Void"] = {
		Top = Color3.fromRGB(38, 8, 18),
		Mid = Color3.fromRGB(115, 20, 42),
		Bot = Color3.fromRGB(18, 6, 12),
		Sun = Color3.fromRGB(255, 95, 125)
	},
	["Cyber Cyan"] = {
		Top = Color3.fromRGB(8, 36, 52),
		Mid = Color3.fromRGB(16, 108, 136),
		Bot = Color3.fromRGB(8, 18, 28),
		Sun = Color3.fromRGB(110, 245, 255)
	},
	["Violet Nebula"] = {
		Top = Color3.fromRGB(26, 10, 54),
		Mid = Color3.fromRGB(86, 36, 145),
		Bot = Color3.fromRGB(14, 8, 28),
		Sun = Color3.fromRGB(210, 155, 255)
	}
}
local SkyboxOrder = {"Night Blue", "Crimson Void", "Cyber Cyan", "Violet Nebula"}

local KillSoundIds = {
	["Sparkle"] = "rbxassetid://5654075071",
	["Rust headshot"] = "rbxassetid://4764109000"
}
local KillSoundOrder = {"Sparkle", "Rust headshot"}

local State = {
	MenuVisible = true,
	AccentColor = Color3.fromRGB(165, 200, 255),
	CurrentTab = "Настройки",
	ConfigNameInput = "default",
	SelectedConfig = "default",
	MenuScaleName = "250%",
	ProfileName = BRAND_NAME,
	AvatarStyle = "black",
	RainbowESP = false,

	-- Target HUD
	TargetHudEnable = true,

	-- Наводка + FOV
	AimbotEnabled = false,
	SilentAimEnabled = false,
	TeamCheck = true,
	WallCheck = true,
	AimBone = "Head",
	ShowFOV = true,
	DynamicFOV = true,
	FovColor = "Red",
	AimFOV = 130,
	Smoothness = 6,
	MaxDistance = 800,

	-- Custom Crosshair + nL.cc label
	CrosshairEnable = false,
	CrosshairLength = 12,
	CrosshairSpinSpeed = 90,
	CrosshairLabelSize = 22,

	-- Custom Model (ID: 116926833176436)
	CustomModelEnable = false,
	CustomModelLocal = true,
	CustomModelPeople = true,
	CustomModelScale = 100,
	CustomModelSpin = true,
	CustomModelColor = "Accent",

	-- Мир: окрас карты + 3D снежинки + World Particles + Fullbright + туман + Custom Skybox
	MapTintEnable = false,
	MapTintColor = "Blue",
	MapTintStrength = 35,

	Snow3DEnable = false,
	Snow3DRadius = 26,
	Snow3DColor = "White",

	WorldParticlesEnable = false,
	WorldParticlesRadius = 24,
	WorldParticlesColor = "Cyan",

	FullbrightEnable = false,

	CustomFogEnable = false,
	FogColor = "Blue",
	FogStart = 20,
	FogDensity = 65,

	CustomSkyboxEnable = false,
	SkyboxTheme = "Night Blue",

	-- ESP: прокачанный Instance.new ESP + Offscreen Arrows + Target Lock Marker + Target Dot
	EspTeamCheck = true,
	EspGlow = true,
	EspGradient = true,
	BoxESP = false,
	HealthBar = false,
	Snaplines = false,
	Nicknames = false,
	EspDistance = true,
	EspAvatar = false,
	OffscreenArrowsEnable = false,
	OffscreenArrowColor = "Red",
	TargetLockMarkerEnable = false,
	TargetLockColor = "Cyan",
	TargetDotEnable = false,
	TargetDotColor = "Red",

	-- Визуал: 3D полоса снизу по ходьбе
	WalkStrip3DEnable = false,
	WalkStrip3DStyle = "Ribbon",
	WalkStrip3DColor = "Cyan",

	-- Визуал: Jump Circle (только ободок по краям)
	JumpCircleEnable = false,
	JumpCircleStyle = "Ring",
	JumpCircleColor = "Cyan",

	-- Визуал: China Hat (без палки, кастомный размер и цвет)
	ChinaHatEnable = false,
	ChinaHatLocal = true,
	ChinaHatPeople = true,
	ChinaHatSize = 12,
	ChinaHatColor = "Purple",

	-- Визуал: 3D Trail
	TrailEnable = false,
	TrailLocal = true,
	TrailPeople = true,
	TrailColor = "Blue",

	-- Визуал: Chams (Highlight 100% заливка, БЕЗ обводки)
	ChamsEnable = false,
	ChamsLocal = false,
	ChamsPeople = true,
	ChamsColor = "Red",

	-- Визуал: 3D Tracer при выстреле
	Tracer3DEnable = false,
	Tracer3DColor = "Cyan",

	-- Визуал: 3D Particle хлопушка при убийстве (только за твои убийства)
	KillParticleEnable = false,
	KillParticleStyle = "Confetti",
	KillParticleColor = "Gold",

	-- Визуал: Kill Sound (только за твои убийства)
	KillSoundEnable = false,
	KillSoundName = "Sparkle",
	KillSoundVolume = 85,

	-- Визуал: нижний 2D след
	Bottom2DEnable = false,
	Bottom2DStyle = "Ribbon",
	Bottom2DLength = 18,
	Bottom2DColor = "Cyan",

	-- Движение: Custom FOV + CFrame Stretch + SpinBot + SpeedHack + 3rd Person + Auto Jump + Auto Strafe + Noclip
	CustomFovEnable = false,
	CameraFovValue = 95,
	CFrameStretchEnable = false,
	CFrameStretchMode = "Wide",
	CFrameStretchAmount = 18,
	SpinEnabled = false,
	SpinSpeed = 25,
	SpeedEnabled = false,
	WalkSpeed = 36,
	ThirdPerson = false,
	ThirdPersonDist = 11,
	ThirdPersonSmooth = 8,
	AutoJumpEnable = false,
	AutoStrafeEnable = false,
	AutoStrafeSpeed = 14,
	NoclipEnable = false
}

local BindableFeatures = {
	{key = "AimbotEnabled", label = "Aimbot"},
	{key = "SilentAimEnabled", label = "Silent Aim"},
	{key = "TeamCheck", label = "TeamCheck"},
	{key = "WallCheck", label = "WallCheck"},
	{key = "MapTintEnable", label = "Map Tint"},
	{key = "Snow3DEnable", label = "3D Round Snow"},
	{key = "WorldParticlesEnable", label = "World Particles"},
	{key = "FullbrightEnable", label = "Fullbright"},
	{key = "CustomFogEnable", label = "Custom Fog"},
	{key = "CustomSkyboxEnable", label = "Custom Skybox"},
	{key = "CustomFovEnable", label = "Custom FOV"},
	{key = "CFrameStretchEnable", label = "CFrame Stretch"},
	{key = "SpinEnabled", label = "SpinBot"},
	{key = "SpeedEnabled", label = "SpeedHack"},
	{key = "ThirdPerson", label = "3rd Person"},
	{key = "AutoJumpEnable", label = "Auto Jump"},
	{key = "AutoStrafeEnable", label = "Auto Strafe"},
	{key = "NoclipEnable", label = "Noclip"}
}

local BoundKeys = {
	["AimbotEnabled"] = false,
	["SilentAimEnabled"] = false,
	["AutoJumpEnable"] = false,
	["AutoStrafeEnable"] = false,
	["NoclipEnable"] = false
}

local function SnapshotState()
	local snap = {}
	for k, v in pairs(State) do
		if type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
			snap[k] = v
		end
	end
	snap.AccentR = math.floor(State.AccentColor.R * 255 + 0.5)
	snap.AccentG = math.floor(State.AccentColor.G * 255 + 0.5)
	snap.AccentB = math.floor(State.AccentColor.B * 255 + 0.5)
	return snap
end

local ConfigStorage = {
	["default"] = SnapshotState()
}

local function ResolveColor(name, offset)
	if name == "Rainbow" then
		return Color3.fromHSV(((tick() * 0.25) + (offset or 0)) % 1, 0.85, 1)
	end
	if name == "Accent" then
		return State.AccentColor
	end
	local c = ColorPresets[name]
	if typeof(c) == "Color3" then
		return c
	end
	return State.AccentColor
end

local C = {
	WmBg         = Color3.fromRGB(16, 23, 35),
	WinBg        = Color3.fromRGB(20, 22, 27),
	WinTrans     = 0.04,
	SideBg       = Color3.fromRGB(23, 26, 33),
	SideTrans    = 0.04,
	RowBg        = Color3.fromRGB(26, 29, 37),
	RowTrans     = 0.72,
	RowHover     = Color3.fromRGB(36, 40, 51),
	ActiveTab    = Color3.fromRGB(45, 50, 62),
	DropBg       = Color3.fromRGB(32, 36, 46),
	SliderTrack  = Color3.fromRGB(46, 51, 65),
	Border       = Color3.fromRGB(58, 64, 79),
	Line         = Color3.fromRGB(41, 45, 56),
	Text         = Color3.fromRGB(238, 242, 250),
	Dim          = Color3.fromRGB(132, 140, 158),
	Sec          = Color3.fromRGB(102, 109, 126),
	OffPill      = Color3.fromRGB(54, 59, 73),
	KeyBg        = Color3.fromRGB(9, 13, 22),
	KeyCard      = Color3.fromRGB(15, 21, 34),
	KeyBlue      = Color3.fromRGB(46, 132, 255)
}

local AccentTargets = {}
local function BindAccent(inst, prop)
	table.insert(AccentTargets, {inst = inst, prop = prop})
	inst[prop] = State.AccentColor
end

local function SetAccent(col)
	if typeof(col) ~= "Color3" then return end
	State.AccentColor = col
	for _, item in ipairs(AccentTargets) do
		if item.inst and item.inst.Parent then
			item.inst[item.prop] = col
		end
	end
end

local function MakeDraggable(handle, target)
	local dragging = false
	local dragInput, dragStart, startPos

	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = target.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	handle.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and input == dragInput then
			local delta = input.Position - dragStart
			target.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "NeverlosByD1fy_FullGui"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.IgnoreGuiInset = true
Gui.Parent = playerGui

local EspLayer = Instance.new("Folder")
EspLayer.Name = "InstanceEspLayer"
EspLayer.Parent = Gui

local Bottom2DLayer = Instance.new("Frame")
Bottom2DLayer.Name = "Bottom2DTrailLayer"
Bottom2DLayer.Size = UDim2.new(1, 0, 1, 0)
Bottom2DLayer.BackgroundTransparency = 1
Bottom2DLayer.ZIndex = 2
Bottom2DLayer.Parent = Gui

local WorldVisualsFolder = Instance.new("Folder")
WorldVisualsFolder.Name = "Neverlos_WorldVisuals"
WorldVisualsFolder.Parent = Workspace

-- ============================================================================
-- 1. ВАТЕРМАРКА КАК НА СКРИНШОТЕ (NL | komaru.cc | 60 FPS | 04:35)
-- ============================================================================
local Watermark = Instance.new("Frame")
Watermark.Name = "Watermark"
Watermark.Size = UDim2.new(0, 266, 0, 22)
Watermark.Position = UDim2.new(0, 12, 0, 14)
Watermark.BackgroundColor3 = C.WmBg
Watermark.BackgroundTransparency = 0.12
Watermark.BorderSizePixel = 0
Watermark.Active = true
Watermark.ZIndex = 30
Watermark.Parent = Gui

Instance.new("UICorner", Watermark).CornerRadius = UDim.new(0, 5)
local WmStroke = Instance.new("UIStroke", Watermark)
WmStroke.Color = Color3.fromRGB(44, 62, 88)
WmStroke.Thickness = 0.75
WmStroke.Transparency = 0.4

local WmNl = Instance.new("TextLabel")
WmNl.Size = UDim2.new(0, 18, 1, 0)
WmNl.Position = UDim2.new(0, 7, 0, 0)
WmNl.BackgroundTransparency = 1
WmNl.Text = "NL"
WmNl.TextColor3 = Color3.fromRGB(124, 190, 255)
WmNl.TextSize = 10.5
WmNl.Font = Enum.Font.GothamBlack
WmNl.ZIndex = 31
WmNl.Parent = Watermark

local WmUserIco = Instance.new("Frame")
WmUserIco.Size = UDim2.new(0, 10, 0, 10)
WmUserIco.Position = UDim2.new(0, 27, 0.5, -5)
WmUserIco.BackgroundTransparency = 1
WmUserIco.Parent = Watermark

local WmHead = Instance.new("Frame")
WmHead.Size = UDim2.new(0, 4, 0, 4)
WmHead.Position = UDim2.new(0.5, -2, 0, 1)
WmHead.BackgroundColor3 = Color3.fromRGB(168, 184, 208)
WmHead.BorderSizePixel = 0
WmHead.Parent = WmUserIco
Instance.new("UICorner", WmHead).CornerRadius = UDim.new(1, 0)

local WmBody = Instance.new("Frame")
WmBody.Size = UDim2.new(0, 8, 0, 3.5)
WmBody.Position = UDim2.new(0.5, -4, 0, 5.5)
WmBody.BackgroundColor3 = Color3.fromRGB(168, 184, 208)
WmBody.BorderSizePixel = 0
WmBody.Parent = WmUserIco
Instance.new("UICorner", WmBody).CornerRadius = UDim.new(0, 2)

local WmName = Instance.new("TextLabel")
WmName.Size = UDim2.new(0, 62, 1, 0)
WmName.Position = UDim2.new(0, 40, 0, 0)
WmName.BackgroundTransparency = 1
WmName.Text = State.ProfileName
WmName.TextColor3 = C.Text
WmName.TextSize = 9.5
WmName.Font = Enum.Font.GothamMedium
WmName.TextXAlignment = Enum.TextXAlignment.Left
WmName.TextTruncate = Enum.TextTruncate.AtEnd
WmName.Parent = Watermark

local WmBars = Instance.new("Frame")
WmBars.Size = UDim2.new(0, 10, 0, 10)
WmBars.Position = UDim2.new(0, 105, 0.5, -5)
WmBars.BackgroundTransparency = 1
WmBars.Parent = Watermark

for i = 1, 3 do
	local b = Instance.new("Frame")
	b.Size = UDim2.new(0, 2, 0, 2.5 + i * 2)
	b.Position = UDim2.new(0, (i - 1) * 3.5, 1, -(2.5 + i * 2))
	b.BackgroundColor3 = Color3.fromRGB(168, 184, 208)
	b.BorderSizePixel = 0
	b.Parent = WmBars
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 1)
end

local WmFps = Instance.new("TextLabel")
WmFps.Size = UDim2.new(0, 40, 1, 0)
WmFps.Position = UDim2.new(0, 118, 0, 0)
WmFps.BackgroundTransparency = 1
WmFps.Text = "60 FPS"
WmFps.TextColor3 = C.Text
WmFps.TextSize = 9.5
WmFps.Font = Enum.Font.GothamMedium
WmFps.TextXAlignment = Enum.TextXAlignment.Left
WmFps.Parent = Watermark

local WmClock = Instance.new("Frame")
WmClock.Size = UDim2.new(0, 10, 0, 10)
WmClock.Position = UDim2.new(0, 159, 0.5, -5)
WmClock.BackgroundColor3 = Color3.fromRGB(168, 184, 208)
WmClock.BorderSizePixel = 0
WmClock.Parent = Watermark
Instance.new("UICorner", WmClock).CornerRadius = UDim.new(1, 0)

local WmHandV = Instance.new("Frame")
WmHandV.Size = UDim2.new(0, 1.5, 0, 3.5)
WmHandV.Position = UDim2.new(0.5, -0.75, 0, 1.5)
WmHandV.BackgroundColor3 = C.WmBg
WmHandV.BorderSizePixel = 0
WmHandV.Parent = WmClock

local WmHandH = Instance.new("Frame")
WmHandH.Size = UDim2.new(0, 3, 0, 1.5)
WmHandH.Position = UDim2.new(0.5, 0, 0.5, -0.75)
WmHandH.BackgroundColor3 = C.WmBg
WmHandH.BorderSizePixel = 0
WmHandH.Parent = WmClock

local WmTime = Instance.new("TextLabel")
WmTime.Size = UDim2.new(0, 34, 1, 0)
WmTime.Position = UDim2.new(0, 172, 0, 0)
WmTime.BackgroundTransparency = 1
WmTime.Text = os.date("%H:%M")
WmTime.TextColor3 = C.Text
WmTime.TextSize = 9.5
WmTime.Font = Enum.Font.GothamMedium
WmTime.TextXAlignment = Enum.TextXAlignment.Left
WmTime.Parent = Watermark

local WmCollapse = Instance.new("TextButton")
WmCollapse.Size = UDim2.new(0, 40, 0, 14)
WmCollapse.Position = UDim2.new(1, -44, 0.5, -7)
WmCollapse.BackgroundColor3 = Color3.fromRGB(27, 35, 50)
WmCollapse.BackgroundTransparency = 0.12
WmCollapse.Text = "HIDE"
WmCollapse.TextColor3 = C.Text
WmCollapse.TextSize = 8
WmCollapse.Font = Enum.Font.GothamBold
WmCollapse.Parent = Watermark
Instance.new("UICorner", WmCollapse).CornerRadius = UDim.new(0, 4)

MakeDraggable(Watermark, Watermark)

local frames = 0
local lastTime = tick()
RunService.RenderStepped:Connect(function()
	frames += 1
	local now = tick()
	if now - lastTime >= 0.5 then
		local fps = math.floor(frames / (now - lastTime) + 0.5)
		WmFps.Text = tostring(fps) .. " FPS"
		WmTime.Text = os.date("%H:%M")
		frames = 0
		lastTime = now
	end
end)

-- ============================================================================
-- 2. ПЕРЕТАСКИВАЕМЫЙ BINDS БАР
-- ============================================================================
local BindsBar = Instance.new("Frame")
BindsBar.Name = "NeverlosBindsBar"
BindsBar.Size = UDim2.new(0, 168, 0, 30)
BindsBar.Position = UDim2.new(0, 14, 0, 236)
BindsBar.BackgroundColor3 = Color3.fromRGB(11, 15, 25)
BindsBar.BackgroundTransparency = 0.08
BindsBar.BorderSizePixel = 0
BindsBar.Active = true
BindsBar.Visible = false
BindsBar.ZIndex = 23
BindsBar.Parent = Gui
Instance.new("UICorner", BindsBar).CornerRadius = UDim.new(0, 8)

local BbStroke = Instance.new("UIStroke", BindsBar)
BbStroke.Color = Color3.fromRGB(75, 155, 255)
BbStroke.Thickness = 1.25
BbStroke.Transparency = 0.25

local BbAccentStrip = Instance.new("Frame")
BbAccentStrip.Size = UDim2.new(1, -16, 0, 2)
BbAccentStrip.Position = UDim2.new(0, 8, 0, 2)
BbAccentStrip.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BbAccentStrip.BorderSizePixel = 0
BbAccentStrip.ZIndex = 24
BbAccentStrip.Parent = BindsBar
Instance.new("UICorner", BbAccentStrip).CornerRadius = UDim.new(1, 0)

local BbStripGrad = Instance.new("UIGradient", BbAccentStrip)
BbStripGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(65, 165, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(130, 235, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(175, 115, 255))
})

local BbHeader = Instance.new("Frame")
BbHeader.Size = UDim2.new(1, 0, 0, 24)
BbHeader.Position = UDim2.new(0, 0, 0, 2)
BbHeader.BackgroundTransparency = 1
BbHeader.Parent = BindsBar
MakeDraggable(BbHeader, BindsBar)

local BbDot = Instance.new("Frame")
BbDot.Size = UDim2.new(0, 6, 0, 6)
BbDot.Position = UDim2.new(0, 10, 0.5, -3)
BbDot.BackgroundColor3 = Color3.fromRGB(95, 195, 255)
BbDot.BorderSizePixel = 0
BbDot.ZIndex = 24
BbDot.Parent = BbHeader
Instance.new("UICorner", BbDot).CornerRadius = UDim.new(1, 0)

local BbTitle = Instance.new("TextLabel")
BbTitle.Size = UDim2.new(1, -26, 1, 0)
BbTitle.Position = UDim2.new(0, 21, 0, 0)
BbTitle.BackgroundTransparency = 1
BbTitle.Text = "BINDS"
BbTitle.TextColor3 = Color3.fromRGB(235, 245, 255)
BbTitle.TextSize = 9.5
BbTitle.Font = Enum.Font.GothamBlack
BbTitle.TextXAlignment = Enum.TextXAlignment.Left
BbTitle.ZIndex = 24
BbTitle.Parent = BbHeader

local BbList = Instance.new("Frame")
BbList.Size = UDim2.new(1, -12, 1, -30)
BbList.Position = UDim2.new(0, 6, 0, 27)
BbList.BackgroundTransparency = 1
BbList.ZIndex = 24
BbList.Parent = BindsBar

local BbLayout = Instance.new("UIListLayout", BbList)
BbLayout.Padding = UDim.new(0, 4)
BbLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- ============================================================================
-- 3. ПЕРЕТАСКИВАЕМЫЙ TARGET HUD + TARGET LOCK MARKER + TARGET DOT + OFFSCREEN ARROWS
-- ============================================================================
local TargetHud = Instance.new("Frame")
TargetHud.Name = "NeverlosTargetHUD"
TargetHud.Size = UDim2.new(0, 186, 0, 56)
TargetHud.Position = UDim2.new(0.5, -93, 0, 56)
TargetHud.BackgroundColor3 = C.KeyBg
TargetHud.BackgroundTransparency = 0.08
TargetHud.BorderSizePixel = 0
TargetHud.Active = true
TargetHud.Visible = false
TargetHud.ZIndex = 24
TargetHud.Parent = Gui
Instance.new("UICorner", TargetHud).CornerRadius = UDim.new(0, 6)

local ThStroke = Instance.new("UIStroke", TargetHud)
ThStroke.Color = C.KeyBlue
ThStroke.Thickness = 1.2
ThStroke.Transparency = 0.2

local ThTopLine = Instance.new("Frame")
ThTopLine.Size = UDim2.new(1, 0, 0, 2)
ThTopLine.Position = UDim2.new(0, 0, 0, 0)
ThTopLine.BackgroundColor3 = C.KeyBlue
ThTopLine.BorderSizePixel = 0
ThTopLine.ZIndex = 25
ThTopLine.Parent = TargetHud
BindAccent(ThTopLine, "BackgroundColor3")

MakeDraggable(TargetHud, TargetHud)

local ThAvatar = Instance.new("ImageLabel")
ThAvatar.Size = UDim2.new(0, 34, 0, 34)
ThAvatar.Position = UDim2.new(0, 9, 0.5, -16)
ThAvatar.BackgroundColor3 = C.KeyCard
ThAvatar.BorderSizePixel = 0
ThAvatar.ZIndex = 25
ThAvatar.Parent = TargetHud
Instance.new("UICorner", ThAvatar).CornerRadius = UDim.new(0, 5)
local ThAvStroke = Instance.new("UIStroke", ThAvatar)
ThAvStroke.Color = C.KeyBlue
ThAvStroke.Thickness = 1
ThAvStroke.Transparency = 0.3

local ThName = Instance.new("TextLabel")
ThName.Size = UDim2.new(1, -54, 0, 14)
ThName.Position = UDim2.new(0, 49, 0, 8)
ThName.BackgroundTransparency = 1
ThName.Text = "Target"
ThName.TextColor3 = C.Text
ThName.TextSize = 10.5
ThName.Font = Enum.Font.GothamBold
ThName.TextXAlignment = Enum.TextXAlignment.Left
ThName.TextTruncate = Enum.TextTruncate.AtEnd
ThName.ZIndex = 25
ThName.Parent = TargetHud

local ThMeta = Instance.new("TextLabel")
ThMeta.Size = UDim2.new(1, -54, 0, 12)
ThMeta.Position = UDim2.new(0, 49, 0, 21)
ThMeta.BackgroundTransparency = 1
ThMeta.Text = "100 HP • 0m"
ThMeta.TextColor3 = Color3.fromRGB(130, 185, 255)
ThMeta.TextSize = 9
ThMeta.Font = Enum.Font.GothamMedium
ThMeta.TextXAlignment = Enum.TextXAlignment.Left
ThMeta.ZIndex = 25
ThMeta.Parent = TargetHud

local ThHpTrack = Instance.new("Frame")
ThHpTrack.Size = UDim2.new(1, -58, 0, 5)
ThHpTrack.Position = UDim2.new(0, 49, 0, 38)
ThHpTrack.BackgroundColor3 = C.KeyCard
ThHpTrack.BorderSizePixel = 0
ThHpTrack.ZIndex = 25
ThHpTrack.Parent = TargetHud
Instance.new("UICorner", ThHpTrack).CornerRadius = UDim.new(0, 2)

local ThHpFill = Instance.new("Frame")
ThHpFill.Size = UDim2.new(1, 0, 1, 0)
ThHpFill.BackgroundColor3 = C.KeyBlue
ThHpFill.BorderSizePixel = 0
ThHpFill.ZIndex = 26
ThHpFill.Parent = ThHpTrack
Instance.new("UICorner", ThHpFill).CornerRadius = UDim.new(0, 2)

local TargetLockMarker = Instance.new("Frame")
TargetLockMarker.Name = "TargetLockMarker"
TargetLockMarker.AnchorPoint = Vector2.new(0.5, 0.5)
TargetLockMarker.BackgroundColor3 = Color3.fromRGB(80, 230, 255)
TargetLockMarker.BackgroundTransparency = 0.92
TargetLockMarker.BorderSizePixel = 0
TargetLockMarker.Visible = false
TargetLockMarker.ZIndex = 3
TargetLockMarker.Parent = EspLayer
Instance.new("UICorner", TargetLockMarker).CornerRadius = UDim.new(0, 6)
local TargetLockStroke = Instance.new("UIStroke", TargetLockMarker)
TargetLockStroke.Thickness = 2
TargetLockStroke.Color = Color3.fromRGB(80, 230, 255)
TargetLockStroke.Transparency = 0.1

local TargetDotFrame = Instance.new("Frame")
TargetDotFrame.Name = "TargetBoneDot"
TargetDotFrame.AnchorPoint = Vector2.new(0.5, 0.5)
TargetDotFrame.Size = UDim2.new(0, 10, 0, 10)
TargetDotFrame.BackgroundColor3 = Color3.fromRGB(255, 65, 85)
TargetDotFrame.BorderSizePixel = 0
TargetDotFrame.Visible = false
TargetDotFrame.ZIndex = 4
TargetDotFrame.Parent = EspLayer
Instance.new("UICorner", TargetDotFrame).CornerRadius = UDim.new(1, 0)
local TargetDotStroke = Instance.new("UIStroke", TargetDotFrame)
TargetDotStroke.Thickness = 1.5
TargetDotStroke.Color = Color3.fromRGB(255, 255, 255)
TargetDotStroke.Transparency = 0.2

local OffscreenArrowPool = {}
local MAX_OFFSCREEN_ARROWS = 12
for i = 1, MAX_OFFSCREEN_ARROWS do
	local arr = Instance.new("TextLabel")
	arr.Name = "OffscreenArrow_" .. i
	arr.AnchorPoint = Vector2.new(0.5, 0.5)
	arr.Size = UDim2.new(0, 22, 0, 22)
	arr.BackgroundTransparency = 1
	arr.Text = ">"
	arr.TextColor3 = Color3.fromRGB(255, 65, 85)
	arr.TextStrokeColor3 = Color3.fromRGB(10, 12, 18)
	arr.TextStrokeTransparency = 0.15
	arr.TextSize = 18
	arr.Font = Enum.Font.GothamBlack
	arr.Visible = false
	arr.ZIndex = 3
	arr.Parent = EspLayer
	table.insert(OffscreenArrowPool, arr)
end

local AvatarCache = {}
local function GetCachedAvatar(plr)
	if AvatarCache[plr.UserId] then
		return AvatarCache[plr.UserId]
	end
	local ok, url = pcall(function()
		return Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
	end)
	if ok and url then
		AvatarCache[plr.UserId] = url
		return url
	end
	return ""
end

-- ============================================================================
-- 4. ОКНО МЕНЮ КАК НА СКРИНШОТЕ (ОТКРЫВАЕТСЯ СРАЗУ, БЕЗ КЛЮЧА)
-- ============================================================================
local MainWin = Instance.new("Frame")
MainWin.Name = "MainWin"
MainWin.Size = UDim2.new(0, 524, 0, 314)
MainWin.Position = UDim2.new(0.5, -262, 0.5, -157)
MainWin.BackgroundColor3 = C.WinBg
MainWin.BackgroundTransparency = C.WinTrans
MainWin.BorderSizePixel = 0
MainWin.ClipsDescendants = true
MainWin.Active = true
MainWin.Visible = true
MainWin.ZIndex = 10
MainWin.Parent = Gui

local WinScale = Instance.new("UIScale")
WinScale.Scale = 1
WinScale.Parent = MainWin

Instance.new("UICorner", MainWin).CornerRadius = UDim.new(0, 9)
local WinStroke = Instance.new("UIStroke", MainWin)
WinStroke.Color = C.Border
WinStroke.Transparency = 0.35
WinStroke.Thickness = 1

local function FitToScreen()
	local cam = Workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(854, 480)
	local ratioX = (vp.X - 24) / 524
	local ratioY = (vp.Y - 24) / 314
	WinScale.Scale = math.clamp(math.min(ratioX, ratioY, 1), 0.68, 1)
end
FitToScreen()
if Workspace.CurrentCamera then
	Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(FitToScreen)
end

WmCollapse.MouseButton1Click:Connect(function()
	State.MenuVisible = not State.MenuVisible
	MainWin.Visible = State.MenuVisible
	WmCollapse.Text = State.MenuVisible and "HIDE" or "SHOW"
end)

-- ============================================================================
-- 5. САЙДБАР + ВКЛАДКИ + КОМПОНЕНТЫ ИНТЕРФЕЙСА (ПО СКРИНШОТУ)
-- ============================================================================
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 134, 1, 0)
Sidebar.BackgroundColor3 = C.SideBg
Sidebar.BackgroundTransparency = C.SideTrans
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainWin

local SideBorder = Instance.new("Frame")
SideBorder.Size = UDim2.new(0, 1, 1, 0)
SideBorder.Position = UDim2.new(1, -1, 0, 0)
SideBorder.BackgroundColor3 = C.Line
SideBorder.BackgroundTransparency = 0.2
SideBorder.BorderSizePixel = 0
SideBorder.Parent = Sidebar

local SideTop = Instance.new("Frame")
SideTop.Size = UDim2.new(1, 0, 0, 36)
SideTop.BackgroundTransparency = 1
SideTop.Parent = Sidebar
MakeDraggable(SideTop, MainWin)

local Badge = Instance.new("Frame")
Badge.Size = UDim2.new(0, 18, 0, 18)
Badge.Position = UDim2.new(0, 10, 0.5, -9)
Badge.BackgroundColor3 = Color3.fromRGB(36, 118, 220)
Badge.BorderSizePixel = 0
Badge.Parent = SideTop
Instance.new("UICorner", Badge).CornerRadius = UDim.new(0, 4)

local BadgeLbl = Instance.new("TextLabel")
BadgeLbl.Size = UDim2.new(1, 0, 1, 0)
BadgeLbl.BackgroundTransparency = 1
BadgeLbl.Text = "K"
BadgeLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
BadgeLbl.TextSize = 11
BadgeLbl.Font = Enum.Font.GothamBlack
BadgeLbl.Parent = Badge

local SideTitle = Instance.new("TextLabel")
SideTitle.Size = UDim2.new(1, -36, 1, 0)
SideTitle.Position = UDim2.new(0, 33, 0, 0)
SideTitle.BackgroundTransparency = 1
SideTitle.Text = State.ProfileName
SideTitle.TextColor3 = C.Text
SideTitle.TextSize = 10.5
SideTitle.Font = Enum.Font.GothamBold
SideTitle.TextXAlignment = Enum.TextXAlignment.Left
SideTitle.TextTruncate = Enum.TextTruncate.AtEnd
SideTitle.Parent = SideTop

local TabsBox = Instance.new("ScrollingFrame")
TabsBox.Size = UDim2.new(1, -12, 1, -78)
TabsBox.Position = UDim2.new(0, 6, 0, 38)
TabsBox.BackgroundTransparency = 1
TabsBox.BorderSizePixel = 0
TabsBox.ScrollBarThickness = 2
TabsBox.ScrollBarImageColor3 = C.Border
TabsBox.CanvasSize = UDim2.new(0, 0, 0, 235)
TabsBox.Parent = Sidebar

local TabBtns = {}
local Pages = {}

local function BuildDetailedIcon(parent, kind, initialColor)
	local ic = Instance.new("Frame")
	ic.Size = UDim2.new(0, 14, 0, 14)
	ic.Position = UDim2.new(0, 7, 0.5, -7)
	ic.BackgroundTransparency = 1
	ic.Parent = parent

	local colorParts = {}
	local strokeParts = {}

	local function addFill(p, size, pos, rad)
		local f = Instance.new("Frame")
		f.Size = size
		f.Position = pos
		f.BackgroundColor3 = initialColor
		f.BorderSizePixel = 0
		f.Parent = p
		if rad then Instance.new("UICorner", f).CornerRadius = rad end
		table.insert(colorParts, f)
		return f
	end

	if kind == "aim" then
		local ring = Instance.new("Frame")
		ring.Size = UDim2.new(0, 10, 0, 10)
		ring.Position = UDim2.new(0.5, -5, 0.5, -5)
		ring.BackgroundTransparency = 1
		ring.Parent = ic
		Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
		local st = Instance.new("UIStroke", ring)
		st.Color = initialColor
		st.Thickness = 1.2
		table.insert(strokeParts, st)

		addFill(ic, UDim2.new(0, 2, 0, 2), UDim2.new(0.5, -1, 0.5, -1), UDim.new(1, 0))
		addFill(ic, UDim2.new(0, 1.5, 0, 3), UDim2.new(0.5, -0.75, 0, 0), nil)
		addFill(ic, UDim2.new(0, 1.5, 0, 3), UDim2.new(0.5, -0.75, 1, -3), nil)
		addFill(ic, UDim2.new(0, 3, 0, 1.5), UDim2.new(0, 0, 0.5, -0.75), nil)
		addFill(ic, UDim2.new(0, 3, 0, 1.5), UDim2.new(1, -3, 0.5, -0.75), nil)
	elseif kind == "visual" or kind == "esp" then
		local frame = addFill(ic, UDim2.new(0, 12, 0, 10), UDim2.new(0.5, -6, 0.5, -5), UDim.new(0, 2))
		local inner = Instance.new("Frame")
		inner.Size = UDim2.new(1, -2, 1, -2)
		inner.Position = UDim2.new(0, 1, 0, 1)
		inner.BackgroundColor3 = C.SideBg
		inner.BorderSizePixel = 0
		inner.Parent = frame
		Instance.new("UICorner", inner).CornerRadius = UDim.new(0, 1)

		addFill(inner, UDim2.new(0, 2.5, 0, 2.5), UDim2.new(0, 1.5, 0, 1.5), UDim.new(1, 0))
		addFill(inner, UDim2.new(0, 4, 0, 4), UDim2.new(0, 1.5, 1, -4), nil)
		addFill(inner, UDim2.new(0, 5, 0, 5.5), UDim2.new(0, 4.5, 1, -5.5), nil)
	elseif kind == "world" then
		local globe = Instance.new("Frame")
		globe.Size = UDim2.new(0, 11, 0, 11)
		globe.Position = UDim2.new(0.5, -5.5, 0.5, -5.5)
		globe.BackgroundTransparency = 1
		globe.Parent = ic
		Instance.new("UICorner", globe).CornerRadius = UDim.new(1, 0)
		local st = Instance.new("UIStroke", globe)
		st.Color = initialColor
		st.Thickness = 1.2
		table.insert(strokeParts, st)
		addFill(globe, UDim2.new(1, 0, 0, 1.5), UDim2.new(0, 0, 0.5, -0.75), nil)
		addFill(globe, UDim2.new(0, 1.5, 1, 0), UDim2.new(0.5, -0.75, 0, 0), nil)
	elseif kind == "misc" then
		addFill(ic, UDim2.new(0, 7, 0, 2.5), UDim2.new(0, 4, 0, 2), UDim.new(0, 1))
		addFill(ic, UDim2.new(0, 9, 0, 2.5), UDim2.new(0, 2.5, 0, 6), UDim.new(0, 1))
		addFill(ic, UDim2.new(0, 6, 0, 2.5), UDim2.new(0, 3, 0, 10), UDim.new(0, 1))
	elseif kind == "bind" then
		addFill(ic, UDim2.new(0, 10, 0, 2), UDim2.new(0.5, -5, 0, 3), UDim.new(0, 1))
		addFill(ic, UDim2.new(0, 10, 0, 2), UDim2.new(0.5, -5, 0, 9), UDim.new(0, 1))
		addFill(ic, UDim2.new(0, 2, 0, 10), UDim2.new(0, 4, 0.5, -5), UDim.new(0, 1))
		addFill(ic, UDim2.new(0, 2, 0, 10), UDim2.new(1, -6, 0.5, -5), UDim.new(0, 1))
	elseif kind == "settings" then
		local body = addFill(ic, UDim2.new(0, 11, 0, 11), UDim2.new(0.5, -5.5, 0.5, -5.5), UDim.new(0, 2))
		local shutter = Instance.new("Frame")
		shutter.Size = UDim2.new(0, 6, 0, 3)
		shutter.Position = UDim2.new(0.5, -3, 0, 1)
		shutter.BackgroundColor3 = C.SideBg
		shutter.BorderSizePixel = 0
		shutter.Parent = body
		local labelBox = Instance.new("Frame")
		labelBox.Size = UDim2.new(0, 7, 0, 4)
		labelBox.Position = UDim2.new(0.5, -3.5, 1, -4.5)
		labelBox.BackgroundColor3 = C.SideBg
		labelBox.BorderSizePixel = 0
		labelBox.Parent = body
	end

	return function(newColor)
		for _, p in ipairs(colorParts) do p.BackgroundColor3 = newColor end
		for _, s in ipairs(strokeParts) do s.Color = newColor end
	end
end

local function AddSec(y, txt)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -10, 0, 13)
	l.Position = UDim2.new(0, 7, 0, y)
	l.BackgroundTransparency = 1
	l.Text = txt
	l.TextColor3 = C.Sec
	l.TextSize = 8.2
	l.Font = Enum.Font.GothamBold
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = TabsBox
end

local function AddTab(y, name, kind)
	local isStartActive = (name == State.CurrentTab)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -2, 0, 22)
	b.Position = UDim2.new(0, 0, 0, y)
	b.BackgroundColor3 = C.ActiveTab
	b.BackgroundTransparency = isStartActive and 0.14 or 1
	b.Text = ""
	b.AutoButtonColor = false
	b.Parent = TabsBox
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)

	local setIconColor = BuildDetailedIcon(b, kind, isStartActive and C.Text or C.Dim)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -28, 1, 0)
	l.Position = UDim2.new(0, 25, 0, 0)
	l.BackgroundTransparency = 1
	l.Text = name
	l.TextColor3 = isStartActive and C.Text or C.Dim
	l.TextSize = 10.5
	l.Font = Enum.Font.GothamMedium
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = b

	TabBtns[name] = {b = b, l = l, setIconColor = setIconColor}

	b.MouseButton1Click:Connect(function()
		State.CurrentTab = name
		for k, info in pairs(TabBtns) do
			local act = (k == name)
			info.b.BackgroundTransparency = act and 0.14 or 1
			info.l.TextColor3 = act and C.Text or C.Dim
			info.setIconColor(act and C.Text or C.Dim)
		end
		for k, pg in pairs(Pages) do
			pg.Visible = (k == name)
		end
	end)
end

AddSec(0, "НАВОДКА")
AddTab(13, "Наводка", "aim")
AddSec(37, "ОБЩЕЕ")
AddTab(50, "Визуал", "visual")
AddTab(73, "Настройки", "settings")
AddTab(96, "ESP", "esp")
AddTab(119, "Мир", "world")
AddTab(142, "Движение", "misc")
AddTab(165, "Bind", "bind")

local FootLine = Instance.new("Frame")
FootLine.Size = UDim2.new(1, 0, 0, 1)
FootLine.Position = UDim2.new(0, 0, 1, -40)
FootLine.BackgroundColor3 = C.Line
FootLine.BackgroundTransparency = 0.2
FootLine.BorderSizePixel = 0
FootLine.Parent = Sidebar

local AvCircle = Instance.new("Frame")
AvCircle.Size = UDim2.new(0, 22, 0, 22)
AvCircle.Position = UDim2.new(0, 10, 1, -31)
AvCircle.BackgroundColor3 = Color3.fromRGB(10, 12, 16)
AvCircle.BackgroundTransparency = 0.05
AvCircle.BorderSizePixel = 0
AvCircle.Parent = Sidebar
Instance.new("UICorner", AvCircle).CornerRadius = UDim.new(1, 0)

local FootName = Instance.new("TextLabel")
FootName.Size = UDim2.new(1, -52, 0, 12)
FootName.Position = UDim2.new(0, 37, 1, -32)
FootName.BackgroundTransparency = 1
FootName.Text = State.ProfileName
FootName.TextColor3 = C.Text
FootName.TextSize = 9.8
FootName.Font = Enum.Font.GothamBold
FootName.TextXAlignment = Enum.TextXAlignment.Left
FootName.TextTruncate = Enum.TextTruncate.AtEnd
FootName.Parent = Sidebar

local FootSub = Instance.new("TextLabel")
FootSub.Size = UDim2.new(1, -52, 0, 10)
FootSub.Position = UDim2.new(0, 37, 1, -19)
FootSub.BackgroundTransparency = 1
FootSub.Text = "встроенный"
FootSub.TextColor3 = C.Dim
FootSub.TextSize = 8.5
FootSub.Font = Enum.Font.Gotham
FootSub.TextXAlignment = Enum.TextXAlignment.Left
FootSub.Parent = Sidebar

local FootArrow = Instance.new("TextLabel")
FootArrow.Size = UDim2.new(0, 12, 0, 16)
FootArrow.Position = UDim2.new(1, -16, 1, -28)
FootArrow.BackgroundTransparency = 1
FootArrow.Text = ">"
FootArrow.TextColor3 = C.Dim
FootArrow.TextSize = 11
FootArrow.Font = Enum.Font.GothamMedium
FootArrow.Parent = Sidebar

local RightPane = Instance.new("Frame")
RightPane.Size = UDim2.new(1, -134, 1, 0)
RightPane.Position = UDim2.new(0, 134, 0, 0)
RightPane.BackgroundTransparency = 1
RightPane.Parent = MainWin

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = C.SideBg
TopBar.BackgroundTransparency = C.SideTrans
TopBar.BorderSizePixel = 0
TopBar.Parent = RightPane
MakeDraggable(TopBar, MainWin)

local TopLine = Instance.new("Frame")
TopLine.Size = UDim2.new(1, 0, 0, 1)
TopLine.Position = UDim2.new(0, 0, 1, -1)
TopLine.BackgroundColor3 = C.Line
TopLine.BackgroundTransparency = 0.2
TopLine.BorderSizePixel = 0
TopLine.Parent = TopBar

local CfgChip = Instance.new("TextButton")
CfgChip.Size = UDim2.new(0, 102, 0, 22)
CfgChip.Position = UDim2.new(0, 10, 0.5, -11)
CfgChip.BackgroundColor3 = Color3.fromRGB(32, 36, 46)
CfgChip.BackgroundTransparency = 0.1
CfgChip.Text = ""
CfgChip.AutoButtonColor = false
CfgChip.Parent = TopBar
Instance.new("UICorner", CfgChip).CornerRadius = UDim.new(0, 5)
BuildDetailedIcon(CfgChip, "settings", C.Text)

local CfgChipLbl = Instance.new("TextLabel")
CfgChipLbl.Size = UDim2.new(1, -28, 1, 0)
CfgChipLbl.Position = UDim2.new(0, 25, 0, 0)
CfgChipLbl.BackgroundTransparency = 1
CfgChipLbl.Text = State.SelectedConfig .. "  v"
CfgChipLbl.TextColor3 = C.Text
CfgChipLbl.TextSize = 10
CfgChipLbl.Font = Enum.Font.GothamMedium
CfgChipLbl.TextXAlignment = Enum.TextXAlignment.Left
CfgChipLbl.TextTruncate = Enum.TextTruncate.AtEnd
CfgChipLbl.Parent = CfgChip

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(0, 118, 0, 20)
SearchBox.Position = UDim2.new(1, -134, 0.5, -10)
SearchBox.BackgroundColor3 = Color3.fromRGB(29, 33, 42)
SearchBox.BackgroundTransparency = 1
SearchBox.BorderSizePixel = 0
SearchBox.Text = ""
SearchBox.PlaceholderText = ""
SearchBox.TextColor3 = C.Text
SearchBox.TextSize = 9.5
SearchBox.Font = Enum.Font.GothamMedium
SearchBox.TextXAlignment = Enum.TextXAlignment.Right
SearchBox.Visible = false
SearchBox.Parent = TopBar
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 4)

local SearchHintIcon = Instance.new("TextButton")
SearchHintIcon.Size = UDim2.new(0, 20, 0, 20)
SearchHintIcon.Position = UDim2.new(1, -26, 0.5, -10)
SearchHintIcon.BackgroundTransparency = 1
SearchHintIcon.Text = "Q"
SearchHintIcon.TextColor3 = C.Dim
SearchHintIcon.TextSize = 10.5
SearchHintIcon.Font = Enum.Font.GothamBold
SearchHintIcon.Parent = TopBar

SearchHintIcon.MouseButton1Click:Connect(function()
	SearchBox.Visible = not SearchBox.Visible
	SearchBox.BackgroundTransparency = SearchBox.Visible and 0.15 or 1
	if SearchBox.Visible then
		SearchBox:CaptureFocus()
	else
		SearchBox.Text = ""
	end
end)

local function AddRowDivider(rowFrame)
	local div = Instance.new("Frame")
	div.Size = UDim2.new(1, -12, 0, 1)
	div.Position = UDim2.new(0, 6, 1, -1)
	div.BackgroundColor3 = C.Line
	div.BackgroundTransparency = 0.45
	div.BorderSizePixel = 0
	div.Parent = rowFrame
end

local function NewPage(name, canvasHeight)
	local sf = Instance.new("ScrollingFrame")
	sf.Name = name
	sf.Size = UDim2.new(1, 0, 1, -36)
	sf.Position = UDim2.new(0, 0, 0, 36)
	sf.BackgroundTransparency = 1
	sf.BorderSizePixel = 0
	sf.ScrollBarThickness = 2
	sf.ScrollBarImageColor3 = C.Border
	sf.CanvasSize = UDim2.new(0, 0, 0, canvasHeight or 980)
	sf.Visible = (name == State.CurrentTab)
	sf.Parent = RightPane

	local lCol = Instance.new("Frame")
	lCol.Size = UDim2.new(0.5, -15, 1, -12)
	lCol.Position = UDim2.new(0, 10, 0, 8)
	lCol.BackgroundTransparency = 1
	lCol.Parent = sf

	local lLay = Instance.new("UIListLayout", lCol)
	lLay.Padding = UDim.new(0, 3)
	lLay.SortOrder = Enum.SortOrder.LayoutOrder

	local rCol = Instance.new("Frame")
	rCol.Size = UDim2.new(0.5, -15, 1, -12)
	rCol.Position = UDim2.new(0.5, 5, 0, 8)
	rCol.BackgroundTransparency = 1
	rCol.Parent = sf

	local rLay = Instance.new("UIListLayout", rCol)
	rLay.Padding = UDim.new(0, 3)
	rLay.SortOrder = Enum.SortOrder.LayoutOrder

	Pages[name] = sf
	return lCol, rCol
end

local function AddGrp(parent, txt, topSp)
	local w = Instance.new("Frame")
	w.Size = UDim2.new(1, 0, 0, topSp and 16 or 12)
	w.BackgroundTransparency = 1
	w.Parent = parent

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, 10)
	l.Position = UDim2.new(0, 3, 1, -10)
	l.BackgroundTransparency = 1
	l.Text = txt
	l.TextColor3 = C.Sec
	l.TextSize = 8.2
	l.Font = Enum.Font.GothamBold
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = w
end

local function AddBtn(parent, txt, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 23)
	b.BackgroundColor3 = C.RowBg
	b.BackgroundTransparency = C.RowTrans
	b.Text = ""
	b.AutoButtonColor = false
	b.Parent = parent
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -14, 1, 0)
	l.Position = UDim2.new(0, 8, 0, 0)
	l.BackgroundTransparency = 1
	l.Text = txt
	l.TextColor3 = C.Text
	l.TextSize = 9.5
	l.Font = Enum.Font.GothamMedium
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextTruncate = Enum.TextTruncate.AtEnd
	l.Parent = b
	AddRowDivider(b)

	b.MouseButton1Click:Connect(function()
		TweenService:Create(b, TweenInfo.new(0.08), {BackgroundColor3 = C.RowHover, BackgroundTransparency = 0.25}):Play()
		task.delay(0.1, function()
			TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = C.RowBg, BackgroundTransparency = C.RowTrans}):Play()
		end)
		if cb then cb(l) end
	end)
	return l
end

local function AddInputRow(parent, prefix, defText, onCommit)
	local r = Instance.new("Frame")
	r.Size = UDim2.new(1, 0, 0, 23)
	r.BackgroundColor3 = C.RowBg
	r.BackgroundTransparency = C.RowTrans
	r.BorderSizePixel = 0
	r.Parent = parent
	Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(0, 52, 1, 0)
	l.Position = UDim2.new(0, 8, 0, 0)
	l.BackgroundTransparency = 1
	l.Text = prefix
	l.TextColor3 = C.Text
	l.TextSize = 9.5
	l.Font = Enum.Font.GothamMedium
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = r
	AddRowDivider(r)

	local tb = Instance.new("TextBox")
	tb.Size = UDim2.new(1, -66, 0, 17)
	tb.Position = UDim2.new(0, 60, 0.5, -8.5)
	tb.BackgroundColor3 = C.DropBg
	tb.BackgroundTransparency = 0.2
	tb.BorderSizePixel = 0
	tb.Text = tostring(defText or "")
	tb.PlaceholderText = "Имя конфига..."
	tb.TextColor3 = C.Text
	tb.PlaceholderColor3 = C.Sec
	tb.TextSize = 9.2
	tb.Font = Enum.Font.GothamBold
	tb.TextXAlignment = Enum.TextXAlignment.Left
	tb.ClearTextOnFocus = false
	tb.Parent = r
	Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 4)

	local pad = Instance.new("UIPadding", tb)
	pad.PaddingLeft = UDim.new(0, 5)
	pad.PaddingRight = UDim.new(0, 5)

	tb.FocusLost:Connect(function()
		local clean = string.gsub(tb.Text or "", "^%s+", "")
		clean = string.gsub(clean, "%s+$", "")
		if clean == "" then
			clean = "default"
		end
		tb.Text = clean
		if onCommit then onCommit(clean) end
	end)

	return tb
end

local function AddToggle(parent, title, def, cb)
	local val = def or false
	local r = Instance.new("TextButton")
	r.Size = UDim2.new(1, 0, 0, 23)
	r.BackgroundColor3 = C.RowBg
	r.BackgroundTransparency = C.RowTrans
	r.Text = ""
	r.AutoButtonColor = false
	r.Parent = parent
	Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -40, 1, 0)
	l.Position = UDim2.new(0, 8, 0, 0)
	l.BackgroundTransparency = 1
	l.Text = title
	l.TextColor3 = C.Text
	l.TextSize = 9.5
	l.Font = Enum.Font.GothamMedium
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = r
	AddRowDivider(r)

	local pill = Instance.new("Frame")
	pill.Size = UDim2.new(0, 26, 0, 13)
	pill.Position = UDim2.new(1, -32, 0.5, -6.5)
	pill.BackgroundColor3 = val and Color3.fromRGB(68, 128, 235) or C.OffPill
	pill.BorderSizePixel = 0
	pill.Parent = r
	Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

	local dot = Instance.new("Frame")
	dot.Size = UDim2.new(0, 9, 0, 9)
	dot.Position = val and UDim2.new(1, -11, 0.5, -4.5) or UDim2.new(0, 2, 0.5, -4.5)
	dot.BackgroundColor3 = Color3.fromRGB(245, 248, 255)
	dot.BorderSizePixel = 0
	dot.Parent = pill
	Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

	local function apply(v)
		val = v
		TweenService:Create(pill, TweenInfo.new(0.12), {
			BackgroundColor3 = val and Color3.fromRGB(68, 128, 235) or C.OffPill
		}):Play()
		TweenService:Create(dot, TweenInfo.new(0.12), {
			Position = val and UDim2.new(1, -11, 0.5, -4.5) or UDim2.new(0, 2, 0.5, -4.5)
		}):Play()
	end

	r.MouseButton1Click:Connect(function()
		apply(not val)
		if cb then cb(val) end
	end)

	return {Set = apply}
end

local function AddDrop(parent, title, opts, def, onPick)
	local r = Instance.new("Frame")
	r.Size = UDim2.new(1, 0, 0, 23)
	r.BackgroundColor3 = C.RowBg
	r.BackgroundTransparency = C.RowTrans
	r.BorderSizePixel = 0
	r.ZIndex = 2
	r.Parent = parent
	Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(0.45, -4, 1, 0)
	l.Position = UDim2.new(0, 8, 0, 0)
	l.BackgroundTransparency = 1
	l.Text = title
	l.TextColor3 = C.Text
	l.TextSize = 9.5
	l.Font = Enum.Font.GothamMedium
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = r
	AddRowDivider(r)

	local box = Instance.new("TextButton")
	box.Size = UDim2.new(0, 96, 0, 17)
	box.Position = UDim2.new(1, -102, 0.5, -8.5)
	box.BackgroundColor3 = C.DropBg
	box.BackgroundTransparency = 0.1
	box.Text = tostring(def) .. "  v"
	box.TextColor3 = C.Text
	box.TextSize = 8.8
	box.Font = Enum.Font.Gotham
	box.TextTruncate = Enum.TextTruncate.AtEnd
	box.AutoButtonColor = false
	box.Parent = r
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)

	local pop = Instance.new("Frame")
	pop.Size = UDim2.new(0, 96, 0, math.min(#opts, 8) * 17 + 2)
	pop.Position = UDim2.new(1, -102, 1, 2)
	pop.BackgroundColor3 = C.DropBg
	pop.BorderSizePixel = 0
	pop.Visible = false
	pop.ZIndex = 25
	pop.Parent = r
	Instance.new("UICorner", pop).CornerRadius = UDim.new(0, 4)
	Instance.new("UIListLayout", pop)

	local isOpen = false
	local function rebuild(arr)
		for _, ch in ipairs(pop:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end
		local shown = math.min(#arr, 8)
		pop.Size = UDim2.new(0, 96, 0, shown * 17 + 2)
		for idx, v in ipairs(arr) do
			if idx > 8 then break end
			local ob = Instance.new("TextButton")
			ob.Size = UDim2.new(1, 0, 0, 17)
			ob.BackgroundColor3 = C.DropBg
			ob.BorderSizePixel = 0
			ob.Text = tostring(v)
			ob.TextColor3 = C.Text
			ob.TextSize = 8.8
			ob.Font = Enum.Font.Gotham
			ob.TextTruncate = Enum.TextTruncate.AtEnd
			ob.ZIndex = 26
			ob.Parent = pop
			ob.MouseButton1Click:Connect(function()
				box.Text = tostring(v) .. "  v"
				isOpen = false
				pop.Visible = false
				r.ZIndex = 2
				if onPick then onPick(v) end
			end)
		end
	end
	rebuild(opts)

	box.MouseButton1Click:Connect(function()
		isOpen = not isOpen
		pop.Visible = isOpen
		r.ZIndex = isOpen and 20 or 2
	end)

	return {
		SetVal = function(v) box.Text = tostring(v) .. "  v" end,
		SetList = rebuild
	}
end

local function AddSlider(parent, title, minVal, maxVal, defVal, suffix, onChange)
	local curVal = math.clamp(defVal, minVal, maxVal)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(1, 0, 0, 31)
	card.BackgroundColor3 = C.RowBg
	card.BackgroundTransparency = C.RowTrans
	card.BorderSizePixel = 0
	card.Parent = parent
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 4)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(0.6, 0, 0, 13)
	lbl.Position = UDim2.new(0, 8, 0, 2)
	lbl.BackgroundTransparency = 1
	lbl.Text = title
	lbl.TextColor3 = C.Text
	lbl.TextSize = 9
	lbl.Font = Enum.Font.GothamMedium
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = card

	local valLbl = Instance.new("TextLabel")
	valLbl.Size = UDim2.new(0.4, -8, 0, 13)
	valLbl.Position = UDim2.new(0.6, 0, 0, 2)
	valLbl.BackgroundTransparency = 1
	valLbl.Text = tostring(curVal) .. (suffix or "")
	valLbl.TextColor3 = C.Dim
	valLbl.TextSize = 9
	valLbl.Font = Enum.Font.GothamBold
	valLbl.TextXAlignment = Enum.TextXAlignment.Right
	valLbl.Parent = card

	local track = Instance.new("TextButton")
	track.Size = UDim2.new(1, -16, 0, 5)
	track.Position = UDim2.new(0, 8, 0, 20)
	track.BackgroundColor3 = C.SliderTrack
	track.Text = ""
	track.AutoButtonColor = false
	track.Parent = card
	Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

	local pct0 = (curVal - minVal) / math.max(1, (maxVal - minVal))
	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(pct0, 0, 1, 0)
	fill.BackgroundColor3 = State.AccentColor
	fill.BorderSizePixel = 0
	fill.Parent = track
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
	BindAccent(fill, "BackgroundColor3")

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, 9, 0, 9)
	knob.AnchorPoint = Vector2.new(0.5, 0.5)
	knob.Position = UDim2.new(pct0, 0, 0.5, 0)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	knob.Parent = track
	Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

	local function setVal(v, trigger)
		curVal = math.clamp(math.floor(v + 0.5), minVal, maxVal)
		local p = (curVal - minVal) / math.max(1, (maxVal - minVal))
		fill.Size = UDim2.new(p, 0, 1, 0)
		knob.Position = UDim2.new(p, 0, 0.5, 0)
		valLbl.Text = tostring(curVal) .. (suffix or "")
		if trigger and onChange then onChange(curVal) end
	end

	local sliding = false
	local function applyPos(pos)
		local rel = math.clamp((pos.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
		setVal(minVal + (maxVal - minVal) * rel, true)
	end

	track.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			sliding = true
			applyPos(input.Position)
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then sliding = false end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			applyPos(input.Position)
		end
	end)

	return {Set = function(v) setVal(v, false) end}
end

local function AddColor(parent, title, col)
	local r = Instance.new("Frame")
	r.Size = UDim2.new(1, 0, 0, 23)
	r.BackgroundColor3 = C.RowBg
	r.BackgroundTransparency = C.RowTrans
	r.BorderSizePixel = 0
	r.Parent = parent
	Instance.new("UICorner", r).CornerRadius = UDim.new(0, 4)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -34, 1, 0)
	l.Position = UDim2.new(0, 8, 0, 0)
	l.BackgroundTransparency = 1
	l.Text = title
	l.TextColor3 = C.Text
	l.TextSize = 9.5
	l.Font = Enum.Font.GothamMedium
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = r
	AddRowDivider(r)

	local sw = Instance.new("TextButton")
	sw.Size = UDim2.new(0, 13, 0, 10)
	sw.Position = UDim2.new(1, -19, 0.5, -5)
	sw.BackgroundColor3 = col
	sw.Text = ""
	sw.AutoButtonColor = false
	sw.Parent = r
	Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 3)
	BindAccent(sw, "BackgroundColor3")

	local list = {
		Color3.fromRGB(165, 200, 255),
		Color3.fromRGB(70, 145, 255),
		Color3.fromRGB(255, 95, 115),
		Color3.fromRGB(115, 235, 165),
		Color3.fromRGB(190, 135, 255)
	}
	local idx = 1
	sw.MouseButton1Click:Connect(function()
		idx = (idx % #list) + 1
		SetAccent(list[idx])
	end)
end

-- ============================================================================
-- 6. CUSTOM CROSSHAIR (РАДУЖНЫЙ, ТОНКИЙ, КРУТИТСЯ, ДЛИНА + НАДПИСЬ nL.cc)
-- ============================================================================
local CrosshairHolder = Instance.new("Frame")
CrosshairHolder.Name = "RainbowCrosshairHolder"
CrosshairHolder.AnchorPoint = Vector2.new(0.5, 0.5)
CrosshairHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
CrosshairHolder.Size = UDim2.new(0, 140, 0, 140)
CrosshairHolder.BackgroundTransparency = 1
CrosshairHolder.Visible = false
CrosshairHolder.ZIndex = 5
CrosshairHolder.Parent = Gui

local CrossRotor = Instance.new("Frame")
CrossRotor.Name = "CrosshairRotor"
CrossRotor.AnchorPoint = Vector2.new(0.5, 0.5)
CrossRotor.Position = UDim2.new(0.5, 0, 0.5, 0)
CrossRotor.Size = UDim2.new(0, 90, 0, 90)
CrossRotor.BackgroundTransparency = 1
CrossRotor.ZIndex = 5
CrosshairHolder.Parent = Gui
CrossRotor.Parent = CrosshairHolder

local CrossArms = {}
for i = 1, 4 do
	local arm = Instance.new("Frame")
	arm.Name = "CrossArm_" .. i
	arm.AnchorPoint = Vector2.new(0.5, 0.5)
	arm.BorderSizePixel = 0
	arm.ZIndex = 6
	arm.Parent = CrossRotor
	Instance.new("UICorner", arm).CornerRadius = UDim.new(1, 0)
	table.insert(CrossArms, arm)
end

local CrossBottomLabel = Instance.new("TextLabel")
CrossBottomLabel.Name = "CrosshairNlCcLabel"
CrossBottomLabel.AnchorPoint = Vector2.new(0.5, 0)
CrossBottomLabel.Position = UDim2.new(0.5, 0, 0.5, 36)
CrossBottomLabel.Size = UDim2.new(0, 180, 0, 32)
CrossBottomLabel.BackgroundTransparency = 1
CrossBottomLabel.Text = "nL.cc"
CrossBottomLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
CrossBottomLabel.TextStrokeColor3 = Color3.fromRGB(15, 15, 20)
CrossBottomLabel.TextStrokeTransparency = 0.12
CrossBottomLabel.TextSize = State.CrosshairLabelSize
CrossBottomLabel.Font = Enum.Font.Arcade
CrossBottomLabel.ZIndex = 7
CrossBottomLabel.Parent = CrosshairHolder

-- ============================================================================
-- 7. KILL SOUND + 3D BULLET TRACER + 3D KILL PARTICLE (ТОЛЬКО ЗА ТВОИ УБИЙСТВА)
-- ============================================================================
local function PlayKillSound(forcePlay)
	if not forcePlay and not State.KillSoundEnable then
		return
	end
	local soundId = KillSoundIds[State.KillSoundName] or KillSoundIds["Sparkle"]
	local s = Instance.new("Sound")
	s.Name = "NilKillSound"
	s.SoundId = soundId
	s.Volume = math.clamp(State.KillSoundVolume / 100, 0, 1) * 3
	s.Parent = SoundService
	if not s.IsLoaded then
		pcall(function() s.Loaded:Wait() end)
	end
	s:Play()
	s.Ended:Connect(function()
		if s and s.Parent then s:Destroy() end
	end)
	task.delay(6, function()
		if s and s.Parent then s:Destroy() end
	end)
end

local ActiveTracers = {}

local function Spawn3DTracer(startPos, endPos, col)
	if not State.Tracer3DEnable then return end
	local dist = (endPos - startPos).Magnitude
	if dist < 0.2 or dist > 2000 then return end

	local p = Instance.new("Part")
	p.Name = "Nil3DBulletTracer"
	p.Anchored = true
	p.CanCollide = false
	p.CanTouch = false
	p.CanQuery = false
	p.CastShadow = false
	p.Material = Enum.Material.Neon
	p.Color = col
	p.Transparency = 0.1
	p.Size = Vector3.new(0.09, 0.09, dist)
	p.CFrame = CFrame.lookAt((startPos + endPos) * 0.5, endPos)
	p.Parent = WorldVisualsFolder

	table.insert(ActiveTracers, {
		part = p,
		startPos = startPos,
		endPos = endPos,
		elapsed = 0,
		duration = 0.35
	})
end

local ActiveKillParticles = {}

local function SpawnKillPopParticles(killPos, styleName, colName)
	if not State.KillParticleEnable or not killPos then return end

	local count = (styleName == "Burst") and 24 or 20
	local list = {}

	for i = 1, count do
		local p = Instance.new("Part")
		p.Name = "NilKillParticle"
		p.Anchored = true
		p.CanCollide = false
		p.CanTouch = false
		p.CanQuery = false
		p.CastShadow = false
		p.Material = Enum.Material.Neon
		p.Color = ResolveColor(colName, i / count)
		p.Transparency = 0.05

		if styleName == "Sparks" then
			p.Size = Vector3.new(0.14, 0.14, 0.85)
		elseif styleName == "Confetti" then
			p.Size = Vector3.new(0.36, 0.09, 0.28)
		else
			p.Size = Vector3.new(0.3, 0.3, 0.3)
		end
		p.Parent = WorldVisualsFolder

		local theta = ((i - 1) / count) * math.pi * 2 + (math.random() - 0.5) * 0.35
		local upSpeed = 9 + math.random() * 12
		local outSpeed = 8 + math.random() * 11
		local vel = Vector3.new(math.cos(theta) * outSpeed, upSpeed, math.sin(theta) * outSpeed)

		table.insert(list, {
			part = p,
			pos = killPos + Vector3.new(0, 0.5, 0),
			vel = vel,
			rotVel = Vector3.new(math.random(-14, 14), math.random(-14, 14), math.random(-14, 14))
		})
	end

	table.insert(ActiveKillParticles, {
		items = list,
		elapsed = 0,
		duration = 0.9
	})
end

local LastEnemyPos = {}
local MyDamagedEnemyTime = {}
local TriggeredCharacters = {}
local KILL_WINDOW_SEC = 4.0

local function MarkEnemyDamagedByMe(plr)
	if plr and plr ~= player then
		MyDamagedEnemyTime[plr] = tick()
	end
end

local function TryFireYourKillEffects(plr, char)
	if not plr or plr == player then return end
	local key = char or plr
	if TriggeredCharacters[key] then return end

	local hitTime = MyDamagedEnemyTime[plr]
	if not hitTime or (tick() - hitTime) > KILL_WINDOW_SEC then
		return
	end

	TriggeredCharacters[key] = true
	MyDamagedEnemyTime[plr] = nil

	local pos = LastEnemyPos[plr]
	if not pos and char then
		local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
		if root and root:IsA("BasePart") then
			pos = root.Position
		end
	end

	PlayKillSound(false)
	if pos then
		SpawnKillPopParticles(pos, State.KillParticleStyle, State.KillParticleColor)
	end
end

local WatchedChars = {}
local function WatchShooterCharacter(plr, char)
	if not plr or plr == player or not char then return end
	if WatchedChars[char] then return end
	WatchedChars[char] = true

	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then
		hum = char:WaitForChild("Humanoid", 5)
	end

	local function onDeathSignal()
		TryFireYourKillEffects(plr, char)
	end

	if hum then
		local prevHp = hum.Health
		hum.Died:Connect(onDeathSignal)
		hum.HealthChanged:Connect(function(hp)
			if hp < prevHp - 0.01 then
				local cam = Workspace.CurrentCamera
				local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
				if cam and root and root:IsA("BasePart") then
					local lookDir = cam.CFrame.LookVector.Unit
					local toTarget = (root.Position - cam.CFrame.Position).Unit
					if lookDir:Dot(toTarget) > 0.88 or (root.Position - cam.CFrame.Position).Magnitude < 18 then
						MarkEnemyDamagedByMe(plr)
					end
				end
			end
			prevHp = hp
			if hp <= 0 then
				onDeathSignal()
			end
		end)
	end

	char.AncestryChanged:Connect(function(_, parent)
		if not parent and LastEnemyPos[plr] then
			onDeathSignal()
		end
	end)
end

for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= player then
		if plr.Character then
			task.spawn(WatchShooterCharacter, plr, plr.Character)
		end
		plr.CharacterAdded:Connect(function(ch)
			task.spawn(WatchShooterCharacter, plr, ch)
		end)
		plr.CharacterRemoving:Connect(function(ch)
			TryFireYourKillEffects(plr, ch)
		end)
	end
end

Players.PlayerAdded:Connect(function(plr)
	if plr ~= player then
		plr.CharacterAdded:Connect(function(ch)
			task.spawn(WatchShooterCharacter, plr, ch)
		end)
		plr.CharacterRemoving:Connect(function(ch)
			TryFireYourKillEffects(plr, ch)
		end)
	end
end)

-- ============================================================================
-- 8. МИР: ОКРАС КАРТЫ, 3D СНЕЖИНКИ, WORLD PARTICLES, FULLBRIGHT, ТУМАН И SKYBOX
-- ============================================================================
local OriginalPartColors = {}
local lastMapTintCol = nil
local lastMapTintStrength = -1
local lastMapTintEnabled = nil

local function RestoreMapColors()
	for part, origCol in pairs(OriginalPartColors) do
		if part and part.Parent then
			pcall(function()
				part.Color = origCol
			end)
		end
	end
	table.clear(OriginalPartColors)
end

local function UpdateMapTint()
	if not State.MapTintEnable then
		if lastMapTintEnabled ~= false then
			RestoreMapColors()
			lastMapTintEnabled = false
		end
		return
	end

	local col = ResolveColor(State.MapTintColor)
	local strength = math.clamp(State.MapTintStrength / 100, 0, 1)

	if lastMapTintEnabled == true and lastMapTintCol == col and math.abs(lastMapTintStrength - strength) < 0.01 then
		return
	end
	lastMapTintEnabled = true
	lastMapTintCol = col
	lastMapTintStrength = strength

	for _, desc in ipairs(Workspace:GetDescendants()) do
		if desc:IsA("BasePart") and not desc:IsDescendantOf(WorldVisualsFolder) then
			local model = desc:FindFirstAncestorOfClass("Model")
			local isPlayerChar = model and Players:GetPlayerFromCharacter(model) ~= nil
			if not isPlayerChar then
				if OriginalPartColors[desc] == nil then
					OriginalPartColors[desc] = desc.Color
				end
				desc.Color = OriginalPartColors[desc]:Lerp(col, strength)
			end
		end
	end
end

local SNOW_COUNT = 48
local Snowflakes = {}
for i = 1, SNOW_COUNT do
	local p = Instance.new("Part")
	p.Name = "NilRoundSnow3D_" .. i
	p.Shape = Enum.PartType.Ball
	p.Anchored = true
	p.CanCollide = false
	p.CanTouch = false
	p.CanQuery = false
	p.CastShadow = false
	p.Material = Enum.Material.Neon
	p.Size = Vector3.new(0.28, 0.28, 0.28)
	p.Transparency = 1
	p.Parent = WorldVisualsFolder

	table.insert(Snowflakes, {
		part = p,
		angle = (i / SNOW_COUNT) * math.pi * 2 + (i % 7) * 0.2,
		distFactor = 0.25 + ((i * 19) % 75) / 100,
		heightOffset = ((i * 11) % 24) - 6,
		fallSpeed = 3.5 + (i % 5) * 0.9,
		swaySeed = i * 1.37
	})
end

local WORLD_PARTICLE_COUNT = 44
local WorldParticles = {}
for i = 1, WORLD_PARTICLE_COUNT do
	local p = Instance.new("Part")
	p.Name = "NilWorldParticle_" .. i
	p.Shape = Enum.PartType.Ball
	p.Anchored = true
	p.CanCollide = false
	p.CanTouch = false
	p.CanQuery = false
	p.CastShadow = false
	p.Material = Enum.Material.Neon
	p.Size = Vector3.new(0.22, 0.22, 0.22)
	p.Transparency = 1
	p.Parent = WorldVisualsFolder

	table.insert(WorldParticles, {
		part = p,
		theta = (i / WORLD_PARTICLE_COUNT) * math.pi * 2,
		phi = ((i * 37) % 100) / 100 * math.pi,
		distFactor = 0.2 + ((i * 29) % 80) / 100,
		speed = 0.7 + (i % 6) * 0.25,
		phase = i * 0.85
	})
end

local OrigLighting = {
	FogColor = Lighting.FogColor,
	FogStart = Lighting.FogStart,
	FogEnd = Lighting.FogEnd,
	Brightness = Lighting.Brightness,
	Ambient = Lighting.Ambient,
	OutdoorAmbient = Lighting.OutdoorAmbient,
	GlobalShadows = Lighting.GlobalShadows
}
local lastFogEnabled = nil
local lastFullbrightEnabled = nil

local function UpdateFullbright()
	if not State.FullbrightEnable then
		if lastFullbrightEnabled ~= false then
			pcall(function()
				Lighting.Brightness = OrigLighting.Brightness
				Lighting.Ambient = OrigLighting.Ambient
				Lighting.OutdoorAmbient = OrigLighting.OutdoorAmbient
				Lighting.GlobalShadows = OrigLighting.GlobalShadows
			end)
			lastFullbrightEnabled = false
		end
		return
	end
	lastFullbrightEnabled = true
	pcall(function()
		Lighting.Brightness = 3
		Lighting.Ambient = Color3.fromRGB(220, 225, 235)
		Lighting.OutdoorAmbient = Color3.fromRGB(220, 225, 235)
		Lighting.GlobalShadows = false
	end)
end

local function UpdateCustomFog()
	if not State.CustomFogEnable then
		if lastFogEnabled ~= false then
			Lighting.FogColor = OrigLighting.FogColor
			Lighting.FogStart = OrigLighting.FogStart
			Lighting.FogEnd = OrigLighting.FogEnd
			lastFogEnabled = false
		end
		return
	end
	lastFogEnabled = true
	local densityRatio = math.clamp(State.FogDensity / 100, 0.05, 1)
	local startDist = math.max(0, State.FogStart)
	local endDist = math.max(startDist + 15, math.floor(420 - densityRatio * 340))
	Lighting.FogColor = ResolveColor(State.FogColor)
	Lighting.FogStart = startDist
	Lighting.FogEnd = endDist
end

local CustomSkyModel = Instance.new("Model")
CustomSkyModel.Name = "NilCustomSkybox"
CustomSkyModel.Parent = WorldVisualsFolder

local SkyDome = Instance.new("Part")
SkyDome.Name = "SkyDomeSphere"
SkyDome.Shape = Enum.PartType.Ball
SkyDome.Material = Enum.Material.SmoothPlastic
SkyDome.Anchored = true
SkyDome.CanCollide = false
SkyDome.CanTouch = false
SkyDome.CanQuery = false
SkyDome.CastShadow = false
SkyDome.Size = Vector3.new(950, 950, 950)
SkyDome.Parent = CustomSkyModel

local SkyAtmo = Instance.new("Atmosphere")
SkyAtmo.Name = "NilCustomAtmosphere"
SkyAtmo.Density = 0.28
SkyAtmo.Offset = 0.15
SkyAtmo.Glare = 0.2
SkyAtmo.Haze = 1.4

local lastSkyEnabled = nil
local lastSkyTheme = nil

local function UpdateCustomSkybox()
	local cam = Workspace.CurrentCamera
	if not State.CustomSkyboxEnable then
		if lastSkyEnabled ~= false then
			SkyDome.Transparency = 1
			if SkyAtmo.Parent == Lighting then
				SkyAtmo.Parent = nil
			end
			lastSkyEnabled = false
		end
		return
	end

	lastSkyEnabled = true
	local theme = SkyboxThemes[State.SkyboxTheme] or SkyboxThemes["Night Blue"]
	if cam then
		SkyDome.Position = cam.CFrame.Position
	end
	if lastSkyTheme ~= State.SkyboxTheme then
		lastSkyTheme = State.SkyboxTheme
		SkyDome.Color = theme.Mid
		SkyAtmo.Color = theme.Mid
		SkyAtmo.Decay = theme.Bot
		SkyAtmo.GlareColor = theme.Sun
	end
	SkyDome.Transparency = 0.42
	if SkyAtmo.Parent ~= Lighting then
		SkyAtmo.Parent = Lighting
	end
end

local WalkStripSegments = {}
local MAX_WALK_STRIP = 22
for i = 1, MAX_WALK_STRIP do
	local seg = Instance.new("Part")
	seg.Name = "NilWalkStrip3D_" .. i
	seg.Anchored = true
	seg.CanCollide = false
	seg.CanTouch = false
	seg.CanQuery = false
	seg.CastShadow = false
	seg.Material = Enum.Material.Neon
	seg.Transparency = 1
	seg.Size = Vector3.new(1.1, 0.06, 0.6)
	seg.Parent = WorldVisualsFolder
	table.insert(WalkStripSegments, seg)
end
local WalkStripHistory = {}
local lastStripRecord = 0

-- ============================================================================
-- 9. TEAMCHECK + НЕЛАГАЮЩИЙ WALLCHECK + ДИНАМИЧЕСКИЙ FOV + ЛИНИЯ К ЦЕЛИ + nl.cc
-- ============================================================================
local function IsTeammate(plr)
	if not State.TeamCheck then return false end
	if plr == player then return true end
	if player.Team ~= nil and plr.Team ~= nil then
		return player.Team == plr.Team
	end
	if player.TeamColor ~= nil and plr.TeamColor ~= nil and player.Neutral == false then
		return player.TeamColor == plr.TeamColor
	end
	return false
end

local WallCache = {}
local lastWallClear = tick()

local function IsVisible(targetPart, originPos)
	if not State.WallCheck then return true end
	if not targetPart or not targetPart.Parent then return false end

	local now = tick()
	if now - lastWallClear > 0.08 then
		table.clear(WallCache)
		lastWallClear = now
	end

	local key = targetPart:GetDebugId()
	if WallCache[key] ~= nil then return WallCache[key] end

	local cam = Workspace.CurrentCamera
	if not cam then return true end

	local startPos = originPos or cam.CFrame.Position
	local dir = targetPart.Position - startPos
	local dist = dir.Magnitude
	if dist <= 1 then
		WallCache[key] = true
		return true
	end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignoreList = {}
	if player.Character then table.insert(ignoreList, player.Character) end
	if targetPart.Parent and targetPart.Parent:IsA("Model") then table.insert(ignoreList, targetPart.Parent) end
	params.FilterDescendantsInstances = ignoreList
	params.IgnoreWater = true

	local result = Workspace:Raycast(startPos, dir.Unit * dist, params)
	local visible = (result == nil) or result.Instance:IsDescendantOf(targetPart.Parent)
	WallCache[key] = visible
	return visible
end

local FovHolder = Instance.new("Frame")
FovHolder.Name = "CustomFovHolder"
FovHolder.AnchorPoint = Vector2.new(0.5, 0.5)
FovHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
FovHolder.Size = UDim2.new(0, State.AimFOV * 2, 0, State.AimFOV * 2)
FovHolder.BackgroundTransparency = 1
FovHolder.ZIndex = 2
FovHolder.Parent = Gui

local FovCircle = Instance.new("Frame")
FovCircle.Name = "CustomFovCircle"
FovCircle.Size = UDim2.new(1, 0, 1, 0)
FovCircle.BackgroundColor3 = Color3.fromRGB(255, 65, 85)
FovCircle.BackgroundTransparency = 0.88
FovCircle.BorderSizePixel = 0
FovCircle.ZIndex = 2
FovCircle.Parent = FovHolder
Instance.new("UICorner", FovCircle).CornerRadius = UDim.new(1, 0)

local FovStroke = Instance.new("UIStroke", FovCircle)
FovStroke.Color = Color3.fromRGB(255, 65, 85)
FovStroke.Thickness = 1.6
FovStroke.Transparency = 0.12

local FovCenterLine = Instance.new("Frame")
FovCenterLine.Name = "FovDirectionLine"
FovCenterLine.AnchorPoint = Vector2.new(0, 0.5)
FovCenterLine.Position = UDim2.new(0.5, 0, 0.5, 0)
FovCenterLine.Size = UDim2.new(0, 0, 0, 2)
FovCenterLine.BackgroundColor3 = Color3.fromRGB(255, 65, 85)
FovCenterLine.BorderSizePixel = 0
FovCenterLine.Visible = false
FovCenterLine.ZIndex = 3
FovCenterLine.Parent = FovHolder

local FovMinecraftLabel = Instance.new("TextLabel")
FovMinecraftLabel.Name = "FovNlCcLabel"
FovMinecraftLabel.AnchorPoint = Vector2.new(0.5, 0)
FovMinecraftLabel.Position = UDim2.new(0.5, 0, 1, 6)
FovMinecraftLabel.Size = UDim2.new(0, 150, 0, 26)
FovMinecraftLabel.BackgroundTransparency = 1
FovMinecraftLabel.Text = "nl.cc"
FovMinecraftLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FovMinecraftLabel.TextStrokeColor3 = Color3.fromRGB(15, 15, 20)
FovMinecraftLabel.TextStrokeTransparency = 0.1
FovMinecraftLabel.TextSize = 21
FovMinecraftLabel.Font = Enum.Font.Arcade
FovMinecraftLabel.ZIndex = 4
FovMinecraftLabel.Parent = FovHolder

local function GetBestTarget(radiusOverride)
	local cam = Workspace.CurrentCamera
	if not cam then return nil, nil end

	local activeR = radiusOverride or State.AimFOV
	local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
	local bestPart = nil
	local bestPlr = nil
	local bestDistFov = activeR

	local myChar = player.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player and not IsTeammate(plr) and plr.Character then
			local char = plr.Character
			local hum = char:FindFirstChildOfClass("Humanoid")
			local part = char:FindFirstChild(State.AimBone) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and part and part:IsA("BasePart") then
				if myRoot and (part.Position - myRoot.Position).Magnitude > State.MaxDistance then
					continue
				end
				local screenPos, onScreen = cam:WorldToViewportPoint(part.Position)
				if onScreen and screenPos.Z > 0 then
					local fovDist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
					if fovDist <= bestDistFov and IsVisible(part, cam.CFrame.Position) then
						bestDistFov = fovDist
						bestPart = part
						bestPlr = plr
					end
				end
			end
		end
	end

	return bestPart, bestPlr
end

local SilentTargetPart = nil
if hookmetamethod and getnamecallmethod then
	pcall(function()
		local oldNamecall
		oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
			local method = getnamecallmethod()
			if self == Workspace and (method == "Raycast" or method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList") then
				local args = {...}
				local origin, dirVec
				if method == "Raycast" and typeof(args[1]) == "Vector3" and typeof(args[2]) == "Vector3" then
					origin = args[1]
					dirVec = args[2]
					if State.SilentAimEnabled and SilentTargetPart and SilentTargetPart.Parent then
						dirVec = (SilentTargetPart.Position - origin).Unit * dirVec.Magnitude
						args[2] = dirVec
					end
					if State.Tracer3DEnable then
						task.defer(Spawn3DTracer, origin, origin + dirVec, ResolveColor(State.Tracer3DColor))
					end
					return oldNamecall(self, table.unpack(args))
				elseif typeof(args[1]) == "Ray" then
					local ray = args[1]
					origin = ray.Origin
					dirVec = ray.Direction
					if State.SilentAimEnabled and SilentTargetPart and SilentTargetPart.Parent then
						dirVec = (SilentTargetPart.Position - origin).Unit * dirVec.Magnitude
						args[1] = Ray.new(origin, dirVec)
					end
					if State.Tracer3DEnable then
						task.defer(Spawn3DTracer, origin, origin + dirVec, ResolveColor(State.Tracer3DColor))
					end
					return oldNamecall(self, table.unpack(args))
				end
			end
			return oldNamecall(self, ...)
		end)
	end)
end

UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local _, aimPlr = GetBestTarget()
		if aimPlr then
			MarkEnemyDamagedByMe(aimPlr)
		end
	end
end)

-- ============================================================================
-- 10. ПРОКАЧАННЫЙ ESP НА INSTANCE.NEW (TEAMCHECK + ГРАДИЕНТ + СВЕЧЕНИЕ)
-- ============================================================================
local EspEntries = {}

local function AddEspGradient(inst)
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(165, 225, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 165, 255))
	})
	grad.Rotation = 35
	grad.Parent = inst
	return grad
end

local function CreateEspEntry(plr)
	if plr == player then return end

	local boxFrame = Instance.new("Frame")
	boxFrame.Name = "Box_" .. plr.Name
	boxFrame.BackgroundColor3 = Color3.fromRGB(115, 195, 255)
	boxFrame.BackgroundTransparency = 0.92
	boxFrame.BorderSizePixel = 0
	boxFrame.Visible = false
	boxFrame.ZIndex = 1
	boxFrame.Parent = EspLayer
	local boxStroke = Instance.new("UIStroke", boxFrame)
	boxStroke.Thickness = 1.8
	boxStroke.Color = State.AccentColor
	local boxGrad = AddEspGradient(boxStroke)

	local hpBg = Instance.new("Frame")
	hpBg.Name = "HpBg_" .. plr.Name
	hpBg.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
	hpBg.BorderSizePixel = 0
	hpBg.Visible = false
	hpBg.ZIndex = 1
	hpBg.Parent = EspLayer
	Instance.new("UICorner", hpBg).CornerRadius = UDim.new(0, 2)
	local hpBgStroke = Instance.new("UIStroke", hpBg)
	hpBgStroke.Thickness = 1
	hpBgStroke.Color = Color3.fromRGB(90, 235, 150)
	hpBgStroke.Transparency = 0.35

	local hpFill = Instance.new("Frame")
	hpFill.BackgroundColor3 = Color3.fromRGB(80, 235, 120)
	hpFill.BorderSizePixel = 0
	hpFill.Size = UDim2.new(1, 0, 1, 0)
	hpFill.Parent = hpBg
	Instance.new("UICorner", hpFill).CornerRadius = UDim.new(0, 2)
	local hpGrad = AddEspGradient(hpFill)

	local snapLine = Instance.new("Frame")
	snapLine.Name = "Snap_" .. plr.Name
	snapLine.AnchorPoint = Vector2.new(0.5, 0.5)
	snapLine.BackgroundColor3 = State.AccentColor
	snapLine.BorderSizePixel = 0
	snapLine.Visible = false
	snapLine.ZIndex = 1
	snapLine.Parent = EspLayer
	local snapGrad = AddEspGradient(snapLine)

	local headHolder = Instance.new("Frame")
	headHolder.Name = "Tag_" .. plr.Name
	headHolder.AnchorPoint = Vector2.new(0.5, 1)
	headHolder.Size = UDim2.new(0, 150, 0, 34)
	headHolder.BackgroundTransparency = 1
	headHolder.Visible = false
	headHolder.ZIndex = 2
	headHolder.Parent = EspLayer

	local avImg = Instance.new("ImageLabel")
	avImg.AnchorPoint = Vector2.new(0.5, 0)
	avImg.Position = UDim2.new(0.5, 0, 0, 0)
	avImg.Size = UDim2.new(0, 18, 0, 18)
	avImg.BackgroundColor3 = Color3.fromRGB(18, 20, 28)
	avImg.BorderSizePixel = 0
	avImg.Parent = headHolder
	Instance.new("UICorner", avImg).CornerRadius = UDim.new(1, 0)
	local avStroke = Instance.new("UIStroke", avImg)
	avStroke.Thickness = 1.4
	avStroke.Color = State.AccentColor

	task.spawn(function()
		local url = GetCachedAvatar(plr)
		if url ~= "" and avImg.Parent then
			avImg.Image = url
		end
	end)

	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(1, 0, 0, 13)
	nameLbl.Position = UDim2.new(0, 0, 0, 19)
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = plr.DisplayName
	nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameLbl.TextStrokeColor3 = Color3.fromRGB(95, 175, 255)
	nameLbl.TextStrokeTransparency = 0.25
	nameLbl.TextSize = 11
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.Parent = headHolder
	local nameGrad = AddEspGradient(nameLbl)

	local distLbl = Instance.new("TextLabel")
	distLbl.Name = "Dist_" .. plr.Name
	distLbl.AnchorPoint = Vector2.new(0.5, 0)
	distLbl.Size = UDim2.new(0, 120, 0, 12)
	distLbl.BackgroundTransparency = 1
	distLbl.TextColor3 = C.Dim
	distLbl.TextStrokeColor3 = Color3.fromRGB(80, 150, 255)
	distLbl.TextStrokeTransparency = 0.45
	distLbl.TextSize = 9.5
	distLbl.Font = Enum.Font.GothamMedium
	distLbl.Visible = false
	distLbl.ZIndex = 2
	distLbl.Parent = EspLayer

	EspEntries[plr] = {
		Box = boxFrame, BoxStroke = boxStroke, BoxGrad = boxGrad,
		HpBg = hpBg, HpBgStroke = hpBgStroke, HpFill = hpFill, HpGrad = hpGrad,
		Snap = snapLine, SnapGrad = snapGrad,
		HeadHolder = headHolder, Avatar = avImg, AvStroke = avStroke,
		NameLbl = nameLbl, NameGrad = nameGrad, DistLbl = distLbl
	}
end

local function RemoveEspEntry(plr)
	local e = EspEntries[plr]
	if not e then return end
	if e.Box then e.Box:Destroy() end
	if e.HpBg then e.HpBg:Destroy() end
	if e.Snap then e.Snap:Destroy() end
	if e.HeadHolder then e.HeadHolder:Destroy() end
	if e.DistLbl then e.DistLbl:Destroy() end
	EspEntries[plr] = nil
end

for _, p in ipairs(Players:GetPlayers()) do CreateEspEntry(p) end
Players.PlayerAdded:Connect(CreateEspEntry)
Players.PlayerRemoving:Connect(RemoveEspEntry)

local function HideEntry(e)
	e.Box.Visible = false
	e.HpBg.Visible = false
	e.Snap.Visible = false
	e.HeadHolder.Visible = false
	e.DistLbl.Visible = false
end

local ActiveJumpRings = {}
local function SpawnJumpRing(originPos, styleName, colorVal, maxRadius, duration, thicknessStuds)
	local model = Instance.new("Model")
	model.Name = "NilJumpRing"
	model.Parent = WorldVisualsFolder

	local segments = 24
	local segParts = {}
	for i = 1, segments do
		local p = Instance.new("Part")
		p.Name = "Seg_" .. i
		p.Anchored = true
		p.CanCollide = false
		p.CanTouch = false
		p.CanQuery = false
		p.CastShadow = false
		p.Material = Enum.Material.Neon
		p.Color = colorVal
		p.Transparency = 0.15
		p.Size = Vector3.new(0.4, 0.06, 0.3)
		p.Parent = model
		table.insert(segParts, {part = p, index = i})
	end

	table.insert(ActiveJumpRings, {
		model = model, segs = segParts, origin = originPos,
		style = styleName, color = colorVal, maxR = maxRadius,
		thick = thicknessStuds, elapsed = 0, duration = duration
	})
end

local function HookCharacterJump(char)
	local hum = char:WaitForChild("Humanoid", 5)
	local root = char:WaitForChild("HumanoidRootPart", 5)
	if not hum or not root then return end

	hum.StateChanged:Connect(function(_, newState)
		if newState == Enum.HumanoidStateType.Jumping and State.JumpCircleEnable then
			local basePos = root.Position - Vector3.new(0, 2.75, 0)
			local col = ResolveColor(State.JumpCircleColor)
			if State.JumpCircleStyle == "Double" then
				SpawnJumpRing(basePos, "Double", col, 5.2, 0.65, 0.24)
				SpawnJumpRing(basePos, "Double", col, 3.2, 0.55, 0.18)
			elseif State.JumpCircleStyle == "Pulse" then
				SpawnJumpRing(basePos, "Pulse", col, 6.4, 0.72, 0.28)
			else
				SpawnJumpRing(basePos, "Ring", col, 5.5, 0.62, 0.24)
			end
		end
	end)
end

if player.Character then task.spawn(HookCharacterJump, player.Character) end
player.CharacterAdded:Connect(function(ch) task.spawn(HookCharacterJump, ch) end)

-- ============================================================================
-- 10B. КАСТОМНАЯ 3D МОДЕЛЬКА ПО ID 116926833176436
-- ============================================================================
local CachedCustomModelTemplate = nil
local CustomModelLoading = false

local function BuildFallbackCustomModel()
	local m = Instance.new("Model")
	m.Name = "CustomModel_116926833176436"

	local core = Instance.new("Part")
	core.Name = "PrimaryPart"
	core.Size = Vector3.new(1.4, 1.4, 1.4)
	core.Material = Enum.Material.Neon
	core.Anchored = false
	core.CanCollide = false
	core.CanTouch = false
	core.CanQuery = false
	core.CastShadow = false
	core.Parent = m

	local wingL = Instance.new("Part")
	wingL.Name = "WingL"
	wingL.Size = Vector3.new(1.8, 0.22, 0.7)
	wingL.Material = Enum.Material.Neon
	wingL.Anchored = false
	wingL.CanCollide = false
	wingL.CanTouch = false
	wingL.CanQuery = false
	wingL.CastShadow = false
	wingL.CFrame = core.CFrame * CFrame.new(-1.35, 0.2, 0) * CFrame.Angles(0, 0, math.rad(18))
	wingL.Parent = m

	local wingR = Instance.new("Part")
	wingR.Name = "WingR"
	wingR.Size = Vector3.new(1.8, 0.22, 0.7)
	wingR.Material = Enum.Material.Neon
	wingR.Anchored = false
	wingR.CanCollide = false
	wingR.CanTouch = false
	wingR.CanQuery = false
	wingR.CastShadow = false
	wingR.CFrame = core.CFrame * CFrame.new(1.35, 0.2, 0) * CFrame.Angles(0, 0, math.rad(-18))
	wingR.Parent = m

	m.PrimaryPart = core
	return m
end

local function PrepareAssetModel(rawObj)
	local model = nil
	if typeof(rawObj) == "Instance" then
		if rawObj:IsA("Model") then
			model = rawObj
		else
			model = Instance.new("Model")
			model.Name = "CustomModel_116926833176436"
			if rawObj:IsA("BasePart") then
				rawObj.Parent = model
			else
				for _, d in ipairs(rawObj:GetDescendants()) do
					if d:IsA("BasePart") then
						d:Clone().Parent = model
					end
				end
			end
		end
	end

	if not model then
		return BuildFallbackCustomModel()
	end

	local parts = {}
	local minC, maxC = nil, nil
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") then
			d.Anchored = false
			d.CanCollide = false
			d.CanTouch = false
			d.CanQuery = false
			d.CastShadow = false
			table.insert(parts, d)
			local half = d.Size * 0.5
			local pMin = d.Position - half
			local pMax = d.Position + half
			minC = minC and Vector3.new(math.min(minC.X, pMin.X), math.min(minC.Y, pMin.Y), math.min(minC.Z, pMin.Z)) or pMin
			maxC = maxC and Vector3.new(math.max(maxC.X, pMax.X), math.max(maxC.Y, pMax.Y), math.max(maxC.Z, pMax.Z)) or pMax
		end
	end

	if #parts == 0 then
		model:Destroy()
		return BuildFallbackCustomModel()
	end

	local centerPos = (minC and maxC) and ((minC + maxC) * 0.5) or parts[1].Position
	local maxSpan = (minC and maxC) and math.max(0.25, math.max(maxC.X - minC.X, maxC.Y - minC.Y, maxC.Z - minC.Z)) or 1
	local normScale = 2.0 / maxSpan

	local anchorPart = Instance.new("Part")
	anchorPart.Name = "ModelAnchor"
	anchorPart.Size = Vector3.new(0.4, 0.4, 0.4)
	anchorPart.Transparency = 1
	anchorPart.Anchored = false
	anchorPart.CanCollide = false
	anchorPart.CanTouch = false
	anchorPart.CanQuery = false
	anchorPart.CastShadow = false
	anchorPart.Position = Vector3.zero
	anchorPart.Parent = model

	local offsets = {}
	for _, p in ipairs(parts) do
		local relPos = (p.Position - centerPos) * normScale
		local origSize = p.Size * normScale
		table.insert(offsets, {
			part = p,
			relPos = relPos,
			origSize = origSize,
			origRot = p.CFrame - p.Position
		})
	end

	model.PrimaryPart = anchorPart
	model:SetAttribute("IsNormalizedCustomModel", true)
	return model, offsets, anchorPart
end

local CachedModelOffsets = nil
local CachedModelAnchor = nil

local function EnsureCustomModelTemplate()
	if CachedCustomModelTemplate and CachedModelOffsets and CachedModelAnchor then
		return CachedCustomModelTemplate, CachedModelOffsets, CachedModelAnchor
	end
	if CustomModelLoading then
		return nil, nil, nil
	end
	CustomModelLoading = true

	local loaded = nil
	pcall(function()
		if InsertService.LoadLocalAsset then
			loaded = InsertService:LoadLocalAsset("rbxassetid://" .. tostring(CUSTOM_MODEL_ASSET_ID))
		end
	end)
	if not loaded then
		pcall(function()
			loaded = InsertService:LoadAsset(CUSTOM_MODEL_ASSET_ID)
		end)
	end
	if not loaded then
		pcall(function()
			loaded = game:GetObjects("rbxassetid://" .. tostring(CUSTOM_MODEL_ASSET_ID))[1]
		end)
	end

	local mdl, offs, anc = PrepareAssetModel(loaded)
	if not offs or not anc then
		mdl = BuildFallbackCustomModel()
		offs = {}
		for _, p in ipairs(mdl:GetDescendants()) do
			if p:IsA("BasePart") and p ~= mdl.PrimaryPart then
				table.insert(offs, {
					part = p,
					relPos = p.Position - mdl.PrimaryPart.Position,
					origSize = p.Size,
					origRot = p.CFrame - p.Position
				})
			end
		end
		anc = mdl.PrimaryPart
	end

	CachedCustomModelTemplate = mdl
	CachedModelOffsets = offs
	CachedModelAnchor = anc
	CustomModelLoading = false
	return CachedCustomModelTemplate, CachedModelOffsets, CachedModelAnchor
end

local CustomModelRigs = {}

local function BuildCustomModelForChar(char)
	if CustomModelRigs[char] then return end
	local anchorTarget = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
	if not anchorTarget or not anchorTarget:IsA("BasePart") then return end

	local template, offsets = EnsureCustomModelTemplate()
	if not template or not offsets then return end

	local clone = template:Clone()
	clone.Name = "NilCustomModel_116926833176436"
	clone.Parent = WorldVisualsFolder

	local rigParts = {}
	for _, d in ipairs(clone:GetDescendants()) do
		if d:IsA("BasePart") and d.Name ~= "ModelAnchor" then
			d.Anchored = true
			d.CanCollide = false
			d.CanTouch = false
			d.CanQuery = false
			d.CastShadow = false
			for _, off in ipairs(offsets) do
				if off.part.Name == d.Name and #rigParts < #offsets then
					table.insert(rigParts, {
						part = d,
						relPos = off.relPos,
						origSize = off.origSize,
						origRot = off.origRot
					})
					break
				end
			end
		end
	end

	if #rigParts == 0 then
		for _, d in ipairs(clone:GetDescendants()) do
			if d:IsA("BasePart") and d.Name ~= "ModelAnchor" then
				d.Anchored = true
				d.CanCollide = false
				d.CanTouch = false
				d.CanQuery = false
				d.CastShadow = false
				table.insert(rigParts, {
					part = d,
					relPos = Vector3.zero,
					origSize = d.Size,
					origRot = CFrame.new()
				})
			end
		end
	end

	CustomModelRigs[char] = {
		model = clone,
		target = anchorTarget,
		parts = rigParts
	}
end

local function DestroyCustomModelForChar(char)
	local r = CustomModelRigs[char]
	if r then
		if r.model then r.model:Destroy() end
		CustomModelRigs[char] = nil
	end
end

local function UpdateCustomModelRig(rig, colName, spinTime, scalePercent, spinEnabled)
	local target = rig.target
	if not target or not target.Parent then return false end

	local scale = math.clamp(scalePercent / 100, 0.2, 2.5)
	local baseCF = CFrame.new(target.Position + Vector3.new(0, target.Size.Y * 0.5 + 1.35 * scale, 0))
	if spinEnabled then
		baseCF = baseCF * CFrame.Angles(0, spinTime * 2.1, 0)
	end

	local col = ResolveColor(colName)
	for idx, item in ipairs(rig.parts) do
		local p = item.part
		if p and p.Parent then
			p.Size = item.origSize * scale
			p.CFrame = (baseCF * CFrame.new(item.relPos * scale)) * item.origRot
			if colName == "Rainbow" then
				p.Color = ResolveColor("Rainbow", (idx - 1) / math.max(1, #rig.parts))
			else
				p.Color = col
			end
		end
	end
	return true
end

local HatRigs = {}
local function BuildHatForChar(char)
	if HatRigs[char] then return end
	local head = char:FindFirstChild("Head")
	if not head or not head:IsA("BasePart") then return end

	local holder = Instance.new("Model")
	holder.Name = "NilChinaHat"
	holder.Parent = WorldVisualsFolder

	local petals = 18
	local list = {}
	for i = 1, petals do
		local p = Instance.new("Part")
		p.Name = "HatPetal_" .. i
		p.Anchored = true
		p.CanCollide = false
		p.CanTouch = false
		p.CanQuery = false
		p.CastShadow = false
		p.Material = Enum.Material.Neon
		p.Transparency = 0.2
		p.Size = Vector3.new(1.15, 0.06, 0.42)
		p.Parent = holder
		table.insert(list, {part = p, idx = i})
	end

	HatRigs[char] = {model = holder, head = head, petals = list, total = petals}
end

local function DestroyHatForChar(char)
	local r = HatRigs[char]
	if r then
		if r.model then r.model:Destroy() end
		HatRigs[char] = nil
	end
end

local function UpdateHatRig(rig, colName, spinTime, sizeSlider)
	local head = rig.head
	if not head or not head.Parent then return false end

	local scale = math.clamp(sizeSlider / 12, 0.5, 2.2)
	local radius = 1.18 * scale
	local height = 0.42 * scale
	local petalWidth = 0.4 * scale

	local apex = head.Position + Vector3.new(0, head.Size.Y * 0.5 + 0.52 + height, 0)
	local baseY = apex.Y - height

	for _, item in ipairs(rig.petals) do
		local angle = ((item.idx - 1) / rig.total) * math.pi * 2 + spinTime * 1.4
		local edgePos = Vector3.new(apex.X + math.cos(angle) * radius, baseY, apex.Z + math.sin(angle) * radius)
		local midPos = (apex + edgePos) * 0.5
		local len = (edgePos - apex).Magnitude

		item.part.Color = ResolveColor(colName, (item.idx - 1) / rig.total)
		item.part.Size = Vector3.new(len, 0.05, petalWidth)
		item.part.CFrame = CFrame.lookAt(midPos, edgePos) * CFrame.Angles(0, math.pi * 0.5, 0)
	end
	return true
end

local TrailRigs = {}
local function BuildTrailForChar(char)
	if TrailRigs[char] then return end
	local root = char:WaitForChild("HumanoidRootPart", 4)
	if not root or not root:IsA("BasePart") then return end

	local a0 = Instance.new("Attachment")
	a0.Position = Vector3.new(0, 1.1, 0)
	a0.Parent = root

	local a1 = Instance.new("Attachment")
	a1.Position = Vector3.new(0, -1.2, 0)
	a1.Parent = root

	local tr = Instance.new("Trail")
	tr.Name = "Nil3DTrail"
	tr.Attachment0 = a0
	tr.Attachment1 = a1
	tr.Lifetime = 0.55
	tr.MinLength = 0.05
	tr.LightEmission = 0.8
	tr.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.15),
		NumberSequenceKeypoint.new(1, 1)
	})
	tr.WidthScale = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(1, 0)
	})
	tr.Enabled = false
	tr.Parent = root

	TrailRigs[char] = {trail = tr, a0 = a0, a1 = a1}
end

local function DestroyTrailForChar(char)
	local t = TrailRigs[char]
	if t then
		if t.trail then t.trail:Destroy() end
		if t.a0 then t.a0:Destroy() end
		if t.a1 then t.a1:Destroy() end
		TrailRigs[char] = nil
	end
end

local ChamsMap = {}
local function ApplyHighlightChams(char, col)
	if not char or not char.Parent then return end
	local hl = ChamsMap[char]
	if not hl or not hl.Parent then
		hl = Instance.new("Highlight")
		hl.Name = "NilSolidHighlight"
		hl.Adornee = char
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.OutlineTransparency = 1
		hl.FillTransparency = 0
		hl.Parent = WorldVisualsFolder
		ChamsMap[char] = hl
	end
	hl.OutlineTransparency = 1
	hl.FillTransparency = 0
	hl.FillColor = col
	hl.Enabled = true
end

local function RemoveHighlightChams(char)
	local hl = ChamsMap[char]
	if hl then
		hl:Destroy()
		ChamsMap[char] = nil
	end
end

-- ============================================================================
-- 10C. NOCLIP В STEPPED
-- ============================================================================
local NoclipOriginalCollide = {}
local wasNoclipEnabled = false

local function ApplyNoclipStep(char, enabled)
	if not char then return end
	if enabled then
		wasNoclipEnabled = true
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("BasePart") then
				if NoclipOriginalCollide[d] == nil then
					NoclipOriginalCollide[d] = d.CanCollide
				end
				if d.CanCollide then
					d.CanCollide = false
				end
			end
		end
		local hum = char:FindFirstChildOfClass("Humanoid")
		local root = char:FindFirstChild("HumanoidRootPart")
		if hum and root and hum.MoveDirection.Magnitude > 0.05 then
			local moveFlat = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z)
			if moveFlat.Magnitude > 0.01 then
				moveFlat = moveFlat.Unit
				local params = RaycastParams.new()
				params.FilterType = Enum.RaycastFilterType.Exclude
				params.FilterDescendantsInstances = {char, WorldVisualsFolder}
				params.IgnoreWater = true
				local hit = Workspace:Raycast(root.Position, moveFlat * 2.2, params)
				if hit and hit.Instance then
					root.CFrame = root.CFrame + (moveFlat * 0.22)
				end
			end
		end
	elseif wasNoclipEnabled then
		wasNoclipEnabled = false
		for part, origVal in pairs(NoclipOriginalCollide) do
			if part and part.Parent and part:IsDescendantOf(char) then
				pcall(function()
					part.CanCollide = origVal
				end)
			end
			NoclipOriginalCollide[part] = nil
		end
	end
end

RunService.Stepped:Connect(function()
	if player.Character then
		ApplyNoclipStep(player.Character, State.NoclipEnable)
	end
end)

local BottomPoints = {}
local BottomPool = {}
local MAX_2D_SEGMENTS = 36
for i = 1, MAX_2D_SEGMENTS do
	local seg = Instance.new("Frame")
	seg.Name = "Bottom2DSeg_" .. i
	seg.AnchorPoint = Vector2.new(0.5, 0.5)
	seg.BorderSizePixel = 0
	seg.Visible = false
	seg.ZIndex = 2
	seg.Parent = Bottom2DLayer
	Instance.new("UICorner", seg).CornerRadius = UDim.new(1, 0)
	table.insert(BottomPool, seg)
end

-- ============================================================================
-- 11. НАПОЛНЕНИЕ ВСЕХ ВКЛАДОК
-- ============================================================================
local aL, aR = NewPage("Наводка", 380)
local eL, eR = NewPage("ESP", 430)
local vL, vR = NewPage("Визуал", 1180)
local wL, wR = NewPage("Мир", 460)
local mL, mR = NewPage("Движение", 550)
local bL, bR = NewPage("Bind", 640)
local cL, cR = NewPage("Настройки", 380)

local Toggles = {}
local Drops = {}
local Sliders = {}

local function ApplyMenuScale(name)
	State.MenuScaleName = name
	local map = {["80%"] = 0.8, ["90%"] = 0.9, ["100%"] = 1.0, ["250%"] = 1.08}
	WinScale.Scale = map[name] or 1.0
end

local function SetFeatureState(key, val)
	State[key] = val
	if Toggles[key] then
		Toggles[key].Set(val)
	end
	if Drops[key] then
		Drops[key].SetVal(val)
	end
	if Sliders[key] then
		Sliders[key].Set(val)
	end

	if key == "CustomFovEnable" and not val and Workspace.CurrentCamera then
		Workspace.CurrentCamera.FieldOfView = 70
	elseif key == "SpinEnabled" and not val and player.Character then
		local h = player.Character:FindFirstChildOfClass("Humanoid")
		if h then h.AutoRotate = true end
	elseif key == "SpeedEnabled" and not val and player.Character then
		local h = player.Character:FindFirstChildOfClass("Humanoid")
		if h then h.WalkSpeed = 16 end
	elseif key == "NoclipEnable" then
		ApplyNoclipStep(player.Character, val)
	elseif key == "FullbrightEnable" then
		UpdateFullbright()
	elseif key == "ThirdPerson" and not val then
		pcall(function()
			player.CameraMinZoomDistance = 0.5
			player.CameraMaxZoomDistance = 128
		end)
	elseif key == "WallCheck" then
		table.clear(WallCache)
	elseif key == "CustomModelEnable" and val then
		task.spawn(EnsureCustomModelTemplate)
	elseif key == "MenuScaleName" then
		ApplyMenuScale(val)
	end
end

-- ВКЛАДКА: НАВОДКА
AddGrp(aL, "AIMBOT & SILENT", false)
Toggles.AimbotEnabled = AddToggle(aL, "Aimbot", State.AimbotEnabled, function(v) State.AimbotEnabled = v end)
Toggles.SilentAimEnabled = AddToggle(aL, "Silent Aim", State.SilentAimEnabled, function(v) State.SilentAimEnabled = v end)
Toggles.TeamCheck = AddToggle(aL, "TeamCheck", State.TeamCheck, function(v) State.TeamCheck = v end)
Toggles.WallCheck = AddToggle(aL, "WallCheck", State.WallCheck, function(v)
	State.WallCheck = v
	table.clear(WallCache)
end)
Drops.AimBone = AddDrop(aL, "Hitbox", {"Head", "HumanoidRootPart"}, State.AimBone, function(v) State.AimBone = v end)
Sliders.Smoothness = AddSlider(aL, "Aim Smooth", 1, 20, State.Smoothness, "", function(v) State.Smoothness = v end)
Sliders.MaxDistance = AddSlider(aL, "Max Dist", 100, 2000, State.MaxDistance, "m", function(v) State.MaxDistance = v end)

AddGrp(aR, "FOV & NL.CC LABEL", false)
Toggles.ShowFOV = AddToggle(aR, "FOV Circle", State.ShowFOV, function(v) State.ShowFOV = v end)
Toggles.DynamicFOV = AddToggle(aR, "Dynamic FOV", State.DynamicFOV, function(v) State.DynamicFOV = v end)
Drops.FovColor = AddDrop(aR, "FOV Color", ColorOrder, State.FovColor, function(v) State.FovColor = v end)
Sliders.AimFOV = AddSlider(aR, "FOV Size", 30, 320, State.AimFOV, "px", function(v) State.AimFOV = v end)

-- ВКЛАДКА: ESP
AddGrp(eL, "ESP STYLE & CHECKS", false)
Toggles.EspTeamCheck = AddToggle(eL, "ESP TeamCheck", State.EspTeamCheck, function(v) State.EspTeamCheck = v end)
Toggles.EspGlow = AddToggle(eL, "ESP Glow", State.EspGlow, function(v) State.EspGlow = v end)
Toggles.EspGradient = AddToggle(eL, "ESP Gradient", State.EspGradient, function(v) State.EspGradient = v end)
Toggles.TargetHudEnable = AddToggle(eL, "Target HUD", State.TargetHudEnable, function(v) State.TargetHudEnable = v end)

AddGrp(eL, "TARGET MARKERS & ARROWS", true)
Toggles.TargetLockMarkerEnable = AddToggle(eL, "Target Lock Marker", State.TargetLockMarkerEnable, function(v) State.TargetLockMarkerEnable = v end)
Drops.TargetLockColor = AddDrop(eL, "Lock Color", ColorOrder, State.TargetLockColor, function(v) State.TargetLockColor = v end)
Toggles.TargetDotEnable = AddToggle(eL, "Target Dot", State.TargetDotEnable, function(v) State.TargetDotEnable = v end)
Drops.TargetDotColor = AddDrop(eL, "Target Dot Color", ColorOrder, State.TargetDotColor, function(v) State.TargetDotColor = v end)
Toggles.OffscreenArrowsEnable = AddToggle(eL, "Offscreen Arrows", State.OffscreenArrowsEnable, function(v) State.OffscreenArrowsEnable = v end)
Drops.OffscreenArrowColor = AddDrop(eL, "Arrow Color", ColorOrder, State.OffscreenArrowColor, function(v) State.OffscreenArrowColor = v end)

AddGrp(eR, "ESP ELEMENTS", false)
Toggles.BoxESP = AddToggle(eR, "Box ESP", State.BoxESP, function(v) State.BoxESP = v end)
Toggles.HealthBar = AddToggle(eR, "Health Bar", State.HealthBar, function(v) State.HealthBar = v end)
Toggles.Snaplines = AddToggle(eR, "Snaplines", State.Snaplines, function(v) State.Snaplines = v end)
Toggles.Nicknames = AddToggle(eR, "Nicknames", State.Nicknames, function(v) State.Nicknames = v end)
Toggles.EspDistance = AddToggle(eR, "Distance", State.EspDistance, function(v) State.EspDistance = v end)
Toggles.EspAvatar = AddToggle(eR, "Avatar", State.EspAvatar, function(v) State.EspAvatar = v end)

-- ВКЛАДКА: ВИЗУАЛ
AddGrp(vL, "RAINBOW CROSSHAIR & NL.CC", false)
Toggles.CrosshairEnable = AddToggle(vL, "Crosshair", State.CrosshairEnable, function(v) State.CrosshairEnable = v end)
Sliders.CrosshairLength = AddSlider(vL, "Line Length", 4, 28, State.CrosshairLength, "px", function(v) State.CrosshairLength = v end)
Sliders.CrosshairSpinSpeed = AddSlider(vL, "Spin Speed", 0, 260, State.CrosshairSpinSpeed, "", function(v) State.CrosshairSpinSpeed = v end)
Sliders.CrosshairLabelSize = AddSlider(vL, "nL.cc Size", 14, 34, State.CrosshairLabelSize, "px", function(v) State.CrosshairLabelSize = v end)

AddGrp(vL, "CUSTOM MODEL (116926833176436)", true)
Toggles.CustomModelEnable = AddToggle(vL, "Model Enable", State.CustomModelEnable, function(v)
	State.CustomModelEnable = v
	if v then task.spawn(EnsureCustomModelTemplate) end
end)
Toggles.CustomModelLocal = AddToggle(vL, "Model Local", State.CustomModelLocal, function(v) State.CustomModelLocal = v end)
Toggles.CustomModelPeople = AddToggle(vL, "Model People", State.CustomModelPeople, function(v) State.CustomModelPeople = v end)
Toggles.CustomModelSpin = AddToggle(vL, "Model Spin", State.CustomModelSpin, function(v) State.CustomModelSpin = v end)
Sliders.CustomModelScale = AddSlider(vL, "Model Scale", 20, 250, State.CustomModelScale, "%", function(v) State.CustomModelScale = v end)
Drops.CustomModelColor = AddDrop(vL, "Model Color", ColorOrder, State.CustomModelColor, function(v) State.CustomModelColor = v end)

AddGrp(vL, "3D WALK STRIP (BOTTOM)", true)
Toggles.WalkStrip3DEnable = AddToggle(vL, "Enable", State.WalkStrip3DEnable, function(v) State.WalkStrip3DEnable = v end)
Drops.WalkStrip3DStyle = AddDrop(vL, "Style", {"Ribbon", "Bars"}, State.WalkStrip3DStyle, function(v) State.WalkStrip3DStyle = v end)
Drops.WalkStrip3DColor = AddDrop(vL, "Color", ColorOrder, State.WalkStrip3DColor, function(v) State.WalkStrip3DColor = v end)

AddGrp(vL, "JUMP CIRCLE (RING ONLY)", true)
Toggles.JumpCircleEnable = AddToggle(vL, "Enable", State.JumpCircleEnable, function(v) State.JumpCircleEnable = v end)
Drops.JumpCircleStyle = AddDrop(vL, "Style", {"Ring", "Double", "Pulse"}, State.JumpCircleStyle, function(v) State.JumpCircleStyle = v end)
Drops.JumpCircleColor = AddDrop(vL, "Color", ColorOrder, State.JumpCircleColor, function(v) State.JumpCircleColor = v end)

AddGrp(vL, "CHINA HAT (NO POLE)", true)
Toggles.ChinaHatEnable = AddToggle(vL, "Enable", State.ChinaHatEnable, function(v) State.ChinaHatEnable = v end)
Toggles.ChinaHatLocal = AddToggle(vL, "Local enable", State.ChinaHatLocal, function(v) State.ChinaHatLocal = v end)
Toggles.ChinaHatPeople = AddToggle(vL, "People enable", State.ChinaHatPeople, function(v) State.ChinaHatPeople = v end)
Sliders.ChinaHatSize = AddSlider(vL, "Hat Size", 6, 25, State.ChinaHatSize, "", function(v) State.ChinaHatSize = v end)
Drops.ChinaHatColor = AddDrop(vL, "Color", ColorOrder, State.ChinaHatColor, function(v) State.ChinaHatColor = v end)

AddGrp(vR, "KILL SOUND", false)
Toggles.KillSoundEnable = AddToggle(vR, "Kill Sound", State.KillSoundEnable, function(v) State.KillSoundEnable = v end)
Drops.KillSoundName = AddDrop(vR, "Sound", KillSoundOrder, State.KillSoundName, function(v) State.KillSoundName = v end)
Sliders.KillSoundVolume = AddSlider(vR, "Volume", 0, 100, State.KillSoundVolume, "%", function(v) State.KillSoundVolume = v end)
AddBtn(vR, "Воспроизвести", function()
	PlayKillSound(true)
end)

AddGrp(vR, "3D BULLET TRACER", true)
Toggles.Tracer3DEnable = AddToggle(vR, "Enable", State.Tracer3DEnable, function(v) State.Tracer3DEnable = v end)
Drops.Tracer3DColor = AddDrop(vR, "Color", ColorOrder, State.Tracer3DColor, function(v) State.Tracer3DColor = v end)

AddGrp(vR, "KILL 3D POP PARTICLE", true)
Toggles.KillParticleEnable = AddToggle(vR, "Enable", State.KillParticleEnable, function(v) State.KillParticleEnable = v end)
Drops.KillParticleStyle = AddDrop(vR, "Style", {"Confetti", "Burst", "Sparks"}, State.KillParticleStyle, function(v) State.KillParticleStyle = v end)
Drops.KillParticleColor = AddDrop(vR, "Color", ColorOrder, State.KillParticleColor, function(v) State.KillParticleColor = v end)

AddGrp(vR, "TRAIL & CHAMS", true)
Toggles.TrailEnable = AddToggle(vR, "Trail Enable", State.TrailEnable, function(v) State.TrailEnable = v end)
Toggles.TrailLocal = AddToggle(vR, "Trail Local", State.TrailLocal, function(v) State.TrailLocal = v end)
Toggles.TrailPeople = AddToggle(vR, "Trail People", State.TrailPeople, function(v) State.TrailPeople = v end)
Drops.TrailColor = AddDrop(vR, "Trail Color", ColorOrder, State.TrailColor, function(v) State.TrailColor = v end)
Toggles.ChamsEnable = AddToggle(vR, "Chams 100%", State.ChamsEnable, function(v) State.ChamsEnable = v end)
Toggles.ChamsLocal = AddToggle(vR, "Chams Local", State.ChamsLocal, function(v) State.ChamsLocal = v end)
Toggles.ChamsPeople = AddToggle(vR, "Chams People", State.ChamsPeople, function(v) State.ChamsPeople = v end)
Drops.ChamsColor = AddDrop(vR, "Chams Color", ColorOrder, State.ChamsColor, function(v) State.ChamsColor = v end)

AddGrp(vR, "BOTTOM 2D TRAIL", true)
Toggles.Bottom2DEnable = AddToggle(vR, "Enable", State.Bottom2DEnable, function(v) State.Bottom2DEnable = v end)
Drops.Bottom2DStyle = AddDrop(vR, "Style", {"Ribbon", "Dots", "Wave"}, State.Bottom2DStyle, function(v) State.Bottom2DStyle = v end)
Sliders.Bottom2DLength = AddSlider(vR, "Length", 6, MAX_2D_SEGMENTS, State.Bottom2DLength, "", function(v) State.Bottom2DLength = v end)
Drops.Bottom2DColor = AddDrop(vR, "Color", ColorOrder, State.Bottom2DColor, function(v) State.Bottom2DColor = v end)

-- ВКЛАДКА: МИР
AddGrp(wL, "MAP TINT & 3D SNOW", false)
Toggles.MapTintEnable = AddToggle(wL, "Map Tint", State.MapTintEnable, function(v)
	State.MapTintEnable = v
	UpdateMapTint()
end)
Drops.MapTintColor = AddDrop(wL, "Tint Color", ColorOrder, State.MapTintColor, function(v)
	State.MapTintColor = v
	UpdateMapTint()
end)
Sliders.MapTintStrength = AddSlider(wL, "Tint Strength", 5, 100, State.MapTintStrength, "%", function(v)
	State.MapTintStrength = v
	UpdateMapTint()
end)

Toggles.Snow3DEnable = AddToggle(wL, "3D Round Snow", State.Snow3DEnable, function(v) State.Snow3DEnable = v end)
Sliders.Snow3DRadius = AddSlider(wL, "Snow Radius", 8, 70, State.Snow3DRadius, "m", function(v) State.Snow3DRadius = v end)
Drops.Snow3DColor = AddDrop(wL, "Snow Color", ColorOrder, State.Snow3DColor, function(v) State.Snow3DColor = v end)

AddGrp(wL, "WORLD PARTICLES & FULLBRIGHT", true)
Toggles.WorldParticlesEnable = AddToggle(wL, "World Particles", State.WorldParticlesEnable, function(v) State.WorldParticlesEnable = v end)
Sliders.WorldParticlesRadius = AddSlider(wL, "Particle Radius", 8, 60, State.WorldParticlesRadius, "m", function(v) State.WorldParticlesRadius = v end)
Drops.WorldParticlesColor = AddDrop(wL, "Particle Color", ColorOrder, State.WorldParticlesColor, function(v) State.WorldParticlesColor = v end)
Toggles.FullbrightEnable = AddToggle(wL, "Fullbright", State.FullbrightEnable, function(v)
	SetFeatureState("FullbrightEnable", v)
end)

AddGrp(wR, "CUSTOM FOG & SKYBOX", false)
Toggles.CustomFogEnable = AddToggle(wR, "Custom Fog", State.CustomFogEnable, function(v)
	State.CustomFogEnable = v
	UpdateCustomFog()
end)
Drops.FogColor = AddDrop(wR, "Fog Color", ColorOrder, State.FogColor, function(v)
	State.FogColor = v
	UpdateCustomFog()
end)
Sliders.FogStart = AddSlider(wR, "Fog Start", 0, 150, State.FogStart, "m", function(v)
	State.FogStart = v
	UpdateCustomFog()
end)
Sliders.FogDensity = AddSlider(wR, "Fog Density", 10, 100, State.FogDensity, "%", function(v)
	State.FogDensity = v
	UpdateCustomFog()
end)

Toggles.CustomSkyboxEnable = AddToggle(wR, "Custom Skybox", State.CustomSkyboxEnable, function(v)
	State.CustomSkyboxEnable = v
	UpdateCustomSkybox()
end)
Drops.SkyboxTheme = AddDrop(wR, "Sky Theme", SkyboxOrder, State.SkyboxTheme, function(v)
	State.SkyboxTheme = v
	lastSkyTheme = nil
	UpdateCustomSkybox()
end)

-- ВКЛАДКА: ДВИЖЕНИЕ
AddGrp(mL, "FOV & CFRAME STRETCH (FIXED)", false)
Toggles.CustomFovEnable = AddToggle(mL, "Custom FOV", State.CustomFovEnable, function(v)
	SetFeatureState("CustomFovEnable", v)
end)
Sliders.CameraFovValue = AddSlider(mL, "FOV Angle", 30, 125, State.CameraFovValue, "°", function(v)
	State.CameraFovValue = v
end)

Toggles.CFrameStretchEnable = AddToggle(mL, "CFrame Stretch", State.CFrameStretchEnable, function(v)
	State.CFrameStretchEnable = v
end)
Drops.CFrameStretchMode = AddDrop(mL, "Stretch Mode", {"Wide", "Horizontal", "Ultra"}, State.CFrameStretchMode, function(v)
	State.CFrameStretchMode = v
end)
Sliders.CFrameStretchAmount = AddSlider(mL, "Stretch Force", 1, 50, State.CFrameStretchAmount, "%", function(v)
	State.CFrameStretchAmount = v
end)

AddGrp(mL, "AUTO JUMP, STRAFE & NOCLIP", true)
Toggles.AutoJumpEnable = AddToggle(mL, "Auto Jump", State.AutoJumpEnable, function(v) State.AutoJumpEnable = v end)
Toggles.AutoStrafeEnable = AddToggle(mL, "Auto Strafe", State.AutoStrafeEnable, function(v) State.AutoStrafeEnable = v end)
Sliders.AutoStrafeSpeed = AddSlider(mL, "Strafe Speed", 4, 35, State.AutoStrafeSpeed, "", function(v) State.AutoStrafeSpeed = v end)
Toggles.NoclipEnable = AddToggle(mL, "Noclip", State.NoclipEnable, function(v)
	SetFeatureState("NoclipEnable", v)
end)

AddGrp(mR, "SPINBOT & SPEEDHACK", false)
Toggles.SpinEnabled = AddToggle(mR, "SpinBot", State.SpinEnabled, function(v)
	SetFeatureState("SpinEnabled", v)
end)
Sliders.SpinSpeed = AddSlider(mR, "Spin Speed", 1, 60, State.SpinSpeed, "", function(v) State.SpinSpeed = v end)
Toggles.SpeedEnabled = AddToggle(mR, "SpeedHack", State.SpeedEnabled, function(v)
	SetFeatureState("SpeedEnabled", v)
end)
Sliders.WalkSpeed = AddSlider(mR, "WalkSpeed", 16, 150, State.WalkSpeed, "", function(v) State.WalkSpeed = v end)

AddGrp(mR, "3RD PERSON CAMERA", true)
Toggles.ThirdPerson = AddToggle(mR, "3rd Person", State.ThirdPerson, function(v)
	SetFeatureState("ThirdPerson", v)
end)
Sliders.ThirdPersonDist = AddSlider(mR, "3rd Dist", 4, 28, State.ThirdPersonDist, "m", function(v) State.ThirdPersonDist = v end)
Sliders.ThirdPersonSmooth = AddSlider(mR, "Move Smooth", 0, 20, State.ThirdPersonSmooth, "", function(v) State.ThirdPersonSmooth = v end)

-- ВКЛАДКА: BIND
local BindBarRows = {}

local function RebuildBindsBar()
	for _, ch in ipairs(BbList:GetChildren()) do
		if ch:IsA("Frame") then ch:Destroy() end
	end
	table.clear(BindBarRows)

	local activeCount = 0
	for _, item in ipairs(BindableFeatures) do
		if BoundKeys[item.key] then
			activeCount += 1
			local row = Instance.new("Frame")
			row.Name = "BindRow_" .. item.key
			row.Size = UDim2.new(1, 0, 0, 22)
			row.BackgroundColor3 = Color3.fromRGB(22, 27, 42)
			row.BackgroundTransparency = 0.12
			row.BorderSizePixel = 0
			row.ZIndex = 24
			row.Parent = BbList
			Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

			local rowStroke = Instance.new("UIStroke", row)
			rowStroke.Color = Color3.fromRGB(62, 105, 175)
			rowStroke.Thickness = 0.8
			rowStroke.Transparency = 0.45

			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(1, -56, 1, 0)
			lbl.Position = UDim2.new(0, 8, 0, 0)
			lbl.BackgroundTransparency = 1
			lbl.Text = item.label
			lbl.TextColor3 = Color3.fromRGB(232, 240, 255)
			lbl.TextSize = 9
			lbl.Font = Enum.Font.GothamMedium
			lbl.TextXAlignment = Enum.TextXAlignment.Left
			lbl.TextTruncate = Enum.TextTruncate.AtEnd
			lbl.ZIndex = 25
			lbl.Parent = row

			local stateBtn = Instance.new("TextButton")
			stateBtn.Size = UDim2.new(0, 42, 0, 15)
			stateBtn.Position = UDim2.new(1, -47, 0.5, -7.5)
			stateBtn.BorderSizePixel = 0
			stateBtn.TextSize = 8
			stateBtn.Font = Enum.Font.GothamBlack
			stateBtn.ZIndex = 25
			stateBtn.Parent = row
			Instance.new("UICorner", stateBtn).CornerRadius = UDim.new(1, 0)

			local function refreshBtn()
				local enabledNow = State[item.key] == true
				stateBtn.Text = enabledNow and "ON" or "OFF"
				stateBtn.BackgroundColor3 = enabledNow and Color3.fromRGB(45, 145, 255) or Color3.fromRGB(48, 54, 72)
				stateBtn.TextColor3 = enabledNow and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(165, 175, 198)
			end
			refreshBtn()

			stateBtn.MouseButton1Click:Connect(function()
				SetFeatureState(item.key, not State[item.key])
				refreshBtn()
			end)

			BindBarRows[item.key] = refreshBtn
		end
	end

	BindsBar.Visible = (activeCount > 0)
	BindsBar.Size = UDim2.new(0, 168, 0, 32 + activeCount * 26)
end

AddGrp(bL, "BINDS (NO VISUALS)", false)
AddGrp(bR, "QUICK TOGGLES", false)

for idx, item in ipairs(BindableFeatures) do
	local targetCol = (idx <= math.ceil(#BindableFeatures / 2)) and bL or bR
	local isBound = BoundKeys[item.key] == true

	local r = Instance.new("TextButton")
	r.Size = UDim2.new(1, 0, 0, 22)
	r.BackgroundColor3 = C.RowBg
	r.BackgroundTransparency = C.RowTrans
	r.Text = ""
	r.AutoButtonColor = false
	r.Parent = targetCol
	Instance.new("UICorner", r).CornerRadius = UDim.new(0, 5)

	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -56, 1, 0)
	l.Position = UDim2.new(0, 8, 0, 0)
	l.BackgroundTransparency = 1
	l.Text = item.label
	l.TextColor3 = C.Text
	l.TextSize = 9.2
	l.Font = Enum.Font.GothamMedium
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextTruncate = Enum.TextTruncate.AtEnd
	l.Parent = r

	local badge = Instance.new("TextLabel")
	badge.Size = UDim2.new(0, 44, 0, 14)
	badge.Position = UDim2.new(1, -50, 0.5, -7)
	badge.BackgroundColor3 = isBound and C.KeyBlue or C.OffPill
	badge.Text = isBound and "BOUND" or "BIND"
	badge.TextColor3 = Color3.fromRGB(255, 255, 255)
	badge.TextSize = 8
	badge.Font = Enum.Font.GothamBold
	badge.Parent = r
	Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 4)

	r.MouseButton1Click:Connect(function()
		BoundKeys[item.key] = not BoundKeys[item.key]
		local nowBound = BoundKeys[item.key]
		badge.Text = nowBound and "BOUND" or "BIND"
		badge.BackgroundColor3 = nowBound and C.KeyBlue or C.OffPill
		RebuildBindsBar()
	end)
end

RebuildBindsBar()

-- ============================================================================
-- ВКЛАДКА: НАСТРОЙКИ (РАБОЧАЯ КОНФИГ-СИСТЕМА СО СВОИМИ НАЗВАНИЯМИ + ИНТЕРФЕЙС + ПРОФИЛЬ)
-- ============================================================================
local stLbl
local scaleDrop
local profileNameBox
local avBtnLbl

local function ApplyProfileVisuals()
	SideTitle.Text = State.ProfileName
	FootName.Text = State.ProfileName
	WmName.Text = State.ProfileName
	if profileNameBox then
		profileNameBox.Text = State.ProfileName
	end
	AvCircle.BackgroundColor3 = (State.AvatarStyle == "accent") and State.AccentColor or Color3.fromRGB(10, 12, 16)
	if avBtnLbl then
		avBtnLbl.Text = "Avatar: " .. State.AvatarStyle
	end
end

local function ApplyConfigTable(cfgName, data)
	if type(data) ~= "table" then return false end

	if type(data.AccentR) == "number" and type(data.AccentG) == "number" and type(data.AccentB) == "number" then
		SetAccent(Color3.fromRGB(
			math.clamp(data.AccentR, 0, 255),
			math.clamp(data.AccentG, 0, 255),
			math.clamp(data.AccentB, 0, 255)
		))
	end

	for k, v in pairs(data) do
		if k ~= "ConfigNameInput" and k ~= "SelectedConfig" and k ~= "CurrentTab" and k ~= "MenuVisible" then
			SetFeatureState(k, v)
		end
	end

	State.SelectedConfig = cfgName
	State.ConfigNameInput = cfgName
	CfgChipLbl.Text = cfgName .. "  v"
	if scaleDrop then
		scaleDrop.SetVal(State.MenuScaleName)
	end
	ApplyProfileVisuals()
	lastSkyTheme = nil
	lastMapTintEnabled = nil
	UpdateMapTint()
	UpdateCustomFog()
	UpdateCustomSkybox()
	RebuildBindsBar()
	return true
end

AddGrp(cL, "CONFIGURATION", false)

local cfgNameBox = AddInputRow(cL, "Name:", State.ConfigNameInput, function(cleanName)
	State.ConfigNameInput = cleanName
	if stLbl then stLbl.Text = "Name: " .. cleanName end
end)

local function cfgKeys()
	local t = {}
	for k in pairs(ConfigStorage) do table.insert(t, k) end
	table.sort(t)
	return t
end

local selDrop = AddDrop(cL, "Selected", cfgKeys(), State.SelectedConfig, function(v)
	State.SelectedConfig = v
	State.ConfigNameInput = v
	cfgNameBox.Text = v
	CfgChipLbl.Text = v .. "  v"
	if stLbl then stLbl.Text = "Selected: " .. v end
end)

AddBtn(cL, "Save current", function()
	local rawText = cfgNameBox.Text
	if rawText == nil or rawText == "" then
		rawText = State.ConfigNameInput
	end
	local targetName = string.gsub(tostring(rawText), "^%s+", "")
	targetName = string.gsub(targetName, "%s+$", "")
	if targetName == "" then
		targetName = "default"
	end

	State.ConfigNameInput = targetName
	State.SelectedConfig = targetName
	cfgNameBox.Text = targetName
	ConfigStorage[targetName] = SnapshotState()
	selDrop.SetList(cfgKeys())
	selDrop.SetVal(targetName)
	CfgChipLbl.Text = targetName .. "  v"
	if stLbl then stLbl.Text = "Saved: " .. targetName end
end)

AddBtn(cL, "Load selected", function()
	local targetName = State.SelectedConfig
	local d = ConfigStorage[targetName]
	if not d then
		local typed = string.gsub(cfgNameBox.Text or "", "^%s+", "")
		typed = string.gsub(typed, "%s+$", "")
		if typed ~= "" and ConfigStorage[typed] then
			targetName = typed
			d = ConfigStorage[typed]
		end
	end
	if d then
		ApplyConfigTable(targetName, d)
		selDrop.SetVal(targetName)
		if stLbl then stLbl.Text = "Loaded: " .. targetName end
	else
		if stLbl then stLbl.Text = "Not found: " .. tostring(targetName) end
	end
end)

AddBtn(cL, "Export selected", function()
	local targetName = State.SelectedConfig
	local snap = ConfigStorage[targetName] or SnapshotState()
	local payload = {
		name = targetName,
		data = snap
	}
	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(payload)
	end)
	if ok and encoded then
		if setclipboard then
			pcall(setclipboard, encoded)
		end
		if stLbl then stLbl.Text = "Exported: " .. targetName end
	else
		if stLbl then stLbl.Text = "Export error" end
	end
end)

AddBtn(cL, "Import config", function()
	local rawClip = ""
	if getclipboard then
		pcall(function() rawClip = getclipboard() or "" end)
	end
	local decoded = nil
	if rawClip ~= "" then
		pcall(function() decoded = HttpService:JSONDecode(rawClip) end)
	end
	if type(decoded) == "table" then
		local impName = string.gsub(cfgNameBox.Text or "", "^%s+", "")
		impName = string.gsub(impName, "%s+$", "")
		if impName == "" then
			impName = (type(decoded.name) == "string" and decoded.name ~= "") and decoded.name or "imported"
		end
		local cfgData = (type(decoded.data) == "table") and decoded.data or decoded
		ConfigStorage[impName] = cfgData
		selDrop.SetList(cfgKeys())
		selDrop.SetVal(impName)
		ApplyConfigTable(impName, cfgData)
		if stLbl then stLbl.Text = "Imported: " .. impName end
	else
		local quickName = string.gsub(cfgNameBox.Text or "", "^%s+", "")
		quickName = string.gsub(quickName, "%s+$", "")
		if quickName == "" or quickName == "default" then
			quickName = "custom_" .. tostring(#cfgKeys())
		end
		ConfigStorage[quickName] = SnapshotState()
		selDrop.SetList(cfgKeys())
		selDrop.SetVal(quickName)
		State.SelectedConfig = quickName
		State.ConfigNameInput = quickName
		cfgNameBox.Text = quickName
		CfgChipLbl.Text = quickName .. "  v"
		if stLbl then stLbl.Text = "Saved: " .. quickName end
	end
end)

AddBtn(cL, "Delete selected", function()
	local targetName = State.SelectedConfig
	if targetName and targetName ~= "default" and ConfigStorage[targetName] then
		ConfigStorage[targetName] = nil
		State.SelectedConfig = "default"
		State.ConfigNameInput = "default"
		cfgNameBox.Text = "default"
		selDrop.SetList(cfgKeys())
		selDrop.SetVal("default")
		CfgChipLbl.Text = "default  v"
		if stLbl then stLbl.Text = "Deleted: " .. targetName end
	else
		if stLbl then stLbl.Text = "Cannot delete default" end
	end
end)

AddBtn(cL, "Refresh list", function()
	local keys = cfgKeys()
	selDrop.SetList(keys)
	if not ConfigStorage[State.SelectedConfig] then
		State.SelectedConfig = "default"
	end
	selDrop.SetVal(State.SelectedConfig)
	CfgChipLbl.Text = State.SelectedConfig .. "  v"
	if stLbl then stLbl.Text = "Configs: " .. tostring(#keys) end
end)

stLbl = AddBtn(cL, "Ready")

AddGrp(cR, "ИНТЕРФЕЙС", false)
scaleDrop = AddDrop(cR, "Масштаб меню", {"80%", "90%", "100%", "250%"}, State.MenuScaleName, function(v)
	ApplyMenuScale(v)
end)
AddColor(cR, "Menu accent", State.AccentColor)
Toggles.RainbowESP = AddToggle(cR, "Rainbow ESP", false, function(v) State.RainbowESP = v end)

AddGrp(cR, "ПРОФИЛЬ", true)
profileNameBox = AddInputRow(cR, "Name:", State.ProfileName, function(cleanProf)
	State.ProfileName = cleanProf
	ApplyProfileVisuals()
	if stLbl then stLbl.Text = "Profile: " .. cleanProf end
end)

avBtnLbl = AddBtn(cR, "Avatar: " .. State.AvatarStyle, function(l)
	State.AvatarStyle = (State.AvatarStyle == "black") and "accent" or "black"
	AvCircle.BackgroundColor3 = (State.AvatarStyle == "accent") and State.AccentColor or Color3.fromRGB(10, 12, 16)
	l.Text = "Avatar: " .. State.AvatarStyle
end)

AddBtn(cR, "Choose avatar", function()
	local ok, url = pcall(function()
		return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
	end)
	if ok and url and url ~= "" then
		local existingImg = AvCircle:FindFirstChildOfClass("ImageLabel") or Instance.new("ImageLabel")
		existingImg.Size = UDim2.new(1, 0, 1, 0)
		existingImg.BackgroundTransparency = 1
		existingImg.Image = url
		existingImg.Parent = AvCircle
		Instance.new("UICorner", existingImg).CornerRadius = UDim.new(1, 0)
		if stLbl then stLbl.Text = "Avatar loaded" end
	end
end)

AddBtn(cR, "Reset avatar", function()
	State.AvatarStyle = "black"
	AvCircle.BackgroundColor3 = Color3.fromRGB(10, 12, 16)
	local img = AvCircle:FindFirstChildOfClass("ImageLabel")
	if img then img:Destroy() end
	if avBtnLbl then avBtnLbl.Text = "Avatar: black" end
	if stLbl then stLbl.Text = "Avatar reset" end
end)

-- ============================================================================
-- 12. ГЛАВНЫЙ ЦИКЛ РЕНДЕРА
-- ============================================================================
local spinAngle = 0
local crossAngle = 0
local smoothedCamPos = nil
local lastMapScanTime = 0
local strafeDir = 1
local lastStrafeFlip = 0

RunService.RenderStepped:Connect(function(dt)
	local now = tick()
	if State.RainbowESP then
		SetAccent(Color3.fromHSV((now * 0.25) % 1, 0.45, 1))
	end

	local cam = Workspace.CurrentCamera
	if not cam then return end

	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X * 0.5, vp.Y * 0.5)

	local targetFov = State.CustomFovEnable and State.CameraFovValue or 70
	if State.CFrameStretchEnable then
		local stretchRatio = State.CFrameStretchAmount / 50
		if State.CFrameStretchMode == "Ultra" then
			targetFov = math.clamp(targetFov + stretchRatio * 24, 30, 125)
		elseif State.CFrameStretchMode == "Horizontal" then
			targetFov = math.clamp(targetFov + stretchRatio * 14, 30, 125)
		else
			targetFov = math.clamp(targetFov + stretchRatio * 18, 30, 125)
		end
	end
	if math.abs(cam.FieldOfView - targetFov) > 0.05 then
		cam.FieldOfView = targetFov
	end

	CrosshairHolder.Visible = State.CrosshairEnable
	if State.CrosshairEnable then
		CrosshairHolder.Position = UDim2.fromOffset(center.X, center.Y)
		crossAngle = (crossAngle + State.CrosshairSpinSpeed * dt) % 360
		CrossRotor.Rotation = crossAngle

		local armLen = State.CrosshairLength
		local gap = 7
		local armThick = 1.5
		local offsets = {
			{pos = UDim2.new(0.5, 0, 0.5, -(gap + armLen * 0.5)), size = UDim2.fromOffset(armThick, armLen), hue = 0.00},
			{pos = UDim2.new(0.5, gap + armLen * 0.5, 0.5, 0), size = UDim2.fromOffset(armLen, armThick), hue = 0.25},
			{pos = UDim2.new(0.5, 0, 0.5, gap + armLen * 0.5), size = UDim2.fromOffset(armThick, armLen), hue = 0.50},
			{pos = UDim2.new(0.5, -(gap + armLen * 0.5), 0.5, 0), size = UDim2.fromOffset(armLen, armThick), hue = 0.75}
		}
		for idx, arm in ipairs(CrossArms) do
			local cfg = offsets[idx]
			arm.Position = cfg.pos
			arm.Size = cfg.size
			arm.BackgroundColor3 = Color3.fromHSV(((now * 0.55) + cfg.hue) % 1, 0.9, 1)
		end

		CrossBottomLabel.TextSize = State.CrosshairLabelSize
		CrossBottomLabel.Size = UDim2.new(0, math.max(120, State.CrosshairLabelSize * 7), 0, State.CrosshairLabelSize + 8)
		CrossBottomLabel.Position = UDim2.new(0.5, 0, 0.5, math.max(24, gap + armLen + 10))
		CrossBottomLabel.TextColor3 = Color3.fromHSV((now * 0.45) % 1, 0.88, 1)
	end

	if State.MapTintEnable and (now - lastMapScanTime) > 1.2 then
		lastMapScanTime = now
		UpdateMapTint()
	elseif not State.MapTintEnable then
		UpdateMapTint()
	end
	UpdateFullbright()
	UpdateCustomFog()
	UpdateCustomSkybox()

	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")

	if char then
		ApplyNoclipStep(char, State.NoclipEnable)
	end

	local activeFovRadius = State.AimFOV
	if State.DynamicFOV then
		local moveBoost = (hum and hum.MoveDirection.Magnitude > 0.05) and 14 or 0
		local pulse = math.sin(now * 5) * 4
		activeFovRadius = math.clamp(State.AimFOV + moveBoost + pulse, 24, 380)
	end

	local targetPart, targetPlr = GetBestTarget(activeFovRadius)
	SilentTargetPart = State.SilentAimEnabled and targetPart or nil

	local showFov = State.ShowFOV and (State.AimbotEnabled or State.SilentAimEnabled)
	FovHolder.Visible = showFov
	if showFov then
		local fovCol = ResolveColor(State.FovColor)
		FovHolder.Position = UDim2.fromOffset(center.X, center.Y)
		FovHolder.Size = UDim2.fromOffset(activeFovRadius * 2, activeFovRadius * 2)
		FovCircle.BackgroundColor3 = fovCol
		FovCircle.BackgroundTransparency = State.DynamicFOV and 0.87 or 0.91
		FovStroke.Color = fovCol
		FovCenterLine.BackgroundColor3 = fovCol

		if targetPart then
			local sp = cam:WorldToViewportPoint(targetPart.Position)
			if sp.Z > 0 then
				local delta = Vector2.new(sp.X, sp.Y) - center
				local distPx = delta.Magnitude
				if distPx > 2 then
					FovCenterLine.Visible = true
					FovCenterLine.Size = UDim2.fromOffset(math.min(distPx, activeFovRadius), 2)
					FovCenterLine.Rotation = math.deg(math.atan2(delta.Y, delta.X))
				else
					FovCenterLine.Visible = false
				end
			else
				FovCenterLine.Visible = false
			end
		else
			FovCenterLine.Visible = false
		end

		FovMinecraftLabel.TextColor3 = Color3.fromHSV((now * 0.45) % 1, 0.85, 1)
	end

	if State.TargetLockMarkerEnable and targetPlr and targetPlr.Character then
		local lChar = targetPlr.Character
		local lHum = lChar:FindFirstChildOfClass("Humanoid")
		local lRoot = lChar:FindFirstChild("HumanoidRootPart")
		local lHead = lChar:FindFirstChild("Head")
		if lHum and lHum.Health > 0 and lRoot and lHead then
			local tSp, tVis = cam:WorldToViewportPoint(lHead.Position + Vector3.new(0, 0.8, 0))
			local bSp, bVis = cam:WorldToViewportPoint(lRoot.Position - Vector3.new(0, 2.8, 0))
			if (tVis or bVis) and tSp.Z > 0 then
				local mh = math.max(18, math.abs(bSp.Y - tSp.Y))
				local mw = mh * 0.62
				TargetLockMarker.Visible = true
				TargetLockMarker.Size = UDim2.fromOffset(mw, mh)
				TargetLockMarker.Position = UDim2.fromOffset(tSp.X, tSp.Y + mh * 0.5)
				local lockCol = ResolveColor(State.TargetLockColor)
				TargetLockMarker.BackgroundColor3 = lockCol
				TargetLockStroke.Color = lockCol
			else
				TargetLockMarker.Visible = false
			end
		else
			TargetLockMarker.Visible = false
		end
	else
		TargetLockMarker.Visible = false
	end

	if State.TargetDotEnable and targetPart and targetPart.Parent then
		local dSp, dVis = cam:WorldToViewportPoint(targetPart.Position)
		if dVis and dSp.Z > 0 then
			TargetDotFrame.Visible = true
			TargetDotFrame.Position = UDim2.fromOffset(dSp.X, dSp.Y)
			TargetDotFrame.BackgroundColor3 = ResolveColor(State.TargetDotColor)
		else
			TargetDotFrame.Visible = false
		end
	else
		TargetDotFrame.Visible = false
	end

	local snowAnchor = (root and root.Position) or cam.CFrame.Position
	local snowCol = ResolveColor(State.Snow3DColor)
	for _, sn in ipairs(Snowflakes) do
		if State.Snow3DEnable then
			sn.heightOffset -= sn.fallSpeed * dt
			if sn.heightOffset < -7 then
				sn.heightOffset = 18
			end
			sn.angle += dt * 0.35
			local rDist = State.Snow3DRadius * sn.distFactor
			local swayX = math.cos(now * 1.4 + sn.swaySeed) * 0.8
			local swayZ = math.sin(now * 1.4 + sn.swaySeed) * 0.8
			local pos = Vector3.new(
				snowAnchor.X + math.cos(sn.angle) * rDist + swayX,
				snowAnchor.Y + sn.heightOffset,
				snowAnchor.Z + math.sin(sn.angle) * rDist + swayZ
			)
			sn.part.Position = pos
			sn.part.Color = (State.Snow3DColor == "Rainbow") and ResolveColor("Rainbow", sn.distFactor) or snowCol
			sn.part.Transparency = 0.12
		else
			sn.part.Transparency = 1
		end
	end

	local wpCol = ResolveColor(State.WorldParticlesColor)
	for _, wp in ipairs(WorldParticles) do
		if State.WorldParticlesEnable then
			local a = wp.theta + now * wp.speed
			local rDist = State.WorldParticlesRadius * wp.distFactor
			local yOff = math.sin(now * 1.8 + wp.phase) * (State.WorldParticlesRadius * 0.35)
			local pos = Vector3.new(
				snowAnchor.X + math.cos(a) * rDist,
				snowAnchor.Y + yOff,
				snowAnchor.Z + math.sin(a) * rDist
			)
			wp.part.Position = pos
			wp.part.Color = (State.WorldParticlesColor == "Rainbow") and ResolveColor("Rainbow", wp.distFactor) or wpCol
			wp.part.Transparency = 0.15
		else
			wp.part.Transparency = 1
		end
	end

	if hum and root and hum.Health > 0 then
		local ctrlHeld = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)

		if State.AutoJumpEnable or (State.AutoStrafeEnable and ctrlHeld) then
			if hum.FloorMaterial ~= Enum.Material.Air then
				hum.Jump = true
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end

		if State.AutoStrafeEnable then
			local interval = math.clamp(0.45 - (State.AutoStrafeSpeed / 35) * 0.25, 0.14, 0.45)
			if (now - lastStrafeFlip) >= interval then
				lastStrafeFlip = now
				strafeDir = -strafeDir
			end
			local rightVec = cam.CFrame.RightVector
			local flatRight = Vector3.new(rightVec.X, 0, rightVec.Z)
			if flatRight.Magnitude > 0.01 then
				flatRight = flatRight.Unit
				local moveVec = flatRight * strafeDir
				if ctrlHeld then
					local fwdVec = cam.CFrame.LookVector
					local flatFwd = Vector3.new(fwdVec.X, 0, fwdVec.Z)
					if flatFwd.Magnitude > 0.01 then
						moveVec = (flatFwd.Unit * 0.65 + flatRight * strafeDir * 0.85).Unit
					end
				end
				hum:Move(moveVec, false)
				root.CFrame = root.CFrame + (moveVec * State.AutoStrafeSpeed * dt * 0.45)
			end
		end

		if State.SpeedEnabled then
			hum.WalkSpeed = State.WalkSpeed
			if hum.MoveDirection.Magnitude > 0.05 then
				local extra = math.max(0, State.WalkSpeed - 16)
				root.CFrame = root.CFrame + (hum.MoveDirection * extra * dt * 0.35)
			end
		end

		if State.SpinEnabled then
			hum.AutoRotate = false
			spinAngle = (spinAngle + State.SpinSpeed * dt * 18) % 360
			root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, math.rad(spinAngle), 0)
		elseif hum.AutoRotate == false then
			hum.AutoRotate = true
		end

		if State.ThirdPerson then
			pcall(function()
				if player.CameraMode == Enum.CameraMode.LockFirstPerson then
					player.CameraMode = Enum.CameraMode.Classic
				end
				player.CameraMinZoomDistance = State.ThirdPersonDist
				player.CameraMaxZoomDistance = State.ThirdPersonDist
			end)

			if State.ThirdPersonSmooth > 0 then
				local targetCamPos = cam.CFrame.Position
				if not smoothedCamPos or (smoothedCamPos - targetCamPos).Magnitude > 25 then
					smoothedCamPos = targetCamPos
				else
					local smoothFactor = math.clamp(dt * math.max(2, 24 - State.ThirdPersonSmooth), 0.06, 1)
					smoothedCamPos = smoothedCamPos:Lerp(targetCamPos, smoothFactor)
				end
				local rot = cam.CFrame - cam.CFrame.Position
				cam.CFrame = CFrame.new(smoothedCamPos) * rot
			else
				smoothedCamPos = nil
			end
		else
			smoothedCamPos = nil
		end

		if State.WalkStrip3DEnable then
			if hum.MoveDirection.Magnitude > 0.05 and (now - lastStripRecord) >= 0.035 then
				lastStripRecord = now
				local footPos = root.Position - Vector3.new(0, 2.7, 0)
				table.insert(WalkStripHistory, 1, {
					pos = footPos,
					look = root.CFrame.LookVector
				})
				while #WalkStripHistory > MAX_WALK_STRIP do
					table.remove(WalkStripHistory)
				end
			end

			local stripCol = ResolveColor(State.WalkStrip3DColor)
			for i, seg in ipairs(WalkStripSegments) do
				local item = WalkStripHistory[i]
				if item then
					local ratio = 1 - ((i - 1) / MAX_WALK_STRIP)
					seg.Color = stripCol
					seg.Transparency = math.clamp(1 - ratio * 0.85, 0.1, 1)
					if State.WalkStrip3DStyle == "Bars" then
						seg.Size = Vector3.new(1.5 * ratio + 0.3, 0.08, 0.35)
					else
						seg.Size = Vector3.new(1.15 * ratio + 0.2, 0.05, 0.85)
					end
					seg.CFrame = CFrame.lookAt(item.pos, item.pos + item.look)
				else
					seg.Transparency = 1
				end
			end
		else
			table.clear(WalkStripHistory)
			for _, seg in ipairs(WalkStripSegments) do
				seg.Transparency = 1
			end
		end
	end

	if State.AimbotEnabled and targetPart then
		local aimCFrame = CFrame.lookAt(cam.CFrame.Position, targetPart.Position)
		local alpha = math.clamp(dt * math.max(1, 22 - State.Smoothness), 0.05, 1)
		cam.CFrame = cam.CFrame:Lerp(aimCFrame, alpha)
	end

	for key, refreshFn in pairs(BindBarRows) do
		if refreshFn then refreshFn() end
	end

	if State.TargetHudEnable and targetPlr and targetPlr.Character then
		local tChar = targetPlr.Character
		local tHum = tChar:FindFirstChildOfClass("Humanoid")
		local tRoot = tChar:FindFirstChild("HumanoidRootPart") or tChar:FindFirstChild("Head")
		if tHum and tHum.Health > 0 and tRoot and tRoot:IsA("BasePart") then
			TargetHud.Visible = true
			ThName.Text = targetPlr.DisplayName
			local hpRatio = math.clamp(tHum.Health / math.max(1, tHum.MaxHealth), 0, 1)
			local dist = root and math.floor((tRoot.Position - root.Position).Magnitude + 0.5) or 0
			ThMeta.Text = string.format("%d HP • %dm", math.floor(tHum.Health), dist)
			ThHpFill.Size = UDim2.new(hpRatio, 0, 1, 0)
			ThHpFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - hpRatio), 215 * hpRatio, 110)
			local avUrl = GetCachedAvatar(targetPlr)
			if avUrl ~= "" then
				ThAvatar.Image = avUrl
			end
		else
			TargetHud.Visible = false
		end
	else
		TargetHud.Visible = false
	end

	for i = #ActiveTracers, 1, -1 do
		local tr = ActiveTracers[i]
		tr.elapsed += dt
		local t = tr.elapsed / tr.duration
		if t >= 1 then
			if tr.part then tr.part:Destroy() end
			table.remove(ActiveTracers, i)
		else
			tr.part.Transparency = math.clamp(0.1 + t * 0.9, 0, 1)
			local thick = math.max(0.015, 0.1 * (1 - t))
			tr.part.Size = Vector3.new(thick, thick, (tr.endPos - tr.startPos).Magnitude)
		end
	end

	for i = #ActiveKillParticles, 1, -1 do
		local kp = ActiveKillParticles[i]
		kp.elapsed += dt
		local t = kp.elapsed / kp.duration
		if t >= 1 then
			for _, it in ipairs(kp.items) do
				if it.part then it.part:Destroy() end
			end
			table.remove(ActiveKillParticles, i)
		else
			for _, it in ipairs(kp.items) do
				it.vel = it.vel + Vector3.new(0, -28 * dt, 0)
				it.pos = it.pos + it.vel * dt
				it.part.Position = it.pos
				it.part.CFrame = CFrame.new(it.pos) * CFrame.Angles(
					it.rotVel.X * kp.elapsed,
					it.rotVel.Y * kp.elapsed,
					it.rotVel.Z * kp.elapsed
				)
				it.part.Transparency = math.clamp(t * 0.95, 0, 1)
			end
		end
	end

	for i = #ActiveJumpRings, 1, -1 do
		local ring = ActiveJumpRings[i]
		ring.elapsed += dt
		local t = ring.elapsed / ring.duration
		if t >= 1 then
			if ring.model then ring.model:Destroy() end
			table.remove(ActiveJumpRings, i)
		else
			local curR = math.max(0.5, ring.maxR * (1 - (1 - t) ^ 2))
			for _, item in ipairs(ring.segs) do
				local a = ((item.index - 1) / #ring.segs) * math.pi * 2
				local pPos = ring.origin + Vector3.new(math.cos(a) * curR, 0, math.sin(a) * curR)
				local arcLen = (2 * math.pi * curR / #ring.segs) * 0.82
				item.part.Size = Vector3.new(arcLen, 0.05, ring.thick)
				item.part.CFrame = CFrame.lookAt(pPos, ring.origin + Vector3.new(math.cos(a + 0.1) * curR, 0, math.sin(a + 0.1) * curR))
				item.part.Color = ring.color
				item.part.Transparency = math.clamp(0.15 + t * 0.85, 0, 1)
			end
		end
	end

	local trailCol = ResolveColor(State.TrailColor)
	local chamsCol = ResolveColor(State.ChamsColor)
	local arrowCol = ResolveColor(State.OffscreenArrowColor)
	local anyEsp = State.BoxESP or State.HealthBar or State.Snaplines or State.Nicknames or State.EspDistance or State.EspAvatar
	local offscreenIdx = 0
	local arrowRingRadius = math.min(vp.X, vp.Y) * 0.24

	for _, plr in ipairs(Players:GetPlayers()) do
		local isLocal = (plr == player)
		local ch = plr.Character

		if ch and ch.Parent then
			if not isLocal then
				WatchShooterCharacter(plr, ch)
				local rPart = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("Head")
				local hObj = ch:FindFirstChildOfClass("Humanoid")
				if rPart and rPart:IsA("BasePart") and hObj and hObj.Health > 0 then
					LastEnemyPos[plr] = rPart.Position
				elseif hObj and hObj.Health <= 0 then
					TryFireYourKillEffects(plr, ch)
				end
			end

			local showCustomModel = State.CustomModelEnable and ((isLocal and State.CustomModelLocal) or (not isLocal and State.CustomModelPeople))
			if showCustomModel then
				BuildCustomModelForChar(ch)
				if CustomModelRigs[ch] then
					CustomModelRigs[ch].model.Parent = WorldVisualsFolder
					UpdateCustomModelRig(CustomModelRigs[ch], State.CustomModelColor, now, State.CustomModelScale, State.CustomModelSpin)
				end
			elseif CustomModelRigs[ch] then
				DestroyCustomModelForChar(ch)
			end

			local showHat = State.ChinaHatEnable and ((isLocal and State.ChinaHatLocal) or (not isLocal and State.ChinaHatPeople))
			if showHat then
				BuildHatForChar(ch)
				if HatRigs[ch] then
					HatRigs[ch].model.Parent = WorldVisualsFolder
					UpdateHatRig(HatRigs[ch], State.ChinaHatColor, now, State.ChinaHatSize)
				end
			elseif HatRigs[ch] then
				DestroyHatForChar(ch)
			end

			local showTrail = State.TrailEnable and ((isLocal and State.TrailLocal) or (not isLocal and State.TrailPeople))
			if showTrail then
				BuildTrailForChar(ch)
				if TrailRigs[ch] and TrailRigs[ch].trail then
					TrailRigs[ch].trail.Enabled = true
					TrailRigs[ch].trail.Color = ColorSequence.new(trailCol)
				end
			elseif TrailRigs[ch] and TrailRigs[ch].trail then
				TrailRigs[ch].trail.Enabled = false
			end

			local showChams = State.ChamsEnable and ((isLocal and State.ChamsLocal) or (not isLocal and State.ChamsPeople))
			if showChams then
				ApplyHighlightChams(ch, chamsCol)
			else
				RemoveHighlightChams(ch)
			end
		end

		local e = EspEntries[plr]
		if e then
			local skipTeam = State.EspTeamCheck and IsTeammate(plr)
			if skipTeam or not ch or not ch.Parent then
				HideEntry(e)
				continue
			end

			local pHum = ch:FindFirstChildOfClass("Humanoid")
			local pRoot = ch:FindFirstChild("HumanoidRootPart")
			local pHead = ch:FindFirstChild("Head")
			if not (pHum and pHum.Health > 0 and pRoot and pHead) then
				HideEntry(e)
				continue
			end

			if State.OffscreenArrowsEnable and offscreenIdx < MAX_OFFSCREEN_ARROWS then
				local sp, onScr = cam:WorldToViewportPoint(pRoot.Position)
				local inBounds = onScr and sp.Z > 0 and sp.X >= 0 and sp.X <= vp.X and sp.Y >= 0 and sp.Y <= vp.Y
				if not inBounds then
					local rel = cam.CFrame:PointToObjectSpace(pRoot.Position)
					local ang = math.atan2(rel.Y, rel.X)
					offscreenIdx += 1
					local arr = OffscreenArrowPool[offscreenIdx]
					arr.Visible = true
					arr.TextColor3 = arrowCol
					arr.Position = UDim2.fromOffset(
						center.X + math.cos(ang) * arrowRingRadius,
						center.Y - math.sin(ang) * arrowRingRadius
					)
					arr.Rotation = -math.deg(ang)
				end
			end

			if not anyEsp then
				HideEntry(e)
				continue
			end

			local topVec, topVis = cam:WorldToViewportPoint(pHead.Position + Vector3.new(0, 0.85, 0))
			local botVec, botVis = cam:WorldToViewportPoint(pRoot.Position - Vector3.new(0, 3.0, 0))
			if (topVis or botVis) and topVec.Z > 0 then
				local h = math.max(16, math.abs(botVec.Y - topVec.Y))
				local w = h * 0.56
				local x = topVec.X - w * 0.5
				local y = topVec.Y
				local activeCol = State.AccentColor
				local distStuds = root and math.floor((pRoot.Position - root.Position).Magnitude + 0.5) or 0
				local gradRot = (now * 45) % 360

				e.Box.Visible = State.BoxESP
				if State.BoxESP then
					e.Box.Position = UDim2.fromOffset(x, y)
					e.Box.Size = UDim2.fromOffset(w, h)
					e.BoxStroke.Color = activeCol
					e.BoxStroke.Thickness = State.EspGlow and 2.1 or 1.4
					e.Box.BackgroundTransparency = State.EspGlow and 0.9 or 1
					e.BoxGrad.Enabled = State.EspGradient
					e.BoxGrad.Rotation = gradRot
				end

				e.HpBg.Visible = State.HealthBar
				if State.HealthBar then
					local ratio = math.clamp(pHum.Health / math.max(1, pHum.MaxHealth), 0, 1)
					e.HpBg.Position = UDim2.fromOffset(x - 6, y)
					e.HpBg.Size = UDim2.fromOffset(3.5, h)
					e.HpBgStroke.Transparency = State.EspGlow and 0.25 or 1
					e.HpFill.Size = UDim2.new(1, 0, ratio, 0)
					e.HpFill.Position = UDim2.new(0, 0, 1 - ratio, 0)
					e.HpFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - ratio), 225 * ratio, 85)
					e.HpGrad.Enabled = State.EspGradient
					e.HpGrad.Rotation = gradRot
				end

				e.Snap.Visible = State.Snaplines
				if State.Snaplines then
					local p1 = Vector2.new(center.X, vp.Y)
					local p2 = Vector2.new(x + w * 0.5, y + h)
					local diff = p2 - p1
					e.Snap.Position = UDim2.fromOffset((p1.X + p2.X) * 0.5, (p1.Y + p2.Y) * 0.5)
					e.Snap.Size = UDim2.fromOffset(diff.Magnitude, State.EspGlow and 2.2 or 1.4)
					e.Snap.Rotation = math.deg(math.atan2(diff.Y, diff.X))
					e.Snap.BackgroundColor3 = activeCol
					e.SnapGrad.Enabled = State.EspGradient
					e.SnapGrad.Rotation = gradRot
				end

				local showHeader = State.Nicknames or State.EspAvatar
				e.HeadHolder.Visible = showHeader
				if showHeader then
					e.HeadHolder.Position = UDim2.fromOffset(x + w * 0.5, y - 3)
					e.Avatar.Visible = State.EspAvatar
					e.AvStroke.Color = activeCol
					e.AvStroke.Thickness = State.EspGlow and 1.6 or 1
					e.NameLbl.Visible = State.Nicknames
					e.NameLbl.Text = plr.DisplayName .. " [" .. math.floor(pHum.Health) .. "HP]"
					e.NameLbl.TextStrokeTransparency = State.EspGlow and 0.2 or 0.75
					e.NameGrad.Enabled = State.EspGradient
					e.NameGrad.Rotation = gradRot
					e.Avatar.Position = (State.EspAvatar and not State.Nicknames) and UDim2.new(0.5, 0, 1, -18) or UDim2.new(0.5, 0, 0, 0)
				end

				e.DistLbl.Visible = State.EspDistance
				if State.EspDistance then
					e.DistLbl.Position = UDim2.fromOffset(x + w * 0.5, y + h + 2)
					e.DistLbl.Text = tostring(distStuds) .. "m"
					e.DistLbl.TextStrokeTransparency = State.EspGlow and 0.4 or 0.8
				end
			else
				HideEntry(e)
			end
		end
	end

	for i = offscreenIdx + 1, MAX_OFFSCREEN_ARROWS do
		OffscreenArrowPool[i].Visible = false
	end

	if State.Bottom2DEnable then
		local baseX = vp.X * 0.5
		if root then
			local sp = cam:WorldToViewportPoint(root.Position)
			if sp.Z > 0 then
				baseX = math.clamp(sp.X, 60, vp.X - 60)
			end
		end

		local baseY = vp.Y - 26 + (State.Bottom2DStyle == "Wave" and (math.sin(now * 6) * 8) or 0)
		table.insert(BottomPoints, 1, Vector2.new(baseX, baseY))
		while #BottomPoints > State.Bottom2DLength do
			table.remove(BottomPoints)
		end

		local col2D = ResolveColor(State.Bottom2DColor)
		for i, seg in ipairs(BottomPool) do
			if i <= #BottomPoints then
				local pt = BottomPoints[i]
				local ratio = 1 - ((i - 1) / math.max(1, State.Bottom2DLength))
				seg.Visible = true
				seg.BackgroundColor3 = col2D
				seg.BackgroundTransparency = math.clamp(1 - ratio * 0.85, 0.1, 0.95)
				if State.Bottom2DStyle == "Dots" then
					local dSize = math.max(4, 10 * ratio)
					seg.Size = UDim2.fromOffset(dSize, dSize)
					seg.Position = UDim2.fromOffset(pt.X, pt.Y - (i - 1) * 2.5)
					seg.Rotation = 0
				else
					seg.Size = UDim2.fromOffset(math.max(10, 46 * ratio), math.max(2, 5 * ratio))
					seg.Position = UDim2.fromOffset(pt.X, pt.Y - (i - 1) * 1.5)
					seg.Rotation = (State.Bottom2DStyle == "Wave") and (math.cos(now * 6 + i * 0.3) * 18) or 0
				end
			else
				seg.Visible = false
			end
		end
	else
		table.clear(BottomPoints)
		for _, seg in ipairs(BottomPool) do
			seg.Visible = false
		end
	end
end)