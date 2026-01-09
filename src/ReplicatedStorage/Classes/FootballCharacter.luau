--[[
    FootballCharacter - Composition root for player character gameplay

    Wires together the state machine, mechanics, and input handling.
    Manages lifecycle of all sub-components.

    - Initializes in OpenPlay state
    - MarkMechanic is a global mechanic (always enabled)
    - SprintMechanic and KickMechanic are state-specific (managed by OpenPlayState)
    - Handles self-exit routing (TackleState.Finished -> OpenPlay)
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

type Mechanics = {
    Sprint: TCore.IMechanic,
    Kick: TCore.IMechanic,
    Mark: TCore.IMechanic,
}

type States = {
    OpenPlay: TCore.IState,
    Tackle: TCore.IState,
}

type FootballCharacterDeps = {
    InputSystem: TCore.IInputSystem,
    StateMachine: TCore.IStateMachine,
    Mechanics: Mechanics,
    States: States,
}

export type FootballCharacter = {
    Destroy: (self: FootballCharacter) -> (),
}

type FootballCharacterInner = {
    new: (self: FootballCharacterInner, deps: FootballCharacterDeps) -> (),
    InputSystem: TCore.IInputSystem,
    StateMachine: TCore.IStateMachine,
    Mechanics: Mechanics,
    States: States,
    TackleInputConnection: any?,
    TackleFinishedConnection: any?,
} & FootballCharacter

local FootballCharacter = {} :: FootballCharacterInner

function FootballCharacter:new(deps)
    self.InputSystem = deps.InputSystem
    self.StateMachine = deps.StateMachine
    self.Mechanics = deps.Mechanics
    self.States = deps.States

    -- Add states to state machine
    self.StateMachine:AddState(deps.States.OpenPlay)
    self.StateMachine:AddState(deps.States.Tackle)

    -- Enable global mechanics (always active regardless of state)
    self.Mechanics.Mark:Enable()

    -- Wire up tackle input -> transition to Tackle (only from OpenPlay)
    self.TackleInputConnection = self.InputSystem:OnAction("Tackle", function(action)
        local currentState = self.StateMachine:GetCurrentState()
        if currentState and currentState:GetName() == "OpenPlay" then
            self.StateMachine:TransitionTo("Tackle")
            return true
        end
        return false
    end)

    -- Wire up self-exit routing: TackleState.Finished -> OpenPlay
    local tackleFinishedSignal = deps.States.Tackle:GetFinishedSignal()
    if tackleFinishedSignal then
        self.TackleFinishedConnection = tackleFinishedSignal:Connect(function()
            self.StateMachine:TransitionTo("OpenPlay")
        end)
    end

    -- Initialize in OpenPlay state
    self.StateMachine:TransitionTo("OpenPlay")
end

function FootballCharacter:Destroy()
    -- Disconnect input handlers
    if self.TackleInputConnection then
        if type(self.TackleInputConnection) == "table" and self.TackleInputConnection.Disconnect then
            self.TackleInputConnection:Disconnect()
        end
    end

    if self.TackleFinishedConnection then
        if type(self.TackleFinishedConnection) == "table" and self.TackleFinishedConnection.Disconnect then
            self.TackleFinishedConnection:Disconnect()
        end
    end

    -- Destroy all mechanics
    self.Mechanics.Sprint:Destroy()
    self.Mechanics.Kick:Destroy()
    self.Mechanics.Mark:Destroy()

    -- Destroy state machine
    self.StateMachine:Destroy()
end

return TCore.ClassBuilder.new(FootballCharacter)
    :Build() :: { new: (deps: FootballCharacterDeps) -> FootballCharacter }
