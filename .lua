--// ANIMACIONES ÚNICAS GUI (v4)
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
