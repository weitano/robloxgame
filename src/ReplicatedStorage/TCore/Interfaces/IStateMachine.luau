local IState = require(script.Parent:WaitForChild("IState"))

export type IStateMachine = {
    AddState: (self: any, state: IState.IState) -> (),
    TransitionTo: (self: any, targetStateName: string, data: any?) -> (),
    Update: (self: any, dt: number) -> (),
    GetCurrentState: (self: any) -> IState.IState?,
    GetStateChangedSignal: (self: any) -> any,
    Destroy: (self: any) -> (),
}

return {
    "AddState",
    "TransitionTo",
    "Update",
    "GetCurrentState",
    "GetStateChangedSignal",
    "Destroy",
}