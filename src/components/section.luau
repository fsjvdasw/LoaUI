local create = require("../utility/create")
local row = require("../utility/row")

local button = require("./button")
local toggle = require("./toggle")
local slider = require("./slider")
local dropdown = require("./dropdown")
local input = require("./input")
local keybind = require("./keybind")
local colorpicker = require("./colorpicker")
local stat = require("./stat")
local progress = require("./progress")
local console = require("./console")
local text = require("./text")
local divider = require("./divider")
local tag = require("./tag")

local Section = {}
Section.__index = Section

function Section.new(tab, parent, properties)
	if type(properties) == "string" then
		properties = { Name = properties }
	end
	properties = properties or {}
	local window = tab.window
	local theme = window.theme

	local self = setmetatable({}, Section)
	self.window = window
	self.tab = tab
	self.name = properties.Name or "Section"
	self.elements = {}

	local frame = create.new("Frame", {
		Parent = parent,
		Name = self.name,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
	})
	self.frame = frame

	create.new("UIListLayout", {
		Parent = frame,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 4),
	})

	row.header(window, frame, self.name, properties.Icon)

	local items = create.new("Frame", {
		Parent = frame,
		Name = "Items",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
	})
	self.items = items
	create.new("UIListLayout", {
		Parent = items,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 7),
	})

	if properties.Collapsible then
		frame.LegacyCollapsible = true
	end

	return self
end

function Section:CreateButton(properties)
	local element = button.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateToggle(properties)
	local element = toggle.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateSlider(properties)
	local element = slider.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateDropdown(properties)
	local element = dropdown.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateInput(properties)
	local element = input.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateKeybind(properties)
	local element = keybind.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateColorPicker(properties)
	local element = colorpicker.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateStat(properties)
	local element = stat.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateProgress(properties)
	local element = progress.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateConsole(properties)
	local element = console.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateText(properties)
	local element = text.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateDivider(properties)
	local element = divider.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateTag(properties)
	local element = tag.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:Destroy()
	if self.frame then
		self.frame:Destroy()
	end
end

return Section
