--[[
    BallPhysics.server.luau
    Server-side physics engine for the Ball System.
    Handles validation, leg detection, and physics application.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Common = ReplicatedStorage:WaitForChild("Common")
local BallConfig = require(Common:WaitForChild("BallConfig"))

-- Setup Remotes
local RemotesFolder = ReplicatedStorage:FindFirstChild("Remotes") or Instance.new("Folder", ReplicatedStorage)
RemotesFolder.Name = "Remotes"

local BallActionRemote = RemotesFolder:FindFirstChild("BallAction") or Instance.new("RemoteEvent", RemotesFolder)
BallActionRemote.Name = "BallAction"

local function GetBall()
    -- naive implementation: find first part named "Ball" or "Football"
    return Workspace:FindFirstChild("Football") or Workspace:FindFirstChild("Ball")
end

local function GetLegUsed(character, ball)
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return "Right" end -- Default

    local toBall = (ball.Position - hrp.Position).Unit
    local rightDot = hrp.CFrame.RightVector:Dot(toBall)

    if rightDot > 0 then
        return "Right"
    else
        return "Left"
    end
end

local function ApplyCurve(forceVector, finesseMode, legUsed)
    if not finesseMode then return forceVector end

    -- Curve Logic: Right Leg -> Curve Left, Left Leg -> Curve Right
    -- We simulate curve by adding horizontal spin (Torque) or simplified side-force
    -- For ApplyImpulse, we might just rotate the vector slightly or rely on AngularVelocity
    
    local curveDir = 1
    if legUsed == "Right" then
        curveDir = -1 -- Curve Left
    end
    
    -- In a real physics simulation we'd use Magnus effect via AngularVelocity
    -- For simplicity, we'll rotate the force vector slightly to curve the trajectory
    -- AND add spin
    
    local theta = math.rad(15 * curveDir) -- 15 degrees curve
    local newX = forceVector.X * math.cos(theta) - forceVector.Z * math.sin(theta)
    local newZ = forceVector.X * math.sin(theta) + forceVector.Z * math.cos(theta)
    
    return Vector3.new(newX, forceVector.Y, newZ)
end

local function OnBallAction(player, actionName, cameraLookVector, currentPower, finesseMode)
    local character = player.Character
    if not character then return end
    
    local ball = GetBall()
    if not ball then 
        warn("Ball not found!")
        return 
    end

    -- 1. Validation (Sanity Check)
    local dist = (ball.Position - character.HumanoidRootPart.Position).Magnitude
    if dist > BallConfig.Settings.MaxDistance then
        warn(player.Name .. " tried to kick ball from too far: " .. dist)
        return
    end

    -- 2. Lookup Skill
    local skillData = BallConfig.Skills[actionName]
    if not skillData then
        warn("Unknown skill: " .. tostring(actionName))
        return
    end

    -- 3. Determine Context (Leg)
    local legUsed = GetLegUsed(character, ball)
    
    -- 4. Calculate Force
    -- Convert config vector (Local Space) to World Space relative to Camera/Player
    -- Ideally relative to Camera for "aiming", or Player for "mechanics"
    -- User requirement: "Backheel: Reverse velocity relative to LookVector" -> imply Player LookVector
    
    local rootCFrame = character.HumanoidRootPart.CFrame
    local baseVector = skillData.Vector
    
    -- Power Scaling (0-100) -> Factor (0.5 - 1.5) ? Or straight multiplier?
    -- Let's use it as a percentage of MaxPower defined in Settings if vector is unit, 
    -- BUT the vector in config seems to be raw force.
    -- Let's assume currentPower is a multiplier factor (e.g. 50 = 1x, 100 = 2x) or just additive.
    -- Simple approach: Scale the magnitude.
    local powerFactor = math.max(currentPower, 10) / 50 -- 100 power = 2x force, 50 = 1x
    
    local finalForceLocal = baseVector * powerFactor
    
    -- Apply Finesse (Curve)
    if finesseMode then
        finalForceLocal = ApplyCurve(finalForceLocal, true, legUsed)
    end
    
    -- Transform to World Space
    -- If skill is chop (Sideways), `Vector` has X component. 
    -- We apply this relative to Character facing
    local finalForceWorld = rootCFrame:VectorToWorldSpace(finalForceLocal)
    
    -- 5. Apply Physics
    ball:ApplyImpulse(finalForceWorld)
    
    -- Add Spin for visual flair (especially for Finesse)
    if finesseMode then
        local spinDir = (legUsed == "Right") and Vector3.new(0, 10, 0) or Vector3.new(0, -10, 0)
        ball.AssemblyAngularVelocity = ball.AssemblyAngularVelocity + spinDir
    end
    
    print(player.Name .. " performed " .. actionName .. " with " .. legUsed .. " leg.")
end

BallActionRemote.OnServerEvent:Connect(OnBallAction)

print("BallPhysics Loaded - Ready to process inputs")
