local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

export type InputSystem =  {
    CleanConnections: () -> ()
} & TCore.IInputSystem

type InputSystemInner = {
    new: (self: InputSystemInner, producer: TCore.IInputProducer, strategy: TCore.IInputStrategy) -> (),
    Producer: TCore.IInputProducer,
    Strategy: TCore.IInputStrategy,
    Signals: {
        [string]: { any }
    },
} & InputSystem

local InputSystem = {} :: InputSystemInner

function InputSystem:new(producer, strategy)
    self.Producer = producer
    self.Strategy = strategy
    self.Signals = {}

    producer:OnInputProduced(function(input)
        local action = strategy:ConvertToAction(input)
        if action == nil then
            -- If the strategy wasn't able to map the input
            -- to an action then return
            return
        end

        local signal = self.Signals[action.Name]
        if signal ~= nil then
            signal:Fire(action)
        end
    end)
end

function InputSystem.OnAction(self: InputSystemInner, actionName, callback)
    local signal = self.Signals[actionName]
    if signal == nil then
        signal = TCore.Packages.Signal.new()
        self.Signals[actionName] = signal
    end

    return signal:Connect(callback)
end

function InputSystem.DisconnectAll(self: InputSystemInner)
    for _, signal in pairs(self.Signals) do
        signal:DisconnectAll()
    end
end

return TCore.ClassBuilder.new(InputSystem)
    :Implements(TCore.Interfaces.IInputSystem)
    :Build() :: {new: (producer: TCore.IInputProducer, strategy: TCore.IInputStrategy) -> InputSystem}