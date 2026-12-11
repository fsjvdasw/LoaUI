local create = require("../utility/create")
local icons = require("../utility/icons")

local Tag = {}
Tag.__index = Tag

function Tag.new(window, parent, properties)
	if type(properties) == "string" then
		properties = { Text = properties }
	end
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Tag)
	self.window = window
	self.color = properties.Color or theme.Accent
	self.text = properties.Text or properties.Name or "Tag"

	local holder = create.new("Frame", {
		Parent = parent,
		Name = "Tag",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 24),
		BorderSizePixel = 0,
	})
	self.holder = holder

	local pill = create.new("Frame", {
		Parent = holder,
		Name = "Pill",
		BackgroundColor3 = self.color,
		BackgroundTransparency = 0.86,
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Position = UDim2.fromOffset(0, 0),
		BorderSizePixel = 0,
	})
	create.corner(pill, UDim.new(1, 0))
	create.stroke(pill, self.color, 0.7)
	create.padding(pill, 0, 10, 0, 10)
	self.pill = pill
	self.stroke = pill:FindFirstChildOfClass("UIStroke")

	self.icon = nil
	if properties.Icon then
		self.icon = icons.image(pill, properties.Icon, {
			Size = UDim2.fromOffset(11, 11),
			Position = UDim2.fromOffset(0, 0),
			Color = self.color,
		})
	end

	create.new("UIListLayout", {
		Parent = pill,
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 5),
	})

	self.label = create.text(pill, {
		Text = self.text,
		TextSize = 11,
		Font = theme.SemiboldFont,
		TextColor3 = self.color,
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 2,
	})

	return self
end

function Tag:SetText(text)
	self.text = text
	self.label.Text = text
end

function Tag:SetColor(color)
	self.color = color
	self.pill.BackgroundColor3 = color
	self.label.TextColor3 = color
	if self.icon then
		self.icon.ImageColor3 = color
	end
	if self.stroke then
		self.stroke.Color = color
	end
end

function Tag:Destroy()
	if self.holder then
		self.holder:Destroy()
	end
end

return Tag
