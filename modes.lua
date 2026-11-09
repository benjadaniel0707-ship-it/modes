local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ContentProvider = game:GetService("ContentProvider")

local player = Players.LocalPlayer
local env = _G
pcall(function()
	if getgenv then env = getgenv() end
end)

if env.ModesCleanup then
	pcall(env.ModesCleanup)
end

local function dbg(msg)
	print("[MODES] " .. tostring(msg))
end

dbg("iniciando")

local TEX_A = "rbxassetid://241837157"
local TEX_B = "rbxassetid://243098098"

local MODES = {
	{name = "EXOTIC", anim = "216379865265281"},
	{name = "CHROMATIC", anim = "29987428599803"},
	{name = "AURA", anim = "59996935438326"},
	{name = "LEVITATION", anim = "190021249320677"},
}

local currentIndex = 0
local effectObjects = {}
local effectConnections = {}
local globalConnections = {}
local currentTrack = nil
local animToken = 0
local switching = false

local function addGlobal(conn)
	table.insert(globalConnections, conn)
	return conn
end

-- GUI (en PlayerGui, como en la prueba que funcionó)
local playerGui = player:WaitForChild("PlayerGui")
local old = playerGui:FindFirstChild("ModesGui")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ModesGui"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = playerGui

local label = Instance.new("TextLabel")
label.Name = "ModeLabel"
label.AnchorPoint = Vector2.new(0.5, 1)
label.Position = UDim2.new(0.5, 0, 0.92, 0)
label.Size = UDim2.new(0, 400, 0, 50)
label.BackgroundTransparency = 1
label.Text = ""
label.Font = Enum.Font.GothamBold
label.TextSize = 36
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
label.TextTransparency = 1
label.TextStrokeTransparency = 1
label.Parent = gui

local button = Instance.new("TextButton")
button.Name = "ModeButton"
button.AnchorPoint = Vector2.new(1, 0.5)
button.Position = UDim2.new(1, -15, 0.5, 0)
button.Size = UDim2.new(0, 70, 0, 70)
button.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
button.BackgroundTransparency = 0.25
button.Text = "MODE"
button.Font = Enum.Font.GothamBold
button.TextSize = 16
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = button

local labelToken = 0
local labelTweens = {}

local function showName(text)
	labelToken = labelToken + 1
	local myToken = labelToken
	for _, tw in ipairs(labelTweens) do
		pcall(function() tw:Cancel() end)
	end
	labelTweens = {}
	label.Text = text
	label.TextTransparency = 1
	label.TextStrokeTransparency = 1
	local t1 = TweenService:Create(label, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0, TextStrokeTransparency = 0.5})
	table.insert(labelTweens, t1)
	t1:Play()
	task.delay(1.8, function()
		if myToken ~= labelToken then return end
		local t2 = TweenService:Create(label, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1, TextStrokeTransparency = 1})
		table.insert(labelTweens, t2)
		t2:Play()
	end)
end

-- Helpers
local function getParts()
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or not root then return end
	local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or root
	return char, hum, root, torso
end

local function track(obj)
	table.insert(effectObjects, obj)
	return obj
end

local function trackConn(conn)
	table.insert(effectConnections, conn)
	return conn
end

local function clearEffects()
	for _, c in ipairs(effectConnections) do
		pcall(function() c:Disconnect() end)
	end
	effectConnections = {}
	for _, o in ipairs(effectObjects) do
		pcall(function() o:Destroy() end)
	end
	effectObjects = {}
end

-- Animaciones
local function stopTrack()
	if currentTrack then
		pcall(function() currentTrack:Stop(0.2) end)
		pcall(function() currentTrack:Destroy() end)
		currentTrack = nil
	end
end

local function playAnimation(id)
	animToken = animToken + 1
	local myToken = animToken
	stopTrack()
	task.wait(0.1)
	if myToken ~= animToken then return end

	local char, hum = getParts()
	if not char or not hum then return end

	local animator = hum:FindFirstChildOfClass("Animator")

	local anim = Instance.new("Animation")
	anim.Name = "ModeAnim_" .. id
	anim.AnimationId = "rbxassetid://" .. id

	pcall(function()
		ContentProvider:PreloadAsync({anim})
	end)

	local loaded = nil
	for attempt = 1, 6 do
		if myToken ~= animToken then return end
		local ok, result = pcall(function()
			if animator then
				return animator:LoadAnimation(anim)
			end
			return hum:LoadAnimation(anim)
		end)
		if ok and result then
			loaded = result
			break
		end
		task.wait(0.1 * attempt)
	end

	if not loaded then
		dbg("no se pudo cargar la animacion " .. id)
		return
	end

	if myToken ~= animToken then
		pcall(function() loaded:Destroy() end)
		return
	end

	loaded.Priority = Enum.AnimationPriority.Action
	loaded.Looped = true
	currentTrack = loaded
	task.wait(0.1)
	if myToken == animToken and currentTrack == loaded then
		pcall(function() loaded:Play(0.2) end)
		dbg("animacion reproduciendo " .. id)
	end
end

-- Efectos
local function effectExotic()
	local char, hum, root, torso = getParts()
	if not char then return end

	for _, side in ipairs({1, -1}) do
		local att = track(Instance.new("Attachment"))
		att.Position = Vector3.new(1.2 * side, 0.6, 0.7)
		att.Parent = torso

		local pe = track(Instance.new("ParticleEmitter"))
		pe.Texture = TEX_A
		pe.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
		pe.LightEmission = 1
		pe.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1.8),
			NumberSequenceKeypoint.new(1, 0),
		})
		pe.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.1),
			NumberSequenceKeypoint.new(1, 1),
		})
		pe.Lifetime = NumberRange.new(0.6, 1)
		pe.Rate = 45
		pe.Speed = NumberRange.new(2, 4)
		pe.SpreadAngle = Vector2.new(25, 25)
		pe.EmissionDirection = (side > 0) and Enum.NormalId.Right or Enum.NormalId.Left
		pe.Rotation = NumberRange.new(0, 360)
		pe.RotSpeed = NumberRange.new(-20, 20)
		pe.Parent = att
	end

	for i = 1, 3 do
		for _, side in ipairs({1, -1}) do
			local att = track(Instance.new("Attachment"))
			att.Position = Vector3.new((1.2 + i * 0.7) * side, 0.6 + i * 0.4, 0.8)
			att.Parent = torso

			local pe = track(Instance.new("ParticleEmitter"))
			pe.Texture = TEX_A
			pe.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
			pe.LightEmission = 1
			pe.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1.2),
				NumberSequenceKeypoint.new(1, 0),
			})
			pe.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2),
				NumberSequenceKeypoint.new(1, 1),
			})
			pe.Lifetime = NumberRange.new(0.5, 0.9)
			pe.Rate = 20
			pe.Speed = NumberRange.new(0.5, 1.5)
			pe.SpreadAngle = Vector2.new(15, 15)
			pe.Parent = att
		end
	end
end

local function effectChromatic()
	local char, hum, root, torso = getParts()
	if not char then return end

	local att = track(Instance.new("Attachment"))
	att.Parent = root

	local pe = track(Instance.new("ParticleEmitter"))
	pe.Texture = TEX_B
	pe.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0))
	pe.LightEmission = 1
	pe.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 2.5),
		NumberSequenceKeypoint.new(1, 0),
	})
	pe.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.2),
		NumberSequenceKeypoint.new(1, 1),
	})
	pe.Lifetime = NumberRange.new(0.8, 1.4)
	pe.Rate = 70
	pe.Speed = NumberRange.new(1, 3)
	pe.SpreadAngle = Vector2.new(180, 180)
	pe.Acceleration = Vector3.new(0, 4, 0)
	pe.Rotation = NumberRange.new(0, 360)
	pe.RotSpeed = NumberRange.new(-40, 40)
	pe.Parent = att
end

local function effectAura()
	local char, hum, root, torso = getParts()
	if not char then return end

	local sb = track(Instance.new("SelectionBox"))
	sb.Adornee = char
	sb.Color3 = Color3.fromRGB(255, 0, 0)
	sb.SurfaceColor3 = Color3.fromRGB(255, 0, 0)
	sb.SurfaceTransparency = 0.85
	sb.LineThickness = 0.05
	sb.Parent = char

	local names = {
		"HumanoidRootPart", "Head", "UpperTorso", "LowerTorso", "Torso",
		"LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
		"LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg",
		"Left Arm", "Right Arm", "Left Leg", "Right Leg",
	}
	for _, partName in ipairs(names) do
		local p = char:FindFirstChild(partName)
		if p and p:IsA("BasePart") then
			local fire = track(Instance.new("Fire"))
			fire.Color = Color3.fromRGB(0, 120, 255)
			fire.SecondaryColor = Color3.fromRGB(0, 220, 255)
			fire.Heat = 8
			fire.Size = 4
			fire.Parent = p
		end
	end
end

local function effectLevitation()
	local char, hum, root, torso = getParts()
	if not char then return end

	local stars = {}
	for i = 1, 10 do
		local part = track(Instance.new("Part"))
		part.Name = "Star" .. i
		part.Size = Vector3.new(0.5, 0.5, 0.5)
		part.Transparency = 1
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CFrame = root.CFrame
		part.Parent = workspace

		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.new(0, 36, 0, 36)
		bb.AlwaysOnTop = false
		bb.Parent = part

		local txt = Instance.new("TextLabel")
		txt.Size = UDim2.new(1, 0, 1, 0)
		txt.BackgroundTransparency = 1
		txt.Text = "★"
		txt.TextScaled = true
		txt.Font = Enum.Font.GothamBold
		txt.TextColor3 = Color3.fromRGB(255, 230, 80)
		txt.TextStrokeColor3 = Color3.fromRGB(255, 160, 0)
		txt.TextStrokeTransparency = 0.3
		txt.Parent = bb

		local glow = Instance.new("PointLight")
		glow.Color = Color3.fromRGB(255, 220, 80)
		glow.Range = 6
		glow.Brightness = 1
		glow.Parent = part

		stars[i] = part
	end

	local t0 = os.clock()
	trackConn(RunService.RenderStepped:Connect(function()
		local _, _, r = getParts()
		if not r then return end
		local t = os.clock() - t0
		local center = r.Position + Vector3.new(0, 2, 0)
		for i, part in ipairs(stars) do
			if part and part.Parent then
				local ang = (i / #stars) * math.pi * 2 + t * 1.5
				local bob = math.sin(t * 2 + i) * 0.3
				part.CFrame = CFrame.new(center + Vector3.new(math.cos(ang) * 4, bob, math.sin(ang) * 4))
			end
		end
	end))
end

local builders = {effectExotic, effectChromatic, effectAura, effectLevitation}

local function applyMode(index)
	clearEffects()
	currentIndex = index
	local mode = MODES[index]
	showName(mode.name)
	local ok, err = pcall(builders[index])
	if not ok then dbg("error en efecto: " .. tostring(err)) end
	task.spawn(function()
		local ok2, err2 = pcall(playAnimation, mode.anim)
		if not ok2 then dbg("error en animacion: " .. tostring(err2)) end
	end)
end

local function nextMode()
	if switching then return end
	switching = true
	local n = currentIndex + 1
	if n > #MODES then n = 1 end
	applyMode(n)
	task.delay(0.4, function()
		switching = false
	end)
end

addGlobal(UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.F or input.KeyCode == Enum.KeyCode.Q then
		nextMode()
	end
end))

addGlobal(button.Activated:Connect(nextMode))

addGlobal(player.CharacterAdded:Connect(function(char)
	char:WaitForChild("Humanoid")
	char:WaitForChild("HumanoidRootPart")
	task.wait(0.5)
	currentTrack = nil
	if currentIndex < 1 then currentIndex = 1 end
	applyMode(currentIndex)
end))

task.spawn(function()
	local char = player.Character or player.CharacterAdded:Wait()
	char:WaitForChild("Humanoid")
	char:WaitForChild("HumanoidRootPart")
	task.wait(0.5)
	applyMode(1)
end)

-- Body tilt
env.tilt = true

local ptime = .25
local smooth = 5
local pred = .4
local base = .1
local maxTilt = math.rad(25)

local tiltChar, tiltJoint, tiltOriginalC0 = nil, nil, nil
local tiltIsR15 = false
local curX, curZ = 0, 0
local lastVel = Vector3.new()
local smoothVel = Vector3.new()

local function refreshJoint()
	local char = player.Character
	if char == tiltChar and tiltJoint and tiltJoint.Parent then return end
	tiltChar = char
	tiltJoint = nil
	tiltOriginalC0 = nil
	if not char then return end
	local upper = char:FindFirstChild("UpperTorso")
	if upper and upper:FindFirstChild("Waist") then
		tiltJoint = upper.Waist
		tiltIsR15 = true
	else
		local root = char:FindFirstChild("HumanoidRootPart")
		if root and root:FindFirstChild("RootJoint") then
			tiltJoint = root.RootJoint
			tiltIsR15 = false
		end
	end
	if tiltJoint then
		tiltOriginalC0 = tiltJoint.C0
	end
end

addGlobal(RunService.RenderStepped:Connect(function(dt)
	pcall(function()
		refreshJoint()
		if not tiltJoint or not tiltOriginalC0 then return end

		local hum = tiltChar:FindFirstChildOfClass("Humanoid")
		local root = tiltChar:FindFirstChild("HumanoidRootPart")
		if not hum or not root then return end

		local targetX, targetZ = 0, 0

		if env.tilt then
			local v = root.AssemblyLinearVelocity
			local vel = Vector3.new(v.X, 0, v.Z)
			local accel = (vel - lastVel) / math.max(dt, 1 / 240)
			lastVel = vel

			local predicted = vel + accel * ptime * 0.1
			smoothVel = smoothVel:Lerp(predicted, math.clamp(dt * smooth, 0, 1))

			local rel = root.CFrame:VectorToObjectSpace(smoothVel)
			local ws = math.max(hum.WalkSpeed, 1)
			local fwd = math.clamp(rel.Z / ws, -1, 1)
			local side = math.clamp(rel.X / ws, -1, 1)

			targetX = fwd * pred
			targetZ = -side * pred

			if smoothVel.Magnitude > 1 then
				if fwd < -0.05 then
					targetX = targetX - base
				elseif fwd > 0.05 then
					targetX = targetX + base
				end
			end

			targetX = math.clamp(targetX, -maxTilt, maxTilt)
			targetZ = math.clamp(targetZ, -maxTilt, maxTilt)
		end

		local alpha = math.clamp(dt * smooth, 0, 1)
		curX = curX + (targetX - curX) * alpha
		curZ = curZ + (targetZ - curZ) * alpha

		if tiltIsR15 then
			tiltJoint.C0 = tiltOriginalC0 * CFrame.Angles(curX, 0, curZ)
		else
			tiltJoint.C0 = CFrame.Angles(curX, 0, curZ) * tiltOriginalC0
		end
	end)
end))

env.ModesCleanup = function()
	clearEffects()
	stopTrack()
	for _, c in ipairs(globalConnections) do
		pcall(function() c:Disconnect() end)
	end
	pcall(function()
		if tiltJoint and tiltOriginalC0 then
			tiltJoint.C0 = tiltOriginalC0
		end
	end)
	pcall(function() gui:Destroy() end)
end

dbg("listo")
