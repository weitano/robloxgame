--[[
    OpenPlayState - Main gameplay state where player has full control

    Enables sub-mechanics (Sprint, Kick) on enter and disables them on exit.
    State transitions are managed by the composition root (FootballCharacter).
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

type Mechanics = {
    SprintMechanic: TCore.IMechanic,
    KickMechanic: TCore.IMechanic,
}

export type OpenPlayState = {
    GetName: (self: OpenPlayState) -> string,
    Enter: (self: OpenPlayState, data: any?) -> (),
    Update: (self: OpenPlayState, dt: number) -> (),
    Exit: (self: OpenPlayState) -> (),
    CanTransitionTo: (self: OpenPlayState, targetStateName: string) -> boolean,
    GetFinishedSignal: (self: OpenPlayState) -> any?,
}

type OpenPlayStateInner = {
    new: (self: OpenPlayStateInner, mechanics: Mechanics) -> (),
    Mechanics: Mechanics,
} & OpenPlayState

local OpenPlayState = {} :: OpenPlayStateInner

function OpenPlayState:new(mechanics)
    self.Mechanics = mechanics
end

function OpenPlayState:GetName()
    return "OpenPlay"
end

function OpenPlayState:Enter(data)
    self.Mechanics.SprintMechanic:Enable()
    self.Mechanics.KickMechanic:Enable()
end

function OpenPlayState:Update(dt)
    -- No-op for now
end

function OpenPlayState:Exit()
    self.Mechanics.SprintMechanic:Disable()
    self.Mechanics.KickMechanic:Disable()
end

function OpenPlayState:CanTransitionTo(targetStateName)
    return true
end

function OpenPlayState:GetFinishedSignal()
    return nil
end

return TCore.ClassBuilder.new(OpenPlayState)
    :Implements(TCore.Interfaces.IState)
    :Build() :: { new: (mechanics: Mechanics) -> OpenPlayState }
