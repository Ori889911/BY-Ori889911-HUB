--[[
	BY ORI HUB V5.7 — "By Ori889911 And Ori" (4K Crystal Edition)
	Code-gate: get your code from the website, enter it here to unlock.

	★ NEW in 5.7 — "4K" polish pass, every design
	  · Galaxy starfield rebuilt from scratch: true deep-black space,
	    205 crisp tiny stars in 3 parallax layers, layered soft bloom
	    + cross sparkle on the brightest stars, ultra-soft radial
	    nebula wisps (no more grey discs), gentler fading meteors.
	  · New soft drop shadow behind the window (real depth).
	  · All 5 themes re-balanced: deeper blacks, richer rows,
	    cleaner contrast.
	  · Soft selected-page tint, glass sheen on every list,
	    accent hover on buttons, thinner accent scrollbar,
	    sidebar footer with the hide-key hint.

	Run as a LocalScript (StarterPlayerScripts) or on the client.
	RightShift hides / shows the hub.
]]

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService   = game:GetService("RunService")
local Player       = Players.LocalPlayer
local PlayerGui    = Player:WaitForChild("PlayerGui")

local INTERVAL = 60

local function CalcCode(seed)
	local v = (seed * 1664525 + 1013904223) % (2^32)
	return string.format("%06d", v % 1000000)
end

local function CurrentSeed()
	return math.floor(os.time() / INTERVAL)
end

local function ValidCode(input)
	local seed = CurrentSeed()
	return input == CalcCode(seed) or input == CalcCode(seed - 1)
end

local GateGui = Instance.new("ScreenGui")
GateGui.Name           = "BY_ORI_GATE"
GateGui.ResetOnSpawn   = false
GateGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GateGui.IgnoreGuiInset = true
GateGui.Parent         = PlayerGui

local Dim = Instance.new("Frame")
Dim.Size                   = UDim2.fromScale(1,1)
Dim.BackgroundColor3       = Color3.fromRGB(6,7,10)
Dim.BackgroundTransparency = 0.18
Dim.BorderSizePixel        = 0
Dim.ZIndex                 = 10
Dim.Parent                 = GateGui

local RainbowBack = Instance.new("Frame")
RainbowBack.Size                   = UDim2.fromOffset(386, 346)
RainbowBack.AnchorPoint            = Vector2.new(0.5, 0.5)
RainbowBack.Position               = UDim2.fromScale(0.5, 0.5)
RainbowBack.BackgroundColor3       = Color3.new(1,1,1)
RainbowBack.BackgroundTransparency = 0
RainbowBack.BorderSizePixel        = 0
RainbowBack.ZIndex                 = 11
RainbowBack.Parent                 = GateGui
Instance.new("UICorner", RainbowBack).CornerRadius = UDim.new(0, 25)

local RbGrad = Instance.new("UIGradient")
RbGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,60,140)),
	ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255,175,45)),
	ColorSequenceKeypoint.new(0.40, Color3.fromRGB(60,255,175)),
	ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0,195,255)),
	ColorSequenceKeypoint.new(0.80, Color3.fromRGB(165,80,255)),
	ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255,60,140)),
})
RbGrad.Parent = RainbowBack

local Card = Instance.new("Frame")
Card.Size                   = UDim2.fromOffset(380, 340)
Card.AnchorPoint            = Vector2.new(0.5, 0.5)
Card.Position               = UDim2.fromScale(0.5, 0.5)
Card.BackgroundColor3       = Color3.fromRGB(16,17,22)
Card.BackgroundTransparency = 0.04
Card.BorderSizePixel        = 0
Card.ZIndex                 = 12
Card.ClipsDescendants       = true
Card.Parent                 = GateGui
Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 22)

local Sheen = Instance.new("Frame")
Sheen.Size = UDim2.fromScale(1,1)
Sheen.BackgroundColor3 = Color3.new(1,1,1)
Sheen.BackgroundTransparency = 0
Sheen.BorderSizePixel = 0
Sheen.ZIndex = 13
Sheen.Parent = Card
Instance.new("UICorner", Sheen).CornerRadius = UDim.new(0, 22)
local SheenGrad = Instance.new("UIGradient")
SheenGrad.Rotation = 90
SheenGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.84),
	NumberSequenceKeypoint.new(0.45, 0.96),
	NumberSequenceKeypoint.new(1, 1),
})
SheenGrad.Parent = Sheen

local function MakeLbl(text, size, bold, yPos)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1,-40,0,size+4)
	l.Position = UDim2.fromOffset(20, yPos)
	l.BackgroundTransparency = 1
	l.Text = text
	l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
	l.TextSize = size
	l.TextColor3 = bold and Color3.fromRGB(240,242,250) or Color3.fromRGB(122,127,150)
	l.TextXAlignment = Enum.TextXAlignment.Center
	l.ZIndex = 14
	l.Parent = Card
	return l
end

MakeLbl("By Ori889911 And Ori", 15, true, 18)
MakeLbl("Visit the site, copy the code and enter it here.", 12, false, 42)

local TimerLbl = MakeLbl("", 11, false, 62)
TimerLbl.TextColor3 = Color3.fromRGB(90,95,120)

local InputFrame = Instance.new("Frame")
InputFrame.Size = UDim2.new(1,-40,0,52)
InputFrame.Position = UDim2.fromOffset(20, 110)
InputFrame.BackgroundColor3 = Color3.fromRGB(28,30,42)
InputFrame.BackgroundTransparency = 0.08
InputFrame.BorderSizePixel = 0
InputFrame.ZIndex = 14
InputFrame.Parent = Card
Instance.new("UICorner", InputFrame).CornerRadius = UDim.new(0,14)
local InputStroke = Instance.new("UIStroke")
InputStroke.Thickness = 1.5
InputStroke.Color = Color3.fromRGB(88,101,242)
InputStroke.Transparency = 0.45
InputStroke.Parent = InputFrame

local InputBox = Instance.new("TextBox")
InputBox.Size = UDim2.fromScale(1,1)
InputBox.BackgroundTransparency = 1
InputBox.Font = Enum.Font.GothamBold
InputBox.TextSize = 26
InputBox.TextColor3 = Color3.fromRGB(240,242,250)
InputBox.PlaceholderText = "Enter the code from the site…"
InputBox.PlaceholderColor3 = Color3.fromRGB(55,60,82)
InputBox.Text = ""
InputBox.ClearTextOnFocus = false
InputBox.TextXAlignment = Enum.TextXAlignment.Center
InputBox.ZIndex = 15
InputBox.Parent = InputFrame

local ErrLbl = MakeLbl("", 12, false, 172)
ErrLbl.TextColor3 = Color3.fromRGB(240,71,71)

local BtnFrame = Instance.new("Frame")
BtnFrame.Size = UDim2.new(1,-40,0,46)
BtnFrame.Position = UDim2.fromOffset(20, 194)
BtnFrame.BackgroundColor3 = Color3.fromRGB(88,101,242)
BtnFrame.BackgroundTransparency = 0.08
BtnFrame.BorderSizePixel = 0
BtnFrame.ZIndex = 14
BtnFrame.Parent = Card
Instance.new("UICorner", BtnFrame).CornerRadius = UDim.new(0,14)

local BtnLabel = Instance.new("TextLabel")
BtnLabel.Size = UDim2.fromScale(1,1)
BtnLabel.BackgroundTransparency = 1
BtnLabel.Font = Enum.Font.GothamBold
BtnLabel.TextSize = 15
BtnLabel.TextColor3 = Color3.new(1,1,1)
BtnLabel.Text = "Open the Hub ←"
BtnLabel.ZIndex = 15
BtnLabel.Parent = BtnFrame

local BtnClick = Instance.new("TextButton")
BtnClick.Size = UDim2.fromScale(1,1)
BtnClick.BackgroundTransparency = 1
BtnClick.Text = ""
BtnClick.ZIndex = 16
BtnClick.Parent = BtnFrame

local SiteLbl = MakeLbl("Visit the site to get the current code", 10, false, 250)
SiteLbl.TextColor3 = Color3.fromRGB(50,55,75)

local gateActive = true

RunService.RenderStepped:Connect(function(dt)
	if not gateActive then return end
	RbGrad.Rotation = (RbGrad.Rotation + dt * 110) % 360
	local seed = CurrentSeed()
	local remaining = INTERVAL - (os.time() - seed * INTERVAL)
	TimerLbl.Text = "Code changes in " .. tostring(math.max(0, remaining)) .. " seconds"
end)

local function ShakeCard()
	for i = 1, 6 do
		local dir = (i % 2 == 0) and 7 or -7
		TweenService:Create(Card, TweenInfo.new(0.05), { Position = UDim2.new(0.5, dir, 0.5, 0) }):Play()
		task.wait(0.055)
	end
	TweenService:Create(Card, TweenInfo.new(0.08), { Position = UDim2.fromScale(0.5, 0.5) }):Play()
end

local function LaunchHub()
	gateActive = false
	TweenService:Create(Dim, TweenInfo.new(0.4), { BackgroundTransparency = 1 }):Play()
	TweenService:Create(Card, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Size = UDim2.fromOffset(360,300), BackgroundTransparency = 1 }):Play()
	TweenService:Create(RainbowBack, TweenInfo.new(0.35), { BackgroundTransparency = 1 }):Play()
	task.delay(0.4, function()
		GateGui:Destroy()

		-- ══════════════════════════════════════════════════════════
		-- BY ORI HUB V5.7 FULL SCRIPT
		-- ══════════════════════════════════════════════════════════

		local Players = game:GetService("Players")
		local UIS = game:GetService("UserInputService")
		local RunService = game:GetService("RunService")
		local TweenService = game:GetService("TweenService")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local TeleportService = game:GetService("TeleportService")
		local HttpService = game:GetService("HttpService")
		local CoreGui = game:GetService("CoreGui")
		local GuiService = game:GetService("GuiService")
		local VirtualUser = game:GetService("VirtualUser")
		local Player = Players.LocalPlayer
		local PlayerGui = Player:WaitForChild("PlayerGui")
		local VERSION = "5.7"
		local DEFAULT_WALK, DEFAULT_JUMP, DEFAULT_FLY = 16, 50, 65
		local SPRINT_SPEED = 48
		local TOGGLE_KEY = Enum.KeyCode.RightShift

		local function GetEnvStore()
			if type(getgenv) == "function" then
				local ok, env = pcall(getgenv)
				if ok and type(env) == "table" then return env end
			end
			return shared
		end

		local envStore = GetEnvStore()
		local LOADER_URL = (type(envStore.ORI_LOADER_URL) == "string" and envStore.ORI_LOADER_URL ~= "")
			and envStore.ORI_LOADER_URL or ""

		if type(envStore.ORI_HUB_EXIT) == "function" then
			pcall(envStore.ORI_HUB_EXIT)
		end

		for _, gui in ipairs(PlayerGui:GetChildren()) do
			if gui:IsA("ScreenGui") then
				if gui.Name == "BY_ORI_HUB" or gui.Name == "BY_ORI_FLIGHT_HUB" or gui.Name == "BY_ORI_GOD_UI" or gui.Name == "BYORI_MINI_GUI" then
					gui:Destroy()
				else
					for _, desc in ipairs(gui:GetDescendants()) do
						if desc:IsA("TextButton") then
							local txt = string.upper(desc.Text or "")
							if string.find(txt, "AUTO-REVIVE", 1, true) or string.find(txt, "F9 DIAG", 1, true) then
								gui:Destroy()
								break
							end
						end
					end
				end
			end
		end

		for _, container in ipairs({ CoreGui, PlayerGui }) do
			for _, n in ipairs({ "BY_ORI_ESP", "BY_ORI_ESP_GUI" }) do
				local oldEsp = container:FindFirstChild(n)
				if oldEsp then pcall(function() oldEsp:Destroy() end) end
			end
		end

		for _, n in ipairs({ "BY_ORI_WORLD", "BY_ORI_WARP_TUNNEL" }) do
			local o = workspace:FindFirstChild(n)
			if o then o:Destroy() end
		end

		local WalkSpeed, JumpPower, flySpeed = DEFAULT_WALK, DEFAULT_JUMP, DEFAULT_FLY
		local sprintOn, sprintHeld = false, false
		local statsManaged = false
		local flying = false
		local flyConn, flyVel, flyOri, flyAtt, flyHum
		local noclipOn = false
		local noclipConn
		local savedCollide = {}
		local godEnabled, serverGod = false, false
		local godConns = {}
		local savedMaxHealth
		local warping = false
		local warpConn, tunnelFolder, oriWorld
		local savedReturnCFrame
		local oriSpawn = CFrame.new(0, 5000, 0)
		local privateMode = (envStore.ORI_PRIVATE_ON == true)
		local privateConn
		local hopping = false
		local aimOn = false
		local autoFire = false
		local fireTimer = 0
		local fovSize = 260
		local espBodyOn = false
		local espBoxOn = true
		local espNamesOn = true
		local espMaxDist = 1500
		local espSkinTint = 0.85
		local boxOutline = true
		local hitChance = 85
		local allConns = {}
		local ui = {}
		local exited = false

		local function Track(c)
			table.insert(allConns, c)
			return c
		end

		local Themes = {
			{ id="glass",  name="Midnight Glass", bg=Color3.fromRGB(13,14,19),  title=Color3.fromRGB(18,19,26),  side=Color3.fromRGB(17,18,25),  content=Color3.fromRGB(20,21,29),  row=Color3.fromRGB(32,34,45),  rowHover=Color3.fromRGB(45,48,62),  off=Color3.fromRGB(74,78,94),   text=Color3.fromRGB(247,249,253), mute=Color3.fromRGB(160,166,184), line=Color3.fromRGB(255,255,255), accent=Color3.fromRGB(94,110,255),  deco="sheen"  },
			{ id="galaxy", name="Galaxy",         bg=Color3.fromRGB(4,5,11),     title=Color3.fromRGB(6,7,15),    side=Color3.fromRGB(5,6,13),    content=Color3.fromRGB(7,8,17),    row=Color3.fromRGB(14,15,30),  rowHover=Color3.fromRGB(24,26,48),   off=Color3.fromRGB(56,58,94),   text=Color3.fromRGB(244,245,255), mute=Color3.fromRGB(144,148,196), line=Color3.fromRGB(214,220,255), accent=Color3.fromRGB(150,95,255),  deco="stars"  },
			{ id="aurora", name="Aurora",         bg=Color3.fromRGB(6,16,18),    title=Color3.fromRGB(8,21,23),   side=Color3.fromRGB(7,19,21),   content=Color3.fromRGB(10,23,26),  row=Color3.fromRGB(18,38,42),  rowHover=Color3.fromRGB(26,51,56),   off=Color3.fromRGB(60,88,92),   text=Color3.fromRGB(239,253,251), mute=Color3.fromRGB(146,190,186), line=Color3.fromRGB(226,255,250), accent=Color3.fromRGB(0,225,178),   deco="aurora" },
			{ id="sunset", name="Sunset",         bg=Color3.fromRGB(21,12,16),   title=Color3.fromRGB(27,15,20),  side=Color3.fromRGB(25,14,19),  content=Color3.fromRGB(29,16,22),  row=Color3.fromRGB(47,28,35),  rowHover=Color3.fromRGB(62,38,46),   off=Color3.fromRGB(98,72,79),   text=Color3.fromRGB(255,247,243), mute=Color3.fromRGB(212,176,170), line=Color3.fromRGB(255,235,225), accent=Color3.fromRGB(255,128,66),  deco="sunset" },
			{ id="neon",   name="Cyber Neon",     bg=Color3.fromRGB(4,6,8),      title=Color3.fromRGB(6,9,12),    side=Color3.fromRGB(5,8,10),    content=Color3.fromRGB(7,10,13),   row=Color3.fromRGB(14,20,24),  rowHover=Color3.fromRGB(22,33,39),   off=Color3.fromRGB(58,76,84),   text=Color3.fromRGB(235,255,253), mute=Color3.fromRGB(136,174,176), line=Color3.fromRGB(230,255,255), accent=Color3.fromRGB(0,255,205),   deco="grid"   },
		}

		local Theme = Themes[1]
		local themeIdx = 1
		local themeBindings = {}
		local Accent = Theme.accent
		local accentUpdaters = {}
		local decoFrame
		local decoUpdaters = {}
		local BuildDeco, PaintBorder, designBtns, ApplyTheme
		local StopStarField, UpdateStarField
		local popButtons = {}
		local RainbowSeq = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 60, 140)),
			ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 175, 45)),
			ColorSequenceKeypoint.new(0.40, Color3.fromRGB(60, 255, 175)),
			ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0, 195, 255)),
			ColorSequenceKeypoint.new(0.80, Color3.fromRGB(165, 80, 255)),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 60, 140)),
		})
		local rainbowOn = true

		local function OnAccent(fn) table.insert(accentUpdaters, fn); fn(Accent) end
		local function SetAccent(c) Accent = c; for _, fn in ipairs(accentUpdaters) do fn(c) end end

		local function New(class, props, parent)
			local o = Instance.new(class)
			local bind = props.__theme
			if bind then props.__theme = nil end
			for k, v in pairs(props) do o[k] = v end
			if bind then
				for prop, key in pairs(bind) do
					table.insert(themeBindings, { obj = o, prop = prop, key = key })
					pcall(function() o[prop] = Theme[key] end)
				end
			end
			if parent then o.Parent = parent end
			return o
		end

		local function Corner(parent, r) return New("UICorner", { CornerRadius = UDim.new(0, r) }, parent) end

		local function Stroke(parent, col, thickness, transparency)
			local st = New("UIStroke", { Thickness = thickness or 1, Transparency = transparency or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, parent)
			if type(col) == "string" then
				table.insert(themeBindings, { obj = st, prop = "Color", key = col })
				st.Color = Theme[col]
			else st.Color = col end
			return st
		end

		local function AddGlassSheen(parent, alphaTop, alphaBottom)
			local sheen = New("Frame", { Name = "GlassSheen", Size = UDim2.fromScale(1,1), BackgroundColor3 = Color3.new(1,1,1), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = (parent.ZIndex or 1) + 1 }, parent)
			Corner(sheen, 12)
			New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, alphaTop or 0.84), NumberSequenceKeypoint.new(0.45, 0.96), NumberSequenceKeypoint.new(1, alphaBottom or 1) }) }, sheen)
			return sheen
		end

		local function Parts()
			local char = Player.Character
			if not char then return nil, nil, nil end
			return char, char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
		end

		local function setUI(name, value)
			local o = ui[name]
			if o and o.Set then o.Set(value) end
		end

		local function typing() return UIS:GetFocusedTextBox() ~= nil end

		local espFolder = Instance.new("Folder")
		espFolder.Name = "BY_ORI_ESP"
		do
			local ok = pcall(function() espFolder.Parent = CoreGui end)
			if not ok or not espFolder.Parent then espFolder.Parent = PlayerGui end
		end

		-- crisp 2D overlay for boxes / name cards / health bars
		local espGui = Instance.new("ScreenGui")
		espGui.Name = "BY_ORI_ESP_GUI"
		espGui.ResetOnSpawn = false
		espGui.IgnoreGuiInset = true
		espGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		espGui.DisplayOrder = -1
		do
			local ok = pcall(function() espGui.Parent = CoreGui end)
			if not ok or not espGui.Parent then espGui.Parent = PlayerGui end
		end

		local espEntries = {}

		local ESP_ENEMY = Color3.fromRGB(255, 76, 92)
		local ESP_TEAM = Color3.fromRGB(86, 235, 130)
		local CORNER_LEN = 13

		-- red = enemy, green = teammate (no team / FFA counts as enemy)
		local function EspColor(plr)
			local myTeam = Player.Team
			if plr.Team and myTeam and plr.Team == myTeam then return ESP_TEAM end
			return ESP_ENEMY
		end

		local function ClearPlayerEsp(plr)
			local entry = espEntries[plr]
			if not entry then return end
			if entry.highlight then pcall(function() entry.highlight:Destroy() end) end
			if entry.root then pcall(function() entry.root:Destroy() end) end
			espEntries[plr] = nil
		end

		local function ClearAllEsp()
			for plr in pairs(espEntries) do ClearPlayerEsp(plr) end
		end

		local function BuildEsp(plr)
			local root = Instance.new("Frame")
			root.Name = "EspBox"
			root.BackgroundTransparency = 1
			root.BorderSizePixel = 0
			root.Visible = false
			root.ZIndex = 5
			root.Parent = espGui

			local box = Instance.new("Frame")
			box.Size = UDim2.fromScale(1, 1)
			box.BackgroundColor3 = Color3.new(0, 0, 0)
			box.BackgroundTransparency = 0.86
			box.BorderSizePixel = 0
			box.ZIndex = 5
			box.Parent = root

			local stroke = Instance.new("UIStroke")
			stroke.Thickness = 1.6
			stroke.Transparency = 0.08
			stroke.Color = ESP_ENEMY
			stroke.Parent = box

			-- corner brackets: fixed pixel size, so they stay crisp at any range
			local corners = {}
			local function addCorner(ax, ay, sx, sy)
				local f = Instance.new("Frame")
				f.AnchorPoint = Vector2.new(ax, ay)
				f.Position = UDim2.new(ax, 0, ay, 0)
				f.Size = UDim2.fromOffset(sx, sy)
				f.BackgroundColor3 = ESP_ENEMY
				f.BackgroundTransparency = 0.05
				f.BorderSizePixel = 0
				f.ZIndex = 6
				f.Parent = box
				table.insert(corners, f)
			end
			addCorner(0, 0, CORNER_LEN, 2); addCorner(0, 0, 2, CORNER_LEN)
			addCorner(1, 0, CORNER_LEN, 2); addCorner(1, 0, 2, CORNER_LEN)
			addCorner(0, 1, CORNER_LEN, 2); addCorner(0, 1, 2, CORNER_LEN)
			addCorner(1, 1, CORNER_LEN, 2); addCorner(1, 1, 2, CORNER_LEN)

			local name = Instance.new("TextLabel")
			name.Name = "NameCard"
			name.AnchorPoint = Vector2.new(0.5, 0)
			name.Position = UDim2.new(0.5, 0, 0, -27)
			name.Size = UDim2.fromOffset(220, 20)
			name.BackgroundTransparency = 1
			name.Font = Enum.Font.GothamBold
			name.TextSize = 13
			name.TextColor3 = Color3.new(1, 1, 1)
			name.TextStrokeColor3 = Color3.new(0, 0, 0)
			name.TextStrokeTransparency = 0.35
			name.TextTruncate = Enum.TextTruncate.AtEnd
			name.ZIndex = 7
			name.Visible = false
			name.Parent = root

			local hpBack = Instance.new("Frame")
			hpBack.Name = "HealthBack"
			hpBack.AnchorPoint = Vector2.new(1, 0)
			hpBack.Position = UDim2.new(0, -8, 0, 0)
			hpBack.Size = UDim2.new(0, 4, 1, 0)
			hpBack.BackgroundColor3 = Color3.new(0, 0, 0)
			hpBack.BackgroundTransparency = 0.35
			hpBack.BorderSizePixel = 0
			hpBack.ZIndex = 6
			hpBack.Visible = false
			hpBack.Parent = root
			Instance.new("UICorner", hpBack).CornerRadius = UDim.new(0, 2)
			local hpFill = Instance.new("Frame")
			hpFill.Name = "HealthFill"
			hpFill.AnchorPoint = Vector2.new(0, 1)
			hpFill.Position = UDim2.new(0, 0, 1, 0)
			hpFill.Size = UDim2.new(1, 0, 1, 0)
			hpFill.BackgroundColor3 = Color3.fromRGB(84, 240, 130)
			hpFill.BorderSizePixel = 0
			hpFill.ZIndex = 7
			hpFill.Parent = hpBack
			Instance.new("UICorner", hpFill).CornerRadius = UDim.new(0, 2)

			local highlight = Instance.new("Highlight")
			highlight.Name = "OriSkinESP"
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			highlight.Adornee = plr.Character
			highlight.Parent = espFolder

			return {
				root = root, box = box, stroke = stroke, corners = corners,
				name = name, hpBack = hpBack, hpFill = hpFill, highlight = highlight,
			}
		end

		-- per-frame: project each character to a crisp 2D box + card + health bar
		local function EnsureEsp(plr, cam)
			if exited then return end
			local char = plr.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not char or not hrp or not hum or hum.Health <= 0 then
				ClearPlayerEsp(plr)
				return
			end

			local entry = espEntries[plr]
			if not entry then entry = BuildEsp(plr); espEntries[plr] = entry end

			local col = EspColor(plr)
			local strokeCol = boxOutline and Color3.new(1, 1, 1) or col

			-- through-wall body tint
			if not entry.highlight or entry.highlight.Parent == nil then
				local hl = Instance.new("Highlight")
				hl.Name = "OriSkinESP"
				hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				hl.Adornee = char
				hl.Parent = espFolder
				entry.highlight = hl
			elseif entry.highlight.Adornee ~= char then
				entry.highlight.Adornee = char
			end

			local myChar = Player.Character
			local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
			local dist = myHrp and (hrp.Position - myHrp.Position).Magnitude or 0
			local inRange = dist <= espMaxDist
			entry.highlight.Enabled = espBodyOn and inRange
			if espBodyOn and inRange then
				entry.highlight.FillColor = col
				entry.highlight.FillTransparency = espSkinTint
				entry.highlight.OutlineColor = strokeCol
				entry.highlight.OutlineTransparency = 0.2
			end

			if not inRange or not (espBoxOn or espNamesOn) then
				entry.root.Visible = false
				return
			end

			-- bounding box -> screen rect (8 projected corners)
			local ok, cf, size = pcall(function() return char:GetBoundingBox() end)
			if not ok or typeof(cf) ~= "CFrame" then entry.root.Visible = false; return end
			local hs = size * 0.5
			local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
			for _, sx in ipairs({ -1, 1 }) do
				for _, sy in ipairs({ -1, 1 }) do
					for _, sz in ipairs({ -1, 1 }) do
						local world = cf:PointToWorldSpace(Vector3.new(hs.X * sx, hs.Y * sy, hs.Z * sz))
						local vp = cam:WorldToViewportPoint(world)
						if vp.Z > 0 then
							if vp.X < minX then minX = vp.X end
							if vp.X > maxX then maxX = vp.X end
							if vp.Y < minY then minY = vp.Y end
							if vp.Y > maxY then maxY = vp.Y end
						end
					end
				end
			end
			if minX == math.huge then entry.root.Visible = false; return end

			-- keep a tidy margin when the box is partially off-screen
			minX = math.max(minX, 8); maxX = math.min(maxX, cam.ViewportSize.X - 8)
			minY = math.max(minY, 8); maxY = math.min(maxY, cam.ViewportSize.Y - 8)
			local w, h = maxX - minX, maxY - minY
			if w < 12 or h < 16 then entry.root.Visible = false; return end

			-- fade softly at the far edge of the ESP range
			local fade = 1
			if espMaxDist > 400 then
				fade = math.clamp(1 - (dist - espMaxDist * 0.6) / (espMaxDist * 0.4), 0.3, 1)
			end

			entry.root.Visible = true
			entry.root.Position = UDim2.fromOffset(minX, minY)
			entry.root.Size = UDim2.fromOffset(w, h)

			entry.box.Visible = espBoxOn
			entry.stroke.Color = strokeCol
			entry.stroke.Transparency = 0.08 + (1 - fade) * 0.7
			for _, c in ipairs(entry.corners) do
				c.BackgroundColor3 = strokeCol
				c.BackgroundTransparency = 0.05 + (1 - fade) * 0.75
			end

			entry.name.Visible = espNamesOn
			if espNamesOn then
				entry.name.Text = string.format("%s  %dm", plr.DisplayName, math.floor(dist))
				entry.name.TextTransparency = (1 - fade) * 0.8
			end

			entry.hpBack.Visible = espBoxOn or espNamesOn
			if entry.hpBack.Visible then
				local frac = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
				entry.hpFill.Size = UDim2.new(1, 0, frac, 0)
				entry.hpFill.BackgroundColor3 = Color3.fromRGB(255, 84, 84):Lerp(Color3.fromRGB(84, 240, 130), frac)
				entry.hpBack.BackgroundTransparency = 0.35 + (1 - fade) * 0.6
			end
		end

		Track(Players.PlayerRemoving:Connect(ClearPlayerEsp))
		Track(RunService.RenderStepped:Connect(function()
			if exited then return end
			if not espBodyOn and not espBoxOn and not espNamesOn then
				if next(espEntries) ~= nil then ClearAllEsp() end
				return
			end
			local cam = workspace.CurrentCamera
			if not cam then return end
			local seen = {}
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= Player then
					seen[plr] = true
					EnsureEsp(plr, cam)
				end
			end
			-- drop anyone who left the server without firing PlayerRemoving
			for plr in pairs(espEntries) do
				if not seen[plr] then ClearPlayerEsp(plr) end
			end
		end))
		local function TargetSpeed() return (sprintOn or sprintHeld) and math.max(WalkSpeed, SPRINT_SPEED) or WalkSpeed end

		local function ApplyStats()
			local _, hum = Parts()
			if hum then
				hum.WalkSpeed = TargetSpeed()
				hum.UseJumpPower = true
				hum.JumpPower = JumpPower
			end
		end

		Track(RunService.Heartbeat:Connect(function()
			if exited or not statsManaged then return end
			local _, hum = Parts()
			if hum and (hum.WalkSpeed ~= TargetSpeed() or hum.JumpPower ~= JumpPower) then
				hum.WalkSpeed = TargetSpeed()
				hum.UseJumpPower = true
				hum.JumpPower = JumpPower
			end
		end))

		local function StopNoclip()
			noclipOn = false
			if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
			for part, was in pairs(savedCollide) do
				if part and part.Parent then part.CanCollide = was end
			end
			table.clear(savedCollide)
			setUI("noclip", false)
		end

		local function StartNoclip()
			StopNoclip()
			noclipOn = true
			setUI("noclip", true)
			noclipConn = RunService.Stepped:Connect(function()
				if exited then return end
				local char = Player.Character
				if not char then return end
				for _, o in ipairs(char:GetDescendants()) do
					if o:IsA("BasePart") then
						if savedCollide[o] == nil then savedCollide[o] = o.CanCollide end
						o.CanCollide = false
					end
				end
			end)
		end

		local function StopFly()
			flying = false
			if flyConn then flyConn:Disconnect(); flyConn = nil end
			if flyVel then flyVel:Destroy(); flyVel = nil end
			if flyOri then flyOri:Destroy(); flyOri = nil end
			if flyAtt then flyAtt:Destroy(); flyAtt = nil end
			if flyHum and flyHum.Parent then
				flyHum.PlatformStand = false
				flyHum.AutoRotate = true
				flyHum:ChangeState(Enum.HumanoidStateType.GettingUp)
			end
			flyHum = nil
			setUI("fly", false)
		end

		local function StartFly()
			StopFly()
			local _, hum, hrp = Parts()
			if not hum or not hrp then setUI("fly", false); return end
			flyHum = hum
			flying = true
			hum.PlatformStand = true
			hum.AutoRotate = false
			flyAtt = New("Attachment", {}, hrp)
			flyVel = New("LinearVelocity", { Attachment0 = flyAtt, RelativeTo = Enum.ActuatorRelativeTo.World, MaxForce = 1e7, VectorVelocity = Vector3.zero }, hrp)
			flyOri = New("AlignOrientation", { Attachment0 = flyAtt, Mode = Enum.OrientationAlignmentMode.OneAttachment, MaxTorque = 1e7, Responsiveness = 25, CFrame = hrp.CFrame.Rotation }, hrp)
			setUI("fly", true)
			flyConn = RunService.RenderStepped:Connect(function(dt)
				if exited or not flying or not hrp.Parent or not flyVel then StopFly(); return end
				local cam = workspace.CurrentCamera
				local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
				local flat = Vector3.new(look.X, 0, look.Z)
				local dir = Vector3.zero
				if not typing() then
					if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + look end
					if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - look end
					if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + right end
					if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - right end
					if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.yAxis end
					if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.yAxis end
				end
				if dir.Magnitude == 0 and hum.MoveDirection.Magnitude > 0.1 and flat.Magnitude > 0.01 then
					local md = hum.MoveDirection
					dir = md + Vector3.yAxis * (look.Y * md:Dot(flat.Unit))
				end
				if dir.Magnitude > 0 then dir = dir.Unit end
				local mult = (sprintOn or sprintHeld) and 1.5 or 1
				-- ease into / out of motion instead of snapping to full speed
				local want = dir * flySpeed * mult
				local ease = 1 - math.exp(-14 * math.min(dt or 0.016, 0.1))
				flyVel.VectorVelocity = flyVel.VectorVelocity:Lerp(want, ease)
				if flat.Magnitude > 0.01 then flyOri.CFrame = CFrame.lookAt(Vector3.zero, flat.Unit) end
			end)
		end

		local function ClearGodConns() for _, c in ipairs(godConns) do c:Disconnect() end; table.clear(godConns) end
		local function GetGodRemote() local folder = ReplicatedStorage:FindFirstChild("OriRemotes"); return folder and folder:FindFirstChild("ToggleGodMode") end

		local function HealClient(hum)
			if exited or not godEnabled or serverGod or not hum or not hum.Parent then return end
			pcall(function()
				if hum.MaxHealth ~= math.huge then hum.MaxHealth = math.huge end
				if hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
			end)
		end

		local function ProtectHumanoid(hum)
			if savedMaxHealth == nil and hum.MaxHealth ~= math.huge then savedMaxHealth = hum.MaxHealth end
			HealClient(hum)
			table.insert(godConns, hum.HealthChanged:Connect(function() HealClient(hum) end))
			table.insert(godConns, hum:GetPropertyChangedSignal("MaxHealth"):Connect(function() HealClient(hum) end))
			table.insert(godConns, hum.StateChanged:Connect(function(_, new)
				if new == Enum.HumanoidStateType.Dead and godEnabled and not serverGod then
					HealClient(hum)
					pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
				end
			end))
		end

		local function ApplyClientGod(state)
			ClearGodConns()
			local _, hum = Parts()
			if state then
				if hum then ProtectHumanoid(hum) end
				table.insert(godConns, Player.CharacterAdded:Connect(function(char)
					local h = char:WaitForChild("Humanoid", 5)
					if h and godEnabled and not serverGod then ProtectHumanoid(h) end
				end))
				table.insert(godConns, RunService.Heartbeat:Connect(function()
					if exited or not godEnabled or serverGod then return end
					local _, h = Parts()
					if h then HealClient(h) end
				end))
			elseif hum then
				pcall(function() local m = savedMaxHealth or 100; hum.MaxHealth = m; hum.Health = m end)
				savedMaxHealth = nil
			end
		end

		local function SyncGodUI()
			setUI("god", godEnabled)
			local o = ui.god
			if o and o.Row then
				if not godEnabled then o.Row.Desc.Text = "Heals you whenever you take damage. Client-side only."
				elseif serverGod then o.Row.Desc.Text = "Server auto-heal is active."
				else o.Row.Desc.Text = "Client heal on. A server can still kill you." end
			end
		end

		local function SetGod(desired)
			if not desired then serverGod = false end
			local remote = GetGodRemote()
			if remote then
				pcall(function() remote:FireServer(desired) end)
				task.delay(0.45, function()
					if exited or serverGod then return end
					godEnabled = desired; ApplyClientGod(desired); SyncGodUI()
				end)
			else
				serverGod = false; godEnabled = desired; ApplyClientGod(desired); SyncGodUI()
			end
		end

		task.spawn(function()
			local folder = ReplicatedStorage:WaitForChild("OriRemotes", 8)
			local remote = folder and folder:WaitForChild("ToggleGodMode", 8)
			if remote and not exited then
				Track(remote.OnClientEvent:Connect(function(state)
					if exited then return end
					serverGod = (state == true)
					godEnabled = serverGod
					if serverGod then ClearGodConns() end
					SyncGodUI()
				end))
			end
		end)

		local function BuildOriWorld()
			if oriWorld and oriWorld.Parent then return end
			oriWorld = New("Folder", { Name = "BY_ORI_WORLD" }, workspace)
			New("Part", { Name = "OriFloor", Size = Vector3.new(180,4,180), Position = oriSpawn.Position - Vector3.new(0,4,0), Anchored = true, Material = Enum.Material.Neon, Color = Color3.fromRGB(24,16,48) }, oriWorld)
			New("Part", { Name = "OriRing", Size = Vector3.new(120,1,120), Position = oriSpawn.Position - Vector3.new(0,1.8,0), Anchored = true, CanCollide = false, Material = Enum.Material.ForceField, Color = Theme.accent }, oriWorld)
			for i = 1, 6 do
				local a = (i/6)*math.pi*2
				New("Part", { Name = "Pillar", Size = Vector3.new(5,42,5), Position = oriSpawn.Position + Vector3.new(math.cos(a)*56,19,math.sin(a)*56), Anchored = true, Material = Enum.Material.Neon, Color = Color3.fromHSV((i-1)/6,0.75,1) }, oriWorld)
			end
		end

		local function PlayWarp(target, onDone)
			if warping then return end
			local char, hum, hrp = Parts()
			if not char or not hum or not hrp then return end
			warping = true
			local cam = workspace.CurrentCamera
			local origFov = cam.FieldOfView
			local startPos = hrp.Position
			local forward = Vector3.new(hrp.CFrame.LookVector.X, 0, hrp.CFrame.LookVector.Z)
			if forward.Magnitude < 0.1 then forward = Vector3.new(0,0,-1) end
			forward = forward.Unit
			tunnelFolder = New("Folder", { Name = "BY_ORI_WARP_TUNNEL" }, workspace)
			local rings = {}
			for i = 1, 10 do
				local dist = 16 + i*14
				local p = New("Part", { Shape = Enum.PartType.Cylinder, Size = Vector3.new(6,22,22), Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, Material = Enum.Material.Neon, Color = Color3.fromHSV((i-1)/10,0.85,1), Transparency = 0.25 }, tunnelFolder)
				table.insert(rings, { part = p, dist = dist, idx = i })
			end
			local wasAnchored = hrp.Anchored
			hrp.Anchored = true
			TweenService:Create(cam, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { FieldOfView = 105 }):Play()
			local elapsed = 0
			warpConn = RunService.RenderStepped:Connect(function(dt)
				if exited then if warpConn then warpConn:Disconnect(); warpConn = nil end; return end
				elapsed = elapsed + dt
				local t = math.clamp(elapsed/1.15, 0, 1)
				for _, r in ipairs(rings) do
					local pos = startPos + forward * math.max(4, r.dist - t*150)
					r.part.CFrame = CFrame.lookAt(pos, pos+forward) * CFrame.Angles(0, math.rad(90), 0)
					r.part.Color = Color3.fromHSV((r.idx/10 + elapsed) % 1, 0.85, 1)
				end
				if t >= 1 then
					warpConn:Disconnect(); warpConn = nil
					char:PivotTo(target)
					hrp.AssemblyLinearVelocity = Vector3.zero
					hrp.AssemblyAngularVelocity = Vector3.zero
					hrp.Anchored = wasAnchored
					TweenService:Create(cam, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { FieldOfView = origFov }):Play()
					if tunnelFolder then tunnelFolder:Destroy(); tunnelFolder = nil end
					warping = false
					if onDone then onDone() end
				end
			end)
		end

		local function WarpToOri()
			local _, _, hrp = Parts()
			if not hrp or warping then return end
			if not savedReturnCFrame then savedReturnCFrame = hrp.CFrame end
			BuildOriWorld()
			PlayWarp(oriSpawn + Vector3.new(0,3,0))
		end

		local function ReturnBack()
			local _, _, hrp = Parts()
			if not hrp or warping or not savedReturnCFrame then return end
			local target = savedReturnCFrame
			PlayWarp(target, function() savedReturnCFrame = nil end)
		end

		local function StreamAroundPos(pos)
			if workspace.StreamingEnabled and type(Player.RequestStreamAroundAsync) == "function" then
				pcall(function() Player:RequestStreamAroundAsync(pos, 6) end)
			end
		end

		local function ResetCharVelocity(char)
			for _, d in ipairs(char:GetDescendants()) do
				if d:IsA("BasePart") then
					d.AssemblyLinearVelocity = Vector3.zero
					d.AssemblyAngularVelocity = Vector3.zero
				end
			end
		end

		local function GetTargetAnchor(targetPlr)
			local tChar = targetPlr.Character
			if not tChar then return nil, "no character" end
			local anchor = tChar:FindFirstChild("HumanoidRootPart") or tChar.PrimaryPart or tChar:FindFirstChild("UpperTorso") or tChar:FindFirstChild("Torso") or tChar:FindFirstChild("Head")
			if anchor and anchor:IsA("BasePart") then return anchor, nil end
			return nil, "character not ready"
		end

		local function TeleportToPlayer(targetPlr, onStatus)
			if not targetPlr or targetPlr == Player then return false, "invalid target" end
			local char, hum, hrp = Parts()
			if not char or not hum or not hrp then return false, "local character not ready" end
			local anchor, reason = GetTargetAnchor(targetPlr)
			if not anchor then
				if onStatus then onStatus("Waiting for " .. targetPlr.Name .. " stream...") end
				StreamAroundPos(workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position or hrp.Position)
				task.wait(0.2)
				anchor, reason = GetTargetAnchor(targetPlr)
				if not anchor then return false, reason or "character not ready" end
			end
			if not savedReturnCFrame then savedReturnCFrame = hrp.CFrame end
			local targetPos = anchor.Position
			StreamAroundPos(targetPos)
			local wasFly = flying
			if wasFly then StopFly() end
			local dest = CFrame.lookAt(targetPos + Vector3.new(0,3.5,0) - (anchor.CFrame.LookVector*4), targetPos + Vector3.new(0,1.5,0))
			for _ = 1, 3 do
				char:PivotTo(dest)
				ResetCharVelocity(char)
				local freshAnchor = GetTargetAnchor(targetPlr)
				if freshAnchor then
					targetPos = freshAnchor.Position
					dest = CFrame.lookAt(targetPos + Vector3.new(0,3.5,0) - (freshAnchor.CFrame.LookVector*4), targetPos + Vector3.new(0,1.5,0))
				end
				if (hrp.Position - targetPos).Magnitude < 16 then break end
				task.wait(0.08)
			end
			if wasFly then task.delay(0.12, function() if not exited then StartFly() end end) end
			return true, nil
		end

		local UpdatePrivateDesc
		local function IsSoloServer() return #Players:GetPlayers() <= 1 end

		local function GetHttpRequest()
			if syn and type(syn.request) == "function" then return syn.request end
			if type(request) == "function" then return request end
			if type(http_request) == "function" then return http_request end
			if type(fluxus) == "table" and type(fluxus.request) == "function" then return fluxus.request end
			return nil
		end

		local function QueueSelfOnTeleport()
			if LOADER_URL == "" then return false end
			local q = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport) or queueonteleport
			if type(q) ~= "function" then return false end
			local code = string.format('task.spawn(function() repeat task.wait() until game:IsLoaded() and game:GetService("Players").LocalPlayer; loadstring(game:HttpGet("%s?v="..tostring(os.time()).."_"..tostring(math.random(10000,99999)),true))() end)', LOADER_URL)
			return pcall(q, code)
		end

		local function HttpGetAny(url)
			local body
			local req = GetHttpRequest()
			if req then
				local ok, res = pcall(function() return req({ Url = url, Method = "GET" }) end)
				if ok and type(res) == "table" then body = res.Body or res.body end
			end
			if type(body) ~= "string" or body == "" then
				local ok, res = pcall(function() return game:HttpGet(url) end)
				if ok and type(res) == "string" then body = res end
			end
			if type(body) ~= "string" or body == "" then
				local ok, res = pcall(function() return HttpService:GetAsync(url) end)
				if ok and type(res) == "string" then body = res end
			end
			if type(body) ~= "string" or body == "" then return nil end
			return body
		end

		local function FetchServers(cursor, limit)
			local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=" .. tostring(limit or 100) .. "&excludeFullGames=true"
			if cursor and cursor ~= "" then url = url .. "&cursor=" .. tostring(cursor) end
			local body = HttpGetAny(url)
			if not body then return nil end
			local ok, decoded = pcall(function() return HttpService:JSONDecode(body) end)
			if ok and type(decoded) == "table" then return decoded end
			return nil
		end

		local function CollectServers()
			local cursor, pages = "", 0
			local out, seen = {}, {}
			while pages < 6 do
				local data = FetchServers(cursor, 100)
				if not data or type(data.data) ~= "table" then break end
				for _, s in ipairs(data.data) do
					if type(s) == "table" and type(s.id) == "string" and s.id ~= "" and s.id ~= game.JobId
						and type(s.playing) == "number" and type(s.maxPlayers) == "number" and s.playing < s.maxPlayers
						and (s.PrivateServerId == nil or s.PrivateServerId == "") and (s.reservedServerId == nil or s.reservedServerId == "")
						and s.isPrivate ~= true and seen[s.id] == nil then
						seen[s.id] = true
						table.insert(out, s)
					end
				end
				pages = pages + 1
				cursor = data.nextPageCursor
				if not cursor or cursor == "" then break end
				task.wait(0.15)
			end
			table.sort(out, function(a, b)
				if a.playing == b.playing then return tostring(a.id) < tostring(b.id) end
				return a.playing < b.playing
			end)
			return out
		end

		local hopConn
		local function SetHopDesc(text) local o = ui.privateMode; if o and o.Row then o.Row.Desc.Text = text end end

		local function HopToSoloServer()
			if hopping then return false end
			hopping = true
			SetHopDesc("Finding a quiet server...")
			task.spawn(function()
				local list = CollectServers()
				if #list == 0 then SetHopDesc("No list found - teleporting to a random server...") end
				if hopConn then hopConn:Disconnect(); hopConn = nil end
				local failed = false
				hopConn = TeleportService.TeleportInitFailed:Connect(function(plr, _result, err)
					if typeof(plr) == "Instance" and plr ~= Player then return end
					failed = true
					warn("[ORI] Teleport failed: " .. tostring(err))
				end)
				local function done(delay)
					if hopConn then hopConn:Disconnect(); hopConn = nil end
					task.delay(delay or 15, function() hopping = false end)
				end
				local attempts = 0
				while attempts < 4 do
					attempts = attempts + 1
					failed = false
					QueueSelfOnTeleport()
					local target = list[attempts]
					local ok = false
					if target and target.id then
						ok = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, target.id, Player, { src = "ori-solo-hop" }) end)
					end
					if not ok then
						if attempts >= math.max(1, #list) then
							ok = pcall(function() TeleportService:Teleport(game.PlaceId, Player, { src = "ori-solo-hop" }) end)
						end
					end
					if not ok then
						task.wait(0.3)
					else
						local waited = 0
						while waited < 8 and not failed do task.wait(0.25); waited = waited + 0.25 end
						if not failed then done(15); return end
						task.wait(0.6)
					end
				end
				QueueSelfOnTeleport()
				pcall(function() TeleportService:Teleport(game.PlaceId, Player, { src = "ori-solo-hop" }) end)
				done(12)
			end)
			return true
		end

		UpdatePrivateDesc = function()
			local o = ui.privateMode
			if not (o and o.Row) then return end
			local others = math.max(0, #Players:GetPlayers() - 1)
			if not privateMode then o.Row.Desc.Text = "Takes you to a solo public server. (" .. tostring(others) .. " others here)"
			elseif IsSoloServer() then o.Row.Desc.Text = "Private mode on. Solo server active."
			elseif ui.allowOthers and ui.allowOthers.Get and ui.allowOthers.Get() then o.Row.Desc.Text = "Open to people. " .. tostring(others) .. " other player(s) allowed."
			else o.Row.Desc.Text = "Locked: hopping to a solo server..." end
		end

		local function EnforcePrivate()
			UpdatePrivateDesc()
			if not privateMode then return end
			QueueSelfOnTeleport()
			if ui.allowOthers and ui.allowOthers.Get and ui.allowOthers.Get() then return end
			if IsSoloServer() then return end
			task.spawn(function() if hopping then return end; HopToSoloServer() end)
		end

		local function SetPrivateMode(v)
			privateMode = v and true or false
			envStore.ORI_PRIVATE_ON = privateMode
			setUI("privateMode", privateMode)
			if privateConn then privateConn:Disconnect(); privateConn = nil end
			if privateMode then
				QueueSelfOnTeleport()
				privateConn = Players.PlayerAdded:Connect(function(plr) if plr ~= Player then EnforcePrivate() end end)
				Track(privateConn)
				Track(Players.PlayerRemoving:Connect(function() if privateMode then task.delay(0.1, UpdatePrivateDesc) end end))
				EnforcePrivate()
			else UpdatePrivateDesc() end
		end

		local function SetAllowOthers(v)
			if ui.allowOthers then ui.allowOthers.Set(v and true or false) end
			EnforcePrivate()
		end

		local Gui = New("ScreenGui", { Name = "BY_ORI_HUB", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true }, PlayerGui)
		local PAD = 3
		-- soft drop shadow behind the window (depth, "4K" feel).
		-- sized to the window only — a fullscreen shadow would dim the whole game.
		local ShadowFar = New("Frame", { Name = "ShadowFar", Size = UDim2.fromOffset(876, 562), AnchorPoint = Vector2.new(0.5,0.5), Position = UDim2.fromScale(0.5,0.5), BackgroundColor3 = Color3.new(0,0,0), BackgroundTransparency = 0.80, BorderSizePixel = 0, ZIndex = 0 }, Gui)
		Corner(ShadowFar, 50)
		local ShadowNear = New("Frame", { Name = "ShadowNear", Size = UDim2.fromOffset(824, 510), AnchorPoint = Vector2.new(0.5,0.5), Position = UDim2.fromScale(0.5,0.5), BackgroundColor3 = Color3.new(0,0,0), BackgroundTransparency = 0.58, BorderSizePixel = 0, ZIndex = 1 }, Gui)
		Corner(ShadowNear, 32)
		local Main = New("Frame", { Name = "Main", Size = UDim2.fromOffset(790,476), AnchorPoint = Vector2.new(0.5,0.5), Position = UDim2.fromScale(0.5,0.5), BackgroundTransparency = 0.14, BorderSizePixel = 0, ClipsDescendants = false, ZIndex = 2, __theme = { BackgroundColor3 = "bg" } }, Gui)
		Corner(Main, 22)
		local RainbowBack2 = New("Frame", { Name = "RainbowBack", Size = UDim2.new(1,6,1,6), AnchorPoint = Vector2.new(0.5,0.5), Position = UDim2.fromScale(0.5,0.5), BackgroundColor3 = Color3.new(1,1,1), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 1 }, Main)
		Corner(RainbowBack2, 25)
		local RainbowBackGrad = New("UIGradient", { Color = RainbowSeq, Enabled = true }, RainbowBack2)
		local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280,720)
		local uiScale = New("UIScale", { Scale = math.clamp(math.min((vp.X-48)/790,(vp.Y-48)/476),0.5,1) }, Main)
		-- the shadows mirror the window scale so they always hug it
		local shadowScaleFar = New("UIScale", { Scale = uiScale.Scale }, ShadowFar)
		local shadowScaleNear = New("UIScale", { Scale = uiScale.Scale }, ShadowNear)
		if workspace.CurrentCamera then
			Track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
				local cur = workspace.CurrentCamera.ViewportSize
				local s = math.clamp(math.min((cur.X-48)/790,(cur.Y-48)/476),0.5,1)
				uiScale.Scale = s
				shadowScaleFar.Scale = s
				shadowScaleNear.Scale = s
			end))
		end
		local MainStroke = Stroke(Main, "line", 1, 0.85)
		local Inner = New("Frame", { Name = "Inner", Size = UDim2.new(1,-PAD*2,1,-PAD*2), Position = UDim2.fromOffset(PAD,PAD), BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 3, __theme = { BackgroundColor3 = "bg" } }, Main)
		Corner(Inner, 19)
		Stroke(Inner, "line", 1, 0.90)
		decoFrame = New("Frame", { Name = "DesignDeco", Size = UDim2.fromScale(1,1), BackgroundTransparency = 1, BorderSizePixel = 0 }, Inner)
		local Mini = New("TextButton", { Name = "BYORI_MINI", Size = UDim2.fromOffset(218,46), AnchorPoint = Vector2.new(0.5,0), Position = UDim2.new(0.5,0,0,14), BackgroundTransparency = 0.16, AutoButtonColor = false, Text = "By Ori889911 And Ori", Font = Enum.Font.GothamBlack, TextSize = 14, Visible = false, ZIndex = 30, __theme = { BackgroundColor3 = "title", TextColor3 = "text" } }, Gui)
		Corner(Mini, 23)
		AddGlassSheen(Mini, 0.78, 1)
		local MiniStroke = Stroke(Mini, Color3.new(1,1,1), 2.2, 0)
		local MiniGradient = New("UIGradient", { Color = RainbowSeq, Enabled = true }, MiniStroke)
		do
			local dragging, dragStart, startPos = false
			Mini.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = true; dragStart = input.Position; startPos = Mini.Position
				end
			end)
			Track(UIS.InputChanged:Connect(function(input)
				if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType.Touch) then
					local d = input.Position - dragStart
					Mini.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
				end
			end))
			Track(UIS.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragging = false
				end
			end))
		end
		Track(RunService.RenderStepped:Connect(function(dt)
			if exited then return end
			if rainbowOn then
				local step = dt * 110
				if Main.Visible then RainbowBackGrad.Rotation = (RainbowBackGrad.Rotation + step) % 360 end
				if Mini.Visible then MiniGradient.Rotation = (MiniGradient.Rotation + step) % 360 end
			end
			if UpdateStarField then UpdateStarField(dt) end
		end))
		local TitleBar = New("Frame", { Size = UDim2.new(1,0,0,56), BackgroundTransparency = 1, BorderSizePixel = 0 }, Inner)
		New("Frame", { Size = UDim2.new(1,0,0,1), Position = UDim2.new(0,0,1,-1), BackgroundColor3 = Color3.new(1,1,1), BackgroundTransparency = 0.88, BorderSizePixel = 0 }, TitleBar)
		local Logo = New("Frame", { Size = UDim2.fromOffset(34,34), Position = UDim2.fromOffset(16,11), BackgroundTransparency = 0.08, BorderSizePixel = 0 }, TitleBar)
		Corner(Logo, 12)
		New("TextLabel", { Size = UDim2.fromScale(1,1), BackgroundTransparency = 1, Text = "O", TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 16 }, Logo)
		local LogoStroke = Stroke(Logo, Color3.new(1,1,1), 1.2, 0.72)
		AddGlassSheen(Logo, 0.72, 1)
		local TitleLabel = New("TextLabel", { Size = UDim2.fromOffset(240,20), Position = UDim2.fromOffset(60,9), BackgroundTransparency = 1, Text = "By Ori889911 And Ori", Font = Enum.Font.GothamBlack, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, __theme = { TextColor3 = "text" } }, TitleBar)
		local VersionPill = New("Frame", { Size = UDim2.fromOffset(96,18), Position = UDim2.fromOffset(60,31), BackgroundTransparency = 0.78, BorderSizePixel = 0 }, TitleBar)
		Corner(VersionPill, 9)
		Stroke(VersionPill, "line", 1, 0.84)
		OnAccent(function(c) VersionPill.BackgroundColor3 = c end)
		New("TextLabel", { Size = UDim2.fromScale(1,1), BackgroundTransparency = 1, Text = "VERSION "..VERSION, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(240,242,255), TextXAlignment = Enum.TextXAlignment.Center }, VersionPill)
		OnAccent(function(c) Logo.BackgroundColor3 = c; LogoStroke.Color = c:Lerp(Color3.new(1,1,1),0.3); TitleLabel.TextColor3 = Theme.text end)
		local function TitleBtn(text, offsetX)
			local b = New("TextButton", { Size = UDim2.fromOffset(30,30), Position = UDim2.new(1,offsetX,0.5,-15), BackgroundTransparency = 0.62, AutoButtonColor = false, Text = text, Font = Enum.Font.GothamBold, TextSize = 15, __theme = { BackgroundColor3 = "row", TextColor3 = "text" } }, TitleBar)
			Corner(b, 9); local st = Stroke(b, "line", 1, 0.92)
			b.MouseEnter:Connect(function()
				TweenService:Create(b, TweenInfo.new(0.12), { BackgroundTransparency = 0.25 }):Play()
				TweenService:Create(st, TweenInfo.new(0.12), { Color = Accent, Transparency = 0.4 }):Play()
			end)
			b.MouseLeave:Connect(function()
				TweenService:Create(b, TweenInfo.new(0.12), { BackgroundTransparency = 0.62 }):Play()
				TweenService:Create(st, TweenInfo.new(0.12), { Color = Theme.line, Transparency = 0.92 }):Play()
			end)
			return b
		end
		local MinBtn = TitleBtn("–", -94)
		local CloseBtn = TitleBtn("×", -52)

		-- smooth window dragging from the title bar (shadows follow along)
		do
			TitleBar.Active = true
			local dragActive, dragStart, dragBase, targetOff = false, nil, nil, nil
			local function ClampOffsets(ox, oy)
				local cam = workspace.CurrentCamera
				local vp = cam and cam.ViewportSize or UIS:GetViewportSize()
				local hw = math.max(Main.AbsoluteSize.X, 120) * 0.5
				local hh = math.max(Main.AbsoluteSize.Y, 80) * 0.5
				local loX, hiX = hw - vp.X * 0.5 - 60, vp.X * 0.5 + 60 - hw
				local loY, hiY = hh - vp.Y * 0.5, vp.Y * 0.5 - hh
				if loX > hiX then hiX = loX end
				if loY > hiY then hiY = loY end
				return math.clamp(ox, loX, hiX), math.clamp(oy, loY, hiY)
			end
			local function ApplyOffset(ox, oy)
				local p = UDim2.new(0.5, ox, 0.5, oy)
				Main.Position = p
				ShadowFar.Position = p
				ShadowNear.Position = p
			end
			TitleBar.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
				if MinBtn:IsMouseOver() or CloseBtn:IsMouseOver() then return end
				dragActive = true
				dragStart = input.Position
				dragBase = Main.Position
				targetOff = { dragBase.X.Offset, dragBase.Y.Offset }
			end)
			Track(UIS.InputChanged:Connect(function(input)
				if not dragActive then return end
				if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
				local d = input.Position - dragStart
				local ox, oy = ClampOffsets(dragBase.X.Offset + d.X, dragBase.Y.Offset + d.Y)
				targetOff[1], targetOff[2] = ox, oy
			end))
			Track(UIS.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					dragActive = false
				end
			end))
			Track(RunService.RenderStepped:Connect(function(dt)
				if not targetOff then return end
				local cur = Main.Position
				local dx, dy = targetOff[1] - cur.X.Offset, targetOff[2] - cur.Y.Offset
				if math.abs(dx) < 0.4 and math.abs(dy) < 0.4 then
					if dx ~= 0 or dy ~= 0 then ApplyOffset(targetOff[1], targetOff[2]) end
					return
				end
				local a = math.clamp(1 - math.exp(-26 * math.min(dt, 0.1)), 0, 1)
				ApplyOffset(cur.X.Offset + dx * a, cur.Y.Offset + dy * a)
			end))
		end

		local SIDE_W = 228
		local Side = New("Frame", { Size = UDim2.new(0,SIDE_W,1,-56), Position = UDim2.fromOffset(0,56), BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true }, Inner)
		local SearchFrame = New("Frame", { Size = UDim2.new(1,-20,0,40), Position = UDim2.fromOffset(10,12), BackgroundTransparency = 0.35, BorderSizePixel = 0, __theme = { BackgroundColor3 = "row" } }, Side)
		Corner(SearchFrame, 14)
		local SearchStroke = Stroke(SearchFrame, "line", 1, 0.88)
		New("TextLabel", { Size = UDim2.fromOffset(30,40), Position = UDim2.fromOffset(6,0), BackgroundTransparency = 1, Text = "🔍", Font = Enum.Font.Gotham, TextSize = 14, __theme = { TextColor3 = "mute" } }, SearchFrame)
		local SearchBox = New("TextBox", { Size = UDim2.new(1,-44,1,0), Position = UDim2.fromOffset(36,0), BackgroundTransparency = 1, PlaceholderText = "Search", Text = "", Font = Enum.Font.Gotham, TextSize = 14, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, __theme = { PlaceholderColor3 = "mute", TextColor3 = "text" } }, SearchFrame)
		SearchBox.Focused:Connect(function()
			TweenService:Create(SearchStroke, TweenInfo.new(0.15), { Color = Accent, Transparency = 0.12 }):Play()
		end)
		SearchBox.FocusLost:Connect(function()
			TweenService:Create(SearchStroke, TweenInfo.new(0.2), { Color = Theme.line, Transparency = 0.88 }):Play()
		end)
		local NavScroll = New("ScrollingFrame", { Size = UDim2.new(1,0,1,-106), Position = UDim2.fromOffset(0,64), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y }, Side)
		New("UIListLayout", { Padding = UDim.new(0,3), SortOrder = Enum.SortOrder.LayoutOrder }, NavScroll)
		New("UIPadding", { PaddingLeft = UDim.new(0,10), PaddingRight = UDim.new(0,10) }, NavScroll)
		-- sidebar footer: hide-key hint
		local SideFooter = New("Frame", { Size = UDim2.new(1,-20,0,28), Position = UDim2.new(0,10,1,-38), BackgroundTransparency = 0.4, BorderSizePixel = 0, __theme = { BackgroundColor3 = "row" } }, Side)
		Corner(SideFooter, 14)
		Stroke(SideFooter, "line", 1, 0.88)
		local FootDot = New("Frame", { Size = UDim2.fromOffset(7,7), Position = UDim2.fromOffset(13,10.5), BackgroundTransparency = 0.15, BorderSizePixel = 0 }, SideFooter)
		Corner(FootDot, 4)
		OnAccent(function(c) FootDot.BackgroundColor3 = c end)
		New("TextLabel", { Size = UDim2.new(1,-36,1,0), Position = UDim2.fromOffset(30,0), BackgroundTransparency = 1, Text = "RightShift  ·  hide hub", Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, __theme = { TextColor3 = "mute" } }, SideFooter)
		local Content = New("ScrollingFrame", { Size = UDim2.new(1,-SIDE_W,1,-56), Position = UDim2.fromOffset(SIDE_W,56), BackgroundTransparency = 0.45, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ClipsDescendants = true, __theme = { BackgroundColor3 = "content" } }, Inner)
		New("UIPadding", { PaddingTop = UDim.new(0,18), PaddingBottom = UDim.new(0,18), PaddingLeft = UDim.new(0,18), PaddingRight = UDim.new(0,24) }, Content)
		OnAccent(function(c) Content.ScrollBarImageColor3 = c end)

		local Pages, NavItems, NavGroups = {}, {}, {}
		local selectedPage
		local navOrder = 0
		local listOrder = 0
		local rowOrder = 0

		local function RegisterPopButton(btn)
			if not btn then return end
			local sc = btn:FindFirstChildOfClass("UIScale")
			if not sc then sc = New("UIScale", { Scale = 1 }, btn) end
			table.insert(popButtons, { btn = btn, scale = sc })
		end
		local function CreatePage(id)
			local p = New("Frame", { Name = id, Size = UDim2.new(1,0,0,0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false }, Content)
			New("UIListLayout", { Padding = UDim.new(0,14), SortOrder = Enum.SortOrder.LayoutOrder }, p)
			Pages[id] = p; return p
		end
		local function CreateList(page)
			listOrder += 1
			local l = New("Frame", { Size = UDim2.new(1,0,0,0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 0.45, BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = listOrder, __theme = { BackgroundColor3 = "row" } }, page)
			Corner(l, 18); Stroke(l, "line", 1, 0.86)
			-- glass sheen: soft light along the top edge
			New("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1,1,1)), Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.92), NumberSequenceKeypoint.new(0.14, 1), NumberSequenceKeypoint.new(1, 1),
			}) }, l)
			New("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, l)
			return l
		end
		local function CreateRow(list, title, desc, clickable, rightW)
			rightW = rightW or 210; rowOrder += 1
			local r = New(clickable and "TextButton" or "Frame", { Size = UDim2.new(1,0,0,68), BackgroundTransparency = 0.25, BorderSizePixel = 0, LayoutOrder = rowOrder, __theme = { BackgroundColor3 = "row" } }, list)
			if clickable then r.Text = ""; r.AutoButtonColor = false end
			New("TextLabel", { Name = "Title", Size = UDim2.new(1,-rightW,0,20), Position = UDim2.fromOffset(18,13), BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamMedium, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, __theme = { TextColor3 = "text" } }, r)
			New("TextLabel", { Name = "Desc", Size = UDim2.new(1,-rightW,0,18), Position = UDim2.fromOffset(18,36), BackgroundTransparency = 1, Text = desc, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, __theme = { TextColor3 = "mute" } }, r)
			if #list:GetChildren() > 3 then New("Frame", { Size = UDim2.new(1,-36,0,1), Position = UDim2.fromOffset(18,0), BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 2, __theme = { BackgroundColor3 = "line" } }, r) end
			return r
		end
		local function Hover(r)
			r.MouseEnter:Connect(function() TweenService:Create(r, TweenInfo.new(0.14), { BackgroundColor3 = Theme.rowHover, BackgroundTransparency = 0.15 }):Play() end)
			r.MouseLeave:Connect(function() TweenService:Create(r, TweenInfo.new(0.14), { BackgroundColor3 = Theme.row, BackgroundTransparency = 0.25 }):Play() end)
		end
		local function ToggleRow(list, title, desc, onChange)
			local r = CreateRow(list, title, desc, true, 120); Hover(r)
			local track = New("Frame", { Size = UDim2.fromOffset(48,26), Position = UDim2.new(1,-74,0.5,-13), BackgroundTransparency = 0.15, BorderSizePixel = 0, __theme = { BackgroundColor3 = "off" } }, r)
			Corner(track, 13); Stroke(track, "line", 1, 0.85)
			New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.82), NumberSequenceKeypoint.new(1, 1) }) }, track)
			local knob = New("Frame", { Size = UDim2.fromOffset(20,20), Position = UDim2.fromOffset(3,3), BackgroundColor3 = Color3.new(1,1,1), BorderSizePixel = 0 }, track)
			Corner(knob, 10)
			New("UIStroke", { Thickness = 1, Transparency = 0.7, Color = Color3.new(1,1,1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, knob)
			local obj = { Row = r }; local state = false
			local function paint()
				TweenService:Create(track, TweenInfo.new(0.16), { BackgroundColor3 = state and Accent or Theme.off }):Play()
				TweenService:Create(knob, TweenInfo.new(0.16), { Position = state and UDim2.fromOffset(25,3) or UDim2.fromOffset(3,3) }):Play()
			end
			function obj.Set(v) state = v and true or false; paint() end
			function obj.Get() return state end
			OnAccent(function(c) if state then track.BackgroundColor3 = c end end)
			r.MouseButton1Click:Connect(function() onChange(not state) end)
			return obj
		end
		local function BindHold(btn, fn)
			local holdId = 0
			btn.MouseButton1Down:Connect(function()
				holdId += 1; local my = holdId; fn()
				task.delay(0.4, function() while holdId == my do fn(); task.wait(0.08) end end)
			end)
			local function stop() holdId += 1 end
			btn.MouseButton1Up:Connect(stop); btn.MouseLeave:Connect(stop)
		end
		local function StepperRow(list, title, desc, getText, onStep)
			local r = CreateRow(list, title, desc, false, 200)
			local holder = New("Frame", { Size = UDim2.fromOffset(142,34), Position = UDim2.new(1,-166,0.5,-17), BackgroundTransparency = 1 }, r)
			local function stepBtn(text, x)
				local b = New("TextButton", { Size = UDim2.fromOffset(34,34), Position = UDim2.fromOffset(x,0), BackgroundTransparency = 0.25, AutoButtonColor = false, Text = text, Font = Enum.Font.GothamBold, TextSize = 18, __theme = { BackgroundColor3 = "rowHover", TextColor3 = "text" } }, holder)
				Corner(b, 17); local st = Stroke(b, "line", 1, 0.85)
				b.MouseEnter:Connect(function()
					TweenService:Create(b, TweenInfo.new(0.12), { BackgroundTransparency = 0.05 }):Play()
					TweenService:Create(st, TweenInfo.new(0.12), { Color = Accent, Transparency = 0.35 }):Play()
				end)
				b.MouseLeave:Connect(function()
					TweenService:Create(b, TweenInfo.new(0.12), { BackgroundTransparency = 0.25 }):Play()
					TweenService:Create(st, TweenInfo.new(0.12), { Color = Theme.line, Transparency = 0.85 }):Play()
				end)
				return b
			end
			local minus = stepBtn("−", 0); local plus = stepBtn("+", 108)
			local val = New("TextLabel", { Size = UDim2.fromOffset(68,34), Position = UDim2.fromOffset(37,0), BackgroundTransparency = 1, Text = getText(), Font = Enum.Font.GothamMedium, TextSize = 15, __theme = { TextColor3 = "text" } }, holder)
			local obj = {}
			function obj.Refresh() val.Text = getText() end
			BindHold(minus, function() onStep(-1); obj.Refresh() end)
			BindHold(plus, function() onStep(1); obj.Refresh() end)
			return obj
		end
		local function ActionRow(list, title, desc, onClick, primary)
			rowOrder += 1
			local wrap = New("Frame", { Size = UDim2.new(1,0,0,68), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = rowOrder }, list)
			New("UIPadding", { PaddingLeft = UDim.new(0,2), PaddingRight = UDim.new(0,16) }, wrap)
			local r = New("TextButton", { Size = UDim2.fromScale(1,1), BackgroundTransparency = 0.25, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ClipsDescendants = true, __theme = { BackgroundColor3 = "row" } }, wrap)
			Corner(r, 16); Stroke(r, "line", 1, 0.88)
			New("TextLabel", { Name = "Title", Size = UDim2.new(1,-36,0,20), Position = UDim2.fromOffset(18,13), BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamMedium, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, __theme = { TextColor3 = "text" } }, r)
			local descLbl = New("TextLabel", { Name = "Desc", Size = UDim2.new(1,-36,0,18), Position = UDim2.fromOffset(18,36), BackgroundTransparency = 1, Text = desc, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, __theme = { TextColor3 = "mute" } }, r)
			if primary then
				r.BackgroundTransparency = 0.12; descLbl.TextColor3 = Color3.fromRGB(232,236,255)
				local grad = New("UIGradient", { Rotation = 90 }, r)
				OnAccent(function(c)
					r.BackgroundColor3 = c
					grad.Color = ColorSequence.new(c, c:Lerp(Color3.new(0,0,0), 0.24))
				end)
				r.MouseEnter:Connect(function() TweenService:Create(r, TweenInfo.new(0.12), { BackgroundTransparency = 0.02 }):Play() end)
				r.MouseLeave:Connect(function() TweenService:Create(r, TweenInfo.new(0.12), { BackgroundTransparency = 0.12 }):Play() end)
				RegisterPopButton(r)
			else Hover(r) end
			r.MouseButton1Click:Connect(onClick)
			return wrap
		end

		local RefreshPlayersList
		local switchToken = 0
		local function Switch(id)
			switchToken += 1; local myToken = switchToken
			local prevPage = selectedPage and Pages[selectedPage]
			local nextPage = Pages[id]; selectedPage = id
			for pid, info in pairs(NavItems) do
				local on = (pid == id)
				info.Button.BackgroundColor3 = on and Accent or Theme.rowHover
				info.Button.Font = on and Enum.Font.GothamBold or Enum.Font.GothamMedium
				if info.Bar then info.Bar.Visible = on end
				TweenService:Create(info.Button, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { BackgroundTransparency = on and 0.76 or 1, Position = UDim2.new(0, on and 4 or 0, info.Button.Position.Y.Scale, info.Button.Position.Y.Offset) }):Play()
			end
			Content.CanvasPosition = Vector2.zero
			if decoFrame then TweenService:Create(decoFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(math.random(-6,6), math.random(-4,4)) }):Play() end
			if not nextPage then return end
			if id == "players" and RefreshPlayersList then RefreshPlayersList() end
			for pid, page in pairs(Pages) do if pid ~= id and page ~= prevPage then page.Visible = false end end
			nextPage.Visible = true; nextPage.Position = UDim2.fromOffset(0, 18)
			local targets = {}
			for _, desc in ipairs(nextPage:GetDescendants()) do
				if desc:IsA("GuiObject") and desc.Name ~= "GlassSheen" then
					local origBg = desc.BackgroundTransparency
					local origTxt = (desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("TextBox")) and desc.TextTransparency or nil
					local origImg = (desc:IsA("ImageLabel") or desc:IsA("ImageButton")) and desc.ImageTransparency or nil
					table.insert(targets, { obj = desc, bg = origBg, txt = origTxt, img = origImg })
					desc.BackgroundTransparency = math.clamp(origBg+0.35, 0, 1)
					if origTxt then desc.TextTransparency = math.clamp(origTxt+0.65, 0, 1) end
					if origImg then desc.ImageTransparency = math.clamp(origImg+0.65, 0, 1) end
				end
			end
			if prevPage and prevPage ~= nextPage then prevPage.Visible = false end
			TweenService:Create(nextPage, TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(0,0) }):Play()
			for _, t in ipairs(targets) do
				local props = { BackgroundTransparency = t.bg }
				if t.txt then props.TextTransparency = t.txt end
				if t.img then props.ImageTransparency = t.img end
				TweenService:Create(t.obj, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
			end
			for _, entry in ipairs(popButtons) do
				if entry.btn and entry.btn:IsDescendantOf(nextPage) and entry.scale then
					entry.scale.Scale = 0.94
					TweenService:Create(entry.scale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
				end
			end
			task.delay(0.26, function()
				if switchToken == myToken and selectedPage == id and decoFrame then
					TweenService:Create(decoFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(0,0) }):Play()
				end
			end)
		end
		local function AddGroup(name)
			navOrder += 1
			local header = New("TextLabel", { Size = UDim2.new(1,0,0,30), BackgroundTransparency = 1, Text = name, Font = Enum.Font.Gotham, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = navOrder, __theme = { TextColor3 = "mute" } }, NavScroll)
			New("UIPadding", { PaddingLeft = UDim.new(0,6), PaddingTop = UDim.new(0,8) }, header)
			local g = { header = header, items = {} }; table.insert(NavGroups, g); return g
		end
		local function AddNav(group, id, icon, name, keywords)
			navOrder += 1
			local b = New("TextButton", { Size = UDim2.new(1,0,0,38), BackgroundTransparency = 1, AutoButtonColor = false, Text = icon.."   "..name, Font = Enum.Font.GothamMedium, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = navOrder, __theme = { BackgroundColor3 = "rowHover", TextColor3 = "text" } }, NavScroll)
			Corner(b, 12); New("UIPadding", { PaddingLeft = UDim.new(0,12) }, b)
			local bar = New("Frame", { Size = UDim2.new(0,3,0,18), Position = UDim2.new(0,3,0.5,-9), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2 }, b)
			Corner(bar, 2)
			NavItems[id] = { Button = b, Bar = bar }
			OnAccent(function(c)
				bar.BackgroundColor3 = c
				if selectedPage == id then b.BackgroundColor3 = c end
			end)
			table.insert(group.items, { id = id, button = b, search = string.lower(name.." "..keywords) })
			b.MouseEnter:Connect(function() if selectedPage ~= id then TweenService:Create(b, TweenInfo.new(0.1), { BackgroundTransparency = 0.55 }):Play() end end)
			b.MouseLeave:Connect(function() if selectedPage ~= id then TweenService:Create(b, TweenInfo.new(0.1), { BackgroundTransparency = 1 }):Play() end end)
			b.MouseButton1Click:Connect(function() Switch(id) end)
		end
		local gPlayer = AddGroup("Player"); local gWorld = AddGroup("World"); local gHub = AddGroup("Hub")
		AddNav(gPlayer, "move", "⚡", "Movement", "speed jump sprint noclip walk run")
		AddNav(gPlayer, "fly", "🕊️", "Flight", "fly flight air")
		AddNav(gPlayer, "safe", "🛡️", "Survival", "god mode health heal")
		AddNav(gPlayer, "shoot", "🎯", "Shooters", "aimbot fov esp box body names outline hit chance auto fire shoot")
		AddNav(gWorld, "players", "👥", "Players", "tp teleport bring goto players list")
		AddNav(gWorld, "world", "🌌", "Travel", "warp teleport ori world return private solo server hop")
		AddNav(gHub, "look", "🎨", "Appearance", "theme design galaxy aurora sunset neon rainbow")
		AddNav(gHub, "set", "⚙️", "Settings", "minimize exit hub close")
		SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
			local q = string.lower(SearchBox.Text); local first
			for _, g in ipairs(NavGroups) do
				local any = false
				for _, it in ipairs(g.items) do
					local m = (q == "") or (string.find(it.search, q, 1, true) ~= nil)
					it.button.Visible = m
					if m then any = true; first = first or it.id end
				end
				g.header.Visible = any
			end
			if q ~= "" and first then Switch(first) end
		end)
		-- ══════════════════════════════════════════════════════════
		-- SHOOTERS: FOV CIRCLE + CAMERA-ONLY AIM ASSIST
		-- client side only (camera + GUI) — never fires server remotes
		-- ══════════════════════════════════════════════════════════
		local FovCircle = New("Frame", {
			Name = "ORI_FOV",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(fovSize, fovSize),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 60,
		}, Gui)
		Corner(FovCircle, 999)
		local FovStroke = Stroke(FovCircle, Color3.new(1, 1, 1), 1.6, 0.15)
		local FovFill = New("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.97, BorderSizePixel = 0, ZIndex = 59 }, FovCircle)
		Corner(FovFill, 999)
		OnAccent(function(c) FovFill.BackgroundColor3 = c end)
		local FovDot = New("Frame", { Size = UDim2.fromOffset(5, 5), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 61 }, FovCircle)
		Corner(FovDot, 3)
		OnAccent(function(c) FovDot.BackgroundColor3 = c end)

		local rayParams = RaycastParams.new()
		rayParams.FilterType = Enum.RaycastFilterType.Exclude
		rayParams.IgnoreWater = true

		local lockOn, aimTarget = false, nil

		local function IsEnemy(plr)
			if plr == Player then return false end
			local mt, ot = Player.Team, plr.Team
			if mt and ot and mt == ot then return false end
			return true
		end

		local function GetHead(plr)
			local char = plr.Character
			if not char then return nil, nil end
			local hum = char:FindFirstChildOfClass("Humanoid")
			if not hum or hum.Health <= 0 then return nil, nil end
			local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
			return head, char
		end

		local function RayVisible(fromPos, targetPos, targetChar)
			if not targetChar then return false end
			rayParams.FilterDescendantsInstances = { Player.Character or workspace }
			local delta = targetPos - fromPos
			if delta.Magnitude < 1 then return true end
			local hit = workspace:Raycast(fromPos, delta, rayParams)
			if not hit then return true end
			return hit.Instance ~= nil and hit.Instance:IsDescendantOf(targetChar)
		end

		-- closest player to the crosshair, inside the circle and visible
		local function FindTarget()
			local cam = workspace.CurrentCamera
			if not cam then return nil end
			local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
			local radius = fovSize * 0.5
			local best, bestScore = nil, math.huge
			for _, plr in ipairs(Players:GetPlayers()) do
				if IsEnemy(plr) then
					local head, char = GetHead(plr)
					if head then
						local vp, onScreen = cam:WorldToViewportPoint(head.Position)
						if onScreen and vp.Z > 0 then
							local sp = Vector2.new(vp.X, vp.Y)
							local d = (sp - center).Magnitude
							if d <= radius and RayVisible(cam.CFrame.Position, head.Position, char) then
								local score = d + vp.Z * 0.01
								if score < bestScore then
									bestScore = score
									best = plr
								end
							end
						end
					end
				end
			end
			return best
		end

		-- auto fire: a steady click cadence while the aimbot holds a lock.
		-- skips the click if the cursor sits on an interactive GUI (ours or
		-- the game's) so it can never press a button by accident.
		local function PointerOverGui()
			local blocked = false
			local ok, objs = pcall(function()
				local ml = UIS:GetMouseLocation()
				return GuiService:GetGuiObjectsAtPosition(ml.X, ml.Y)
			end)
			if ok and type(objs) == "table" then
				for _, o in ipairs(objs) do
					if o:IsA("GuiButton") or o:IsA("TextBox") or o.Active then
						blocked = true
						break
					end
				end
			end
			return blocked
		end

		local function AutoShootClick()
			if typing() or PointerOverGui() then return end
			if type(mouse1click) == "function" then
				pcall(mouse1click)
				return
			end
			local done = pcall(function()
				VirtualUser:MouseButton1Down()
				VirtualUser:MouseButton1Up()
			end)
			if not done then
				pcall(function()
					local ml = UIS:GetMouseLocation()
					UIS:SendMouseButtonEvent(ml.X, ml.Y, 0, false, game, 0)
				end)
			end
		end

		-- smooth camera assist.
		-- bound AFTER the stock camera script (Camera priority + 1) so the
		-- default camera can't overwrite our aim every frame — that override
		-- is what made the old aimbot do nothing.
		local AIM_STEP = "ORI_AimAssistStep"
		pcall(function() RunService:UnbindFromRenderStep(AIM_STEP) end)
		pcall(RunService.BindToRenderStep, RunService, AIM_STEP, Enum.RenderPriority.Camera.Value + 1, function(dt)
			if exited or not aimOn then
				lockOn = false
				aimTarget = nil
				fireTimer = 0
				return
			end

			FovStroke.Transparency = 0.15 + math.sin(os.clock() * 2.4) * 0.1
			FovStroke.Color = lockOn and Accent or Color3.new(1, 1, 1)

			local cam = workspace.CurrentCamera
			if not cam then return end
			if typing() then lockOn = false; aimTarget = nil; return end

			local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
			local radius = fovSize * 0.5

			-- hold the lock while the target stays in range, on screen and visible
			local target = aimTarget
			if target then
				local head, char = GetHead(target)
				local keep = false
				if head then
					local vp, onScreen = cam:WorldToViewportPoint(head.Position)
					if onScreen and vp.Z > 0
						and (Vector2.new(vp.X, vp.Y) - center).Magnitude <= radius * 1.5
						and RayVisible(cam.CFrame.Position, head.Position, char) then
						keep = true
					end
				end
				if not keep then target = nil end
			end

			if not target then
				target = FindTarget()
				-- hit chance is rolled once, when a fresh lock is taken
				if target and math.random(100) > hitChance then target = nil end
				aimTarget = target
			end
			if not target then lockOn = false; return end

			local head = GetHead(target)
			if not head then lockOn = false; aimTarget = nil; return end
			lockOn = true

			-- frame-rate independent smoothing (same feel at 30 / 60 / 144 fps)
			local desired = CFrame.lookAt(cam.CFrame.Position, head.Position)
			local alpha = 1 - math.exp(-16 * math.min(dt, 0.1))
			cam.CFrame = cam.CFrame:Lerp(desired, math.clamp(alpha, 0, 1))

			-- optional auto fire: steady shots while the lock holds
			if autoFire then
				fireTimer = fireTimer + (dt or 0.016)
				if fireTimer >= 0.1 then
					fireTimer = 0
					AutoShootClick()
				end
			end
		end)

		local function SetAimbot(v)
			aimOn = v and true or false
			FovCircle.Visible = aimOn
			if not aimOn then lockOn = false; aimTarget = nil end
		end

		local function SetFov(px)
			fovSize = math.clamp(math.floor(px), 80, 700)
			FovCircle.Size = UDim2.fromOffset(fovSize, fovSize)
		end

		local function SetHit(v)
			hitChance = math.clamp(math.floor(v), 5, 100)
		end

		local pMove = CreatePage("move"); local lMove = CreateList(pMove)
		ui.ws = StepperRow(lMove, "Walk speed", "Base speed while walking.", function() return tostring(WalkSpeed) end, function(d) WalkSpeed = math.clamp(WalkSpeed+d*5,0,150); statsManaged = true; ApplyStats() end)
		ui.jp = StepperRow(lMove, "Jump power", "Higher values jump higher.", function() return tostring(JumpPower) end, function(d) JumpPower = math.clamp(JumpPower+d*15,0,350); statsManaged = true; ApplyStats() end)
		ui.sprint = ToggleRow(lMove, "Sprint", "Runs at 48 speed. Hold Left Shift to sprint once.", function(v) sprintOn = v; statsManaged = true; ui.sprint.Set(v); ApplyStats() end)
		ui.noclip = ToggleRow(lMove, "Noclip", "Walk through walls and objects.", function(v) if v then StartNoclip() else StopNoclip() end end)
		local function ResetDefaults()
			WalkSpeed, JumpPower, flySpeed = DEFAULT_WALK, DEFAULT_JUMP, DEFAULT_FLY; sprintOn = false
			StopFly(); StopNoclip(); SetGod(false); ApplyStats(); statsManaged = false; setUI("sprint", false)
			ui.ws.Refresh(); ui.jp.Refresh(); ui.fs.Refresh()
		end
		local resetBtn = ActionRow(pMove, "Reset defaults", "Speed 16, jump 50, everything off.", ResetDefaults, true)
		resetBtn.LayoutOrder = 99
		local pFly = CreatePage("fly"); local lFly = CreateList(pFly)
		ui.fly = ToggleRow(lFly, "Flight", "WASD to move, Space up, Ctrl down, Shift to boost.", function(v) if v then StartFly() else StopFly() end end)
		ui.fs = StepperRow(lFly, "Fly speed", "Speed while flying.", function() return tostring(flySpeed) end, function(d) flySpeed = math.clamp(flySpeed+d*10,10,250) end)
		local pSafe = CreatePage("safe"); local lSafe = CreateList(pSafe)
		ui.god = ToggleRow(lSafe, "God mode", "Heals you whenever you take damage. Client-side only.", function(v) SetGod(v) end)
		local pShoot = CreatePage("shoot"); local lShoot = CreateList(pShoot)
		ui.espBox = ToggleRow(lShoot, "ESP box", "Crisp 2D box with corner brackets.", function(v) espBoxOn = v; ui.espBox.Set(v) end)
		ui.espBody = ToggleRow(lShoot, "ESP body", "Skin-safe highlight through walls.", function(v) espBodyOn = v; ui.espBody.Set(v) end)
		ui.names = ToggleRow(lShoot, "ESP names", "Name, distance & health bar on every box.", function(v) espNamesOn = v; ui.names.Set(v) end)
		ui.espDist = StepperRow(lShoot, "ESP max dist", "Maximum ESP range in studs.", function() return tostring(espMaxDist) end, function(d) espMaxDist = math.clamp(espMaxDist+d*250,250,5000) end)
		ui.outline = ToggleRow(lShoot, "ESP outline", "White outline around highlighted bodies.", function(v) boxOutline = v; ui.outline.Set(v) end)
		ui.aim = ToggleRow(lShoot, "Aimbot FOV", "Camera-only FOV circle & soft assist.", function(v)
			SetAimbot(v)
			ui.aim.Set(v)
		end)
		ui.fov = StepperRow(lShoot, "FOV radius", "Size of the aim circle in pixels.", function() return tostring(fovSize) end, function(d) SetFov(fovSize + d * 30) end)
		ui.hit = StepperRow(lShoot, "Hit chance", "Assist strength percentage.", function() return tostring(hitChance).."%"end, function(d) SetHit(hitChance + d * 5) end)
		ui.autoFire = ToggleRow(lShoot, "Auto fire", "Shoots by itself while the aimbot is locked.", function(v)
			autoFire = v; fireTimer = 0; ui.autoFire.Set(v)
		end)
		local pPlayers = CreatePage("players"); local lPlayersTop = CreateList(pPlayers)
		local playersStatusRow = CreateRow(lPlayersTop, "Server players", "Long-range TP enabled. Return spot is saved.", false, 40)
		ActionRow(lPlayersTop, "Refresh players", "Update the list of players in this server.", function() RefreshPlayersList() end, false)
		local lPlayersList = CreateList(pPlayers)
		local function BuildPlayerRow(targetPlr)
			local r = CreateRow(lPlayersList, targetPlr.DisplayName, "@"..targetPlr.Name, false, 110)
			local tpBtn = New("TextButton", { Size = UDim2.fromOffset(74,34), Position = UDim2.new(1,-94,0.5,-17), BackgroundTransparency = 0.12, AutoButtonColor = false, Text = "TP", Font = Enum.Font.GothamBold, TextSize = 14, __theme = { TextColor3 = "text" } }, r)
			Corner(tpBtn, 12); Stroke(tpBtn, "line", 1, 0.82)
			OnAccent(function(c) tpBtn.BackgroundColor3 = c end); RegisterPopButton(tpBtn)
			tpBtn.MouseButton1Click:Connect(function()
				playersStatusRow.Desc.Text = "Teleporting to "..targetPlr.Name.."..."
				task.spawn(function()
					local ok, reason = TeleportToPlayer(targetPlr, function(msg) playersStatusRow.Desc.Text = msg end)
					playersStatusRow.Desc.Text = ok and ("Teleported to "..targetPlr.Name..".") or ("Could not TP to "..targetPlr.Name.." ("..tostring(reason or "character not ready")..").")
				end)
			end)
		end
		RefreshPlayersList = function()
			for _, child in ipairs(lPlayersList:GetChildren()) do
				if child:IsA("GuiObject") and child.Name ~= "UIStroke" and child.Name ~= "UIListLayout" then child:Destroy() end
			end
			local others = {}
			for _, plr in ipairs(Players:GetPlayers()) do if plr ~= Player then table.insert(others, plr) end end
			table.sort(others, function(a,b) return string.lower(a.Name) < string.lower(b.Name) end)
			playersStatusRow.Desc.Text = #others > 0 and (tostring(#others).." other player(s) in server. Return spot is saved.") or "No other players in this server right now."
			for _, plr in ipairs(others) do BuildPlayerRow(plr) end
		end
		Track(Players.PlayerAdded:Connect(function() if not exited and selectedPage == "players" then RefreshPlayersList() end end))
		Track(Players.PlayerRemoving:Connect(function() if not exited and selectedPage == "players" then task.delay(0.1, RefreshPlayersList) end end))
		local pWorld = CreatePage("world"); local lWorld = CreateList(pWorld)
		ActionRow(lWorld, "Warp to BY ORI World", "Tunnel into the sky arena. Your spot is saved.", WarpToOri, true)
		ActionRow(lWorld, "Return to previous spot", "Warp back to where you left.", ReturnBack, false)
		local lServer = CreateList(pWorld)
		ui.privateMode = ToggleRow(lServer, "Private mode", "Takes you to a solo public server.", function(v) SetPrivateMode(v) end)
		ui.allowOthers = ToggleRow(lServer, "Allow others", "When on, stops auto-hopping when other players join.", function(v) SetAllowOthers(v) end)
		ActionRow(lServer, "Hop to solo server", "Find the lowest-population public server.", function() HopToSoloServer(); UpdatePrivateDesc() end, false)
		local pLook = CreatePage("look"); local lLook = CreateList(pLook)
		designBtns = {}
		for i, t in ipairs(Themes) do
			local row = CreateRow(lLook, t.name, "Switch hub theme to "..t.name..".", true, 90); Hover(row)
			local badge = New("Frame", { Size = UDim2.fromOffset(22,22), Position = UDim2.new(1,-44,0.5,-11), BackgroundColor3 = t.accent, BorderSizePixel = 0 }, row); Corner(badge, 11)
			local st = Stroke(badge, Color3.new(1,1,1), 2, i == themeIdx and 0 or 1); designBtns[i] = st
			row.MouseButton1Click:Connect(function() themeIdx = i; Theme = Themes[i]; ApplyTheme() end)
		end
		ui.rainbow = ToggleRow(lLook, "Rainbow border", "Animated rainbow outline around the hub.", function(v)
			rainbowOn = v; RainbowBack2.Visible = v; RainbowBackGrad.Enabled = v
			MiniGradient.Enabled = v; MiniStroke.Transparency = v and 0 or 1; PaintBorder(); ui.rainbow.Set(v)
		end)
		local pSet = CreatePage("set"); local lSet = CreateList(pSet)
		local function MinimizeHub() Main.Visible = false; ShadowNear.Visible = false; ShadowFar.Visible = false; Mini.Visible = true end
		local function RestoreHub() Mini.Visible = false; ShadowNear.Visible = true; ShadowFar.Visible = true; Main.Visible = true end
		local function ExitHub()
			if exited then return end; exited = true
			espBodyOn = false; espBoxOn = false; espNamesOn = false; ClearAllEsp()
			if espFolder then pcall(function() espFolder:Destroy() end) end
			if espGui then pcall(function() espGui:Destroy() end) end
			pcall(function() RunService:UnbindFromRenderStep("ORI_AimAssistStep") end)
			if StopStarField then StopStarField() end
			StopFly(); StopNoclip(); privateMode = false; envStore.ORI_PRIVATE_ON = false
			if privateConn then privateConn:Disconnect(); privateConn = nil end
			if hopConn then hopConn:Disconnect(); hopConn = nil end
			godEnabled = false; serverGod = false; ApplyClientGod(false); ClearGodConns()
			local remote = GetGodRemote(); if remote then pcall(function() remote:FireServer(false) end) end
			WalkSpeed, JumpPower, sprintOn, sprintHeld = DEFAULT_WALK, DEFAULT_JUMP, false, false
			statsManaged = false; ApplyStats()
			if warpConn then warpConn:Disconnect(); warpConn = nil end
			if tunnelFolder then tunnelFolder:Destroy(); tunnelFolder = nil end
			if oriWorld then oriWorld:Destroy(); oriWorld = nil end
			for _, c in ipairs(allConns) do pcall(function() c:Disconnect() end) end; table.clear(allConns)
			if envStore.ORI_HUB_EXIT == ExitHub then envStore.ORI_HUB_EXIT = nil end
			if Gui and Gui.Parent then Gui:Destroy() end
		end
		envStore.ORI_HUB_EXIT = ExitHub
		ActionRow(lSet, "Minimize hub", "Hide window to the floating bar.", MinimizeHub, false)
		ActionRow(lSet, "Exit hub", "Clean up everything and remove the UI.", ExitHub, false)
		MinBtn.MouseButton1Click:Connect(MinimizeHub)
		CloseBtn.MouseButton1Click:Connect(MinimizeHub)
		Mini.MouseButton1Click:Connect(RestoreHub)

		-- ══════════════════════════════════════════════════════════
		-- GALAXY STARFIELD — animated deep-space backdrop
		-- three parallax layers, drifting + twinkling + hue-shifting
		-- stars, ultra-soft nebula wisps and occasional meteors.
		-- ══════════════════════════════════════════════════════════
		local starField

		StopStarField = function()
			local sf = starField
			starField = nil
			if not sf then return end
			if sf.sizeConn then pcall(function() sf.sizeConn:Disconnect() end) end
		end

		local function SpawnMeteor(sf, rng)
			local theta = math.rad(rng:NextNumber(14, 32))
			local goRight = rng:NextNumber() < 0.5
			local dirX = goRight and math.cos(theta) or -math.cos(theta)
			local dirY = math.sin(theta)
			local len = rng:NextInteger(90, 170)
			local startX = goRight and (-len - 12) or (sf.w + len + 12)
			local startY = rng:NextNumber(-30, sf.h * 0.55)
			local speed = rng:NextNumber(700, 1000)

			local m = New("Frame", {
				Name = "Meteor",
				Size = UDim2.fromOffset(len, 2),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(startX, startY),
				Rotation = math.atan2(dirY, dirX) * (180 / math.pi),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BackgroundTransparency = 0.12,
				BorderSizePixel = 0,
			}, decoFrame)
			Corner(m, 1)
			New("UIGradient", {
				Color = ColorSequence.new(Color3.fromRGB(160, 200, 255), Color3.fromRGB(255, 255, 255)),
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.7, 0.4),
					NumberSequenceKeypoint.new(1, 0),
				}),
			}, m)

			table.insert(sf.meteors, {
				f = m, x = startX, y = startY,
				dx = dirX * speed, dy = dirY * speed,
				len = len, life = 0,
			})
		end

		local function BuildStarField()
			StopStarField()
			local rng = Random.new(90210)
			local w = decoFrame.AbsoluteSize.X
			local h = decoFrame.AbsoluteSize.Y
			if w < 40 then w = 784 end
			if h < 40 then h = 470 end

			local sf = { t = 0, colorAcc = 0, w = w, h = h, rng = rng, stars = {}, wisps = {}, meteors = {}, meteorIn = 4.5 }
			starField = sf

			-- true deep-black space
			local space = New("Frame", {
				Name = "SpaceBackdrop",
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = Color3.fromRGB(2, 3, 7),
				BackgroundTransparency = 0.03,
				BorderSizePixel = 0,
			}, decoFrame)
			New("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new(Color3.fromRGB(6, 8, 20), Color3.fromRGB(1, 1, 4)),
				Transparency = NumberSequence.new(0.16, 0.55),
			}, space)

			-- ultra-soft nebula wisps: nested rings = radial falloff, no hard edge
			local wispColors = { Color3.fromRGB(96, 70, 235), Color3.fromRGB(40, 110, 240) }
			for i = 1, 2 do
				local nw = rng:NextInteger(340, 470)
				local nh = rng:NextInteger(230, 330)
				local nx = rng:NextInteger(-110, math.max(-109, math.floor(w - nw + 110)))
				local ny = rng:NextInteger(-90, math.max(-89, math.floor(h - nh + 90)))
				local holder = New("Frame", {
					Name = "Wisp" .. i,
					Size = UDim2.fromOffset(nw, nh),
					Position = UDim2.fromOffset(nx, ny),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
				}, decoFrame)
				local rings = {}
				for _, spec in ipairs({ {1.0, 0.968}, {0.66, 0.945}, {0.4, 0.905} }) do
					local rw, rh = math.max(8, math.floor(nw * spec[1])), math.max(8, math.floor(nh * spec[1]))
					local ring = New("Frame", {
						Size = UDim2.fromOffset(rw, rh),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						BackgroundColor3 = wispColors[i],
						BackgroundTransparency = spec[2],
						BorderSizePixel = 0,
					}, holder)
					Corner(ring, math.floor(math.min(rw, rh) / 2))
					table.insert(rings, { f = ring, t = spec[2] })
				end
				table.insert(sf.wisps, {
					holder = holder, rings = rings,
					x = nx, y = ny,
					ph = rng:NextNumber(0, 6.283),
					sp = rng:NextNumber(0.07, 0.16),
					drift = rng:NextNumber(-2.2, 2.2),
				})
			end

			-- ── stars: three parallax layers, crisp & tiny ──
			local layers = {
				{ count = 90, minS = 1, maxS = 1, spd = 4.5,  baseT = 0.52, amp = 0.22, bloom = false, sat = 0.42 },
				{ count = 70, minS = 1, maxS = 2, spd = 9.0,  baseT = 0.36, amp = 0.26, bloom = false, sat = 0.60 },
				{ count = 45, minS = 2, maxS = 3, spd = 14.0, baseT = 0.16, amp = 0.30, bloom = true,  sat = 0.68 },
			}

			for _, L in ipairs(layers) do
				for _ = 1, L.count do
					local size = rng:NextInteger(L.minS, L.maxS)
					local fx, fy = math.floor(rng:NextNumber(-6, w + 6)), math.floor(rng:NextNumber(-6, h + 6))

					-- ~45% stay pure white, the rest are colored and keep shifting hue
					local sat = (rng:NextNumber() < 0.45) and 0 or rng:NextNumber(0.2, L.sat)
					local hue = rng:NextNumber(0, 1)
					local val = rng:NextNumber(0.8, 1)
					local col = Color3.fromHSV(hue, sat, val)

					local parts = {}
					local function addPart(pw, ph, ox, oy, tr, isCore)
						local fr = New("Frame", {
							Size = UDim2.fromOffset(pw, ph),
							Position = UDim2.fromOffset(fx + ox, fy + oy),
							BackgroundColor3 = col,
							BackgroundTransparency = tr,
							BorderSizePixel = 0,
						}, decoFrame)
						Corner(fr, math.min(pw, ph))
						table.insert(parts, { f = fr, ox = ox, oy = oy, tr = tr, core = isCore })
					end

					-- layered bloom (nested halos read as a soft radial glow, no hard edge)
					local wantBloom = L.bloom and rng:NextNumber() < 0.4
					if wantBloom then
						addPart(size + 10, size + 10, -5, -5, 0.962)
						addPart(size + 4,  size + 4,  -2, -2, 0.905)
					end

					-- cross sparkle on the very brightest
					local wantFlare = wantBloom and rng:NextNumber() < 0.35
					if wantFlare then
						local fl = rng:NextInteger(9, 13)
						addPart(fl, 1, math.floor((size - fl) / 2), math.floor((size - 1) / 2), 0.72)
						addPart(1, fl, math.floor((size - 1) / 2), math.floor((size - fl) / 2), 0.72)
					end

					addPart(size, size, 0, 0, L.baseT, true)

					-- slow drift, each layer its own speed
					local ang = rng:NextNumber(-0.55, 0.55)
					if rng:NextNumber() < 0.5 then ang = ang + math.pi end
					local spd = L.spd * rng:NextNumber(0.6, 1.4)

					table.insert(sf.stars, {
						parts = parts,
						x = fx, y = fy,
						vx = math.cos(ang) * spd,
						vy = math.sin(ang) * spd * 0.55,
						baseT = L.baseT, amp = L.amp,
						freq = rng:NextNumber(1.1, 3.4),
						ph = rng:NextNumber(0, 6.283),
						hue = hue, sat = sat, val = val,
						hs = rng:NextNumber(0.012, 0.04) * ((rng:NextNumber() < 0.5) and -1 or 1),
					})
				end
			end

			sf.sizeConn = decoFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				local s = decoFrame.AbsoluteSize
				if s.X > 40 and s.Y > 40 then sf.w, sf.h = s.X, s.Y end
			end)
		end

		UpdateStarField = function(dt)
			local sf = starField
			if not sf or exited or not Main.Visible then return end
			if dt > 0.05 then dt = 0.05 end
			sf.t = sf.t + dt

			-- nebula wisps: slow drift + gentle breathing
			for _, wp in ipairs(sf.wisps) do
				wp.x = wp.x + wp.drift * dt
				if wp.x > sf.w + 170 then wp.x = -210 elseif wp.x < -210 then wp.x = sf.w + 170 end
				wp.holder.Position = UDim2.fromOffset(wp.x, wp.y)
				local breathe = math.sin(sf.t * wp.sp + wp.ph) * 0.018
				for _, r in ipairs(wp.rings) do
					r.f.BackgroundTransparency = math.clamp(r.t + breathe, 0.84, 0.995)
				end
			end

			-- stars: drift + twinkle (colour refresh ~30 Hz, no flicker)
			sf.colorAcc = sf.colorAcc + dt
			local recolor = sf.colorAcc >= 0.033
			if recolor then sf.colorAcc = 0 end

			for _, s in ipairs(sf.stars) do
				s.x = s.x + s.vx * dt
				s.y = s.y + s.vy * dt
				if s.x > sf.w + 6 then s.x = s.x - sf.w - 12 elseif s.x < -6 then s.x = s.x + sf.w + 12 end
				if s.y > sf.h + 6 then s.y = s.y - sf.h - 12 elseif s.y < -6 then s.y = s.y + sf.h + 12 end

				-- keep the position fractional: flooring made every star hop 1px at a time
				local px, py = s.x, s.y
				local tw = math.sin(sf.t * s.freq + s.ph) * s.amp
				local c
				if recolor and s.sat > 0 then
					c = Color3.fromHSV((s.hue + sf.t * s.hs) % 1, s.sat, s.val)
				end
				for _, p in ipairs(s.parts) do
					p.f.Position = UDim2.fromOffset(px + p.ox, py + p.oy)
					if p.core then
						p.f.BackgroundTransparency = math.clamp(s.baseT + tw, 0.05, 0.96)
					end
					if c then p.f.BackgroundColor3 = c end
				end
			end

			-- meteors
			sf.meteorIn = sf.meteorIn - dt
			if sf.meteorIn <= 0 then
				sf.meteorIn = sf.rng:NextNumber(7, 15)
				SpawnMeteor(sf, sf.rng)
			end
			for i = #sf.meteors, 1, -1 do
				local mm = sf.meteors[i]
				mm.life = mm.life + dt
				mm.x = mm.x + mm.dx * dt
				mm.y = mm.y + mm.dy * dt
				mm.f.Position = UDim2.fromOffset(mm.x, mm.y)
				-- fade out as it crosses the sky
				local fade = math.clamp((mm.life - 0.7) / 0.9, 0, 1)
				mm.f.BackgroundTransparency = 0.12 + fade * 0.88
				if mm.life > 1.7 or mm.x < -mm.len - 80 or mm.x > sf.w + mm.len + 80 or mm.y > sf.h + 90 then
					pcall(function() mm.f:Destroy() end)
					table.remove(sf.meteors, i)
				end
			end
		end

		BuildDeco = function(kind)
			StopStarField()
			table.clear(decoUpdaters)
			for _, ch in ipairs(decoFrame:GetChildren()) do ch:Destroy() end
			if kind == "sheen" then
				AddGlassSheen(decoFrame, 0.84, 1)
			elseif kind == "stars" then
				BuildStarField()
			elseif kind == "aurora" then
				-- three soft light bands, edges fade out (they run off-screen so no hard cut)
				for _, b in ipairs({ {0.06, 0.30, 0.30}, {0.40, 0.34, 0.55}, {0.72, 0.28, 0.78} }) do
					local band = New("Frame", { Size = UDim2.new(1.35,0,0,b[2]), Position = UDim2.fromScale(-0.17, b[1]), BackgroundColor3 = Theme.accent, BackgroundTransparency = 1, BorderSizePixel = 0, Rotation = b[3] * 6 }, decoFrame)
					New("UIGradient", { Rotation = 90, Color = ColorSequence.new(Theme.accent, Theme.accent:Lerp(Color3.new(1,1,1), 0.25)), Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, b[3]), NumberSequenceKeypoint.new(1, 1),
					}) }, band)
					table.insert(decoUpdaters, function(t)
						band.BackgroundColor3 = t.accent
						local g = band:FindFirstChildOfClass("UIGradient")
						if g then g.Color = ColorSequence.new(t.accent, t.accent:Lerp(Color3.new(1,1,1), 0.25)) end
					end)
				end
			elseif kind == "sunset" then
				-- warm glow rising from the bottom edge, fades upward
				local glow = New("Frame", { Size = UDim2.new(1.4,0,0.5,0), Position = UDim2.fromScale(-0.2,0.6), BackgroundColor3 = Theme.accent, BackgroundTransparency = 1, BorderSizePixel = 0 }, decoFrame)
				New("UIGradient", { Rotation = 90, Color = ColorSequence.new(Theme.accent, Color3.fromRGB(255,90,140)), Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.82),
				}) }, glow)
				local horizon = New("Frame", { Size = UDim2.new(1.3,0,0,2), Position = UDim2.fromScale(-0.15,0.72), BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.55, BorderSizePixel = 0 }, decoFrame)
				New("UIGradient", { Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1),
				}) }, horizon)
				table.insert(decoUpdaters, function(t)
					glow.BackgroundColor3 = t.accent; horizon.BackgroundColor3 = t.accent
					local g = glow:FindFirstChildOfClass("UIGradient")
					if g then g.Color = ColorSequence.new(t.accent, t.accent:Lerp(Color3.fromRGB(255,90,140), 0.5)) end
				end)
			elseif kind == "grid" then
				for x = 0.1, 0.9, 0.1 do
					New("Frame", { Size = UDim2.new(0,1,1,0), Position = UDim2.fromScale(x,0), BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.93, BorderSizePixel = 0 }, decoFrame)
				end
				for y = 0.12, 0.94, 0.12 do
					New("Frame", { Size = UDim2.new(1,0,0,1), Position = UDim2.fromScale(0,y), BackgroundColor3 = Theme.accent, BackgroundTransparency = 0.95, BorderSizePixel = 0 }, decoFrame)
				end
			end
		end
		PaintBorder = function()
			if not rainbowOn then MainStroke.Color = Theme.off; MiniStroke.Color = Theme.off
			else MainStroke.Color = Theme.line; MiniStroke.Color = Color3.new(1,1,1) end
		end
		ApplyTheme = function()
			for _, b in ipairs(themeBindings) do pcall(function() b.obj[b.prop] = Theme[b.key] end) end
			SetAccent(Theme.accent); BuildDeco(Theme.deco)
			for _, fn in ipairs(decoUpdaters) do fn(Theme) end
			if designBtns then for i, st in ipairs(designBtns) do st.Transparency = (i == themeIdx) and 0 or 1 end end
			PaintBorder()
			if selectedPage then Switch(selectedPage) end
		end
		Track(UIS.InputBegan:Connect(function(input, processed)
			if exited or processed then return end
			if input.KeyCode == TOGGLE_KEY then if Main.Visible then MinimizeHub() else RestoreHub() end
			elseif input.KeyCode == Enum.KeyCode.LeftShift then sprintHeld = true; if statsManaged then ApplyStats() end end
		end))
		Track(UIS.InputEnded:Connect(function(input)
			if exited then return end
			if input.KeyCode == Enum.KeyCode.LeftShift then sprintHeld = false; if statsManaged then ApplyStats() end end
		end))
		ApplyTheme()
		ui.rainbow.Set(true); ui.espBox.Set(true); ui.espBody.Set(false); ui.names.Set(true); ui.outline.Set(true); ui.autoFire.Set(false)
		if privateMode then SetPrivateMode(true) else UpdatePrivateDesc() end
		SyncGodUI(); Switch("move")
		print("BY ORI HUB V5.7 LOADED!")
	end)
end

local function TryUnlock()
	local val = string.gsub(InputBox.Text, "%s+", "")
	if ValidCode(val) then
		LaunchHub()
	else
		ErrLbl.Text = "❌  Wrong code — check the site"
		InputStroke.Color = Color3.fromRGB(240,71,71)
		InputStroke.Transparency = 0.1
		task.spawn(ShakeCard)
		task.delay(2.2, function()
			ErrLbl.Text = ""
			InputStroke.Color = Color3.fromRGB(88,101,242)
			InputStroke.Transparency = 0.5
		end)
	end
end

BtnClick.MouseButton1Click:Connect(TryUnlock)
InputBox:GetPropertyChangedSignal("Text"):Connect(function()
	if #string.gsub(InputBox.Text, "%s+", "") == 6 then TryUnlock() end
end)
