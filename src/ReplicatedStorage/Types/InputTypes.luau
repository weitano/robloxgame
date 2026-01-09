type BaseInput = {
    Type: InputType
}

export type DiscreteInput = BaseInput & {
    Type: "Discrete", -- Keypresses, MouseButtons, GUI clicks
    Key: Enum.KeyCode | Enum.UserInputType | string,
    Phase: "Begin" | "End"
}

export type AnalogInput = BaseInput & {
    Type: "Analog",   -- Thumbsticks, Mouse Delta, Triggers
    InputType: Enum.UserInputType, 
    Value: Vector3    -- The data payload
}

export type InputType = "Discrete" | "Analog"
export type RawInput = DiscreteInput | AnalogInput
export type InputCallback = (input: RawInput) -> ()

return nil