local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))
local Types = ReplicatedStorage:WaitForChild("Types")
local MoveTypes = require(Types:WaitForChild("MoveTypes"))

export type PCStrategy =  {

} & TCore.IInputStrategy

type PCStrategyInner = {
    new: (self: PCStrategyInner) -> (),
    Mappings: {
        [Enum.KeyCode]: MoveTypes.Move,
    }
} & PCStrategy

local PCStrategy = {} :: PCStrategyInner

function PCStrategy:new()
    self.Mappings = {
        [Enum.KeyCode.R] = "Right Kick",
        [Enum.KeyCode.T] = "Left Kick",
        [Enum.KeyCode.F] = "Forward Kick",
        [Enum.KeyCode.B] = "Backheel",
        [Enum.KeyCode.V] = "Chop",
        [Enum.KeyCode.G] = "Sombrero",
        [Enum.KeyCode.H] = "Reverse Sombrero",
    }
end

function PCStrategy.ConvertToAction(self: PCStrategyInner, input)
    if input.Type == "Discrete" then
        return self.Mappings[input.Key]
    end

    -- No analog inputs yet
    return nil
end

return TCore.ClassBuilder.new(PCStrategy)
    :Implements(TCore.Interfaces.IInputStrategy)
    :Build() :: {new: () -> PCStrategy}