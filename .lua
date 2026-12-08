-- AURA DE SOMBREROS v2 (Fedora Colombia / México / Argentina)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local lp = Players.LocalPlayer

pcall(function()
    local old = (gethui and gethui() or game:GetService("CoreGui")):FindFirstChild("AuraSombreros")
    if old then old:Destroy() end
end)

local IDS = {
    Colombia  = 3499972183,
    Mexico    = 4094878701,
    Argentina = 3438342658,
}

-- Ajustes
local enabled = false
local speed, radius, height, copies = 2, 6, 0, 3
local MIN_R, MAX_R = 2, 40
local hats = {}
local conn

-- Cargar sombreros
local function loadHat(id)
    local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
    if not ok or not res or not res[1] then return nil end
    local obj = res[1]
    local handle = obj:IsA("Accessory") and obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart", true)
    if not handle then return nil end
    local part = handle:Clone()
    for _, d in ipairs(part:GetDescendants()) do
        if d:IsA("Weld") or d:IsA("WeldConstraint") or d:IsA("Attachment") or d:IsA("Script") or d:IsA("LocalScript") then
            d:Destroy()
        end
    end
    part.Anchored = true
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.Massless = true
    obj:Destroy()
    return part
end

local templates = {}
for name, id in pairs(IDS) do
    templates[name] = loadHat(id)
end

local function clearHats()
    for _, h in ipairs(hats) do h:Destroy() end
    table.clear(hats)
end

local function buildHats()
    clearHats()
    for _, tpl in pairs(templates) do
        if tpl then
            for _ = 1, copies do
                local c = tpl:Clone()
                c.Parent = workspace
                table.insert(hats, c)
            end
        end
    end
end

local function start()
    buildHats()
    if conn then conn:Disconnect() end
    conn = RunService.RenderStepped:Connect(function()
        local char = lp.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local n = #hats
        if n == 0 then return end
        local t = tick() * speed
        for i, h in ipairs(hats) do
            local a = t + (i - 1) * (math.pi * 2 / n)
            local pos = root.Position + Vector3.new(math.cos(a) * radius, height + math.sin(t * 2 + i) * 0.5, math.sin(a) * radius)
            h.CFrame = CFrame.new(pos) * CFrame.Angles(0, -a, 0)
        end
    end)
end

local function stop()
    if conn then conn:Disconnect() conn = nil end
    clearHats()
end

-- ================= MENÚ =================
local gui = Instance.new("ScreenGui")
gui.Name = "AuraSombreros"
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local FULL_H = 320
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromOffset(250, FULL_H)
frame.Position =
