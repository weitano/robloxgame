local ReplicatedStorage = game:GetService("ReplicatedStorage")
local InputTypes = require(ReplicatedStorage.Types.InputTypes)

local InputFactory = {}

function InputFactory.DiscreteInput(key: Enum.KeyCode | Enum.UserInputType | string, phase: "Begin" | "End"): InputTypes.DiscreteInput
    return {
        Type = "Discrete",
        Key = key,
        Phase = phase,
    }
end

function InputFactory.AnalogInput(inputType: Enum.UserInputType, value: Vector3): InputTypes.AnalogInput
    return {
        Type = "Analog",
        InputType = inputType,
        Value = value,
    }
end

return InputFactory