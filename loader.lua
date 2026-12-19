--[[
	BY ORI HUB V5.8 — "By Ori889911 And Ori" (4K Crystal Edition - Complete)
	Master Code: 8976 | Auto-Save Config | Full UI | Proximity ESP | Real Auto-Fire
	Run as a LocalScript (StarterPlayerScripts) or on the client.
	RightShift hides / shows the hub.
]]

local Players           = game:GetService("Players")
local UIS               = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local RunService        = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService       = game:GetService("HttpService")
local CoreGui           = game:GetService("CoreGui")
local VIM               = game:GetService("VirtualInputManager")

local Player    = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local INTERVAL      = 60
local MASTER_CODE   = "8976"
local CONFIG_FILE   = "BY_ORI_HUB_V58_CFG.json"
local TOGGLE_KEY    = Enum.KeyCode.RightShift
local DEFAULT_WALK  = 16
local DEFAULT_JUMP  = 50
local DEFAULT_FLY   = 65
local SPRINT_SPEED  = 48

local function GetEnvStore()
	if type(getgenv) == "function" then
		local ok, env = pcall(getgenv)
		if ok and type(env) == "table" then return env end
	end
	return shared
end
local envStore = GetEnvStore()

local DefaultConfig = {
	unlocked     = false,
	themeIdx     = 2,
	rainbowOn    = true,
	aimOn        = false,
	autoFire     = false,
	showFov      = true,
	fovSize      = 190,
	fireDelay    = 0.12,
	espBoxOn     = true,
	espNamesOn   = true,
	espBodyOn    = false,
	espMaxDist   = 120,
	espNameDist  = 75,
	walkSpeed    = DEFAULT_WALK,
	jumpPower    = DEFAULT_JUMP,
	flySpeed     = DEFAULT_FLY,
	sprintOn     = false,
	godEnabled   = false,
}

local function LoadConfig()
	local cfg = table.clone(DefaultConfig)
	if type(envStore.ORI_V58_CFG) == "table" then
		for k, v in pairs(envStore.ORI_V58_CFG) do cfg[k] = v end
	end
	if isfile and readfile and isfile(CONFIG_FILE) then
		local ok, decoded = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
		if ok and type(decoded) == "table" then
			for k, v in pairs(decoded) do cfg[k] = v end
		end
	end
	return cfg
end

local Config = LoadConfig()

local function SaveConfig()
	envStore.ORI_V58_CFG = table.clone(Config)
	if writefile then
		pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(Config)) end)
	end
end

local function CalcCode(seed)
	local v = (seed * 1664525 + 1013904223) % (2^32)
	return string.format("%06d", v % 1000000)
end

local function CurrentSeed()
	return math.floor(os.time() / INTERVAL)
end

local function ValidCode(input)
	local clean = tostring(input or ""):gsub("%s+", "")
	if clean == MASTER_CODE then
		Config.unlocked = true
		SaveConfig()
		return true
	end
	local seed = CurrentSeed()
	local ok = (clean == CalcCode(seed)) or (clean == CalcCode(seed - 1))
	if ok then
		Config.unlocked = true
		SaveConfig()
	end
	return ok
end

local LaunchHub

-- ══════════════════════════════════════════════════════════
-- 1. CODE GATE
-- ══════════════════════════════════════════════════════════
local GateGui
local function BuildGate()
	if PlayerGui:FindFirstChild("BY_ORI_GATE") then PlayerGui.BY_ORI_GATE:Destroy() end

	GateGui = Instance.new("ScreenGui")
	GateGui.Name           = "BY_ORI_GATE"
	GateGui.ResetOnSpawn   = false
	GateGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	GateGui.IgnoreGuiInset = true
	GateGui.Parent         = PlayerGui

	local Dim = Instance.new("Frame")
	Dim.Size                   = UDim2.fromScale(1, 1)
	Dim.BackgroundColor3       = Color3.fromRGB(6, 7, 10)
	Dim.BackgroundTransparency = 0.18
	Dim.BorderSizePixel        = 0
	Dim.ZIndex                 = 10
	Dim.Parent                 = GateGui

	local RainbowBack = Instance.new("Frame")
	RainbowBack.Size            = UDim2.fromOffset(386, 346)
	RainbowBack.AnchorPoint     = Vector2.new(0.5, 0.5)
	RainbowBack.Position        = UDim2.fromScale(0.5, 0.5)
	RainbowBack.BackgroundColor3 = Color3.new(1, 1, 1)
	RainbowBack.BorderSizePixel = 0
	RainbowBack.ZIndex          = 11
	RainbowBack.Parent          = GateGui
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
	Card.BackgroundColor3       = Color3.fromRGB(16, 17, 22)
	Card.BackgroundTransparency = 0.04
	Card.BorderSizePixel        = 0
	Card.ZIndex                 = 12
	Card.ClipsDescendants       = true
	Card.Parent                 = GateGui
	Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 22)

	local function MakeLbl(text, size, bold, yPos)
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(1, -40, 0, size + 4)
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
	MakeLbl("Enter the code from the site or 8976.", 12, false, 42)
	local TimerLbl = MakeLbl("", 11, false, 62)
	TimerLbl.TextColor3 = Color3.fromRGB(90, 95, 120)

	local InputFrame = Instance.new("Frame")
	InputFrame.Size = UDim2.new(1, -40, 0, 52)
	InputFrame.Position = UDim2.fromOffset(20, 110)
	InputFrame.BackgroundColor3 = Color3.fromRGB(28, 30, 42)
	InputFrame.BorderSizePixel = 0
	InputFrame.ZIndex = 14
	InputFrame.Parent = Card
	Instance.new("UICorner", InputFrame).CornerRadius = UDim.new(0, 14)
	local st = Instance.new("UIStroke")
	st.Thickness = 1.5
	st.Color = Color3.fromRGB(88, 101, 242)
	st.Transparency = 0.45
	st.Parent = InputFrame

	local InputBox = Instance.new("TextBox")
	InputBox.Size = UDim2.fromScale(1, 1)
	InputBox.BackgroundTransparency = 1
	InputBox.Font = Enum.Font.GothamBold
	InputBox.TextSize = 26
	InputBox.TextColor3 = Color3.fromRGB(240, 242, 250)
	InputBox.PlaceholderText = "8976"
	InputBox.PlaceholderColor3 = Color3.fromRGB(65, 72, 98)
	InputBox.Text = ""
	InputBox.ClearTextOnFocus = false
	InputBox.TextXAlignment = Enum.TextXAlignment.Center
	InputBox.ZIndex = 15
	InputBox.Parent = InputFrame

	local ErrLbl = MakeLbl("", 12, false, 172)
	ErrLbl.TextColor3 = Color3.fromRGB(240, 71, 71)

	local BtnClick = Instance.new("TextButton")
	BtnClick.Size = UDim2.new(1, -40, 0, 46)
	BtnClick.Position = UDim2.fromOffset(20, 194)
	BtnClick.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
	BtnClick.Font = Enum.Font.GothamBold
	BtnClick.TextSize = 15
	BtnClick.TextColor3 = Color3.new(1, 1, 1)
	BtnClick.Text = "Open the Hub ←"
	BtnClick.ZIndex = 15
	BtnClick.Parent = Card
	Instance.new("UICorner", BtnClick).CornerRadius = UDim.new(0, 14)

	MakeLbl("Auto-saves unlock & settings", 10, false, 252).TextColor3 = Color3.fromRGB(65, 70, 95)

	local gateActive = true
	local conn = RunService.RenderStepped:Connect(function(dt)
		if not gateActive then return end
		RbGrad.Rotation = (RbGrad.Rotation + dt * 110) % 360
		local seed = CurrentSeed()
		local rem = INTERVAL - (os.time() - seed * INTERVAL)
		TimerLbl.Text = "Code changes in " .. tostring(math.max(0, rem)) .. "s  •  Master: 8976"
	end)

	local function Shake()
		for i = 1, 6 do
			local d = (i % 2 == 0) and 7 or -7
			TweenService:Create(Card, TweenInfo.new(0.05), { Position = UDim2.new(0.5, d, 0.5, 0) }):Play()
			task.wait(0.055)
		end
		TweenService:Create(Card, TweenInfo.new(0.08), { Position = UDim2.fromScale(0.5, 0.5) }):Play()
	end

	local function TryUnlock()
		if ValidCode(InputBox.Text) then
			gateActive = false
			conn:Disconnect()
			GateGui:Destroy()
			LaunchHub()
		else
			ErrLbl.Text = "Invalid code. Try 8976."
			task.spawn(Shake)
		end
	end

	BtnClick.MouseButton1Click:Connect(TryUnlock)
	InputBox.FocusLost:Connect(function(enter) if enter then TryUnlock() end end)
end

-- ══════════════════════════════════════════════════════════
-- 2. FULL HUB V5.8
-- ══════════════════════════════════════════════════════════
LaunchHub = function()
	if type(envStore.ORI_HUB_EXIT) == "function" then pcall(envStore.ORI_HUB_EXIT) end

	for _, gui in ipairs(PlayerGui:GetChildren()) do
		if gui:IsA("ScreenGui") and (gui.Name == "BY_ORI_HUB" or gui.Name == "BY_ORI_ESP_GUI" or gui.Name == "BY_ORI_GATE") then
			gui:Destroy()
		end
	end
	for _, n in ipairs({ "BY_ORI_ESP", "BY_ORI_ESP_GUI" }) do
		local old = CoreGui:FindFirstChild(n)
		if old then pcall(function() old:Destroy() end) end
	end

	local exited = false
	local allConns = {}
	local function Track(c) table.insert(allConns, c); return c end

	local Themes = {
		{ id="glass",  name="Midnight Glass", bg=Color3.fromRGB(13,14,19),  side=Color3.fromRGB(17,18,25),  row=Color3.fromRGB(32,34,45),  text=Color3.fromRGB(247,249,253), mute=Color3.fromRGB(160,166,184), accent=Color3.fromRGB(94,110,255)  },
		{ id="galaxy", name="Galaxy 4K",      bg=Color3.fromRGB(4,5,11),     side=Color3.fromRGB(6,7,15),    row=Color3.fromRGB(14,15,30),  text=Color3.fromRGB(244,245,255), mute=Color3.fromRGB(144,148,196), accent=Color3.fromRGB(150,95,255)  },
		{ id="aurora", name="Aurora",         bg=Color3.fromRGB(6,16,18),    side=Color3.fromRGB(7,19,21),   row=Color3.fromRGB(18,38,42),  text=Color3.fromRGB(239,253,251), mute=Color3.fromRGB(146,190,186), accent=Color3.fromRGB(0,225,178)   },
		{ id="sunset", name="Sunset",         bg=Color3.fromRGB(21,12,16),   side=Color3.fromRGB(25,14,19),  row=Color3.fromRGB(47,28,35),  text=Color3.fromRGB(255,247,243), mute=Color3.fromRGB(212,176,170), accent=Color3.fromRGB(255,128,66)  },
		{ id="neon",   name="Cyber Neon",     bg=Color3.fromRGB(4,6,8),      side=Color3.fromRGB(5,8,10),    row=Color3.fromRGB(14,20,24),  text=Color3.fromRGB(235,255,253), mute=Color3.fromRGB(136,174,176), accent=Color3.fromRGB(0,255,205)   },
	}
	local themeIdx = math.clamp(tonumber(Config.themeIdx) or 2, 1, #Themes)
	local Theme = Themes[themeIdx]

	-- State
	local aimOn       = Config.aimOn
	local autoFire    = Config.autoFire
	local showFov     = Config.showFov
	local fovSize     = Config.fovSize
	local fireDelay   = Config.fireDelay
	local espBoxOn    = Config.espBoxOn
	local espNamesOn  = Config.espNamesOn
	local espBodyOn   = Config.espBodyOn
	local espMaxDist  = Config.espMaxDist
	local espNameDist = Config.espNameDist
	local walkSpeed   = Config.walkSpeed
	local jumpPower   = Config.jumpPower
	local flySpeed    = Config.flySpeed
	local sprintOn    = Config.sprintOn
	local godEnabled  = Config.godEnabled
	local flying      = false
	local noclipOn    = false
	local savedCollide = {}
	local flyConn, flyVel, flyOri, flyAtt, flyHum
	local noclipConn
	local godConns = {}
	local lastShot = 0

	-- ESP Overlay
	local espGui = Instance.new("ScreenGui")
	espGui.Name = "BY_ORI_ESP_GUI"
	espGui.ResetOnSpawn = false
	espGui.IgnoreGuiInset = true
	espGui.DisplayOrder = -1
	espGui.Parent = PlayerGui

	local espFolder = Instance.new("Folder")
	espFolder.Name = "BY_ORI_ESP"
	espFolder.Parent = PlayerGui

	local espEntries = {}
	local ESP_ENEMY = Color3.fromRGB(255, 76, 92)
	local ESP_TEAM  = Color3.fromRGB(86, 235, 130)

	local function EspColor(plr)
		if plr.Team and Player.Team and plr.Team == Player.Team then return ESP_TEAM end
		return ESP_ENEMY
	end

	local function ClearPlayerEsp(plr)
		local e = espEntries[plr]
		if not e then return end
		if e.highlight then pcall(function() e.highlight:Destroy() end) end
		if e.root then pcall(function() e.root:Destroy() end) end
		espEntries[plr] = nil
	end

	local function ClearAllEsp()
		for plr in pairs(espEntries) do ClearPlayerEsp(plr) end
	end

	local function BuildEsp(plr)
		local root = Instance.new("Frame")
		root.BackgroundTransparency = 1
		root.Visible = false
		root.Parent = espGui

		local corners = {}
		local defs = { {0,0,11,2},{0,0,2,11},{1,0,11,2},{1,0,2,11},{0,1,11,2},{0,1,2,11},{1,1,11,2},{1,1,2,11} }
		for _, d in ipairs(defs) do
			local f = Instance.new("Frame")
			f.AnchorPoint = Vector2.new(d[1], d[2])
			f.Position = UDim2.new(d[1], 0, d[2], 0)
			f.Size = UDim2.fromOffset(d[3], d[4])
			f.BorderSizePixel = 0
			f.Parent = root
			table.insert(corners, f)
		end

		local nameLbl = Instance.new("TextLabel")
		nameLbl.AnchorPoint = Vector2.new(0.5, 1)
		nameLbl.Position = UDim2.new(0.5, 0, 0, -4)
		nameLbl.Size = UDim2.fromOffset(190, 18)
		nameLbl.BackgroundTransparency = 1
		nameLbl.Font = Enum.Font.GothamBold
		nameLbl.TextSize = 12
		nameLbl.TextColor3 = Color3.new(1, 1, 1)
		nameLbl.TextStrokeColor3 = Color3.new(0, 0, 0)
		nameLbl.TextStrokeTransparency = 0.55
		nameLbl.Parent = root

		local hpBack = Instance.new("Frame")
		hpBack.AnchorPoint = Vector2.new(1, 0)
		hpBack.Position = UDim2.new(0, -6, 0, 0)
		hpBack.Size = UDim2.new(0, 3, 1, 0)
		hpBack.BackgroundColor3 = Color3.new(0, 0, 0)
		hpBack.BackgroundTransparency = 0.45
		hpBack.BorderSizePixel = 0
		hpBack.Parent = root
		Instance.new("UICorner", hpBack).CornerRadius = UDim.new(0, 2)

		local hpFill = Instance.new("Frame")
		hpFill.AnchorPoint = Vector2.new(0, 1)
		hpFill.Position = UDim2.new(0, 0, 1, 0)
		hpFill.Size = UDim2.fromScale(1, 1)
		hpFill.BorderSizePixel = 0
		hpFill.Parent = hpBack
		Instance.new("UICorner", hpFill).CornerRadius = UDim.new(0, 2)

		local hl = Instance.new("Highlight")
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Adornee = plr.Character
		hl.Parent = espFolder

		return { root = root, corners = corners, nameLbl = nameLbl, hpBack = hpBack, hpFill = hpFill, highlight = hl }
	end

	local function EnsureEsp(plr, cam)
		local char = plr.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not char or not hrp or not hum or hum.Health <= 0 then ClearPlayerEsp(plr); return end

		local e = espEntries[plr] or BuildEsp(plr)
		espEntries[plr] = e

		local myHrp = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
		local dist = myHrp and (hrp.Position - myHrp.Position).Magnitude or math.huge
		local inRange = dist <= espMaxDist
		local col = EspColor(plr)

		if e.highlight then
			e.highlight.Adornee = char
			e.highlight.Enabled = espBodyOn and inRange
			e.highlight.FillColor = col
			e.highlight.FillTransparency = 0.78
			e.highlight.OutlineColor = col
			e.highlight.OutlineTransparency = 0.4
		end

		if not inRange or not (espBoxOn or espNamesOn) then e.root.Visible = false; return end
		local ok, cf, size = pcall(function() return char:GetBoundingBox() end)
		if not ok then e.root.Visible = false; return end

		local hs = size * 0.5
		local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
		for sx = -1, 1, 2 do
			for sy = -1, 1, 2 do
				for sz = -1, 1, 2 do
					local vp = cam:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(hs.X*sx, hs.Y*sy, hs.Z*sz)))
					if vp.Z > 0 then
						minX = math.min(minX, vp.X); maxX = math.max(maxX, vp.X)
						minY = math.min(minY, vp.Y); maxY = math.max(maxY, vp.Y)
					end
				end
			end
		end
		if minX == math.huge then e.root.Visible = false; return end
		local w, h = maxX - minX, maxY - minY
		if w < 12 or h < 16 then e.root.Visible = false; return end

		local fade = math.clamp(1 - (dist / espMaxDist) ^ 1.6, 0.15, 1)
		e.root.Visible = true
		e.root.Position = UDim2.fromOffset(minX, minY)
		e.root.Size = UDim2.fromOffset(w, h)

		for _, c in ipairs(e.corners) do
			c.Visible = espBoxOn
			c.BackgroundColor3 = col
			c.BackgroundTransparency = 1 - fade
		end

		local showName = espNamesOn and (dist <= espNameDist)
		e.nameLbl.Visible = showName
		if showName then
			e.nameLbl.Text = string.format("%s • %dm", plr.DisplayName, math.floor(dist))
			e.nameLbl.TextTransparency = 1 - fade
		end

		e.hpBack.Visible = espBoxOn and (dist <= espNameDist)
		if e.hpBack.Visible then
			local frac = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
			e.hpFill.Size = UDim2.new(1, 0, frac, 0)
			e.hpFill.BackgroundColor3 = Color3.fromRGB(255, 84, 84):Lerp(Color3.fromRGB(84, 240, 130), frac)
			e.hpBack.BackgroundTransparency = 0.45 + (1 - fade) * 0.5
		end
	end

	-- Flight & Noclip & God
	local function StopFly()
		flying = false
		if flyConn then flyConn:Disconnect(); flyConn = nil end
		if flyVel then flyVel:Destroy(); flyVel = nil end
		if flyOri then flyOri:Destroy(); flyOri = nil end
		if flyAtt then flyAtt:Destroy(); flyAtt = nil end
		if flyHum and flyHum.Parent then flyHum.PlatformStand = false; flyHum.AutoRotate = true end
		flyHum = nil
	end

	local function StartFly()
		StopFly()
		local char = Player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hum or not hrp then return end
		flyHum = hum; flying = true
		hum.PlatformStand = true; hum.AutoRotate = false
		flyAtt = Instance.new("Attachment", hrp)
		flyVel = Instance.new("LinearVelocity", hrp)
		flyVel.Attachment0 = flyAtt; flyVel.RelativeTo = Enum.ActuatorRelativeTo.World; flyVel.MaxForce = 1e7
		flyOri = Instance.new("AlignOrientation", hrp)
		flyOri.Attachment0 = flyAtt; flyOri.Mode = Enum.OrientationAlignmentMode.OneAttachment; flyOri.MaxTorque = 1e7; flyOri.Responsiveness = 25
		flyConn = RunService.RenderStepped:Connect(function(dt)
			if exited or not flying or not hrp.Parent then StopFly(); return end
			local cam = workspace.CurrentCamera
			local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
			local flat = Vector3.new(look.X, 0, look.Z)
			local dir = Vector3.zero
			if not UIS:GetFocusedTextBox() then
				if UIS:IsKeyDown(Enum.KeyCode.W) then dir += look end
				if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= look end
				if UIS:IsKeyDown(Enum.KeyCode.D) then dir += right end
				if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= right end
				if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
				if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
			end
			if dir.Magnitude > 0 then dir = dir.Unit end
			local ease = 1 - math.exp(-14 * math.min(dt, 0.1))
			flyVel.VectorVelocity = flyVel.VectorVelocity:Lerp(dir * flySpeed, ease)
			if flat.Magnitude > 0.01 then flyOri.CFrame = CFrame.lookAt(Vector3.zero, flat.Unit) end
		end)
	end

	local function StopNoclip()
		noclipOn = false
		if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
		for p, was in pairs(savedCollide) do if p and p.Parent then p.CanCollide = was end end
		table.clear(savedCollide)
	end

	local function StartNoclip()
		StopNoclip(); noclipOn = true
		noclipConn = RunService.Stepped:Connect(function()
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

	local function ApplyGod(state)
		for _, c in ipairs(godConns) do c:Disconnect() end
		table.clear(godConns)
		godEnabled = state; Config.godEnabled = state; SaveConfig()
		if not state then return end
		local function heal()
			local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 and hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
		end
		heal()
		table.insert(godConns, RunService.Heartbeat:Connect(heal))
	end

	-- FOV Circle
	local fovCircle = Instance.new("Frame")
	fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
	fovCircle.Position = UDim2.fromScale(0.5, 0.5)
	fovCircle.BackgroundTransparency = 1
	fovCircle.Parent = espGui
	Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1, 0)
	local fovStroke = Instance.new("UIStroke")
	fovStroke.Thickness = 1.2
	fovStroke.Transparency = 0.35
	fovStroke.Color = Theme.accent
	fovStroke.Parent = fovCircle

	-- Hub Window
	local hubGui = Instance.new("ScreenGui")
	hubGui.Name = "BY_ORI_HUB"
	hubGui.ResetOnSpawn = false
	hubGui.Parent = PlayerGui

	local main = Instance.new("Frame")
	main.Size = UDim2.fromOffset(700, 440)
	main.Position = UDim2.new(0.5, -350, 0.5, -220)
	main.BackgroundColor3 = Theme.bg
	main.ClipsDescendants = true
	main.Active = true
	main.Draggable = true
	main.Parent = hubGui
	Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)
	local mainStroke = Instance.new("UIStroke")
	mainStroke.Color = Theme.accent
	mainStroke.Transparency = 0.4
	mainStroke.Parent = main

	-- 3-Layer Galaxy Stars (no heavy nebula blobs)
	local starLayer = Instance.new("Frame")
	starLayer.Size = UDim2.fromScale(1, 1)
	starLayer.BackgroundTransparency = 1
	starLayer.ZIndex = 1
	starLayer.Parent = main

	local stars = {}
	local rng = Random.new(os.time())
	for _ = 1, 150 do
		local layer = rng:NextInteger(1, 3)
		local sz = layer == 1 and 1 or (layer == 2 and 2 or 3)
		local s = Instance.new("Frame")
		s.AnchorPoint = Vector2.new(0.5, 0.5)
		s.Size = UDim2.fromOffset(sz, sz)
		s.Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber())
		s.BackgroundColor3 = layer == 3 and Color3.fromRGB(210,225,255) or Color3.new(1,1,1)
		s.BackgroundTransparency = rng:NextNumber(0.2, 0.7)
		s.BorderSizePixel = 0
		s.ZIndex = 1
		s.Parent = starLayer
		Instance.new("UICorner", s).CornerRadius = UDim.new(1, 0)
		table.insert(stars, { gui = s, speed = layer * 0.008, base = s.BackgroundTransparency, phase = rng:NextNumber(0, math.pi*2) })
	end

	local side = Instance.new("Frame")
	side.Size = UDim2.new(0, 185, 1, 0)
	side.BackgroundColor3 = Theme.side
	side.BackgroundTransparency = 0.12
	side.ZIndex = 2
	side.Parent = main

	local header = Instance.new("TextLabel")
	header.Position = UDim2.new(0, 200, 0, 14)
	header.Size = UDim2.new(1, -216, 0, 32)
	header.BackgroundTransparency = 1
	header.Font = Enum.Font.GothamBold
	header.TextSize = 18
	header.TextXAlignment = Enum.TextXAlignment.Left
	header.TextColor3 = Theme.text
	header.Text = "By Ori889911 And Ori  •  V5.8"
	header.ZIndex = 3
	header.Parent = main

	local content = Instance.new("ScrollingFrame")
	content.Position = UDim2.new(0, 200, 0, 56)
	content.Size = UDim2.new(1, -214, 1, -68)
	content.BackgroundTransparency = 1
	content.ScrollBarThickness = 3
	content.ZIndex = 2
	content.Parent = main

	local pages = {}
	local function MakePage(name)
		local f = Instance.new("Frame")
		f.Name = name
		f.Size = UDim2.new(1, 0, 0, 0)
		f.AutomaticSize = Enum.AutomaticSize.Y
		f.BackgroundTransparency = 1
		f.Visible = false
		f.Parent = content
		local l = Instance.new("UIListLayout")
		l.Padding = UDim.new(0, 8)
		l.Parent = f
		pages[name] = f
		return f
	end

	local pShoot  = MakePage("Shooters")
	local pEsp    = MakePage("ESP")
	local pMove   = MakePage("Movement")
	local pFlight = MakePage("Flight")
	local pSurv   = MakePage("Survival")
	local pTheme  = MakePage("Appearance")
	local pSet    = MakePage("Settings")
	pShoot.Visible = true

	local tabList = { "Shooters", "ESP", "Movement", "Flight", "Survival", "Appearance", "Settings" }
	for i, name in ipairs(tabList) do
		local b = Instance.new("TextButton")
		b.Position = UDim2.new(0, 12, 0, 16 + (i-1)*44)
		b.Size = UDim2.new(1, -24, 0, 36)
		b.BackgroundColor3 = Theme.row
		b.Font = Enum.Font.GothamBold
		b.TextSize = 13
		b.TextColor3 = Theme.text
		b.Text = name
		b.ZIndex = 3
		b.Parent = side
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
		b.MouseButton1Click:Connect(function()
			for n, p in pairs(pages) do p.Visible = (n == name) end
		end)
	end

	local function AddToggle(page, label, initial, onChange)
		local row = Instance.new("TextButton")
		row.Size = UDim2.new(1, -6, 0, 42)
		row.BackgroundColor3 = Theme.row
		row.Font = Enum.Font.GothamBold
		row.TextSize = 13
		row.TextColor3 = Theme.text
		row.TextXAlignment = Enum.TextXAlignment.Left
		row.Parent = page
		Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
		local pad = Instance.new("UIPadding", row); pad.PaddingLeft = UDim.new(0, 14); pad.PaddingRight = UDim.new(0, 14)
		local state = initial
		local function draw() row.Text = string.format("%s: %s", label, state and "ON" or "OFF") end
		draw()
		row.MouseButton1Click:Connect(function()
			state = not state; draw(); onChange(state); SaveConfig()
		end)
	end

	local function AddSlider(page, label, minV, maxV, initial, onChange)
		local frame = Instance.new("Frame")
		frame.Size = UDim2.new(1, -6, 0, 52)
		frame.BackgroundColor3 = Theme.row
		frame.Parent = page
		Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
		local lbl = Instance.new("TextLabel")
		lbl.Position = UDim2.fromOffset(14, 6); lbl.Size = UDim2.new(1, -28, 0, 18)
		lbl.BackgroundTransparency = 1; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 12
		lbl.TextColor3 = Theme.text; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.Parent = frame
		local bar = Instance.new("Frame")
		bar.Position = UDim2.fromOffset(14, 32); bar.Size = UDim2.new(1, -28, 0, 8)
		bar.BackgroundColor3 = Color3.fromRGB(45, 48, 65); bar.Parent = frame
		Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
		local fill = Instance.new("Frame")
		fill.Size = UDim2.fromScale(math.clamp((initial - minV)/(maxV - minV), 0, 1), 1)
		fill.BackgroundColor3 = Theme.accent; fill.Parent = bar
		Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
		local val = initial
		local function setVal(v)
			val = math.clamp(math.floor(v), minV, maxV)
			lbl.Text = string.format("%s: %d", label, val)
			fill.Size = UDim2.fromScale((val - minV)/(maxV - minV), 1)
			onChange(val); SaveConfig()
		end
		setVal(val)
		bar.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 then
				local ratio = math.clamp((inp.Position.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
				setVal(minV + ratio * (maxV - minV))
			end
		end)
	end

	-- Shooters (רק מה שבאמת עובד)
	AddToggle(pShoot, "Auto Aim (Line of Sight)", aimOn, function(v) aimOn = v; Config.aimOn = v end)
	AddToggle(pShoot, "Auto Fire (Real Shot)", autoFire, function(v) autoFire = v; Config.autoFire = v end)
	AddToggle(pShoot, "FOV Circle", showFov, function(v) showFov = v; Config.showFov = v end)
	AddSlider(pShoot, "FOV Size", 60, 400, fovSize, function(v) fovSize = v; Config.fovSize = v end)

	-- ESP (סביבה קרובה בלבד)
	AddToggle(pEsp, "Corner Boxes", espBoxOn, function(v) espBoxOn = v; Config.espBoxOn = v end)
	AddToggle(pEsp, "Names & Distance", espNamesOn, function(v) espNamesOn = v; Config.espNamesOn = v end)
	AddToggle(pEsp, "Body Highlight", espBodyOn, function(v) espBodyOn = v; Config.espBodyOn = v end)
	AddSlider(pEsp, "Max ESP Range (m)", 40, 220, espMaxDist, function(v) espMaxDist = v; Config.espMaxDist = v end)
	AddSlider(pEsp, "Name Range (m)", 25, 140, espNameDist, function(v) espNameDist = v; Config.espNameDist = v end)

	-- Movement
	AddToggle(pMove, "Sprint Boost", sprintOn, function(v) sprintOn = v; Config.sprintOn = v end)
	AddSlider(pMove, "WalkSpeed", 16, 100, walkSpeed, function(v) walkSpeed = v; Config.walkSpeed = v end)
	AddSlider(pMove, "JumpPower", 50, 180, jumpPower, function(v) jumpPower = v; Config.jumpPower = v end)

	-- Flight
	AddToggle(pFlight, "Fly Mode", false, function(v) if v then StartFly() else StopFly() end end)
	AddToggle(pFlight, "Noclip", false, function(v) if v then StartNoclip() else StopNoclip() end end)
	AddSlider(pFlight, "Fly Speed", 20, 180, flySpeed, function(v) flySpeed = v; Config.flySpeed = v end)

	-- Survival
	AddToggle(pSurv, "Client Auto-Heal", godEnabled, function(v) ApplyGod(v) end)

	-- Appearance
	for i, t in ipairs(Themes) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(1, -6, 0, 38); b.BackgroundColor3 = Theme.row
		b.Font = Enum.Font.GothamBold; b.TextSize = 13; b.TextColor3 = Theme.text
		b.Text = "Theme: " .. t.name; b.Parent = pTheme
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
		b.MouseButton1Click:Connect(function()
			themeIdx = i; Theme = t; Config.themeIdx = i; SaveConfig()
			main.BackgroundColor3 = Theme.bg; side.BackgroundColor3 = Theme.side
			mainStroke.Color = Theme.accent; fovStroke.Color = Theme.accent
		end)
	end

	-- Settings
	AddToggle(pSet, "Keep Code 8976 Unlocked", Config.unlocked, function(v) Config.unlocked = v end)
	local resetBtn = Instance.new("TextButton")
	resetBtn.Size = UDim2.new(1, -6, 0, 40); resetBtn.BackgroundColor3 = Color3.fromRGB(165, 45, 65)
	resetBtn.Font = Enum.Font.GothamBold; resetBtn.TextSize = 13; resetBtn.TextColor3 = Color3.new(1,1,1)
	resetBtn.Text = "Reset Saved Config"; resetBtn.Parent = pSet
	Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 10)
	resetBtn.MouseButton1Click:Connect(function()
		Config = table.clone(DefaultConfig); SaveConfig()
	end)

	-- Line of sight & shot
	local function HasLOS(cam, part)
		local p = RaycastParams.new()
		p.FilterType = Enum.RaycastFilterType.Exclude
		p.FilterDescendantsInstances = Player.Character and { Player.Character } or {}
		local hit = workspace:Raycast(cam.CFrame.Position, part.Position - cam.CFrame.Position, p)
		return (not hit) or hit.Instance:IsDescendantOf(part.Parent)
	end

	local function RealShot()
		local now = os.clock()
		if now - lastShot < fireDelay then return end
		lastShot = now
		if type(mouse1press) == "function" and type(mouse1release) == "function" then
			mouse1press(); task.wait(0.025); mouse1release()
		else
			local cam = workspace.CurrentCamera
			local pos = cam and (cam.ViewportSize * 0.5) or Vector2.new(500, 500)
			pcall(function()
				VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
				task.wait(0.025)
				VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
			end)
		end
	end

	local tClock = 0
	Track(RunService.RenderStepped:Connect(function(dt)
		if exited then return end
		tClock += dt

		if main.Visible then
			for _, s in ipairs(stars) do
				local p = s.gui.Position
				s.gui.Position = UDim2.fromScale((p.X.Scale + s.speed * dt) % 1, p.Y.Scale)
				s.gui.BackgroundTransparency = math.clamp(s.base + math.sin(tClock*2 + s.phase)*0.2, 0.05, 0.92)
			end
		end

		fovCircle.Size = UDim2.fromOffset(fovSize * 2, fovSize * 2)
		fovCircle.Visible = showFov and (aimOn or autoFire) and not main.Visible

		local cam = workspace.CurrentCamera
		if cam then
			if espBoxOn or espNamesOn or espBodyOn then
				local seen = {}
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr ~= Player then seen[plr] = true; EnsureEsp(plr, cam) end
				end
				for plr in pairs(espEntries) do if not seen[plr] then ClearPlayerEsp(plr) end end
			elseif next(espEntries) ~= nil then
				ClearAllEsp()
			end

			if aimOn or autoFire then
				local center = cam.ViewportSize * 0.5
				local best, bestD = nil, fovSize
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr ~= Player and plr.Character then
						if Player.Team and plr.Team == Player.Team then continue end
						local hum = plr.Character:FindFirstChildOfClass("Humanoid")
						local part = plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")
						if hum and hum.Health > 0 and part then
							local vp, onScreen = cam:WorldToViewportPoint(part.Position)
							if onScreen and vp.Z > 0 then
								local d = (Vector2.new(vp.X, vp.Y) - center).Magnitude
								if d < bestD and HasLOS(cam, part) then bestD = d; best = part end
							end
						end
					end
				end
				if best then
					if aimOn then cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, best.Position), 0.35) end
					if autoFire then task.spawn(RealShot) end
				end
			end
		end

		local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
		if hum and not flying then
			local targetSpd = sprintOn and math.max(walkSpeed, SPRINT_SPEED) or walkSpeed
			if targetSpd ~= DEFAULT_WALK then hum.WalkSpeed = targetSpd end
			if jumpPower ~= DEFAULT_JUMP then hum.UseJumpPower = true; hum.JumpPower = jumpPower end
		end
	end))

	Track(UIS.InputBegan:Connect(function(inp, gp)
		if not gp and inp.KeyCode == TOGGLE_KEY then main.Visible = not main.Visible end
	end))

	envStore.ORI_HUB_EXIT = function()
		exited = true
		StopFly(); StopNoclip(); ApplyGod(false); ClearAllEsp()
		for _, c in ipairs(allConns) do pcall(function() c:Disconnect() end) end
		table.clear(allConns)
		hubGui:Destroy(); espGui:Destroy(); espFolder:Destroy()
	end
end

if Config.unlocked then
	task.defer(LaunchHub)
else
	BuildGate()
end
