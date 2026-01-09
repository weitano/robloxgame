local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

export type StateMachine =  {

} & TCore.IStateMachine

type StateMachineInner = {
    new: (self: StateMachineInner) -> (),
    States: {
        [string]: TCore.IState
    },
    CurrentState: TCore.IState?,
    StateChangedSignal: any,
} & StateMachine

local StateMachine = {} :: StateMachineInner

function StateMachine:new()
    self.States = {}
    self.CurrentState = nil
    self.StateChangedSignal = TCore.Packages.Signal.new()
end

function StateMachine.AddState(self: StateMachineInner, state)
    local stateName = state:GetName()
    
    if self.States[stateName] ~= nil then
        TCore.AppContext.Sink:Error(`State \"{stateName}\" already exists in the StateMachine.`)
    end
    self.States[stateName] = state
end

function StateMachine.TransitionTo(self: StateMachineInner, targetStateName, data)
    local targetState = self.States[targetStateName]
    if targetState == nil then
        TCore.AppContext.Sink:Error(`Attempt to transition to unknown state \"{targetStateName}\"`)
    end

    if self.CurrentState ~= nil then
        if not self.CurrentState:CanTransitionTo(targetStateName) then
            return
        end
        self.CurrentState:Exit()
    end

    local oldState = self.CurrentState
    self.CurrentState = targetState
    targetState:Enter(data)

    self.StateChangedSignal:Fire(targetStateName, oldState and oldState:GetName())
end

function StateMachine.Update(self: StateMachineInner, dt)
    if self.CurrentState == nil then return end
    self.CurrentState:Update(dt)
end

function StateMachine.GetCurrentState(self: StateMachineInner)
    return self.CurrentState
end

function StateMachine.GetStateChangedSignal(self: StateMachineInner)
    return self.StateChangedSignal
end

function StateMachine.Destroy(self: StateMachineInner)
    if self.CurrentState then
        self.CurrentState:Exit()
        self.CurrentState = nil
    end
    self.States = {}
    self.StateChangedSignal:Destroy()
end

return TCore.ClassBuilder.new(StateMachine)
    :Implements(TCore.Interfaces.IStateMachine)
    :Build() :: {new: () -> StateMachine}