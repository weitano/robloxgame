local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Common = ReplicatedStorage:WaitForChild("Common")
local InterfacesFolder = script:WaitForChild("Interfaces")

local ISinkModule = require(InterfacesFolder:WaitForChild("ISink"))
local IInputProducerModule = require(InterfacesFolder:WaitForChild("IInputProducer"))
local IInputStrategyModule = require(InterfacesFolder:WaitForChild("IInputStrategy"))
local IInputSystemModule = require(InterfacesFolder:WaitForChild("IInputSystem"))
local IMechanicModule = require(InterfacesFolder:WaitForChild("IMechanic"))
local IStateMachineModule = require(InterfacesFolder:WaitForChild("IStateMachine"))
local IStateModule = require(InterfacesFolder:WaitForChild("IState"))
local IKickServiceModule = require(InterfacesFolder:WaitForChild("IKickService"))
local ISprintServiceModule = require(InterfacesFolder:WaitForChild("ISprintService"))
local IMarkServiceModule = require(InterfacesFolder:WaitForChild("IMarkService"))
local IStoreModule = require(InterfacesFolder:WaitForChild("IStore"))

local Packages = ReplicatedStorage:WaitForChild("Packages")

local StandardSink = require(script:WaitForChild("StandardSink"))

export type ISink = ISinkModule.ISink
export type IInputProducer = IInputProducerModule.IInputProducer
export type IInputStrategy = IInputStrategyModule.IInputStrategy
export type IInputSystem = IInputSystemModule.IInputSystem
export type IMechanic = IMechanicModule.IMechanic
export type IStateMachine = IStateMachineModule.IStateMachine
export type IState = IStateModule.IState
export type IKickService = IKickServiceModule.IKickService
export type ISprintService = ISprintServiceModule.ISprintService
export type IMarkService = IMarkServiceModule.IMarkService
export type IStore = IStoreModule.IStore

export type Services = {
	KickService: IKickService?,
	SprintService: ISprintService?,
	MarkService: IMarkService?,
}

export type Context = {
	Game: DataModel,
	Sink: ISink,
	Services: Services,
	Store: IStore?,
}

local TCore = {}

TCore.Interfaces = {
	ISink = ISinkModule,
	IInputProducer = IInputProducerModule,
	IInputStrategy = IInputStrategyModule,
	IInputSystem = IInputSystemModule,
	IMechanic = IMechanicModule,
	IStateMachine = IStateMachineModule,
	IState = IStateModule,
	IKickService = IKickServiceModule,
	ISprintService = ISprintServiceModule,
	IMarkService = IMarkServiceModule,
	IStore = IStoreModule,
}

TCore.AppContext = {
	Game = game,
	Sink = StandardSink.new(),
	Services = {} :: Services,
	Store = nil :: IStore?,

	AssetProvider = nil,
	Events = nil,
} :: Context

TCore.Packages = {
	Maid = require(Packages:WaitForChild("Maid")),
	Signal = require(Packages:WaitForChild("Signal")),
}

TCore.ClassBuilder = require(Common:WaitForChild("ClassBuilder"))

return TCore