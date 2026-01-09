--[[
    IStore - Interface for state store (Rodux-compatible)

    Provides a minimal interface for reading state and dispatching actions.
]]

export type IStore = {
    getState: (self: any) -> any,
    dispatch: (self: any, action: { type: string, [string]: any }) -> (),
}

return {
    "getState",
    "dispatch",
}
