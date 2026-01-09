local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Common = ReplicatedStorage:WaitForChild("Common")
local InterfacesFolder = script.Parent:WaitForChild("Interfaces")
local ISinkModule = require(InterfacesFolder:WaitForChild("ISink"))
local ClassBuilder = require(Common:WaitForChild("ClassBuilder"))

export type StandardSink =  {

} & ISinkModule.ISink

type StandardSinkInner = {
    new: (self: StandardSinkInner) -> ()
} & StandardSink

local StandardSink = {} :: StandardSinkInner

function StandardSink:new()
    
end

function StandardSink:Print(message)
    print(`[PULSE-INFO]: {message}`)
end

function StandardSink:Warn(message)
    warn(`[PULSE-WARN]: {message}`)
end

function StandardSink:Error(message)
    error(`[PULSE-ERROR]: {message}`)
end

return ClassBuilder.new(StandardSink)
    :Implements(ISinkModule)
    :Build() :: {new: () -> StandardSink}