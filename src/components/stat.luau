local create = require("../utility/create")
local row = require("../utility/row")

local Stat = {}
Stat.__index = Stat

function Stat.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Stat)
	self.window = window
	self.name = properties.Name or properties.name or "Stat"
	self.value = tostring(properties.Value or "")
	self.Flag = properties.Flag

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 132,
		Height = if properties.Description then 56 else 46,
	})
	self.row = built

	self.valueLabel = create.text(built.Control, {
		Name = "Value",
		Text = self.value,
		TextSize = 14,
		Font = theme.SemiboldFont,
		TextColor3 = theme.Accent,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Size = UDim2.new(1, 0, 1, 0),
	})

	return self
end

function Stat:Set(value, silent)
	self.value = tostring(value)
	self.valueLabel.Text = self.value
	if not silent then
		self.window:_scheduleSave()
	end
end

function Stat:Get()
	return self.value
end

function Stat:Destroy()
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Stat
