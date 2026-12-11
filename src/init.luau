local icons = require("./utility/icons")
local saving = require("./utility/saving")
local obsidian = require("./themes/obsidian")
local windowModule = require("./components/window")

local LoaUI = {}
LoaUI.__index = LoaUI

LoaUI.Version = "1.0.0"
LoaUI.Themes = {
	Obsidian = obsidian,
}
LoaUI.Icons = icons
LoaUI.Saving = saving

local library = setmetatable({}, LoaUI)
library.theme = obsidian
library.window = nil
library.Version = LoaUI.Version
library.Themes = LoaUI.Themes

function LoaUI:SetTheme(themeTable)
	if type(themeTable) == "string" then
		local preset = LoaUI.Themes[themeTable]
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

function LoaUI:SetIcons(iconType)
	icons.setType(iconType)
end

function LoaUI:CreateWindow(properties)
	local window = windowModule.new(self, properties)
	self.window = window
	return window
end

function LoaUI:Notify(properties)
	if self.window then
		return self.window:Notify(properties)
	end
	return nil
end

function LoaUI:Toast(properties)
	if self.window then
		return self.window:Toast(properties)
	end
	return nil
end

function LoaUI:Popup(properties)
	if self.window then
		return self.window:Popup(properties)
	end
	return nil
end

return library
