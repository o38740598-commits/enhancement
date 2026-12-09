-- HUGEUPDAT Combat Loader
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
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
    local best, bestDist = nil, fovOnly and S.FOV or math.huge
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

-- Aimbot (카메라 조준)
RunService.RenderStepped:Connect(function()
    if not S.Aimbot then return end
    local head = getClosest(true)
    if not head then return end
    local goal = CFrame.new(cam.CFrame.Position, head.Position)
    cam.CFrame = cam.CFrame:Lerp(goal, S.Smooth)
end)

-- Silent / Rage: 마우스 히트 보정 (범용)
local mt = getrawmetatable(game)
local old
if mt and setreadonly then
    setreadonly(mt, false)
    old = mt.__index
    mt.__index = newcclosure(function(t, k)
        if (S.SilentAim or S.Ragebot) and k == "Hit" and t:IsA("Mouse") then
            local head = getClosest(not S.Ragebot)
            if head then
                return head.Position
            end
        end
        return old(t, k)
    end)
    setreadonly(mt, true)
end

-- 연사 (툴 활성화 반복)
task.spawn(function()
    while true do
        local waitTime = S.RapidFire and S.FireDelay or 0.2
        task.wait(waitTime)
        if S.RapidFire and lp.Character then
            local tool = lp.Character:FindFirstChildOfClass("Tool")
            if tool then
                pcall(function()
                    tool:Activate()
                end)
            end
        end
    end
end)

-- UI
local gui = Instance.new("ScreenGui")
gui.Name = "HUGEUPDAT"
gui.ResetOnSpawn = false
pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not gui.Parent then gui.Parent = lp:WaitForChild("PlayerGui") end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(220, 210)
frame.Position = UDim2.new(0.5, -110, 0.15, 0)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
frame.Parent = gui

local y = 8
local function addToggle(name, key)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 28)
    b.Position = UDim2.fromOffset(8, y)
    b.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = name .. ": OFF"
    b.Parent = frame
    b.MouseButton1Click:Connect(function()
        S[key] = not S[key]
        b.Text = name .. (S[key] and ": ON" or ": OFF")
        b.BackgroundColor3 = S[key] and Color3.fromRGB(40, 140, 70) or Color3.fromRGB(50, 50, 60)
    end)
    y = y + 34
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 26)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
title.TextColor3 = Color3.new(1, 1, 1)
title.Text = "HUGEUPDAT"
title.Parent = frame
y = 34

addToggle("Aimbot", "Aimbot")
addToggle("Silent Aim", "SilentAim")
addToggle("Ragebot", "Ragebot")
addToggle("Rapid Fire", "RapidFire")

print("[HUGEUPDAT] aimbot / silent / rage / rapid loaded")
