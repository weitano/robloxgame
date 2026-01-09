local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Types = ReplicatedStorage:WaitForChild("Types")
local ActionTypes = require(Types:WaitForChild("ActionTypes"))

export type IInputSystem = {
    OnAction: (self: any, actionName: ActionTypes.ActionName, callback: ActionTypes.ActionCallback) -> RBXScriptConnection,
}

return {
    "OnAction"
}