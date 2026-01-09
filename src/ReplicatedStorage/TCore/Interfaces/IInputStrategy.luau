local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Types = ReplicatedStorage:WaitForChild("Types")
local InputTypes = require(Types:WaitForChild("InputTypes"))
local ActionTypes = require(Types:WaitForChild("ActionTypes"))

export type IInputStrategy = {
    ConvertToAction: (self: any, input: InputTypes.RawInput) -> ActionTypes.GameAction
}

return {
    "ConvertToAction"
}