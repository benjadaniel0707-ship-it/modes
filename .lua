local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Limpiar GUI previa si existe
local existingGui = playerGui:FindFirstChild("TouchFlingGui")
if existingGui then
	existingGui:Destroy()
end

-- ==========================================
-- CREACIÓN DE LA INTERFAZ (GUI)
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TouchFlingGui"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local Frame = Instance.new("Frame")
Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
Frame.BorderSizePixel = 2
Frame.Position = UDim2.new(0.35, 0, 0.22, 0)
Frame.Size = UDim2.new(0, 215, 0, 345)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 5)
Title.Size = UDim2.new(1, 0, 0, 28)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "Disaster Hub & Aura"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Parent = Frame

-- 1. Botón Touch Fling
local FlingBtn = Instance.new("TextButton")
FlingBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FlingBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.BorderSizePixel = 1
FlingBtn.Position = UDim2.new(0.08, 0, 0, 40)
FlingBtn.Size = UDim2.new(0.84, 0, 0, 32)
FlingBtn.Font = Enum.Font.SourceSansBold
FlingBtn.Text = "Fling: OFF"
FlingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.TextSize = 17
FlingBtn.Parent = Frame

-- 2. Botón Animaciones Épicas
local EpicAnimBtn = Instance.new("TextButton")
EpicAnimBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
EpicAnimBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
EpicAnimBtn.BorderSizePixel = 1
EpicAnimBtn.Position = UDim2.new(0.08, 0, 0, 78)
EpicAnimBtn.Size = UDim2.new(0.84, 0, 0, 32)
EpicAnimBtn.Font = Enum.Font.SourceSansBold
EpicAnimBtn.Text = "Anim. Épicas: OFF"
EpicAnimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EpicAnimBtn.TextSize = 17
EpicAnimBtn.Parent = Frame

-- 3. Botón Fly Superman
local FlyBtn = Instance.new("TextButton")
FlyBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FlyBtn.BorderColor3 = Color3.fromRGB(100, 200, 255)
FlyBtn.BorderSizePixel = 1
FlyBtn.Position = UDim2.new(0.08, 0, 0, 116)
FlyBtn.Size = UDim2.new(0.84, 0, 0, 32)
FlyBtn.Font = Enum.Font.SourceSansBold
FlyBtn.Text = "Fly Superman: OFF"
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.TextSize = 17
FlyBtn.Parent = Frame

-- 4. Botón Círculo Animado
local CircleBtn = Instance.new("TextButton")
CircleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
CircleBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.BorderSizePixel = 1
CircleBtn.Position = UDim2.new(0.08, 0, 0, 154)
CircleBtn.Size = UDim2.new(0.84, 0, 0, 32)
CircleBtn.Font = Enum.Font.SourceSansBold
CircleBtn.Text = "Círculo: OFF"
CircleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.TextSize = 17
CircleBtn.Parent = Frame

-- Controles de Velocidad del Círculo
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Position = UDim2.new(0.08, 0, 0, 190)
SpeedLabel.Size = UDim2.new(0.84, 0, 0, 20)
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.Text = "Vel. Círculo: 5"
SpeedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
SpeedLabel.TextSize = 15
SpeedLabel.Parent = Frame

local MinusBtn = Instance.new("TextButton")
MinusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MinusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
MinusBtn.BorderSizePixel = 1
MinusBtn.Position = UDim2.new(0.08, 0, 0, 212)
MinusBtn.Size = UDim2.new(0.39, 0, 0, 26)
MinusBtn.Font = Enum.Font.SourceSansBold
MinusBtn.Text = "- Vel"
MinusBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
MinusBtn.TextSize = 15
MinusBtn.Parent = Frame

local PlusBtn = Instance.new("TextButton")
PlusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
PlusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
PlusBtn.BorderSizePixel = 1
PlusBtn.Position = UDim2.new(0.53, 0, 0, 212)
PlusBtn.Size = UDim2.new(0.39, 0, 0, 26)
PlusBtn.Font = Enum.Font.SourceSansBold
PlusBtn.Text = "+ Vel"
PlusBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
PlusBtn.TextSize = 15
PlusBtn.Parent = Frame

-- 5. Botón Black Hole (Aura de objetos)
local BlackHoleBtn = Instance.new("TextButton")
BlackHoleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
BlackHoleBtn.BorderColor3 = Color3.fromRGB(180, 100, 255)
BlackHoleBtn.BorderSizePixel = 1
BlackHoleBtn.Position = UDim2.new(0.08, 0, 0, 246)
BlackHoleBtn.Size = UDim2.new(0.84, 0, 0, 32)
BlackHoleBtn.Font = Enum.Font.SourceSansBold
BlackHoleBtn.Text = "Black Hole: OFF"
BlackHoleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BlackHoleBtn.TextSize = 17
BlackHoleBtn.Parent = Frame

-- Barra (Slider) de Velocidad / Fuerza del Black Hole
local BHSpeedLabel = Instance.new("TextLabel")
BHSpeedLabel.BackgroundTransparency = 1
BHSpeedLabel.Position = UDim2.new(0.08, 0, 0, 284)
BHSpeedLabel.Size = UDim2.new(0.84, 0, 0, 20)
BHSpeedLabel.Font = Enum.Font.SourceSans
BHSpeedLabel.Text = "Fuerza/Vel. Black Hole: 10"
BHSpeedLabel.TextColor3 = Color3.fromRGB(200, 170, 255)
BHSpeedLabel.TextSize = 15
BHSpeedLabel.Parent = Frame

local SliderTrack = Instance.new("Frame")
SliderTrack.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
SliderTrack.BorderColor3 = Color3.fromRGB(255, 255, 255)
SliderTrack.BorderSizePixel = 1
SliderTrack.Position = UDim2.new(0.08, 0, 0, 310)
SliderTrack.Size = UDim2.new(0.84, 0, 0, 14)
SliderTrack.Parent = Frame

local SliderFill = Instance.new("Frame")
SliderFill.BackgroundColor3 = Color3.fromRGB(150, 70, 255)
SliderFill.BorderSizePixel = 0
SliderFill.Size = UDim2.new(0.18, 0, 1, 0)
SliderFill.Parent = SliderTrack

local SliderKnob = Instance.new("TextButton")
SliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderKnob.BorderSizePixel = 0
SliderKnob.Position = UDim2.new(0.18, -7, 0.5, -10)
SliderKnob.Size = UDim2.new(0, 14, 0, 20)
SliderKnob.Text = ""
SliderKnob.AutoButtonColor = false
SliderKnob.Parent = SliderTrack

-- ==========================================
-- VARIABLES DE ESTADO
-- ==========================================
local hiddenfling = false
local epicAnimActive = false
local flyActive = false
local circleActive = false
local blackHoleActive = false

local circleSpeed = 5
local circleRadius = 6

local bhSpeed = 10
local bhMinSpeed = 1
local bhMaxSpeed = 50
local bhRadius = 14

local flySpeed = 75

local PUNCH_EMOTE_ID = 507770239
local loadedPunchTrack = nil
local lastPunchTime = 0

-- ==========================================
-- 1. LÓGICA DE EMOTE AL TOCAR + TOUCH FLING
-- ==========================================
if not ReplicatedStorage:FindFirstChild("juisdfj0i32i0eidsuf0iok") then
	local detection = Instance.new("Decal")
	detection.Name = "juisdfj0i32i0eidsuf0iok"
	detection.Parent = ReplicatedStorage
end

local function getPunchAnimationTrack(humanoid)
	if loadedPunchTrack and loadedPunchTrack.Parent then
		return loadedPunchTrack
	end

	local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
	local animInstance = Instance.new("Animation")
	animInstance.AnimationId = "rbxassetid://" .. tostring(PUNCH_EMOTE_ID)

	local track = animator:LoadAnimation(animInstance)
	track.Priority = Enum.AnimationPriority.Action4
	track.Looped = false
	loadedPunchTrack = track
	return track
end

local function setupTouchListener(character)
	if not character then return end
	local hrp = character:WaitForChild("HumanoidRootPart", 5)
	local humanoid = character:WaitForChild("Humanoid", 5)
	if not hrp or not humanoid then return end

	hrp.Touched:Connect(function(hit)
		if not hiddenfling then return end
		if tick() - lastPunchTime < 0.8 then return end

		local hitModel = hit:FindFirstAncestorOfClass("Model")
		if hitModel and hitModel ~= character then
			local targetHumanoid = hitModel:FindFirstChildOfClass("Humanoid")
			if targetHumanoid and targetHumanoid.Health > 0 then
				lastPunchTime = tick()
				local track = getPunchAnimationTrack(humanoid)
				if track then
					track:Play()
					task.delay(1.0, function()
						if track.IsPlaying then
							track:Stop()
						end
					end)
				end
			end
		end
	end)
end

if player.Character then
	setupTouchListener(player.Character)
end

FlingBtn.MouseButton1Click:Connect(function()
	hiddenfling = not hiddenfling
	if hiddenfling then
		FlingBtn.Text = "Fling: ON"
		FlingBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
	else
		FlingBtn.Text = "Fling: OFF"
		FlingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		if loadedPunchTrack and loadedPunchTrack.IsPlaying then
			loadedPunchTrack:Stop()
		end
	end
end)

task.spawn(function()
	local movel = 0.1
	while ScreenGui.Parent do
		RunService.Heartbeat:Wait()
		if hiddenfling then
			local character = player.Character
			local hrp = character and character:FindFirstChild("HumanoidRootPart")
			if hrp then
				local vel = hrp.AssemblyLinearVelocity
				hrp.AssemblyLinearVelocity = vel * 10000 + Vector3.new(0, 10000, 0)

				RunService.RenderStepped:Wait()
				if hiddenfling and hrp.Parent then
					hrp.AssemblyLinearVelocity = vel
				end

				RunService.Stepped:Wait()
				if hiddenfling and hrp.Parent then
					hrp.AssemblyLinearVelocity = vel + Vector3.new(0, movel, 0)
					movel = -movel
				end
			end
		end
	end
end)

-- ==========================================
-- 2. ANIMACIONES ÉPICAS R15
-- ==========================================
local originalAnims = {}

local EPIC_ANIM_IDS = {
	idle = {
		"rbxassetid://616006778",
		"rbxassetid://616008087",
	},
	walk = { "rbxassetid://616013216" },
	run = { "rbxassetid://656118852" },
	jump = { "rbxassetid://616115533" },
	fall = { "rbxassetid://616108001" },
	climb = { "rbxassetid://656114359" },
	swim = { "rbxassetid://616011509" },
	swimidle = { "rbxassetid://616012453" },
}

local function applyEpicAnimations(enable)
	local character = player.Character
	if not character then return end
	local animateScript = character:FindFirstChild("Animate")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not animateScript or not humanoid then return end

	if not flyActive then
		humanoid.PlatformStand = false
		humanoid.Sit = false
	end

	if enable then
		for _, child in ipairs(animateScript:GetDescendants()) do
			if child:IsA("Animation") and not originalAnims[child] then
				originalAnims[child] = child.AnimationId
			end
		end

		for folderName, idList in pairs(EPIC_ANIM_IDS) do
			local folder = animateScript:FindFirstChild(folderName)
			if folder then
				local idx = 1
				for _, animObj in ipairs(folder:GetChildren()) do
					if animObj:IsA("Animation") then
						animObj.AnimationId = idList[idx] or idList[1]
						idx = idx + 1
					end
				end
			end
		end
	else
		for animObj, oldId in pairs(originalAnims) do
			if animObj and animObj.Parent then
				animObj.AnimationId = oldId
			end
		end
	end

	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator then
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			track:Stop()
		end
	end

	animateScript.Disabled = true
	task.wait()
	animateScript.Disabled = false
end

EpicAnimBtn.MouseButton1Click:Connect(function()
	epicAnimActive = not epicAnimActive
	if epicAnimActive then
		EpicAnimBtn.Text = "Anim. Épicas: ON"
		EpicAnimBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
	else
		EpicAnimBtn.Text = "Anim. Épicas: OFF"
		EpicAnimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	end
	applyEpicAnimations(epicAnimActive)
end)

-- ==========================================
-- 3. FLY CON ANIMACIÓN PERSONALIZADA DE SUPERMAN
-- ==========================================
local flyAttachment = nil
local flyLinearVel = nil
local flyAlignOri = nil
local flyPoseConn = nil
local flyMoveConn = nil

local function stopSupermanFly()
	flyActive = false
	FlyBtn.Text = "Fly Superman: OFF"
	FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

	if flyPoseConn then
		flyPoseConn:Disconnect()
		flyPoseConn = nil
	end
	if flyMoveConn then
		flyMoveConn:Disconnect()
		flyMoveConn = nil
	end
	if flyLinearVel then
		flyLinearVel:Destroy()
		flyLinearVel = nil
	end
	if flyAlignOri then
		flyAlignOri:Destroy()
		flyAlignOri = nil
	end
	if flyAttachment then
		flyAttachment:Destroy()
		flyAttachment = nil
	end

	local character = player.Character
	if character then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.PlatformStand = false
		end
		-- Limpiar Transform de las articulaciones R15
		for _, motor in ipairs(character:GetDescendants()) do
			if motor:IsA("Motor6D") then
				motor.Transform = CFrame.new()
			end
		end
	end
end

local function startSupermanFly()
	local character = player.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not hrp or not humanoid then return end

	flyActive = true
	FlyBtn.Text = "Fly Superman: ON"
	FlyBtn.TextColor3 = Color3.fromRGB(100, 220, 255)

	humanoid.PlatformStand = true

	-- Detener animaciones normales mientras vuela
	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator then
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			track:Stop()
		end
	end

	flyAttachment = Instance.new("Attachment")
	flyAttachment.Name = "SupermanFlyAttachment"
	flyAttachment.Parent = hrp

	flyLinearVel = Instance.new("LinearVelocity")
	flyLinearVel.Attachment0 = flyAttachment
	flyLinearVel.MaxForce = math.huge
	flyLinearVel.VectorVelocity = Vector3.zero
	flyLinearVel.RelativeTo = Enum.ActuatorRelativeTo.World
	flyLinearVel.Parent = hrp

	flyAlignOri = Instance.new("AlignOrientation")
	flyAlignOri.Mode = Enum.OrientationAlignmentMode.OneAttachment
	flyAlignOri.Attachment0 = flyAttachment
	flyAlignOri.MaxTorque = math.huge
	flyAlignOri.Responsiveness = 20
	flyAlignOri.CFrame = hrp.CFrame
	flyAlignOri.Parent = hrp

	local isMovingForward = false

	-- Movimiento en RenderStepped
	flyMoveConn = RunService.RenderStepped:Connect(function()
		if not flyActive or not hrp.Parent then return end
		local cam = workspace.CurrentCamera
		if not cam then return end

		local moveVec = Vector3.zero
		local camCF = cam.CFrame

		if UserInputService:IsKeyDown(Enum.KeyCode.W) then
			moveVec = moveVec + camCF.LookVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then
			moveVec = moveVec - camCF.LookVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then
			moveVec = moveVec + camCF.RightVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then
			moveVec = moveVec - camCF.RightVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			moveVec = moveVec + Vector3.new(0, 1, 0)
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.Q) then
			moveVec = moveVec - Vector3.new(0, 1, 0)
		end

		if moveVec.Magnitude > 0.01 then
			isMovingForward = true
			local dir = moveVec.Unit
			flyLinearVel.VectorVelocity = dir * flySpeed
			-- Inclina el cuerpo horizontalmente como Superman mirando hacia la dirección de vuelo
			local lookCF = CFrame.lookAt(Vector3.zero, dir)
			flyAlignOri.CFrame = lookCF * CFrame.Angles(math.rad(-80), 0, 0)
		else
			isMovingForward = false
			flyLinearVel.VectorVelocity = Vector3.zero
			-- Flotando erguido mirando hacia donde apunta la cámara
			local flatLook = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
			if flatLook.Magnitude > 0.01 then
				flyAlignOri.CFrame = CFrame.lookAt(Vector3.zero, flatLook.Unit)
			end
		end
	end)

	-- Pose personalizada de Superman aplicada en Stepped (después del Animator)
	flyPoseConn = RunService.Stepped:Connect(function()
		if not flyActive or not character.Parent then return end
		local t = tick()

		local rightShoulder = character:FindFirstChild("RightShoulder", true)
		local leftShoulder = character:FindFirstChild("LeftShoulder", true)
		local rightElbow = character:FindFirstChild("RightElbow", true)
		local leftElbow = character:FindFirstChild("LeftElbow", true)
		local rightHip = character:FindFirstChild("RightHip", true)
		local leftHip = character:FindFirstChild("LeftHip", true)
		local neck = character:FindFirstChild("Neck", true)

		if isMovingForward then
			-- Pose clásica de Superman: brazo derecho extendido al frente, izquierdo atrás, cabeza levantada
			if rightShoulder then
				rightShoulder.Transform = CFrame.Angles(math.rad(165), 0, math.rad(-5))
			end
			if leftShoulder then
				leftShoulder.Transform = CFrame.Angles(math.rad(-15), 0, math.rad(12))
			end
			if rightElbow then
				rightElbow.Transform = CFrame.Angles(math.rad(10), 0, 0)
			end
			if leftElbow then
				leftElbow.Transform = CFrame.Angles(math.rad(15), 0, 0)
			end
			if rightHip then
				rightHip.Transform = CFrame.Angles(math.rad(-8), 0, math.rad(-3))
			end
			if leftHip then
				leftHip.Transform = CFrame.Angles(math.rad(-12), 0, math.rad(3))
			end
			if neck then
				neck.Transform = CFrame.Angles(math.rad(55), 0, 0)
			end
		else
			-- Pose de levitación heroica en el aire
			local floatWave = math.sin(t * 2.5) * 4
			if rightShoulder then
				rightShoulder.Transform = CFrame.Angles(math.rad(10 + floatWave), 0, math.rad(-12))
			end
			if leftShoulder then
				leftShoulder.Transform = CFrame.Angles(math.rad(10 - floatWave), 0, math.rad(12))
			end
			if rightHip then
				rightHip.Transform = CFrame.Angles(math.rad(-10), 0, math.rad(-4))
			end
			if leftHip then
				leftHip.Transform = CFrame.Angles(math.rad(12), 0, math.rad(4))
			end
			if neck then
				neck.Transform = CFrame.new()
			end
		end
	end)
end

FlyBtn.MouseButton1Click:Connect(function()
	if flyActive then
		stopSupermanFly()
	else
		startSupermanFly()
	end
end)

player.CharacterAdded:Connect(function(char)
	loadedPunchTrack = nil
	if flyActive then
		stopSupermanFly()
	end
	setupTouchListener(char)
	if epicAnimActive then
		task.wait(0.5)
		applyEpicAnimations(true)
	end
end)

-- ==========================================
-- 4. CÍRCULO ANIMADO + GIRO + CONTROL DE VELOCIDAD
-- ==========================================
local circleCenter = nil
local currentAngle = 0
local spinAngle = 0

CircleBtn.MouseButton1Click:Connect(function()
	circleActive = not circleActive
	local character = player.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")

	if circleActive and hrp then
		CircleBtn.Text = "Círculo: ON"
		CircleBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
		circleCenter = hrp.Position
		currentAngle = 0
		spinAngle = 0
	else
		circleActive = false
		CircleBtn.Text = "Círculo: OFF"
		CircleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		circleCenter = nil
	end
end)

PlusBtn.MouseButton1Click:Connect(function()
	circleSpeed = math.clamp(circleSpeed + 1, 1, 50)
	SpeedLabel.Text = "Vel. Círculo: " .. tostring(circleSpeed)
end)

MinusBtn.MouseButton1Click:Connect(function()
	circleSpeed = math.clamp(circleSpeed - 1, 1, 50)
	SpeedLabel.Text = "Vel. Círculo: " .. tostring(circleSpeed)
end)

RunService.RenderStepped:Connect(function(dt)
	if circleActive and circleCenter then
		local character = player.Character
		local hrp = character and character:FindFirstChild("HumanoidRootPart")
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if hrp and humanoid then
			currentAngle = currentAngle + (circleSpeed * dt)
			spinAngle = spinAngle + (circleSpeed * 3 * dt)

			local offsetX = math.cos(currentAngle) * circleRadius
			local offsetZ = math.sin(currentAngle) * circleRadius
			local newPos = Vector3.new(circleCenter.X + offsetX, circleCenter.Y, circleCenter.Z + offsetZ)

			hrp.CFrame = CFrame.new(newPos) * CFrame.Angles(0, spinAngle, 0)
			humanoid:Move(Vector3.new(math.cos(currentAngle), 0, math.sin(currentAngle)), false)
		end
	end
end)

-- ==========================================
-- 5. BLACK HOLE (AGARRA TODOS LOS BLOQUES DESANCLADOS)
-- ==========================================
local trackedParts = {} -- [BasePart] = { angleOffset, heightOffset, radiusOffset, origCollide, origMassless }
local bhAngle = 0

local function isValidOrbitPart(part)
	if not part:IsA("BasePart") or part:IsA("Terrain") then
		return false
	end
	if part.Anchored then
		return false
	end
	local character = player.Character
	if character and part:IsDescendantOf(character) then
		return false
	end
	-- Ignorar partes de otros jugadores o NPCs con Humanoid
	local model = part:FindFirstAncestorOfClass("Model")
	if model and model:FindFirstChildOfClass("Humanoid") then
		return false
	end
	return true
end

local function registerOrbitPart(part)
	if trackedParts[part] then return end
	trackedParts[part] = {
		angleOffset = math.random() * math.pi * 2,
		heightOffset = (math.random() - 0.5) * 6,
		radiusOffset = (math.random() - 0.5) * 4,
		origCollide = part.CanCollide,
		origMassless = part.Massless,
	}
	part.CanCollide = false
	part.Massless = true
end

local function refreshBlackHoleParts()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if isValidOrbitPart(obj) then
			registerOrbitPart(obj)
		end
	end
end

local function clearBlackHoleParts()
	for part, data in pairs(trackedParts) do
		if part and part.Parent then
			part.CanCollide = data.origCollide
			part.Massless = data.origMassless
			part.AssemblyLinearVelocity = Vector3.zero
			part.AssemblyAngularVelocity = Vector3.zero
		end
	end
	table.clear(trackedParts)
end

workspace.DescendantAdded:Connect(function(desc)
	if blackHoleActive and isValidOrbitPart(desc) then
		registerOrbitPart(desc)
	end
end)

-- Escaneo periódico para capturar bloques que se desanclan durante desastres
task.spawn(function()
	while ScreenGui.Parent do
		task.wait(0.35)
		if blackHoleActive then
			refreshBlackHoleParts()
		end
	end
end)

BlackHoleBtn.MouseButton1Click:Connect(function()
	blackHoleActive = not blackHoleActive
	if blackHoleActive then
		BlackHoleBtn.Text = "Black Hole: ON"
		BlackHoleBtn.TextColor3 = Color3.fromRGB(190, 120, 255)
		refreshBlackHoleParts()
	else
		BlackHoleBtn.Text = "Black Hole: OFF"
		BlackHoleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		clearBlackHoleParts()
	end
end)

-- Slider de Velocidad y Fuerza del Black Hole
local draggingSlider = false

local function updateSliderFromInput(inputPositionX)
	local trackPos = SliderTrack.AbsolutePosition.X
	local trackSize = SliderTrack.AbsoluteSize.X
	if trackSize <= 0 then return end

	local alpha = math.clamp((inputPositionX - trackPos) / trackSize, 0, 1)
	bhSpeed = math.floor(bhMinSpeed + (bhMaxSpeed - bhMinSpeed) * alpha + 0.5)

	local visualAlpha = (bhSpeed - bhMinSpeed) / (bhMaxSpeed - bhMinSpeed)
	SliderFill.Size = UDim2.new(visualAlpha, 0, 1, 0)
	SliderKnob.Position = UDim2.new(visualAlpha, -7, 0.5, -10)
	BHSpeedLabel.Text = "Fuerza/Vel. Black Hole: " .. tostring(bhSpeed)
end

local function startSliderDrag(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = true
		Frame.Draggable = false
		updateSliderFromInput(input.Position.X)
	end
end

SliderKnob.InputBegan:Connect(startSliderDrag)
SliderTrack.InputBegan:Connect(startSliderDrag)

UserInputService.InputChanged:Connect(function(input)
	if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		updateSliderFromInput(input.Position.X)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
		draggingSlider = false
		Frame.Draggable = true
	end
end)

-- Bucle de órbita y succión agresiva del Black Hole
RunService.Heartbeat:Connect(function(dt)
	if not blackHoleActive then return end

	local character = player.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	bhAngle = bhAngle + (bhSpeed * dt)
	local center = hrp.Position
	-- A mayor valor en la barra, mayor fuerza de succión para atraer bloques lejanos o pesados
	local pullMultiplier = math.max(10, bhSpeed * 3.5)

	for part, data in pairs(trackedParts) do
		if not part or not part.Parent or part.Anchored then
			trackedParts[part] = nil
		else
			local angle = bhAngle + data.angleOffset
			local currentRadius = bhRadius + data.radiusOffset
			local waveY = math.sin(angle * 2) * 1.5 + data.heightOffset
			local targetPos = center + Vector3.new(
				math.cos(angle) * currentRadius,
				waveY,
				math.sin(angle) * currentRadius
			)

			local delta = targetPos - part.Position
			part.AssemblyLinearVelocity = delta * pullMultiplier
			part.AssemblyAngularVelocity = Vector3.new(bhSpeed, bhSpeed * 0.8, 0)
		end
	end
end)
