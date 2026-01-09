local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))
local InputFactory = require(ReplicatedStorage:WaitForChild("Factories"):WaitForChild("InputFactory"))

export type HardwareProducer = {

} & TCore.IInputProducer

type HardwareProducerInner = {
    new: (self: HardwareProducerInner, userInputService: UserInputService) -> (),
    Signal: any,
} & HardwareProducer

local HardwareProducer = {} :: HardwareProducerInner

local function IsMouseButton(inputObject: InputObject)
    return inputObject.UserInputType == Enum.UserInputType.MouseButton1 or
        inputObject.UserInputType == Enum.UserInputType.MouseButton2 or 
        inputObject.UserInputType == Enum.UserInputType.MouseButton3
end

function HardwareProducer:new(userInputService)
    self.Signal = TCore.Packages.Signal.new()

    userInputService.InputBegan:Connect(function(inputObject, gameProcessed)
        if gameProcessed then return end
        local input
        if IsMouseButton(inputObject.UserInputType) then
            input = InputFactory.DiscreteInput(inputObject.UserInputType, "Begin")
        elseif inputObject.UserInputType == Enum.UserInputType.Keyboard then
            input = InputFactory.DiscreteInput(inputObject.KeyCode, "Begin")
        end
        if input == nil then return end
        self.Signal:Fire(input)
    end)

    userInputService.InputChanged:Connect(function(inputObject, gameProcessed)
        if gameProcessed then return end
        local input
        if inputObject.UserInputType == Enum.UserInputType.MouseMovement then
            -- Vector2 can be casted to Vector3, should error when
            -- Z component tries to be used, this is intentional design.
            input = InputFactory.AnalogInput(Enum.UserInputType.MouseMovement, userInputService:GetMouseLocation())
        end
        if input == nil then return end
        self.Signal:Fire(input)
    end)

    userInputService.InputEnded:Connect(function(inputObject, gameProcessed)
        if gameProcessed then return end
        local input
        if IsMouseButton(inputObject.UserInputType) then
            input = InputFactory.DiscreteInput(inputObject.UserInputType, "End")
        elseif inputObject.UserInputType == Enum.UserInputType.Keyboard then
            input = InputFactory.DiscreteInput(inputObject.KeyCode, "End")
        end
        if input == nil then return end
        self.Signal:Fire(input)
    end)
end

function HardwareProducer.OnInputProduced(self: HardwareProducerInner, callback)
    self.Signal:Connect(callback)
end

return TCore.ClassBuilder.new(HardwareProducer)
    :Implements(TCore.Interfaces.IInputProducer)
    :Build() :: {new: (userInputService: UserInputService) -> HardwareProducer}