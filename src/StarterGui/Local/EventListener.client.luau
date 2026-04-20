local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Sounds = workspace:WaitForChild("Sounds")

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local Events = Remotes:WaitForChild("Events")
local Functions = Remotes:WaitForChild("Functions")


local SolvedEvent = Events:WaitForChild("SolvedEvent")
local StrikeEvent = Events:WaitForChild("StrikeEvent")
local GetText = Functions:WaitForChild("GetText")

SolvedEvent.OnClientEvent:Connect(function(Module : Instance)
	local ModuleName = Module.Name
	local SolvedMessage = "%s has successfully reported as solved!"
	
	print(string.format(SolvedMessage, ModuleName))
end)

StrikeEvent.OnClientEvent:Connect(function(Module : Instance)
	local ModuleName = Module.Name
	local StrikeMessage = "%s has reported as a strike!"
	
	Sounds:WaitForChild("Strike"):Play()
	
	print(string.format(StrikeMessage, ModuleName))
end)

GetText.OnClientInvoke = function(Object : Instance)
	return Object.Text
end