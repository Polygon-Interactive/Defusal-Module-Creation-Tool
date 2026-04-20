local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Utilities = script.Parent

local ModuleHandler = require(Utilities:WaitForChild("ModuleHandler"))
local ColorHandler = require(Utilities:WaitForChild("ColorHandler"))

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local Events = Remotes:WaitForChild("Events")

local SolvedEvent = Events:WaitForChild("SolvedEvent")

local ModuleFinished = {}

function ModuleFinished:CompleteModule(Module : Instance)
	SolvedEvent:FireAllClients(Module)
	ColorHandler:ChangeColor(Module, ColorHandler.SuccessColor)
end

return ModuleFinished
