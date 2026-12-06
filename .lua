--// ANIMACIONES ÚNICAS GUI (v3 + RUN DOG)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local lp = Players.LocalPlayer
local cam = workspace.CurrentCamera

-- ========= IDs DEL CATÁLOGO =========
local RAW = {
	Run      = "77006192486785",   -- COMIC RUN
	Idle     = "100560542426315",  -- Terrified Scared Shaking Sit
	Jump     = "98768793881080",   -- Jump Twirl
	FlyIdle  = "76361248833307",   -- Godly Aura fly pose idle
	FlyMove  = "140572381704161",  -- Flying Superhero
	Land     = "87401804417010",   -- Backflip (aterrizaje)
	DogRun   = "135323028794768",  -- Animal Run
	DogJump  = "101568402839463",  -- Furry Jumping
	DogIdle  = "88540162720576",   -- Hungry Animal
}

-- ========= VARIABLES =========
local conns = {}
local char, hum, root, animator
local tracks, loaded, resolved = {}, {}, {}
local current = nil
local flying = false
local dogMode = false
local landing, landEnd = false, 0
local flyStart = 0
local bv, bg
local flySpeed = 60
local upHeld, downHeld = false, false
local closed = false
local updateLoadedLabel = function() end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

local function connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(conns, c)
	return c
end

-- ========= RESOLVER ID REAL DE LA ANIMACIÓN =========
local function resolveId(id)
	local ok, objs = pcall(function()
		return game:GetObjects("rbxassetid://" .. id)
	end)
	if ok and objs and objs[1] then
		local o = objs[1]
		if o:IsA("Animation") then return o.AnimationId end
		local a = o:FindFirstChildWhichIsA("Animation", true)
		if a then return a.AnimationId end
	end
	return "rbxassetid://" .. id
end

-- ========= ANIMACIONES AUTOMÁTICAS =========
local function stopAll()
	for _, t in pairs(tracks) do
		if t.IsPlaying then t:Stop(0.15) end
	end
	current = nil
end

local function play(name)
	local t = tracks[name]
	if current ~= name then
		if current and tracks[current] then tracks[current]:Stop(0.15) end
		current = name
		if t and loaded[name] then t:Play(0.15) end
	elseif t and loaded[name] and t.Looped and not t.IsPlaying then
		t:Play(0.15)
	end
end

local LOOPED = { Run = true, Idle = true, FlyIdle = true, FlyMove = true, DogRun = true, DogIdle = true }

local function setupCharacter(c)
	char = c
	hum = c:WaitForChild("Humanoid")
	root = c:WaitForChild("HumanoidRootPart")
	animator = hum:WaitForChild("Animator")
	flying = false
	landing = false
	current = nil
	tracks, loaded = {}, {}
	rayParams.FilterDescendantsInstances = { char }

	for name, id in pairs(RAW) do
		resolved[name] = resolved[name] or resolveId(id)
		local a = Instance.new("Animation")
		a.AnimationId = resolved[name]
		local ok, t = pcall(function() return animator:LoadAnimation(a) end)
		if ok and t then
			t.Priority = Enum.AnimationPriority.Action4
			tracks[name] = t
			task.spawn(function()
				local s = os.clock()
				while t.Length == 0 and os.clock() - s < 6 do task.wait(0.1) end
				loaded[name] = t.Length > 0
				t.Looped = LOOPED[name] or false
				updateLoadedLabel()
			end)
		end
	end
end

-- ========= GUI =========
local gui = Instance.new("ScreenGui")
gui.Name = "AnimacionesUnicasGUI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
local okParent = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
if not okParent or not gui.Parent then gui.Parent = lp:WaitForChild("PlayerGui") end

local GREEN = Color3.fromRGB(40, 190, 90)
local DARK = Color3.fromRGB(18, 40, 26)
local FULL_H = 290

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 260, 0, FULL_H)
main.Position = UDim2.new(0.5, -130, 0.3, 0)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = GREEN
stroke.Thickness = 2

local title = Instance.new("Frame")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundColor3 = GREEN
title.BorderSizePixel = 0
title.Parent = main

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -70, 1, 0)
titleLbl.Position = UDim2.new(0, 8, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "Animaciones únicas GUI"
titleLbl.TextColor3 = Color3.new(1, 1, 1)
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 14
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Parent = title

local function smallBtn(text, xOffset)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 26, 0, 22)
	b.Position = UDim2.new(1, xOffset, 0, 4)
	b.BackgroundColor3 = Color3.fromRGB(20, 110, 55)
	b.Text = text
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 16
	b.BorderSizePixel = 0
	b.Parent = title
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end
local minBtn = smallBtn("-", -58)
local closeBtn = smallBtn("X", -30)
closeBtn.BackgroundColor3 = Color3.fromRGB(190, 50, 50)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -30)
content.Position = UDim2.new(0, 0, 0, 30)
content.BackgroundTransparency = 1
content.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 20)
status.Position = UDim2.new(0, 10, 0, 8)
status.BackgroundTransparency = 1
status.Text = "Animación: ---"
status.TextColor3 = Color3.fromRGB(180, 255, 200)
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = content

local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(1, -20, 0, 32)
flyBtn.Position = UDim2.new(0, 10, 0, 34)
flyBtn.BackgroundColor3 = Color3.fromRGB(30, 140, 70)
flyBtn.Text = "FLY: OFF"
flyBtn.TextColor3 = Color3.new(1, 1, 1)
flyBtn.Font = Enum.Font.GothamBold
flyBtn.TextSize = 15
flyBtn.BorderSizePixel = 0
flyBtn.Parent = content
Instance.new("UICorner", flyBtn).CornerRadius = UDim.new(0, 8)

-- ===== CASILLA RUN DOG =====
local dogRow = Instance.new("TextButton")
dogRow.Size = UDim2.new(1, -20, 0, 28)
dogRow.Position = UDim2.new(0, 10, 0, 72)
dogRow.BackgroundTransparency = 1
dogRow.Text = ""
dogRow.Parent = content

local dogBox = Instance.new("TextLabel")
dogBox.Size = UDim2.new(0, 24, 0, 24)
dogBox.Position = UDim2.new(0, 0, 0, 2)
dogBox.BackgroundColor3 = Color3.fromRGB(45, 70, 55)
dogBox.Text = ""
dogBox.TextColor3 = Color3.new(1, 1, 1)
dogBox.Font = Enum.Font.GothamBold
dogBox.TextSize = 18
dogBox.BorderSizePixel = 0
dogBox.Parent = dogRow
Instance.new("UICorner", dogBox).CornerRadius = UDim.new(0, 5)
local dogStroke = Instance.new("UIStroke", dogBox)
dogStroke.Color = GREEN
dogStroke.Thickness = 2

local dogText = Instance.new("TextLabel")
dogText.Size = UDim2.new(1, -34, 1, 0)
dogText.Position = UDim2.new(0, 34, 0, 0)
dogText.BackgroundTransparency = 1
dogText.Text = "RUN DOG"
dogText.TextColor3 = Color3.new(1, 1, 1)
dogText.Font = Enum.Font.GothamBold
dogText.TextSize = 15
dogText.TextXAlignment = Enum.TextXAlignment.Left
dogText.Parent = dogRow

local speedLbl = Instance.new("TextLabel")
speedLbl.Size = UDim2.new(1, -20, 0, 18)
speedLbl.Position = UDim2.new(0, 10, 0, 108)
speedLbl.BackgroundTransparency = 1
speedLbl.Text = "Velocidad: " .. flySpeed
speedLbl.TextColor3 = Color3.new(1, 1, 1)
speedLbl.Font = Enum.Font.Gotham
speedLbl.TextSize = 13
speedLbl.TextXAlignment = Enum.TextXAlignment.Left
speedLbl.Parent = content

local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, -30, 0, 10)
bar.Position = UDim2.new(0, 15, 0, 134)
bar.BackgroundColor3 = Color3.fromRGB(45, 70, 55)
bar.BorderSizePixel = 0
bar.Parent = content
Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

local fill = Instance.new("Frame")
fill.BackgroundColor3 = GREEN
fill.BorderSizePixel = 0
fill.Parent = bar
Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

local knob = Instance.new("Frame")
knob.Size = UDim2.new(0, 18, 0, 18)
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.BackgroundColor3 = Color3.new(1, 1, 1)
knob.BorderSizePixel = 0
knob.Parent = bar
Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

local MIN_SPEED, MAX_SPEED = 10, 300
local function setSpeedFromRel(rel)
	rel = math.clamp(rel, 0, 1)
	flySpeed = math.floor(MIN_SPEED + (MAX_SPEED - MIN_SPEED) * rel)
	fill.Size = UDim2.new(rel, 0, 1, 0)
	knob.Position = UDim2.new(rel, 0, 0.5, 0)
	speedLbl.Text = "Velocidad: " .. flySpeed
end
setSpeedFromRel((flySpeed - MIN_SPEED) / (MAX_SPEED - MIN_SPEED))

local upBtn = Instance.new("TextButton")
upBtn.Size = UDim2.new(0.5, -15, 0, 32)
upBtn.Position = UDim2.new(0, 10, 0, 160)
upBtn.BackgroundColor3 = Color3.fromRGB(30, 140, 70)
upBtn.Text = "▲ Subir"
upBtn.TextColor3 = Color3.new(1, 1, 1)
upBtn.Font = Enum.Font.GothamBold
upBtn.TextSize = 13
upBtn.BorderSizePixel = 0
upBtn.Parent = content
Instance.new("UICorner", upBtn).CornerRadius = UDim.new(0, 8)

local downBtn = upBtn:Clone()
downBtn.Position = UDim2.new(0.5, 5, 0, 160)
downBtn.Text = "▼ Bajar"
downBtn.Parent = content

local hint = Instance.new("TextLabel")
hint.
