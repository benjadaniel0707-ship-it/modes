--// ANIMACIONES ÚNICAS GUI (v5 compacta)
if getgenv and getgenv().AnimUnicasCleanup then pcall(getgenv().AnimUnicasCleanup) end

local function run()
	local Players = game:GetService("Players")
	local RS = game:GetService("RunService")
	local UIS = game:GetService("UserInputService")
	local lp = Players.LocalPlayer
	local cam = workspace.CurrentCamera

	local ANIMS = {
		{"Run",     "77006192486785",  true},   -- COMIC RUN
		{"Idle",    "100560542426315", true},   -- Terrified Scared Shaking Sit
		{"Jump",    "98768793881080",  false},  -- Jump Twirl
		{"FlyIdle", "76361248833307",  true},   -- Godly Aura fly pose idle
		{"FlyMove", "140572381704161", true},   -- Flying Superhero
		{"Land",    "87401804417010",  false},  -- Backflip (aterrizaje)
		{"DogRun",  "135323028794768", true},   -- Animal Run
		{"DogJump", "101568402839463", false},  -- Furry Jumping
		{"DogIdle", "88540162720576",  true},   -- Hungry Animal
	}

	local conns, tracks, loaded, resolved = {}, {}, {}, {}
	local char, hum, root, animator, bv, bg
	local current, flying, dogMode, landing = nil, false, false, false
	local landEnd, flyStart, flySpeed = 0, 0, 60
	local upHeld, downHeld, closed = false, false, false

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude

	local function connect(sig, fn)
		local c = sig:Connect(fn)
		table.insert(conns, c)
		return c
	end

	local function ui(class, props, parent)
		local o = Instance.new(class)
		for k, v in pairs(props) do o[k] = v end
		o.Parent = parent
		return o
	end

	local GREEN = Color3.fromRGB(40, 190, 90)
	local BTN = Color3.fromRGB(30, 140, 70)
	local BTN_ON = Color3.fromRGB(60, 200, 100)
	local FULL_H = 310

	-- ========= GUI =========
	local gui = ui("ScreenGui", {Name = "AnimacionesUnicasGUI", ResetOnSpawn = false, DisplayOrder = 999})
	local okp = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not okp or not gui.Parent then gui.Parent = lp:WaitForChild("PlayerGui") end

	local main = ui("Frame", {
		Size = UDim2.new(0, 260, 0, FULL_H), Position = UDim2.new(0.5, -130, 0.3, 0),
		BackgroundColor3 = Color3.fromRGB(18, 40, 26), BorderSizePixel = 0, ClipsDescendants = true,
	}, gui)
	ui("UICorner", {CornerRadius = UDim.new(0, 10)}, main)
	ui("UIStroke", {Color = GREEN, Thickness = 2}, main)

	local title = ui("Frame", {Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = GREEN, BorderSizePixel = 0}, main)
	ui("TextLabel", {
		Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1,
		Text = "Animaciones únicas GUI", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
		TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
	}, title)

	local function button(parent, text, pos, size, color, tsize)
		local b = ui("TextButton", {
			Position = pos, Size = size, BackgroundColor3 = color, Text = text, TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold, TextSize = tsize or 15, BorderSizePixel = 0,
		}, parent)
		ui("UICorner", {CornerRadius = UDim.new(0, 8)}, b)
		return b
	end

	local minBtn = button(title, "-", UDim2.new(1, -58, 0, 4), UDim2.new(0, 26, 0, 22), Color3.fromRGB(20, 110, 55), 16)
	local closeBtn = button(title, "X", UDim2.new(1, -30, 0, 4), UDim2.new(0, 26, 0, 22), Color3.fromRGB(190, 50, 50), 16)

	local content = ui("Frame", {Size = UDim2.new(1, 0, 1, -30), Position = UDim2.new(0, 0, 0, 30), BackgroundTransparency = 1}, main)

	local function label(pos, size, text, color, tsize)
		return ui("TextLabel", {
			Position = pos, Size = size, BackgroundTransparency = 1, Text = text, TextColor3 = color,
			Font = Enum.Font.Gotham, TextSize = tsize, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true,
		}, content)
	end

	local status = label(UDim2.new(0, 10, 0, 8), UDim2.new(1, -20, 0, 20), "Animación: ---", Color3.fromRGB(180, 255, 200), 13)
	local flyBtn = button(content, "FLY: OFF", UDim2.new(0, 10, 0, 34), UDim2.new(1, -20, 0, 32), BTN)
	local dogBtn = button(content, "RUN DOG: OFF", UDim2.new(0, 10, 0, 72), UDim2.new(1, -20, 0, 32), BTN)
	local speedLbl = label(UDim2.new(0, 10, 0, 112), UDim2.new(1, -20, 0, 18), "Velocidad: " .. flySpeed, Color3.new(1, 1, 1), 13)

	local bar = ui("Frame", {Size = UDim2.new(1, -30, 0, 10), Position = UDim2.new(0, 15, 0, 138), BackgroundColor3 = Color3.fromRGB(45, 70, 55), BorderSizePixel = 0}, content)
	ui("UICorner", {CornerRadius = UDim.new(1, 0)}, bar)
	local fill = ui("Frame", {BackgroundColor3 = GREEN, BorderSizePixel = 0}, bar)
	ui("UICorner", {CornerRadius = UDim.new(1, 0)}, fill)
	local knob = ui("Frame", {Size = UDim2.new(0, 18, 0, 18), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, bar)
	ui("UICorner", {CornerRadius = UDim.new(1, 0)}, knob)

	local MIN_SPEED, MAX_SPEED = 10, 300
	local function setSpeedFromRel(rel)
		rel = math.clamp(rel, 0, 1)
		flySpeed = math.floor(MIN_SPEED + (MAX_SPEED - MIN_SPEED) * rel)
		fill.Size = UDim2.new(rel, 0, 1, 0)
		knob.Position = UDim2.new(rel, 0, 0.5, 0)
		speedLbl.Text = "Velocidad: " .. flySpeed
	end
	setSpeedFromRel((flySpeed - MIN_SPEED) / (MAX_SPEED - MIN_SPEED))

	local upBtn = button(content, "▲ Subir", UDim2.new(0, 10, 0, 168), UDim2.new(0.5, -15, 0, 32), BTN, 13)
	local downBtn = button(content, "▼ Bajar", UDim2.new(0.5, 5, 0, 168), UDim2.new(0.5, -15, 0, 32), BTN, 13)
	local hint = label(UDim2.new(0, 10, 0, 206), UDim2.new(1, -20, 0, 70), "Cargando animaciones...", Color3.fromRGB(150, 210, 170), 11)

	local function refreshLabel()
		local function m(n, l) return l .. (loaded[n] and " ✓" or " ✗") end
		hint.Text = m("Run", "Correr") .. "  " .. m("Idle", "Quieto") .. "  " .. m("Jump", "Salto")
			.. "\n" .. m("FlyIdle", "Vuelo quieto") .. "  " .. m("FlyMove", "Vuelo") .. "  " .. m("Land", "Aterrizaje")
			.. "\n" .. m("DogRun", "Perro correr") .. "  " .. m("DogJump", "Perro salto") .. "  " .. m("DogIdle", "Perro quieto")
			.. "\nPC: Espacio = subir, Ctrl = bajar"
	end

	-- ========= ANIMACIONES =========
	local function resolveId(id)
		local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
		if ok and objs and objs[1] then
			local o = objs[1]
			if o:IsA("Animation") then return o.AnimationId end
			local a = o:FindFirstChildWhichIsA("Animation", true)
			if a then return a.AnimationId end
		end
		return "rbxassetid://" .. id
	end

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

	local function setupCharacter(c)
		char = c
		hum = c:WaitForChild("Humanoid")
		root = c:WaitForChild("HumanoidRootPart")
		animator = hum:WaitForChild("Animator")
		flying, landing, current = false, false, nil
		tracks, loaded = {}, {}
		rayParams.FilterDescendantsInstances = {char}
		local myChar = char
		for _, info in ipairs(ANIMS) do
			local name, id, loop = info[1], info[2], info[3]
			task.spawn(function()
				resolved[name] = resolved[name] or resolveId(id)
				local a = Instance.new("Animation")
				a.AnimationId = resolved[name]
				local ok, t = pcall(function() return animator:LoadAnimation(a) end)
				if not ok or not t or char ~= myChar then return end
				t.Priority = Enum.AnimationPriority.Action4
				local s = os.clock()
				while t.Length == 0 and os.clock() - s < 6 do task.wait(0.1) end
				t.Looped = loop
				tracks[name] = t
				loaded[name] = t.Length > 0
				refreshLabel()
			end)
		end
	end

	-- ========= FLY =========
	local function stopFly()
		flying = false
		if bv then bv:Destroy() bv = nil end
		if bg then bg:Destroy() bg = nil end
		if hum then hum.PlatformStand = false end
		flyBtn.Text = "FLY: OFF"
		flyBtn.BackgroundColor3 = BTN
	end

	local function startFly()
		if not (hum and root) or landing then return end
		flying = true
		flyStart = os.clock()
		hum.PlatformStand = true
		bv = ui("BodyVelocity", {MaxForce = Vector3.new(1e9, 1e9, 1e9), Velocity = Vector3.zero}, root)
		bg = ui("BodyGyro", {MaxTorque = Vector3.new(1e9, 1e9, 1e9), P = 9000, CFrame = cam.CFrame}, root)
		flyBtn.Text = "FLY: ON"
		flyBtn.BackgroundColor3 = BTN_ON
	end

	local function doLand()
		if landing then return end
		stopFly()
		landing = true
		local t = tracks.Land
		landEnd = os.clock() + ((t and loaded.Land and t.Length > 0) and t.Length or 0.1)
		play("Land")
	end

	connect(flyBtn.MouseButton1Click, function()
		if flying then stopFly() else startFly() end
	end)

	connect(dogBtn.MouseButton1
