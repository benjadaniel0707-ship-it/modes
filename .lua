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
Frame.Position = UDim2.new(0.35, 0, 0.25, 0)
Frame.Size = UDim2.new(0, 210, 0, 355)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 5)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "Touch Fling & Aura"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Parent = Frame

-- 1. Botón Touch Fling
local FlingBtn = Instance.new("TextButton")
FlingBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FlingBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.BorderSizePixel = 1
FlingBtn.Position = UDim2.new(0.08, 0, 0, 42)
FlingBtn.Size = UDim2.new(0.84, 0, 0, 34)
FlingBtn.Font = Enum.Font.SourceSansBold
FlingBtn.Text = "Fling: OFF"
FlingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.TextSize = 18
FlingBtn.Parent = Frame

-- 2. Botón Animaciones Épicas
local EpicAnimBtn = Instance.new("TextButton")
EpicAnimBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
EpicAnimBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
EpicAnimBtn.BorderSizePixel = 1
EpicAnimBtn.Position = UDim2.new(0.08, 0, 0, 84)
EpicAnimBtn.Size = UDim2.new(0.84, 0, 0, 34)
EpicAnimBtn.Font = Enum.Font.SourceSansBold
EpicAnimBtn.Text = "Anim. Épicas: OFF"
EpicAnimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EpicAnimBtn.TextSize = 18
EpicAnimBtn.Parent = Frame

-- 3. Botón Círculo Animado
local CircleBtn = Instance.new("TextButton")
CircleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
CircleBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.BorderSizePixel = 1
CircleBtn.Position = UDim2.new(0.08, 0, 0, 126)
CircleBtn.Size = UDim2.new(0.84, 0, 0, 34)
CircleBtn.Font = Enum.Font.SourceSansBold
CircleBtn.Text = "Círculo: OFF"
CircleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.TextSize = 18
CircleBtn.Parent = Frame

-- Controles de Velocidad del Círculo
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Position = UDim2.new(0.08, 0, 0, 166)
SpeedLabel.Size = UDim2.new(0.84, 0, 0, 22)
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.Text = "Vel. Círculo: 5"
SpeedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
SpeedLabel.TextSize = 16
SpeedLabel.Parent = Frame

local MinusBtn = Instance.new("TextButton")
MinusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MinusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
MinusBtn.BorderSizePixel = 1
MinusBtn.Position = UDim2.new(0.08, 0, 0, 192)
MinusBtn.Size = UDim2.new(0.39, 0, 0, 28)
MinusBtn.Font = Enum.Font.SourceSansBold
MinusBtn.Text = "- Vel"
MinusBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
MinusBtn.TextSize = 16
MinusBtn.Parent = Frame

local PlusBtn = Instance.new("TextButton")
PlusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
PlusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
PlusBtn.BorderSizePixel = 1
PlusBtn.Position = UDim2.new(0.53, 0, 0, 192)
PlusBtn.Size = UDim2.new(0.39, 0, 0, 28)
PlusBtn.Font = Enum.Font.SourceSansBold
PlusBtn.Text = "+ Vel"
PlusBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
PlusBtn.TextSize = 16
PlusBtn.Parent = Frame

-- 4. Botón Black Hole (Aura de objetos)
local BlackHoleBtn = Instance.new("TextButton")
BlackHoleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
BlackHoleBtn.BorderColor3 = Color3.fromRGB(180, 100, 255)
BlackHoleBtn.BorderSizePixel = 1
BlackHoleBtn.Position = UDim2.new(0.08, 0, 0, 232)
BlackHoleBtn.Size = UDim2.new(0.84, 0, 0, 34)
BlackHoleBtn.Font = Enum.Font.SourceSansBold
BlackHoleBtn.Text = "Black Hole: OFF"
BlackHoleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BlackHoleBtn.TextSize = 18
BlackHoleBtn.Parent = Frame

-- Barra (Slider) de Velocidad del Black Hole
local BHSpeedLabel = Instance.new("TextLabel")
BHSpeedLabel.BackgroundTransparency = 1
BHSpeedLabel.Position = UDim2.new(0.08, 0, 0, 274)
BHSpeedLabel.Size = UDim2.new(0.84, 0, 0, 22)
BHSpeedLabel.Font = Enum.Font.SourceSans
BHSpeedLabel.Text = "Vel. Black Hole: 6"
BHSpeedLabel.TextColor3 = Color3.fromRGB(200, 170, 255)
BHSpeedLabel.TextSize = 16
BHSpeedLabel.Parent = Frame

local SliderTrack = Instance.new("Frame")
SliderTrack.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
SliderTrack.BorderColor3 = Color3.fromRGB(255, 255, 255)
SliderTrack.BorderSizePixel = 1
SliderTrack.Position = UDim2.new(0.08, 0, 0, 305)
SliderTrack.Size = UDim2.new(0.84, 0, 0, 14)
SliderTrack.Parent = Frame

local SliderFill = Instance.new("Frame")
SliderFill.BackgroundColor3 = Color3.fromRGB(150, 70, 255)
SliderFill.BorderSizePixel = 0
SliderFill.Size = UDim2.new(0.2, 0, 1, 0)
SliderFill.Parent = SliderTrack

local SliderKnob = Instance.new("TextButton")
SliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderKnob.BorderSizePixel = 0
SliderKnob.Position = UDim2.new(0.2, -7, 0.5, -10)
SliderKnob.Size = UDim2.new(0, 14, 0, 20)
SliderKnob.Text = ""
SliderKnob.AutoButtonColor = false
SliderKnob.Parent = SliderTrack

-- ==========================================
-- VARIABLES DE ESTADO
-- ==========================================
local hiddenfling = false
local epicAnimActive = false
local circleActive = false
local blackHoleActive = false

local circleSpeed = 5
local circleRadius = 6

local bhSpeed = 6
local bhMinSpeed = 1
local bhMaxSpeed = 30
local bhRadius = 12

local PUNCH_EMOTE_ID = 507770239 -- Animación de golpe/acción compatible R15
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
player.CharacterAdded:Connect(function(char)
	loadedPunchTrack = nil
	setupTouchListener(char)
	if epicAnimActive then
		task.wait(0.5)
		-- Reaplicar al reaparecer si estaba activo
		EpicAnimBtn.Text = "Anim. Épicas: ON"
	end
end)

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

-- Bucle principal de Fling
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
-- 2. ANIMACIONES ÉPICAS R15 (MOVIMIENTO LIBRE)
-- ==========================================
local originalAnims = {}

-- IDs oficiales R15 (Mezcla Levitación, Ninja y Superhéroe)
local EPIC_ANIM_IDS = {
	idle = {
		"rbxassetid://616006778", -- Levitation Idle 1
		"rbxassetid://616008087", -- Levitation Idle 2
	},
	walk = {
		"rbxassetid://616013216", -- Levitation Walk
	},
	run = {
		"rbxassetid://656118852", -- Ninja Run
	},
	jump = {
		"rbxassetid://616115533", -- Superhero Jump
	},
	fall = {
		"rbxassetid://616108001", -- Superhero Fall
	},
	climb = {
		"rbxassetid://656114359", -- Ninja Climb
	},
	swim = {
		"rbxassetid://616011509", -- Levitation Swim
	},
	swimidle = {
		"rbxassetid://616012453", -- Levitation Swim Idle
	},
}

local function applyEpicAnimations(enable)
	local character = player.Character
	if not character then return end
	local animateScript = character:FindFirstChild("Animate")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not animateScript or not humanoid then return end

	-- Asegurar que el personaje pueda moverse libremente
	humanoid.PlatformStand = false
	humanoid.Sit = false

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

	-- Reiniciar animaciones activas para aplicar los cambios al instante
	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator then
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			track:Stop()
		end
	end

	-- Forzar recarga del script Animate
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
-- 3. CÍRCULO ANIMADO + GIRO + CONTROL DE VELOCIDAD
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
-- 4. BLACK HOLE (AURA DE OBJETOS DESANCLADOS) + SLIDER
-- ==========================================
local trackedParts = {} -- [BasePart] = { angleOffset = number, heightOffset = number, origCollide = bool }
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
	-- Ignorar partes que pertenecen a otros personajes/NPCs
	local model = part:FindFirstAncestorOfClass("Model")
	if model and model:FindFirstChildOfClass("Humanoid") then
		return false
	end
	return true
end

local function refreshBlackHoleParts()
	for _, obj in ipairs(workspace:GetDescendants()) do
		if isValidOrbitPart(obj) and not trackedParts[obj] then
			trackedParts[obj] = {
				angleOffset = math.random() * math.pi * 2,
				heightOffset = (math.random() - 0.5) * 4,
				origCollide = obj.CanCollide,
			}
			obj.CanCollide = false
		end
	end
end

local function clearBlackHoleParts()
	for part, data in pairs(trackedParts) do
		if part and part.Parent then
			part.CanCollide = data.origCollide
			part.AssemblyLinearVelocity = Vector3.zero
			part.AssemblyAngularVelocity = Vector3.zero
		end
	end
	table.clear(trackedParts)
end

workspace.DescendantAdded:Connect(function(desc)
	if blackHoleActive and isValidOrbitPart(desc) then
		trackedParts[desc] = {
			angleOffset = math.random() * math.pi * 2,
			heightOffset = (math.random() - 0.5) * 4,
			origCollide = desc.CanCollide,
		}
		desc.CanCollide = false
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

-- Lógica del Slider de Velocidad del Black Hole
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
	BHSpeedLabel.Text = "Vel. Black Hole: " .. tostring(bhSpeed)
end

local function startSliderDrag(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = true
		Frame.Draggable = false -- Evita mover la ventana al arrastrar la barra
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

-- Bucle de órbita del Black Hole
RunService.Heartbeat:Connect(function(dt)
	if not blackHoleActive then return end

	local character = player.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	bhAngle = bhAngle + (bhSpeed * dt)
	local center = hrp.Position

	for part, data in pairs(trackedParts) do
		if not part or not part.Parent or part.Anchored then
			trackedParts[part] = nil
		else
			local angle = bhAngle + data.angleOffset
			local waveY = math.sin(angle * 2) * 1.5 + data.heightOffset
			local targetPos = center + Vector3.new(
				math.cos(angle) * bhRadius,
				waveY,
				math.sin(angle) * bhRadius
			)

			local delta = targetPos - part.Position
			part.AssemblyLinearVelocity = delta * math.max(8, bhSpeed * 1.5)
			part.AssemblyAngularVelocity = Vector3.new(bhSpeed, bhSpeed, 0)
		end
	end
end)
