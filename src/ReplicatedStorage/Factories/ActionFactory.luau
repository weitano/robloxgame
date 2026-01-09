local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Types = ReplicatedStorage:WaitForChild("Types")
local ActionTypes = require(Types:WaitForChild("ActionTypes"))
local MoveTypes = require(Types:WaitForChild("MoveTypes"))

local ActionFactory = {}

function ActionFactory.Kick(move: MoveTypes.Move, power: number, angle: number, finesse: boolean): ActionTypes.KickAction
    return {
        Name = "Kick",
        Move = move,
        Power = power,
        Angle = angle,
        Finesse = finesse,
    }
end

function ActionFactory.Mark(markerPosition: Vector3): ActionTypes.MarkAction
    return {
        Name = "Mark",
        MarkerPosition = markerPosition,
    }
end

function ActionFactory.Sprint(isActive: boolean): ActionTypes.SprintAction
    return {
        Name = "Sprint",
        IsActive = isActive,
    }
end

function ActionFactory.Tackle(): ActionTypes.TackleAction
    return {
        Name = "Tackle",
    }
end

function ActionFactory.IncreasePower(): ActionTypes.IncreasePowerAction
    return {
        Name = "IncreasePower",
    }
end

function ActionFactory.DecreasePower(): ActionTypes.DecreasePowerAction
    return {
        Name = "DecreasePower",
    }
end

return ActionFactory