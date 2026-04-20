local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Utilities = script.Parent

local ModuleHandler = require(Utilities:WaitForChild("ModuleHandler"))
local ColorHandler = require(Utilities:WaitForChild("ColorHandler"))

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local Events = Remotes:WaitForChild("Events")

local StrikeEvent = Events:WaitForChild("StrikeEvent")

local BombStrikeModule = {}

function BombStrikeModule:AddStrike(Module : Instance)
	StrikeEvent:FireAllClients(Module)
	coroutine.wrap(ColorHandler.Flash)(Module, ColorHandler.ErrorColor)
end

return BombStrikeModule
