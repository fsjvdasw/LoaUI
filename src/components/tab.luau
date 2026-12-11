local create = require("../utility/create")
local icons = require("../utility/icons")
local section = require("./section")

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

local Tab = {}
Tab.__index = Tab

function Tab.new(window, properties)
	properties = properties or {}
	local self = setmetatable({}, Tab)
	self.window = window
	self.name = properties.Name or properties.name or "Tab"
	self.icon = properties.Icon or properties.icon
	self.order = properties.Order or (#window.tabs + 1)
	self.elements = {}
	self.sections = {}
	self.selected = false

	self:_buildButton()
	self:_buildPage()
	return self
end

function Tab:_buildButton()
	local theme = self.window.theme

	local frame = create.new("TextButton", {
		Parent = self.window.tabScroll,
		Name = self.name,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 34),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		LayoutOrder = self.order,
	})
	create.corner(frame, UDim.new(0, 9))
	self.button = frame
	self.stroke = create.stroke(frame, theme.ElementStroke, 1)

	self.bar = create.new("Frame", {
		Parent = frame,
		Name = "Accent",
		BackgroundColor3 = theme.Accent,
		BackgroundTransparency = 0,
		Size = UDim2.new(0, 2, 0, 14),
		Position = UDim2.new(0, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BorderSizePixel = 0,
		Visible = false,
	})
	create.corner(self.bar, UDim.new(1, 0))

	self.iconLabel = icons.image(frame, self.icon or "circle", {
		Size = UDim2.fromOffset(15, 15),
		Position = UDim2.new(0, 12, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Color = theme.TextMuted,
	})

	self.label = create.text(frame, {
		Text = self.name,
		TextSize = 13,
		Font = theme.Font,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(1, -38, 1, 0),
		Position = UDim2.fromOffset(36, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})

	self.window:Connect(frame.MouseButton1Click, function()
		self.window:SelectTab(self)
	end)

	self.window:Connect(frame.MouseEnter, function()
		if not self.selected then
			create.tween(frame, 0.18, { BackgroundTransparency = 0.955 })
			create.tween(self.label, 0.18, { TextColor3 = theme.Text })
			if self.iconLabel then
				create.tween(self.iconLabel, 0.18, { ImageColor3 = theme.TextMuted })
			end
		end
	end)

	self.window:Connect(frame.MouseLeave, function()
		if not self.selected then
			create.tween(frame, 0.18, { BackgroundTransparency = 1 })
			create.tween(self.label, 0.18, { TextColor3 = theme.TextMuted })
			if self.iconLabel then
				create.tween(self.iconLabel, 0.18, { ImageColor3 = theme.TextMuted })
			end
		end
	end)

	self:UpdateAppearance()
end

function Tab:_buildPage()
	local page = create.new("ScrollingFrame", {
		Parent = self.window.content,
		Name = self.name,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = self.window.theme.TextDim,
		ScrollBarImageTransparency = 0.4,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		ClipsDescendants = true,
		Visible = false,
	})
	create.padding(page, 14, 10, 18, 14)
	create.new("UIListLayout", {
		Parent = page,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 10),
	})
	self.page = page
end

function Tab:UpdateAppearance()
	local theme = self.window.theme
	if not self.button then
		return
	end
	if self.selected then
		create.tween(self.button, 0.22, { BackgroundTransparency = 0.88 })
		create.tween(self.stroke, 0.22, { Transparency = 0.9 })
		create.tween(self.label, 0.22, { TextColor3 = theme.Text })
		if self.iconLabel then
			create.tween(self.iconLabel, 0.22, { ImageColor3 = theme.Accent })
		end
		self.bar.Visible = true
	else
		create.tween(self.button, 0.22, { BackgroundTransparency = 1 })
		create.tween(self.stroke, 0.22, { Transparency = 1 })
		create.tween(self.label, 0.22, { TextColor3 = theme.TextMuted })
		if self.iconLabel then
			create.tween(self.iconLabel, 0.22, { ImageColor3 = theme.TextMuted })
		end
		self.bar.Visible = false
	end
end

function Tab:_target()
	if #self.sections > 0 then
		return self.sections[#self.sections].items
	end
	return self.page
end

function Tab:CreateSection(properties)
	local created = section.new(self, self.page, properties)
	table.insert(self.sections, created)
	return created
end

function Tab:CreateButton(properties)
	local element = button.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateToggle(properties)
	local element = toggle.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateSlider(properties)
	local element = slider.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateDropdown(properties)
	local element = dropdown.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateInput(properties)
	local element = input.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateKeybind(properties)
	local element = keybind.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateColorPicker(properties)
	local element = colorpicker.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateStat(properties)
	local element = stat.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateProgress(properties)
	local element = progress.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateConsole(properties)
	local element = console.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateText(properties)
	local element = text.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateDivider(properties)
	local element = divider.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateTag(properties)
	local element = tag.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:Destroy()
	for _, element in ipairs(self.elements) do
		if element.Destroy then
			element:Destroy()
		end
	end
	if self.page then
		self.page:Destroy()
	end
	if self.button then
		self.button:Destroy()
	end
end

return Tab
