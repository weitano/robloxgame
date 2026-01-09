--[[
    ClientBootstrap - Client-side game initialization

    Initializes the client-side game systems:
    - Starts Knit and populates TCore.AppContext.Services
    - Sets up the input system (producer, strategy, InputSystem)
    - Creates and enables game mechanics

    Architecture:
    - Services are populated with Knit.GetService references
    - Game mechanics receive services via dependency injection
    - For testing, mock services can be assigned to Services table
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Packages = ReplicatedStorage:WaitForChild("Packages")
local Knit = require(Packages:WaitForChild("Knit"))

local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

local Classes = ReplicatedStorage:WaitForChild("Classes")
local InputSystem = require(Classes:WaitForChild("InputSystem"))
local HardwareProducer = require(Classes:WaitForChild("HardwareProducer"))
local PCStrategy = require(Classes:WaitForChild("PCStrategy"))
local KickMechanic = require(Classes:WaitForChild("Mechanic"):WaitForChild("KickMechanic"))
local SprintMechanic = require(Classes:WaitForChild("Mechanic"):WaitForChild("SprintMechanic"))

-- Start Knit client and wait for services
Knit.Start():andThen(function()
    TCore.AppContext.Sink:Print("Knit client started")

    -- Populate Services with Knit service references
    TCore.AppContext.Services.KickService = Knit.GetService("KickService")
    TCore.AppContext.Services.SprintService = Knit.GetService("SprintService")

    -- Set up input system
    local producer = HardwareProducer.new(UserInputService)
    local strategy = PCStrategy.new()
    local inputSystem = InputSystem.new(producer, strategy)

    -- Create mechanics with injected dependencies
    local kickMechanic = KickMechanic.new(inputSystem, TCore.AppContext.Services.KickService)
    kickMechanic:Enable()

    local sprintMechanic = SprintMechanic.new(inputSystem, TCore.AppContext.Services.SprintService)
    sprintMechanic:Enable()

    -- UI Setup
    local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    local MainMenu = require(script.Parent:WaitForChild("UI"):WaitForChild("MainMenu"))
    local Roact = require(Packages:WaitForChild("Roact"))

    local menuHandle
    local function startGame()
        if menuHandle then
            Roact.unmount(menuHandle)
            menuHandle = nil
        end
        -- Enable input system here if we wanted to pause it during menu
        -- inputSystem:Enable() 
        TCore.AppContext.Sink:Print("Game Started!")
    end

    menuHandle = Roact.mount(Roact.createElement(MainMenu, {
        OnPlay = startGame
    }), PlayerGui, "MainMenu")

    TCore.AppContext.Sink:Print("Game initialized")
end):catch(function(err)
    TCore.AppContext.Sink:Error(`Knit failed to start: {err}`)
end)
