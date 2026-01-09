local Types = script.Parent.Parent.Parent:WaitForChild("Types")
local ActionTypes = require(Types:WaitForChild("ActionTypes"))

export type IKickService = {
    PerformKick: (self: any, action: ActionTypes.KickAction) -> (),
}

return {
    "PerformKick",
}
