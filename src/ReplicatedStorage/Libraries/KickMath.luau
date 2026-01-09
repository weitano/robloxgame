--[[
    KickMath - Pure logic library for kick calculations

    Provides shared math functions for both physics calculations and UI.
    All functions are pure with no side effects.
]]

local KickMath = {}

local MIN_ANGLE = -45
local MAX_ANGLE = 45
local MAX_FORCE_MULTIPLIER = 10 -- Scales power (0-100) to force units

--[[
    Calculate the vertical angle from camera look direction relative to character.

    @param cameraLookVector Vector3 - The camera's LookVector
    @param characterCFrame CFrame - The character's root CFrame
    @return number - Clamped angle in degrees (-45 to 45)
]]
function KickMath.CalculateVerticalAngle(cameraLookVector: Vector3, characterCFrame: CFrame): number
    -- Extract pitch from the camera look vector
    -- Y component indicates vertical direction (-1 = down, 1 = up)
    local pitch = math.asin(cameraLookVector.Y)
    local angleInDegrees = math.deg(pitch)

    -- Clamp to valid range
    return math.clamp(angleInDegrees, MIN_ANGLE, MAX_ANGLE)
end

--[[
    Calculate the force vector for a kick.

    @param power number - Kick power (0-100)
    @param angle number - Vertical angle in degrees
    @param characterCFrame CFrame - The character's root CFrame
    @return Vector3 - The force vector in world space
]]
function KickMath.CalculateForceVector(power: number, angle: number, characterCFrame: CFrame): Vector3
    -- Convert angle to radians
    local angleRad = math.rad(angle)

    -- Calculate force magnitude from power
    local forceMagnitude = (power / 100) * MAX_FORCE_MULTIPLIER

    -- Create local direction vector (forward with vertical component)
    -- Forward is negative Z in local space
    local horizontalComponent = math.cos(angleRad)
    local verticalComponent = math.sin(angleRad)

    local localDirection = Vector3.new(0, verticalComponent, -horizontalComponent)

    -- Transform to world space using character's orientation
    local worldDirection = characterCFrame:VectorToWorldSpace(localDirection)

    return worldDirection * forceMagnitude
end

return KickMath
