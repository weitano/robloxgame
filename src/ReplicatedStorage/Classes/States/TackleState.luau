--[[
    TackleState - State when player is performing a slide tackle

    A timed state that automatically finishes after a set duration.
    Does not enable any mechanics - player has limited control during tackle.
    Fires Finished signal when duration elapsed so FSM can transition out.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

export type TackleState = {
    GetName: (self: TackleState) -> string,
    Enter: (self: TackleState, data: any?) -> (),
    Update: (self: TackleState, dt: number) -> (),
    Exit: (self: TackleState) -> (),
    CanTransitionTo: (self: TackleState, targetStateName: string) -> boolean,
    GetFinishedSignal: (self: TackleState) -> any?,
}

type TackleStateInner = {
    new: (self: TackleStateInner, duration: number) -> (),
    Duration: number,
    ElapsedTime: number,
    FinishedSignal: any,
    HasFired: boolean,
} & TackleState

local TackleState = {} :: TackleStateInner

function TackleState:new(duration)
    self.Duration = duration
    self.ElapsedTime = 0
    self.FinishedSignal = TCore.Packages.Signal.new()
    self.HasFired = false
end

function TackleState:GetName()
    return "Tackle"
end

function TackleState:Enter(data)
    self.ElapsedTime = 0
    self.HasFired = false
end

function TackleState:Update(dt)
    self.ElapsedTime = self.ElapsedTime + dt

    if not self.HasFired and self.ElapsedTime >= self.Duration then
        self.HasFired = true
        self.FinishedSignal:Fire()
    end
end

function TackleState:Exit()
    self.ElapsedTime = 0
    self.HasFired = false
end

function TackleState:CanTransitionTo(targetStateName)
    return true
end

function TackleState:GetFinishedSignal()
    return self.FinishedSignal
end

return TCore.ClassBuilder.new(TackleState)
    :Implements(TCore.Interfaces.IState)
    :Build() :: { new: (duration: number) -> TackleState }
