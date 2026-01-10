--[[
    BallConfig - Shared configuration for Ball Physics System
    Defines skills, keybinds, and physics parameters.
]]

local BallConfig = {}

BallConfig.Settings = {
    MaxPower = 100,
    MinPower = 10,
    PowerStep = 10, -- How much Power changes per Q/E press
    BaseCooldown = 0.5, -- Default cooldown if none specified
    FinesseCurveForce = 20, -- How much curve force to apply when Finesse is active
    MaxDistance = 6, -- Max distance from ball to perform action
}

-- Directions relative to Character's LookVector
-- X: Right(+)/Left(-)
-- Y: Up
-- Z: Forward(-)/Backward(+)
BallConfig.Skills = {
    Backheel = {
        Key = Enum.KeyCode.Z,
        AnimationId = "rbxassetid://0", -- Placeholder
        Vector = Vector3.new(0, 5, 40), -- Backward and slightly up
        Cooldown = 1.0,
        DisplayName = "Backheel",
    },
    Chop = {
        Key = Enum.KeyCode.X,
        AnimationId = "rbxassetid://0",
        -- Force calculated dynamically based on leg, but base magnitude here
        -- Chop usually goes perpendicular
        Vector = Vector3.new(35, 2, 0), 
        Cooldown = 1.0,
        DisplayName = "Chop",
    },
    Sombrero = {
        Key = Enum.KeyCode.C,
        AnimationId = "rbxassetid://0",
        Vector = Vector3.new(0, 60, -10), -- Very high up, slightly forward
        Cooldown = 2.0,
        DisplayName = "Sombrero",
    },
    ReverseSombrero = {
        Key = Enum.KeyCode.V,
        AnimationId = "rbxassetid://0",
        Vector = Vector3.new(0, 60, 10), -- Very high up, slightly backward
        Cooldown = 2.0,
        DisplayName = "Reverse Sombrero",
    },
}

return BallConfig
