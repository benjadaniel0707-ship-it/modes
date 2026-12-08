local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local AssetService = game:GetService("AssetService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existingGui = playerGui:FindFirstChild("TouchFlingGui")
if existingGui then
	existingGui:Destroy()
end

-- ==========================================
-- INTERFAZ (GUI)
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
Frame.Position = UDim2.new(0.32, 0, 0.22, 0)
Frame.Size = UDim2.new(0, 220, 0, 355)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 4)
Title.Size = UDim2.new(1, 0, 0, 26)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "Touch Fling & TP"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Parent = Frame

-- 1. Botón Touch Fling (activa Street Fighter al tocar y lo detiene al soltar)
local FlingBtn = Instance.new("TextButton")
FlingBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FlingBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.BorderSizePixel = 1
FlingBtn.Position = UDim2.new(0.06, 0, 0, 34)
FlingBtn.Size = UDim2.new(0.88, 0, 0, 32)
FlingBtn.Font = Enum.Font.SourceSansBold
FlingBtn.Text = "Fling + Fighter: OFF"
FlingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.TextSize = 17
FlingBtn.Parent = Frame

-- 2. Botón Círculo Animado
local CircleBtn = Instance.new("TextButton")
CircleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
CircleBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.BorderSizePixel = 1
CircleBtn.Position = UDim2.new(0.06, 0, 0, 72)
CircleBtn.Size = UDim2.new(0.88, 0, 0, 32)
CircleBtn.Font = Enum.Font.SourceSansBold
CircleBtn.Text = "Círculo: OFF"
CircleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.TextSize = 17
CircleBtn.Parent = Frame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Position = UDim2.new(0.06, 0, 0, 106)
SpeedLabel.Size = UDim2.new(0.88, 0, 0, 20)
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.Text = "Vel. Círculo: 5"
SpeedLabel.TextColor3 = Color3.fromRGB(210, 210, 210)
SpeedLabel.TextSize = 15
SpeedLabel.Parent = Frame

local MinusBtn = Instance.new("TextButton")
MinusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MinusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
MinusBtn.BorderSizePixel = 1
MinusBtn.Position = UDim2.new(0.06, 0, 0, 128)
MinusBtn.Size = UDim2.new(0.42, 0, 0, 26)
MinusBtn.Font = Enum.Font.SourceSansBold
MinusBtn.Text = "- Vel"
MinusBtn.TextColor3 = Color3.fromRGB(255, 110, 110)
MinusBtn.TextSize = 15
MinusBtn.Parent = Frame

local PlusBtn = Instance.new("TextButton")
PlusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
PlusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
PlusBtn.BorderSizePixel = 1
PlusBtn.Position = UDim2.new(0.52, 0, 0, 128)
PlusBtn.Size = UDim2.new(0.42, 0, 0, 26)
PlusBtn.Font = Enum.Font.SourceSansBold
PlusBtn.Text = "+ Vel"
PlusBtn.TextColor3 = Color3.fromRGB(110, 255, 110)
PlusBtn.TextSize = 15
PlusBtn.Parent = Frame

-- 3. Sección TP USERS + Guardar Objetivo
local TpTitle = Instance.new("TextLabel")
TpTitle.BackgroundTransparency = 1
TpTitle.Position = UDim2.new(0.06, 0, 0, 160)
TpTitle.Size = UDim2.new(0.88, 0, 0, 20)
TpTitle.Font = Enum.Font.SourceSansBold
TpTitle.Text = "TP USERS (Objetivo)"
TpTitle.TextColor3 = Color3.fromRGB(120, 200, 255)
TpTitle.TextSize = 16
TpTitle.Parent = Frame

local TargetSelectBtn = Instance.new("TextButton")
TargetSelectBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TargetSelectBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
TargetSelectBtn.BorderSizePixel = 1
TargetSelectBtn.Position = UDim2.new(0.06, 0, 0, 182)
TargetSelectBtn.Size = UDim2.new(0.88, 0, 0, 28)
TargetSelectBtn.Font = Enum.Font.SourceSansBold
TargetSelectBtn.Text = "Elegir: --"
TargetSelectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetSelectBtn.TextSize = 15
TargetSelectBtn.Parent = Frame

local SaveTargetBtn = Instance.new("TextButton")
SaveTargetBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SaveTargetBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
SaveTargetBtn.BorderSizePixel = 1
SaveTargetBtn.Position = UDim2.new(0.06, 0, 0, 214)
SaveTargetBtn.Size = UDim2.new(0.88, 0, 0, 28)
SaveTargetBtn.Font = Enum.Font.SourceSansBold
SaveTargetBtn.Text = "Guardar Usuario: NO"
SaveTargetBtn.TextColor3 = Color3.fromRGB(255, 210, 90)
SaveTargetBtn.TextSize = 15
SaveTargetBtn.Parent = Frame

local TpUsersBtn = Instance.new("TextButton")
TpUsersBtn.BackgroundColor3 = Color3.fromRGB(25, 45, 70)
TpUsersBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
TpUsersBtn.BorderSizePixel = 1
TpUsersBtn.Position = UDim2.new(0.06, 0, 0, 248)
TpUsersBtn.Size = UDim2.new(0.88, 0, 0, 34)
TpUsersBtn.Font = Enum.Font.SourceSansBold
TpUsersBtn.Text = "TP USERS"
TpUsersBtn.TextColor3 = Color3.fromRGB(130, 220, 255)
TpUsersBtn.TextSize = 18
TpUsersBtn.Parent = Frame

local SavedInfoLabel = Instance.new("TextLabel")
SavedInfoLabel.BackgroundTransparency = 1
SavedInfoLabel.Position = UDim2.new(0.06, 0, 0, 286)
SavedInfoLabel.Size = UDim2.new(0.88, 0, 0, 58)
SavedInfoLabel.Font = Enum.Font.SourceSans
SavedInfoLabel.TextWrapped = true
SavedInfoLabel.Text = "Guardado: Ninguno\nTocá 'Elegir' para rotar jugadores."
SavedInfoLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
SavedInfoLabel.TextSize = 14
SavedInfoLabel.Parent = Frame

-- ==========================================
-- VARIABLES DE ESTADO
-- ==========================================
local hiddenfling = false
local circleActive = false
local circleSpeed = 5
local circleRadius = 6

local FIGHTER_BUNDLE_ID = 69741434336769
local PUNCH_EMOTE_ID = 126531727201167

local isTouchingTarget = false
local lastTouchTick = 0
local fighterTrack = nil
local originalAnims = {}
local bundleAnimIds = {}

-- ==========================================
-- 1. CARGA Y CONTROL DEL PACK STREET FIGHTER AL TOCAR
-- ==========================================
if not ReplicatedStorage:FindFirstChild("juisdfj0i32i0eidsuf0iok") then
	local detection = Instance.new("Decal")
	detection.Name = "juisdfj0i32i0eidsuf0iok"
	detection.Parent = ReplicatedStorage
end

local function fetchFighterBundleAnimations()
	if #bundleAnimIds > 0 then return bundleAnimIds end

	local ok, details = pcall(function()
		return AssetService:GetBundleDetailsAsync(FIGHTER_BUNDLE_ID)
	end)

	if ok and details and details.Items then
		for _, item in ipairs(details.Items) do
			if item.Type == "Asset" then
				local gOk, objs = pcall(function()
					return game:GetObjects("rbxassetid://" .. tostring(item.Id))
				end)
				if gOk and objs then
					for _, obj in ipairs(objs) do
						for _, anim in ipairs(obj:GetDescendants()) do
							if anim:IsA("Animation") and anim.AnimationId ~= "" then
								table.insert(bundleAnimIds, {
									name = (anim.Parent and anim.Parent.Name:lower()) or anim.Name:lower(),
									id = anim.AnimationId
								})
							end
						end
					end
				end
			end
		end
	end

	return bundleAnimIds
end

local function setFighterPackState(active)
	local character = player.Character
	if not character then return end
	local animateScript = character:FindFirstChild("Animate")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not animateScript or not humanoid then return end

	if active then
		local ids = fetchFighterBundleAnimations()
		for _, desc in ipairs(animateScript:GetDescendants()) do
			if desc:IsA("Animation") then
				if not originalAnims[desc] then
					originalAnims[desc] = desc.AnimationId
				end
				local folderName = desc.Parent and desc.Parent.Name:lower() or ""
				for _, entry in ipairs(ids) do
					if entry.name ~= "" and (folderName:find(entry.name) or entry.name:find(folderName)) then
						desc.AnimationId = entry.id
						break
					end
				end
			end
		end

		-- Reproducir animación de combate si está disponible
		local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
		if not fighterTrack then
			local anim = Instance.new("Animation")
			local chosenId = (ids[1] and ids[1].id) or ("rbxassetid://" .. tostring(PUNCH_EMOTE_ID))
			anim.AnimationId = chosenId
			local ok, track = pcall(function()
				return animator:LoadAnimation(anim)
			end)
			if ok and track then
				track.Priority = Enum.AnimationPriority.Action4
				track.Looped = true
				fighterTrack = track
			end
		end

		if fighterTrack and not fighterTrack.IsPlaying then
			pcall(function()
				fighterTrack:Play(0.1)
			end)
		end
	else
		-- Detener pista activa al dejar de tocar o desactivar fling
		if fighterTrack and fighterTrack.IsPlaying then
			pcall(function()
				fighterTrack:Stop(0.1)
			end)
		end

		-- Restaurar animaciones originales del personaje
		for animObj, oldId in pairs(originalAnims) do
			if animObj and animObj.Parent then
				animObj.AnimationId = oldId
			end
		end
	end

	-- Reiniciar tracks en ejecución para que el cambio sea inmediato
	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator then
		for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
			if track ~= fighterTrack then
				track:Stop(0.05)
			end
		end
	end
end

local function bindCharacterTouch(character)
	if not character then return end
	local hrp = character:WaitForChild("HumanoidRootPart", 5)
	if not hrp then return end

	hrp.Touched:Connect(function(hit)
		if not hiddenfling then return end
		local model = hit:FindFirstAncestorOfClass("Model")
		if model and model ~= character then
			local targetHum = model:FindFirstChildOfClass("Humanoid")
			local targetRoot = model:FindFirstChild("HumanoidRootPart")
			if targetHum and targetHum.Health > 0 and targetRoot then
				lastTouchTick = tick()
				if not isTouchingTarget then
					isTouchingTarget = true
					setFighterPackState(true)
				end
			end
		end
	end)
end

if player.Character then
	bindCharacterTouch(player.Character)
end

player.CharacterAdded:Connect(function(char)
	isTouchingTarget = false
	fighterTrack = nil
	table.clear(originalAnims)
	bindCharacterTouch(char)
end)

-- Vigilancia continua: si dejás de tocar al jugador/personaje o apagás el fling, se detiene automáticamente
task.spawn(function()
	while ScreenGui.Parent do
		RunService.Heartbeat:Wait()
		if isTouchingTarget then
			local character = player.Character
			local hrp = character and character:FindFirstChild("HumanoidRootPart")
			local stillNear = false

			if hiddenfling and hrp and (tick() - lastTouchTick < 0.25) then
				for _, otherPlayer in ipairs(Players:GetPlayers()) do
					if otherPlayer ~= player and otherPlayer.Character then
						local oRoot = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
						local oHum = otherPlayer.Character:FindFirstChildOfClass("Humanoid")
						if oRoot and oHum and oHum.Health > 0 then
							if (oRoot.Position - hrp.Position).Magnitude <= 6.5 then
								stillNear = true
								break
							end
						end
					end
				end
				if not stillNear then
					for _, obj in ipairs(workspace:GetDescendants()) do
						if obj:IsA("Humanoid") and obj.Health > 0 and obj.Parent and obj.Parent ~= character then
							local isPlayerChar = Players:GetPlayerFromCharacter(obj.Parent) ~= nil
							if not isPlayerChar then
								local npcRoot = obj.Parent:FindFirstChild("HumanoidRootPart") or obj.Parent.PrimaryPart
								if npcRoot and (npcRoot.Position - hrp.Position).Magnitude <= 6.5 then
									stillNear = true
									break
								end
							end
						end
					end
				end
			end

			if not stillNear then
				isTouchingTarget = false
				setFighterPackState(false)
			end
		end
	end
end)

FlingBtn.MouseButton1Click:Connect(function()
	hiddenfling = not hiddenfling
	if hiddenfling then
		FlingBtn.Text = "Fling + Fighter: ON"
		FlingBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
	else
		FlingBtn.Text = "Fling + Fighter: OFF"
		FlingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		isTouchingTarget = false
		setFighterPackState(false)
	end
end)

-- Bucle principal del Fling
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
-- 2. CÍRCULO ANIMADO + VELOCIDAD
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
-- 3. TP USERS (CUALQUIER ZONA + GUARDAR USUARIO)
-- ==========================================
local selectedPlayer = nil
local savedPlayer = nil
local playerIndex = 0

local function getOtherPlayers()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player then
			table.insert(list, p)
		end
	end
	return list
end

local function refreshTpUi()
	if selectedPlayer and selectedPlayer.Parent then
		TargetSelectBtn.Text = "Elegir: " .. selectedPlayer.Name
	else
		TargetSelectBtn.Text = "Elegir: --"
	end

	if savedPlayer and savedPlayer.Parent then
		SaveTargetBtn.Text = "Guardado: " .. savedPlayer.Name .. " (FIJO)"
		SaveTargetBtn.TextColor3 = Color3.fromRGB(0, 255, 140)
		SavedInfoLabel.Text = "Objetivo guardado: " .. savedPlayer.Name .. "\nPodés hacer TP las veces que quieras."
	else
		SaveTargetBtn.Text = "Guardar Usuario: NO"
		SaveTargetBtn.TextColor3 = Color3.fromRGB(255, 210, 90)
		SavedInfoLabel.Text = "Guardado: Ninguno\nTocá 'Elegir' para rotar jugadores."
	end
end

TargetSelectBtn.MouseButton1Click:Connect(function()
	local others = getOtherPlayers()
	if #others == 0 then
		selectedPlayer = nil
		refreshTpUi()
		return
	end
	playerIndex = (playerIndex % #others) + 1
	selectedPlayer = others[playerIndex]
	refreshTpUi()
end)

SaveTargetBtn.MouseButton1Click:Connect(function()
	if savedPlayer then
		-- Si ya había uno guardado, permite alternar o guardar el seleccionado actual
		if selectedPlayer and selectedPlayer ~= savedPlayer then
			savedPlayer = selectedPlayer
		else
			savedPlayer = nil
		end
	elseif selectedPlayer then
		savedPlayer = selectedPlayer
	end
	refreshTpUi()
end)

local function teleportToPlayer(target)
	if not target or not target.Parent then return end
	local targetChar = target.Character
	local targetRoot = targetChar and (targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("Torso") or targetChar:FindFirstChild("UpperTorso"))
	local myChar = player.Character
	local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChild("Torso") or myChar:FindFirstChild("UpperTorso"))

	if targetRoot and myRoot then
		-- Coloca tu personaje justo detrás/al lado de su posición actual en cualquier zona
		local destCFrame = targetRoot.CFrame * CFrame.new(0, 0, 3)
		myRoot.CFrame = destCFrame
	end
end

TpUsersBtn.MouseButton1Click:Connect(function()
	-- Prioriza al usuario guardado; si no hay guardado, usa el seleccionado
	local target = savedPlayer or selectedPlayer
	if not target then
		local others = getOtherPlayers()
		if #others > 0 then
			playerIndex = (playerIndex % #others) + 1
			selectedPlayer = others[playerIndex]
			target = selectedPlayer
			refreshTpUi()
		end
	end
	teleportToPlayer(target)
end)

Players.PlayerRemoving:Connect(function(leftPlayer)
	if selectedPlayer == leftPlayer then
		selectedPlayer = nil
	end
	if savedPlayer == leftPlayer then
		savedPlayer = nil
	end
	refreshTpUi()
end)
