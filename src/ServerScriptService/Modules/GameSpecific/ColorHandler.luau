

local ColorHandler = {}

ColorHandler.DefaultColor = Color3.fromRGB(27, 42, 53)
ColorHandler.ErrorColor = Color3.fromRGB(227, 29, 49)
ColorHandler.SuccessColor = Color3.fromRGB(19, 255, 106)
ColorHandler.IncompleteColor = Color3.fromRGB(255, 146, 12)

--[[
	Changes color of every child within the <code>StatusLight</code> folder.
	@param Module (Instance) - The module to change the color of.
	@param Color (Color3) - The color to change the light to.
]]
function ColorHandler:ChangeColor(Module : Instance, NewColor : Color3)
	local StatusLightFolder = Module:FindFirstChild("StatusLight")
	if not StatusLightFolder then return end
	
	for _, Child in StatusLightFolder:GetChildren() do
		Child.Color = NewColor
	end
end

function ColorHandler.Flash(Module : Instance, NewColor : Color3)
	ColorHandler:ChangeColor(Module, NewColor)
	task.wait(1)
	ColorHandler:ChangeColor(Module, ColorHandler.DefaultColor)
end

return ColorHandler
