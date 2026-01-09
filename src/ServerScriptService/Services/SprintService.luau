--[[
    SprintService - Handles sprint state changes from clients

    The SetSprinting method is called by clients via SprintMechanic
    when sprint input changes.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Packages = ReplicatedStorage:WaitForChild("Packages")
local Knit = require(Packages:WaitForChild("Knit"))

local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

local SprintService = Knit.CreateService({
    Name = "SprintService",
    Client = {},
})

function SprintService:KnitStart()
    TCore.AppContext.Sink:Print("SprintService started")
end

-- Client-callable method that satisfies ISprintService interface
function SprintService.Client:SetSprinting(player, isActive)
    TCore.AppContext.Sink:Print(`Player {player.Name} sprinting: {isActive}`)
    -- TODO: Implement sprint logic
    -- - Update player's Humanoid.WalkSpeed
    -- - Track stamina consumption
    -- - Handle exhaustion state
end

return SprintService
