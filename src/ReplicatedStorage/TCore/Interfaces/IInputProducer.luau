local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Types = ReplicatedStorage:WaitForChild("Types")
local InputTypes = require(Types:WaitForChild("InputTypes"))

export type IInputProducer = {
    OnInputProduced: (self: any, callback: InputTypes.InputCallback) -> ()
}

return {
    "OnInputProduced"
}