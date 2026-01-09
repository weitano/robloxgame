local Types = script.Parent.Parent.Parent:WaitForChild("Types")
local ActionTypes = require(Types:WaitForChild("ActionTypes"))

export type IMarkService = {
    PerformMark: (self: any, action: ActionTypes.MarkAction) -> (),
}

return {
    "PerformMark",
}
