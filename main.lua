local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local lp = Players.LocalPlayer

local height = 5
local loopTP = false

local function getClosestEnemy()
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    local closest, best = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr \~= lp and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            local head = plr.Character:FindFirstChild("Head")
            if hum and hum.Health > 0 and head then
                local d = (hrp.Position - head.Position).Magnitude
                if d < best then
                    best, closest = d, plr
                end
            end
        end
    end
    return closest
end

local function tpHead()
    local enemy = getClosestEnemy()
    local myHRP = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not enemy or not myHRP then return end
    local head = enemy.Character and enemy.Character:FindFirstChild("Head")
    if not head then return end
    myHRP.CFrame = CFrame.new(head.Position + Vector3.new(0, height, 0))
end

-- UI
local gui = Instance.new("ScreenGui")
gui.Name = "HUGEUPDAT"
gui.ResetOnSpawn = false
pcall(function()
    gui.Parent = game:GetService("CoreGui")
end)
if not gui.Parent then
    gui.Parent = lp:WaitForChild("PlayerGui")
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 140)
frame.Position = UDim2.new(0.5, -100, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
title.TextColor3 = Color3.new(1, 1, 1)
title.Text = "HUGEUPDAT"
title.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -16, 0, 32)
btn.Position = UDim2.new(0, 8, 0, 40)
btn.BackgroundColor3 = Color3.fromRGB(60, 120, 255)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Text = "TP to Head"
btn.Parent = frame
btn.MouseButton1Click:Connect(tpHead)

local loopBtn = Instance.new("TextButton")
loopBtn.Size = UDim2.new(1, -16, 0, 32)
loopBtn.Position = UDim2.new(0, 8, 0, 80)
loopBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
loopBtn.TextColor3 = Color3.new(1, 1, 1)
loopBtn.Text = "Loop TP: OFF"
loopBtn.Parent = frame
loopBtn.MouseButton1Click:Connect(function()
    loopTP = not loopTP
    loopBtn.Text = loopTP and "Loop TP: ON" or "Loop TP: OFF"
    loopBtn.BackgroundColor3 = loopTP and Color3.fromRGB(40, 160, 80) or Color3.fromRGB(80, 80, 90)
end)

RunService.Heartbeat:Connect(function()
    if loopTP then tpHead() end
end)

print("HUGEUPDAT loaded")
