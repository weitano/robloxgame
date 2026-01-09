--[[
    KickMechanic - The Reader (Store + Live Data -> Physics)

    An action ability mechanic that reads power from Store and live camera/character
    data to calculate kick angle and force vector using KickMath.

    Execution Flow:
    1. Read Power from Store
    2. Read Camera LookVector and Character CFrame from WorldDataProvider
    3. Calculate Angle and Force using KickMath
    4. Execute kick via KickService
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

local Libraries = ReplicatedStorage:WaitForChild("Libraries")
local KickMath = require(Libraries:WaitForChild("KickMath"))

local Mechanic = require(script.Parent)

type WorldDataProvider = {
    GetCameraLookVector: () -> Vector3,
    GetCharacterCFrame: () -> CFrame,
}

export type KickMechanic = {

} & Mechanic.Mechanic

type KickMechanicInner = {
    new: (self: KickMechanicInner, inputSystem: TCore.IInputSystem, kickService: TCore.IKickService, store: TCore.IStore, worldDataProvider: WorldDataProvider) -> (),
    KickService: TCore.IKickService,
    Store: TCore.IStore,
    WorldDataProvider: WorldDataProvider,
} & KickMechanic

local KickMechanic = {} :: KickMechanicInner

function KickMechanic:new(inputSystem, kickService, store, worldDataProvider)
    self.KickService = kickService
    self.Store = store
    self.WorldDataProvider = worldDataProvider

    self.InputConnection = inputSystem:OnAction("Kick", function(action)
        if not self:GetEnabled() then
            return false
        end

        -- 1. Read Power from Store
        local state = self.Store:getState()
        local power = state.Power

        -- 2. Read Live Data
        local cameraLookVector = self.WorldDataProvider.GetCameraLookVector()
        local characterCFrame = self.WorldDataProvider.GetCharacterCFrame()

        -- 3. Calculate Angle and Force using KickMath
        local angle = KickMath.CalculateVerticalAngle(cameraLookVector, characterCFrame)
        local forceVector = KickMath.CalculateForceVector(power, angle, characterCFrame)

        -- 4. Execute kick via service
        self.KickService:PerformKick(power, angle, forceVector)

        return true
    end)
end

return TCore.ClassBuilder.new(KickMechanic)
    :Inherits(Mechanic)
    :Build() :: { new: (inputSystem: TCore.IInputSystem, kickService: TCore.IKickService, store: TCore.IStore, worldDataProvider: WorldDataProvider) -> KickMechanic }