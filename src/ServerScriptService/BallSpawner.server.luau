--[[
    BallSpawner.server.luau
    Ensures a valid "Football" part exists in the Workspace.
]]

local Workspace = game:GetService("Workspace")

local function SpawnBall()
    if Workspace:FindFirstChild("Football") then
        return
    end

    local ball = Instance.new("Part")
    ball.Name = "Football"
    ball.Shape = Enum.PartType.Ball
    ball.Size = Vector3.new(2, 2, 2) -- Standard size
    ball.Position = Vector3.new(0, 10, 0) -- Drop from sky
    ball.BrickColor = BrickColor.new("Really white")
    ball.Material = Enum.Material.Fabric
    ball.CastShadow = true
    ball.Anchored = false -- CRITICAL: Must be unanchored for physics
    ball.Parent = Workspace

    -- Physics Properties
    local physProps = PhysicalProperties.new(
        0.7, -- Density
        0.5, -- Friction
        0.8, -- Elasticity (Bounciness)
        1,   -- FrictionWeight
        1    -- ElasticityWeight
    )
    ball.CustomPhysicalProperties = physProps

    print("Spawned new Football at (0, 10, 0)")
end

-- Spawn immediately
SpawnBall()

-- Respawn if falls into void
Workspace.ChildRemoved:Connect(function(child)
    if child.Name == "Football" then
        wait(2)
        SpawnBall()
    end
end)
