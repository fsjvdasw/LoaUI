local create = require("../utility/create")
local row = require("../utility/row")

local Progress = {}
Progress.__index = Progress

function Progress.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Progress)
	self.window = window
	self.name = properties.Name or properties.name or "Progress"
	self.Flag = properties.Flag
	self.value = math.clamp(tonumber(properties.Value) or 0, 0, 1)
	self.destroyed = false

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 52,
		Height = if properties.Description then 70 else 58,
	})
	self.row = built

	self.percentLabel = create.text(built.Control, {
		Name = "Percent",
		Text = "0%",
		TextSize = 12,
		Font = theme.SemiboldFont,
		TextColor3 = theme.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Right,
		Size = UDim2.new(1, 0, 1, 0),
	})

	local track = create.new("Frame", {
		Parent = built.Frame,
		Name = "Track",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.9,
		Size = UDim2.new(1, -28, 0, 6),
		Position = UDim2.new(0, 14, 1, -17),
		BorderSizePixel = 0,
		ZIndex = 3,
	})
	create.corner(track, UDim.new(1, 0))

	self.fill = create.new("Frame", {
		Parent = track,
		Name = "Fill",
		BackgroundColor3 = theme.Accent,
		Size = UDim2.new(0, 0, 1, 0),
		BorderSizePixel = 0,
	})
	create.corner(self.fill, UDim.new(1, 0))
	create.gradient(
		self.fill,
		create.sequence({ theme.AccentDeep, theme.Accent }),
		0,
		create.numberSequence({ 0.05, 0 })
	)

	self:Apply(true)
	return self
end

function Progress:Apply(instant)
	local percent = math.floor(self.value * 100 + 0.5)
	self.percentLabel.Text = tostring(percent) .. "%"
	if instant then
		self.fill.Size = UDim2.new(self.value, 0, 1, 0)
	else
		create.tween(self.fill, 0.45, { Size = UDim2.new(self.value, 0, 1, 0) }, Enum.EasingStyle.Exponential)
	end
end

function Progress:Set(value, silent)
	local numeric = tonumber(value) or 0
	if numeric > 1 then
		numeric = numeric / 100
	end
	self.value = math.clamp(numeric, 0, 1)
	self:Apply(false)
	if not silent then
		self.window:_scheduleSave()
	end
end

function Progress:Get()
	return self.value
end

function Progress:Destroy()
	self.destroyed = true
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Progress
