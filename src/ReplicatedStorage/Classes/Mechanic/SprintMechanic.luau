local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

local Mechanic = require(script.Parent)

export type SprintMechanic = {
    Disable: (self: SprintMechanic) -> (),
} & Mechanic.Mechanic

type SprintMechanicInner = {
    new: (self: SprintMechanicInner, inputSystem: TCore.IInputSystem, sprintService: TCore.ISprintService) -> (),
    SprintService: TCore.ISprintService,
    IsSprinting: boolean,
} & SprintMechanic

local SprintMechanic = {} :: SprintMechanicInner

function SprintMechanic:new(inputSystem, sprintService)
    self.SprintService = sprintService
    self.IsSprinting = false
    self.InputConnection = inputSystem:OnAction("Sprint", function(action)
        if not self:GetEnabled() then
            return false
        end
        self.IsSprinting = action.IsActive
        self.SprintService:SetSprinting(action.IsActive)
        return true
    end)
end

function SprintMechanic:Disable()
    if self.IsSprinting then
        self.IsSprinting = false
        self.SprintService:SetSprinting(false)
    end
    self.Enabled = false
end

return TCore.ClassBuilder.new(SprintMechanic)
    :Inherits(Mechanic)
    :Build() :: { new: (inputSystem: TCore.IInputSystem, sprintService: TCore.ISprintService) -> SprintMechanic }
