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
gui.Name = "HUGEUPDAT-후깟다트-free"
