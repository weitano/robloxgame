export type IState = {
    GetName: (self: any) -> string,

    Enter: (self: any, data: any?) -> (),
    Update: (self: any, dt: number) -> (),
    Exit: (self: any) -> (),

    CanTransitionTo: (self: any, targetStateName: string) -> boolean,
    GetFinishedSignal: (self: any) -> any?
}

return {
    "GetName",
    "Enter",
    "Update",
    "Exit",
    "CanTransitionTo",
    "GetFinishedSignal"
}