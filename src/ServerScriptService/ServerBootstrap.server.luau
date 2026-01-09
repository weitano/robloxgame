--[[
    ServerBootstrap - Server-side initialization

    Loads all Knit services and starts the Knit framework.
    Services are defined as ModuleScripts in the Services folder.
]]

local ServerScriptService = game:GetService("ServerScriptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Packages = ReplicatedStorage:WaitForChild("Packages")
local Knit = require(Packages:WaitForChild("Knit"))

local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

-- Load all services
local Services = ServerScriptService:WaitForChild("Services")
require(Services:WaitForChild("KickService"))
require(Services:WaitForChild("SprintService"))

-- Start Knit
Knit.Start():andThen(function()
    TCore.AppContext.Sink:Print("Knit server started")
end):catch(function(err)
    TCore.AppContext.Sink:Error(`Knit failed to start: {err}`)
end)
