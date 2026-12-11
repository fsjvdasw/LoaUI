local icons = require("./utility/icons")
local saving = require("./utility/saving")
local obsidian = require("./themes/obsidian")
local windowModule = require("./components/window")

local Liquid = {}
Liquid.__index = Liquid

Liquid.Version = "1.0.0"
Liquid.Themes = {
	Obsidian = obsidian,
}
Liquid.Icons = icons
Liquid.Saving = saving

local library = setmetatable({}, Liquid)
library.theme = obsidian
library.window = nil
library.Version = Liquid.Version
library.Themes = Liquid.Themes

function Liquid:SetTheme(themeTable)
	if type(themeTable) == "string" then
		local preset = Liquid.Themes[themeTable]
		if preset then
			self.theme = preset
		end
		return self.theme
	end
	if type(themeTable) == "table" then
		for key, value in pairs(themeTable) do
			self.theme[key] = value
		end
	end
	return self.theme
end

function Liquid:SetIcons(iconType)
	icons.setType(iconType)
end

function Liquid:CreateWindow(properties)
	local window = windowModule.new(self, properties)
	self.window = window
	return window
end

function Liquid:Notify(properties)
	if self.window then
		return self.window:Notify(properties)
	end
	return nil
end

function Liquid:Toast(properties)
	if self.window then
		return self.window:Toast(properties)
	end
	return nil
end

function Liquid:Popup(properties)
	if self.window then
		return self.window:Popup(properties)
	end
	return nil
end

return library
