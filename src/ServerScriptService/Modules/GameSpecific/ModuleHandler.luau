local HTTPService = game:GetService("HttpService")
local Modules = script.Parent:WaitForChild("Modules")

local ActiveModules = {}

local ModuleHandler = {}

--[[
	Creates a GUID for the module
	@param Module (Instance) - The module to initialize.
	@returns GUID (string) - The GUID of the module.
]]
function ModuleHandler:CreateGuid(Module : Instance) : string
	local GUID = HTTPService:GenerateGUID(false)
	Module:SetAttribute("GUID", GUID)
	return GUID
end

--[[
	Initialized a module.
	@param Module (Instance) - The module to initialize.
	@assert The module name exists as a module
]]
local function init(Module : Instance)
	assert(Module, "Module is nil.")

	local ModuleName = Module.Name

	local ModuleLogic = require(Modules:WaitForChild(ModuleName)) -- Get the module's module

	local GUID = Module:GetAttribute("GUID")

	if not GUID then
		GUID = ModuleHandler:CreateGuid(Module)
	end

	local Answer = ModuleLogic:InitializeModule(Module)
	return Answer, GUID
end

--[[
	Returns the answer to a given module.
	@param Module (Instance) - The module to return the answer of.
]]
function ModuleHandler:ReturnAnswer(Module : Instance)
	local GUID = Module:GetAttribute("GUID")

	if ActiveModules[GUID] then
		return ActiveModules[GUID]
	end

	return nil
end

function ModuleHandler:InitializeModule(Module : Instance)
	local Answer, GUID = init(Module)
	
	ActiveModules[GUID] = Answer
end

return ModuleHandler
