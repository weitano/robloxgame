--[[
    BallInput.client.luau
    Client-side input listener for Ball Physics System.
    Manages Power, Finesse, and sends skill actions to server.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local Common = ReplicatedStorage:WaitForChild("Common")
local BallConfig = require(Common:WaitForChild("BallConfig"))

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local BallActionRemote = Remotes:WaitForChild("BallAction")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- State
local currentPower = 50
local finesseMode = false

-- GUI Setup (Simple ScreenGui)
local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.Name = "BallPhysicsHUD"
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame", screenGui)
frame.Size = UDim2.fromOffset(200, 100)
frame.Position = UDim2.new(1, -220, 1, -120) -- Bottom Right
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.BackgroundTransparency = 0.5

local powerLabel = Instance.new("TextLabel", frame)
powerLabel.Size = UDim2.new(1, 0, 0.5, 0)
powerLabel.BackgroundTransparency = 1
powerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
powerLabel.Text = "Power: " .. currentPower

local finesseLabel = Instance.new("TextLabel", frame)
finesseLabel.Size = UDim2.new(1, 0, 0.5, 0)
finesseLabel.Position = UDim2.new(0, 0, 0.5, 0)
finesseLabel.BackgroundTransparency = 1
finesseLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
finesseLabel.Text = "Finesse: OFF"

local function UpdateGUI()
    powerLabel.Text = "Power: " .. currentPower
    if finesseMode then
        finesseLabel.Text = "Finesse: ON"
        finesseLabel.TextColor3 = Color3.fromRGB(255, 215, 0) -- Gold
    else
        finesseLabel.Text = "Finesse: OFF"
        finesseLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end

-- Input Handling

-- 1. Power (Q/E) & Finesse (Y)
local function OnModifierInput(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.Q then
        currentPower = math.max(BallConfig.Settings.MinPower, currentPower - BallConfig.Settings.PowerStep)
        UpdateGUI()
    elseif input.KeyCode == Enum.KeyCode.E then
        currentPower = math.min(BallConfig.Settings.MaxPower, currentPower + BallConfig.Settings.PowerStep)
        UpdateGUI()
    elseif input.KeyCode == Enum.KeyCode.Y then
        finesseMode = not finesseMode
        UpdateGUI()
    end
end

UserInputService.InputBegan:Connect(OnModifierInput)

-- 2. Skills (from Config)
local function PerformSkill(actionName, inputState, inputObject)
    if inputState == Enum.UserInputState.Begin then
        print("Skill Input Caught:", actionName) -- DEBUG
        -- Send Request to Server
        -- Pass Camera LookVector for aiming context if needed
        local camLook = workspace.CurrentCamera.CFrame.LookVector
        BallActionRemote:FireServer(actionName, camLook, currentPower, finesseMode)
    end
end

-- Bind all skills
for skillName, skillData in pairs(BallConfig.Skills) do
    ContextActionService:BindAction(skillName, PerformSkill, true, skillData.Key)
end

UpdateGUI()
