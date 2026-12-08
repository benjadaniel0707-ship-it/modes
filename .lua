local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local AssetService = game:GetService("AssetService")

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
Frame.Position = UDim2.new(0.35, 0, 0.3, 0)
Frame.Size = UDim2.new(0, 180, 0, 235)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 5)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "Touch Fling & Anims"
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

-- 2. Botón Fighter Pack
local FighterBtn = Instance.new("TextButton")
FighterBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FighterBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
FighterBtn.BorderSizePixel = 1
FighterBtn.Position = UDim2.new(0.08, 0, 0, 84)
FighterBtn.Size = UDim2.new(0.84, 0, 0, 34)
FighterBtn.Font = Enum.Font.SourceSansBold
FighterBtn.Text = "Fighter: OFF"
FighterBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FighterBtn.TextSize = 18
FighterBtn.Parent = Frame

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
MinusBtn.Size = UDim2.new(0.39, 0, 0, 30)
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
PlusBtn.Size = UDim2.new(0.39, 0, 0, 30)
PlusBtn.Font = Enum.Font.SourceSansBold
PlusBtn.Text = "+ Vel"
PlusBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
PlusBtn.TextSize = 16
PlusBtn.Parent = Frame

-- ==========================================
-- VARIABLES DE ESTADO
-- ==========================================
local hiddenfling = false
local fighterActive = false
local circleActive = false
local circleSpeed = 5
local circleRadius = 6

local PUNCH_EMOTE_CATALOG_ID = 126531727201167
local FIGHTER_BUNDLE_ID = 69741434336769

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

	-- Intentar extraer el AnimationId real desde el ítem del catálogo
	local success, objects = pcall(function()
		return game:GetObjects("rbxassetid://" .. tostring(PUNCH_EMOTE_CATALOG_ID))
	end)

	if success and objects and objects[1] then
		local foundAnim = objects[1]:IsA("Animation") and objects[1] or objects[1]:FindFirstChildWhichIsA("Animation", true)
		if foundAnim then
			animInstance.AnimationId = foundAnim.AnimationId
		else
			animInstance.AnimationId = "rbxassetid://" .. tostring(PUNCH_EMOTE_CATALOG_ID)
		end
	else
		animInstance.AnimationId = "rbxassetid://" .. tostring(PUNCH_EMOTE_CATALOG_ID)
	end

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
					task.delay(1.2, function()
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
-- 2. PACK DE ANIMACIONES STREET FIGHTER
-- ==========================================
local originalAnims = {}

local function applyFighterPack(enable)
	local character = player.Character
	if not character then return end
	local animateScript = character:FindFirstChild("Animate")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not animateScript or not humanoid then return end

	if enable then
		-- Guardar animaciones originales la primera vez
		for _, child in ipairs(animateScript:GetDescendants()) do
			if child:IsA("Animation") and not originalAnims[child] then
				originalAnims[child] = child.AnimationId
			end
		end

		-- Obtener ítems del bundle Street Fighter
		local ok, bundleInfo = pcall(function()
			return AssetService:GetBundleDetailsAsync(FIGHTER_BUNDLE_ID)
		end)

		if ok and bundleInfo and bundleInfo.Items then
			for _, item in ipairs(bundleInfo.Items) do
				if item.Type == "Asset" then
					local objOk, objs = pcall(function()
						return game:GetObjects("rbxassetid://" .. tostring(item.Id))
					end)
					if objOk and objs then
						for _, obj in ipairs(objs) do
							for _, anim in ipairs(obj:GetDescendants()) do
								if anim:IsA("Animation") then
									local folderName = anim.Parent and anim.Parent.Name:lower() or ""
									for _, targetAnim in ipairs(animateScript:GetDescendants()) do
										if targetAnim:IsA("Animation") and targetAnim.Parent.Name:lower() == folderName then
											targetAnim.AnimationId = anim.AnimationId
										end
									end
								end
							end
						end
					end
				end
			end
		end
	else
		-- Restaurar animaciones originales
		for animObj, oldId in pairs(originalAnims) do
			if animObj and animObj.Parent then
				animObj.AnimationId = oldId
			end
		end
	end

	-- Reiniciar animaciones activas para aplicar cambios al instante
	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator then
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			track:Stop()
		end
	end
end

FighterBtn.MouseButton1Click:Connect(function()
	fighterActive = not fighterActive
	if fighterActive then
		FighterBtn.Text = "Fighter: ON"
		FighterBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
	else
		FighterBtn.Text = "Fighter: OFF"
		FighterBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	end
	applyFighterPack(fighterActive)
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
			-- Avance en círculo y rotación constante sobre su propio eje
			currentAngle = currentAngle + (circleSpeed * dt)
			spinAngle = spinAngle + (circleSpeed * 3 * dt)

			local offsetX = math.cos(currentAngle) * circleRadius
			local offsetZ = math.sin(currentAngle) * circleRadius
			local newPos = Vector3.new(circleCenter.X + offsetX, circleCenter.Y, circleCenter.Z + offsetZ)

			hrp.CFrame = CFrame.new(newPos) * CFrame.Angles(0, spinAngle, 0)
			-- Simula el movimiento de piernas para que se vea animado
			humanoid:Move(Vector3.new(math.cos(currentAngle), 0, math.sin(currentAngle)), false)
		end
	end
end)
