-- Hukkadat-후깟다트-free v2
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer
local cam = workspace.CurrentCamera

local S = {
    Aimbot = false,
    SilentAim = false,
    Ragebot = false,
    RapidFire = false,
    FOV = 150,
    Smooth = 0.35,
    FireDelay = 0.05,
}

local function getClosest(fovOnly)
    local center = cam.ViewportSize / 2
    local best, bestDist = nil, (fovOnly and S.FOV or math.huge)
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr \~= lp and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            local head = plr.Character:FindFirstChild("Head")
            if hum and hum.Health > 0 and head then
                local pos, on = cam:WorldToViewportPoint(head.Position)
                if on then
                    local d = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if d < bestDist then
                        bestDist, best = d, head
                    end
                end
            end
        end
    end
    return best
end

-- UI
local gui = Instance.new("ScreenGui")
gui.Name = "Hukkadat"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parentOk = false
pcall(function()
    if gethui then
        gui.Parent = gethui()
        parentOk = true
    end
end)
if not parentOk then
    pcall(function()
        gui.Parent = game:GetService("CoreGui")
        parentOk = true
    end)
end
if not parentOk then
    gui.Parent = lp:WaitForChild("PlayerGui")
end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(220, 210)
frame.Position = UDim2.new(0.5, -110, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
title.BorderSizePixel = 0
title.TextColor3 = Color3.new(1, 1, 1)
title.Text = "Hukkadat-후깟다트-free"
title.Parent = frame

local y = 36
local function addToggle(name, key)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 30)
    b.Position = UDim2.fromOffset(8, y)
    b.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    b.BorderSizePixel = 0
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = name .. ": OFF"
    b.AutoButtonColor = true
    b.Parent = frame
    local function toggle()
        S[key] = not S[key]
        b.Text = name .. (S[key] and ": ON" or ": OFF")
        b.BackgroundColor3 = S[key] and Color3.fromRGB(40, 140, 70) or Color3.fromRGB(50, 50, 60)
    end
    b.MouseButton1Click:Connect(toggle)
    b.Activated:Connect(toggle)
    y = y + 36
end

addToggle("Aimbot", "Aimbot")
addToggle("Silent Aim", "SilentAim")
addToggle("Ragebot", "Ragebot")
addToggle("Rapid Fire", "RapidFire")

print("[Hukkadat] UI loaded")

RunService.RenderStepped:Connect(function()
    if not S.Aimbot then return end
    local head = getClosest(true)
    if head then
        cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, head.Position), S.Smooth)
    end
end)

pcall(function()
    if not getrawmetatable or not setreadonly or not newcclosure then return end
    local mt = getrawmetatable(game)
    if not mt then return end
    setreadonly(mt, false)
    local old = mt.__index
    mt.__index = newcclosure(function(t, k)
        if (S.SilentAim or S.Ragebot) and k == "Hit" then
            local ok, isMouse = pcall(function()
                return typeof(t) == "Instance" and t:IsA("Mouse")
            end)
            if ok and isMouse then
                local head = getClosest(not S.Ragebot)
                if head then return head.Position end
            end
        end
        return old(t, k)
    end)
    setreadonly(mt, true)
end)

task.spawn(function()
    while true do
        task.wait(S.RapidFire and S.FireDelay or 0.25)
        if S.RapidFire and lp.Character then
            local tool = lp.Character:FindFirstChildOfClass("Tool")
            if tool then pcall(function() tool:Activate() end) end
        end
    end
end)
