local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TCore = require(ReplicatedStorage:WaitForChild("TCore"))

export type Mechanic =  {
    GetEnabled: (self: Mechanic) -> boolean,
} & TCore.IMechanic

type MechanicInner = {
    new: (self: MechanicInner, inputSystem: TCore.IInputSystem) -> (),
    InputSystem: TCore.IInputSystem,
    Enabled: boolean,
    InputConnection: RBXScriptConnection?,
} & Mechanic

local Mechanic = {} :: MechanicInner

function Mechanic:new(inputSystem)
    self.InputSystem = inputSystem
    self.Enabled = false
end

function Mechanic.Enable(self: MechanicInner)
    self.Enabled = true
end

function Mechanic.Disable(self: MechanicInner)
    self.Enabled = false
end

function Mechanic:GetEnabled()
    return self.Enabled
end

function Mechanic.Destroy(self: MechanicInner)
    
end

return TCore.ClassBuilder.new(Mechanic)
    :Implements(TCore.Interfaces.IMechanic)
    :Build() :: {new: (inputSystem: TCore.IInputSystem) -> Mechanic}