--[[
    PowerMechanic - The Writer (Input -> Store)

    A concurrent ability mechanic that listens for IncreasePower and
    DecreasePower inputs and dispatches actions to adjust the kick
    power in the Store.

    Implements IMechanic for Enable/Disable lifecycle.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

local Store = ReplicatedStorage:WaitForChild("Store")
local KickActions = require(Store:WaitForChild("KickActions"))

local Mechanic = require(script.Parent)

local POWER_ADJUSTMENT = 5

export type PowerMechanic = {
    Enable: (self: PowerMechanic) -> (),
    Disable: (self: PowerMechanic) -> (),
    Destroy: (self: PowerMechanic) -> (),
    GetEnabled: (self: PowerMechanic) -> boolean,
}

type PowerMechanicInner = {
    new: (self: PowerMechanicInner, inputSystem: TCore.IInputSystem, store: TCore.IStore) -> (),
    InputSystem: TCore.IInputSystem,
    Store: TCore.IStore,
    IncreasePowerConnection: any?,
    DecreasePowerConnection: any?,
} & PowerMechanic

local PowerMechanic = {} :: PowerMechanicInner

function PowerMechanic:new(inputSystem, store)
    self.InputSystem = inputSystem
    self.Store = store

    self.IncreasePowerConnection = inputSystem:OnAction("IncreasePower", function(action)
        if not self:GetEnabled() then
            return false
        end
        self.Store:dispatch(KickActions.AdjustPower(POWER_ADJUSTMENT))
        return true
    end)

    self.DecreasePowerConnection = inputSystem:OnAction("DecreasePower", function(action)
        if not self:GetEnabled() then
            return false
        end
        self.Store:dispatch(KickActions.AdjustPower(-POWER_ADJUSTMENT))
        return true
    end)
end

function PowerMechanic:Destroy()
    if self.IncreasePowerConnection then
        if type(self.IncreasePowerConnection) == "table" and self.IncreasePowerConnection.Disconnect then
            self.IncreasePowerConnection:Disconnect()
        end
    end
    if self.DecreasePowerConnection then
        if type(self.DecreasePowerConnection) == "table" and self.DecreasePowerConnection.Disconnect then
            self.DecreasePowerConnection:Disconnect()
        end
    end
end

return TCore.ClassBuilder.new(PowerMechanic)
    :Inherits(Mechanic)
    :Build() :: { new: (inputSystem: TCore.IInputSystem, store: TCore.IStore) -> PowerMechanic }
