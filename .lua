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
Frame.Position = UDim2.new(0.32, 0, 0.2, 0)
Frame.Size = UDim2.new(0, 230, 0, 405)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 4)
Title.Size = UDim2.new(1, 0, 0, 26)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "Fling, Anims & TP"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Parent = Frame

-- 1. Botón Touch Fling (independiente)
local FlingBtn = Instance.new("TextButton")
FlingBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FlingBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.BorderSizePixel = 1
FlingBtn.Position = UDim2.new(0.05, 0, 0, 34)
FlingBtn.Size = UDim2.new(0.9, 0, 0, 30)
FlingBtn.Font = Enum.Font.SourceSansBold
FlingBtn.Text = "Touch Fling: OFF"
FlingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlingBtn.TextSize = 16
FlingBtn.Parent = Frame

-- 2. Botón Fighter Anim (independiente)
local FighterBtn = Instance.new("TextButton")
FighterBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FighterBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
FighterBtn.BorderSizePixel = 1
FighterBtn.Position = UDim2.new(0.05, 0, 0, 68)
FighterBtn.Size = UDim2.new(0.9, 0, 0, 30)
FighterBtn.Font = Enum.Font.SourceSansBold
FighterBtn.Text = "Fighter Anim: OFF"
FighterBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FighterBtn.TextSize = 16
FighterBtn.Parent = Frame

-- 3. Círculo Animado + Velocidad
local CircleBtn = Instance.new("TextButton")
CircleBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
CircleBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.BorderSizePixel = 1
CircleBtn.Position = UDim2.new(0.05, 0, 0, 102)
CircleBtn.Size = UDim2.new(0.9, 0, 0, 30)
CircleBtn.Font = Enum.Font.SourceSansBold
CircleBtn.Text = "Círculo: OFF"
CircleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CircleBtn.TextSize = 16
CircleBtn.Parent = Frame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Position = UDim2.new(0.05, 0, 0, 134)
SpeedLabel.Size = UDim2.new(0.9, 0, 0, 18)
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.Text = "Vel. Círculo: 5"
SpeedLabel.TextColor3 = Color3.fromRGB(210, 210, 210)
SpeedLabel.TextSize = 15
SpeedLabel.Parent = Frame

local MinusBtn = Instance.new("TextButton")
MinusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MinusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
MinusBtn.BorderSizePixel = 1
MinusBtn.Position = UDim2.new(0.05, 0, 0, 154)
MinusBtn.Size = UDim2.new(0.43, 0, 0, 24)
MinusBtn.Font = Enum.Font.SourceSansBold
MinusBtn.Text = "- Vel"
MinusBtn.TextColor3 = Color3.fromRGB(255, 110, 110)
MinusBtn.TextSize = 15
MinusBtn.Parent = Frame

local PlusBtn = Instance.new("TextButton")
PlusBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
PlusBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
PlusBtn.BorderSizePixel = 1
PlusBtn.Position = UDim2.new(0.52, 0, 0, 154)
PlusBtn.Size = UDim2.new(0.43, 0, 0, 24)
PlusBtn.Font = Enum.Font.SourceSansBold
PlusBtn.Text = "+ Vel"
PlusBtn.TextColor3 = Color3.fromRGB(110, 255, 110)
PlusBtn.TextSize = 15
PlusBtn.Parent = Frame

-- 4. Selector de Jugadores del Servidor + Guardar + TP
local TpLabel = Instance.new("TextLabel")
TpLabel.BackgroundTransparency = 1
TpLabel.Position = UDim2.new(0.05, 0, 0, 184)
TpLabel.Size = UDim2.new(0.9, 0, 0, 18)
TpLabel.Font = Enum.Font.SourceSansBold
TpLabel.Text = "JUGADORES EN SERVIDOR"
TpLabel.TextColor3 = Color3.fromRGB(120, 200, 255)
TpLabel.TextSize = 15
TpLabel.Parent = Frame

local PlayerListFrame = Instance.new("ScrollingFrame")
PlayerListFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
PlayerListFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
PlayerListFrame.BorderSizePixel = 1
PlayerListFrame.Position = UDim2.new(0.05, 0, 0, 204)
PlayerListFrame.Size = UDim2.new(0.9, 0, 0, 96)
PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerListFrame.ScrollBarThickness = 5
PlayerListFrame.Parent = Frame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 3)
ListLayout.SortOrder = Enum.SortOrder.Name
ListLayout.Parent = PlayerListFrame

local SaveUserBtn = Instance.new("TextButton")
SaveUserBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
SaveUserBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
SaveUserBtn.BorderSizePixel = 1
SaveUserBtn.Position = UDim2.new(0.05, 0, 0, 306)
SaveUserBtn.Size = UDim2.new(0.9, 0, 0, 28)
SaveUserBtn.Font = Enum.Font.SourceSansBold
SaveUserBtn.Text = "Guardar Usuario: NO"
SaveUserBtn.TextColor3 = Color3.fromRGB(255, 210, 90)
SaveUserBtn.TextSize = 15
SaveUserBtn.Parent = Frame

local TpBtn = Instance.new("TextButton")
TpBtn.BackgroundColor3 = Color3.fromRGB(25, 50, 80)
TpBtn.BorderColor3 = Color3.fromRGB(255, 255, 255)
TpBtn.BorderSizePixel = 1
TpBtn.Position = UDim2.new(0.05, 0, 0, 340)
TpBtn.Size = UDim2.new(0.9, 0, 0, 32)
TpBtn.Font = Enum.Font.SourceSansBold
TpBtn.Text = "TP AL USUARIO"
TpBtn.TextColor3 = Color3.fromRGB(130, 225, 255)
TpBtn.TextSize = 17
TpBtn.Parent = Frame

local StatusLabel = Instance.new("TextLabel")
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0.05, 0, 0, 375)
StatusLabel.Size = UDim2.new(0.9, 0, 0, 24)
StatusLabel.Font = Enum.Font.SourceSans
StatusLabel.Text = "Seleccionado: Ninguno | Guardado: --"
StatusLabel.TextColor3 = Color3.fromRGB(190, 190, 190)
StatusLabel.TextSize = 13
StatusLabel.Parent = Frame

-- ==========================================
-- VARIABLES DE ESTADO
-- ==========================================
local hiddenfling = false
local fighterEnabled = false
local circleActive = false
local circleSpeed = 5
local circleRadius = 6

local FIGHTER_BUNDLE_ID = 69741434336769
local PUNCH_EMOTE_ID = 126531727201167

local fighterTrack = nil
local originalAnims = {}
local bundleAnimIds = {}

-- ==========================================
-- 1. TOUCH FLING (APARTE)
-- ==========================================
if not ReplicatedStorage:FindFirstChild("juisdfj0i32i0eidsuf0iok") then
	local detection = Instance.new("Decal")
	detection.Name = "juisdfj0i32i0eidsuf0iok"
	detection.Parent = ReplicatedStorage
end

FlingBtn.MouseButton1Click:Connect(function()
	hiddenfling = not hiddenfling
	if hiddenfling then
		FlingBtn.Text = "Touch Fling: ON"
		FlingBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
	else
		FlingBtn.Text = "Touch Fling: OFF"
		FlingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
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
-- 2. ANIMACIÓN FIGHTER (APARTE)
-- ==========================================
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

local function applyFighterAnimation(enable)
	local character = player.Character
	if not character then return end
	local animateScript = character:FindFirstChild("Animate")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not animateScript or not humanoid then return end

	if enable then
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

		local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
		if not fighterTrack then
			local anim = Instance.new("Animation")
			anim.AnimationId = (ids[1] and ids[1].id) or ("rbxassetid://" .. tostring(PUNCH_EMOTE_ID))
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
		if fighterTrack and fighterTrack.IsPlaying then
			pcall(function()
				fighterTrack:Stop(0.1)
			end)
		end
		for animObj, oldId in pairs(originalAnims) do
			if animObj and animObj.Parent then
				animObj.AnimationId = oldId
			end
		end
	end
end

FighterBtn.MouseButton1Click:Connect(function()
	fighterEnabled = not fighterEnabled
	if fighterEnabled then
		FighterBtn.Text = "Fighter Anim: ON"
		FighterBtn.TextColor3 = Color3.fromRGB(0, 255, 120)
	else
		FighterBtn.Text = "Fighter Anim: OFF"
		FighterBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	end
	applyFighterAnimation(fighterEnabled)
end)

player.CharacterAdded:Connect(function()
	fighterTrack = nil
	table.clear(originalAnims)
	if fighterEnabled then
		task.wait(0.5)
		applyFighterAnimation(true)
	end
end)

-- ==========================================
-- 3. CÍRCULO ANIMADO + VELOCIDAD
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
-- 4. SELECTOR DE JUGADORES DEL SERVIDOR + TP
-- ==========================================
local selectedUser = nil
local savedUser = nil

local function updateStatusText()
	local selName = (selectedUser and selectedUser.Parent) and selectedUser.Name or "Ninguno"
	local savName = (savedUser and savedUser.Parent) and savedUser.Name or "--"
	StatusLabel.Text = "Sel: " .. selName .. " | Guardado: " .. savName

	if savedUser and savedUser.Parent then
		SaveUserBtn.Text = "Guardado: " .. savedUser.Name
		SaveUserBtn.TextColor3 = Color3.fromRGB(0, 255, 140)
	else
		SaveUserBtn.Text = "Guardar Usuario: NO"
		SaveUserBtn.TextColor3 = Color3.fromRGB(255, 210, 90)
	end
end

local function rebuildPlayerList()
	for _, child in ipairs(PlayerListFrame:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end

	local count = 0
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			count = count + 1
			local itemBtn = Instance.new("TextButton")
			itemBtn.Size = UDim2.new(1, -8, 0, 24)
			itemBtn.Font = Enum.Font.SourceSansBold
			itemBtn.TextSize = 14
			itemBtn.BorderSizePixel = 1
			itemBtn.BorderColor3 = Color3.fromRGB(180, 180, 180)
			itemBtn.Text = plr.DisplayName .. " (@" .. plr.Name .. ")"

			if selectedUser == plr then
				itemBtn.BackgroundColor3 = Color3.fromRGB(30, 90, 50)
				itemBtn.TextColor3 = Color3.fromRGB(140, 255, 170)
			else
				itemBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
				itemBtn.TextColor3 = Color3.fromRGB(240, 240, 240)
			end

			itemBtn.Parent = PlayerListFrame

			itemBtn.MouseButton1Click:Connect(function()
				selectedUser = plr
				rebuildPlayerList()
				updateStatusText()
			end)
		end
	end

	PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, count * 27)
end

SaveUserBtn.MouseButton1Click:Connect(function()
	if selectedUser and selectedUser.Parent then
		if savedUser == selectedUser then
			savedUser = nil
		else
			savedUser = selectedUser
		end
	elseif savedUser then
		savedUser = nil
	end
	updateStatusText()
end)

TpBtn.MouseButton1Click:Connect(function()
	local target = savedUser or selectedUser
	if not target or not target.Parent then return end

	local targetChar = target.Character
	local targetRoot = targetChar and (targetChar:FindFirstChild("HumanoidRootPart") or targetChar:FindFirstChild("Torso") or targetChar:FindFirstChild("UpperTorso"))
	local myChar = player.Character
	local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChild("Torso") or myChar:FindFirstChild("UpperTorso"))

	if targetRoot and myRoot then
		myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 3)
	end
end)

Players.PlayerAdded:Connect(function()
	rebuildPlayerList()
	updateStatusText()
end)

Players.PlayerRemoving:Connect(function(plr)
	if selectedUser == plr then
		selectedUser = nil
	end
	if savedUser == plr then
		savedUser = nil
	end
	rebuildPlayerList()
	updateStatusText()
end)

rebuildPlayerList()
updateStatusText()
