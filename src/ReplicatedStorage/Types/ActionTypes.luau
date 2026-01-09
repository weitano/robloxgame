local MoveTypes = require(script.Parent:WaitForChild("MoveTypes"))

type BaseAction = {
    Name: ActionName,
}

export type KickAction = BaseAction & {
    Name: "Kick",
    Move: MoveTypes.Move,
    Power: number,
    Angle: number,
    Finesse: boolean,
}

export type MarkAction = BaseAction & {
    Name: "Mark",
    MarkerPosition: Vector3,
}

export type SprintAction = BaseAction & {
    Name: "Sprint",
    IsActive: boolean,
}

export type TackleAction = BaseAction & {
    Name: "Tackle",
}

export type IncreasePowerAction = BaseAction & {
    Name: "IncreasePower",
}

export type DecreasePowerAction = BaseAction & {
    Name: "DecreasePower",
}

export type ActionName = "Kick" | "Mark" | "Sprint" | "Tackle" | "IncreasePower" | "DecreasePower"
export type GameAction = KickAction | MarkAction | SprintAction | TackleAction | IncreasePowerAction | DecreasePowerAction
export type ActionCallback = (action: GameAction) -> boolean

return nil