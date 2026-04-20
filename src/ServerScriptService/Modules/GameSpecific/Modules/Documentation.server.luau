--[[
local Utilities = script.Parent.Parent

local ModuleFinished = require(Utilities:WaitForChild("ModuleFinished"))
local ModuleHandler = require(Utilities:WaitForChild("ModuleHandler"))
local BombStrikeModule = require(Utilities:WaitForChild("BombStrikeModule"))

local SampleModule = {}

--[[
	Exectutes the initial logic for the module.
	
	@param Module : Instance - The module instance
	@assert Module ~= nil
	@return Answer : {} - The answer to solving the module.
]]--[[
function SampleModule:InitializeModule(Module : Instance) : {}
	assert(Module ~= nil, "Module is nil")

	local Answer = {}

	-- TODO : Implement module logic.

	return Answer
end
--[[
	Checks if the input is correct.
	
	@param Module : Instance - The module instance
	@param Input : {} - The input to check
	@return Solved : boolean - True if the module is solved. False otherwise.
]]--[[
function SampleModule:CheckSolve(Module : Instance, Input : {}) : boolean
	local Solved = false
	local Answer = ModuleHandler:ReturnAnswer(Module)

	if Answer == Input then
		Solved = true
	end

	if Solved then
		ModuleFinished:CompleteModule(Module)
	else
		BombStrikeModule:AddStrike(Module)
	end

	return Solved
end

return SampleModule]]
