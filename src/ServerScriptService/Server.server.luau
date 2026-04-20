local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")

local Modules = ServerScriptService:WaitForChild("Modules")
local GameSpecific = Modules:WaitForChild("GameSpecific")

local ModuleHandler = require(GameSpecific:WaitForChild("ModuleHandler"))

local TestFolder = ServerStorage:WaitForChild("PUT YOUR MODULE HERE")

local TestModule = TestFolder:GetChildren()[1]

local TestModuleName = TestModule.Name

warn("Testing module: " .. TestModuleName)

local ClonedModule = TestModule:Clone()
local Slot = workspace:WaitForChild("Slot")


ClonedModule.Parent = workspace
ClonedModule:PivotTo(Slot.CFrame)

Slot:Destroy()

ModuleHandler:InitializeModule(ClonedModule)