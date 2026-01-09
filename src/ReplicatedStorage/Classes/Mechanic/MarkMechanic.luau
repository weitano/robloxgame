local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

local Mechanic = require(script.Parent)

export type MarkMechanic = {

} & Mechanic.Mechanic

type MarkMechanicInner = {
    new: (self: MarkMechanicInner, inputSystem: TCore.IInputSystem, markService: TCore.IMarkService, stateMachine: TCore.IStateMachine) -> (),
    MarkService: TCore.IMarkService,
    StateMachine: TCore.IStateMachine,
} & MarkMechanic

local MarkMechanic = {} :: MarkMechanicInner

local BLOCKED_STATES = {
    Tackled = true,
}

function MarkMechanic:new(inputSystem, markService, stateMachine)
    self.MarkService = markService
    self.StateMachine = stateMachine
    self.InputConnection = inputSystem:OnAction("Mark", function(action)
        if not self:GetEnabled() then
            return false
        end

        local currentState = self.StateMachine:GetCurrentState()
        if currentState and BLOCKED_STATES[currentState:GetName()] then
            return false
        end

        self.MarkService:PerformMark(action)
        return true
    end)
end

return TCore.ClassBuilder.new(MarkMechanic)
    :Inherits(Mechanic)
    :Build() :: { new: (inputSystem: TCore.IInputSystem, markService: TCore.IMarkService, stateMachine: TCore.IStateMachine) -> MarkMechanic }
