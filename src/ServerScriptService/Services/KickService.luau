--[[
    KickService - Handles kick actions from clients

    The PerformKick method is called by clients via KickMechanic
    when a kick input is received.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Packages = ReplicatedStorage:WaitForChild("Packages")
local Knit = require(Packages:WaitForChild("Knit"))

local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

local KickService = Knit.CreateService({
    Name = "KickService",
    Client = {},
})

function KickService:KnitStart()
    TCore.AppContext.Sink:Print("KickService started")
end

-- Client-callable method that satisfies IKickService interface
function KickService.Client:PerformKick(player, action)
    TCore.AppContext.Sink:Print(`Player {player.Name} performed {action.Move} with power {action.Power}`)
    -- TODO: Implement kick logic
    -- - Validate the action
    -- - Apply impulse to ball
    -- - Broadcast to other clients
end

return KickService
