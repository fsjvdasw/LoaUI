local create = require("../utility/create")
local row = require("../utility/row")

local Toggle = {}
Toggle.__index = Toggle

function Toggle.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Toggle)
	self.window = window
	self.name = properties.Name or properties.name or "Toggle"
	self.Flag = properties.Flag or self.name
	self.callback = properties.Callback or properties.callback or function() end
	self.value = properties.Value == true
	self.destroyed = false

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 46,
	})
	self.row = built

	local track = create.new("Frame", {
		Parent = built.Control,
		Name = "Track",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.9,
		Size = UDim2.fromOffset(42, 22),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
	})
	create.corner(track, UDim.new(1, 0))
	local trackStroke = create.stroke(track, theme.ElementStroke, 0.9)
	self.track = track

	local glow = create.new("Frame", {
		Parent = track,
		Name = "Glow",
		BackgroundColor3 = theme.Accent,
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(18, 18),
		Position = UDim2.new(0, 3, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BorderSizePixel = 0,
	})
	create.corner(glow, UDim.new(1, 0))

	local knob = create.new("Frame", {
		Parent = track,
		Name = "Knob",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.72,
		Size = UDim2.fromOffset(16, 16),
		Position = UDim2.new(0, 3, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BorderSizePixel = 0,
	})
	create.corner(knob, UDim.new(1, 0))
	self.knob = knob
	self.knobStroke = create.stroke(knob, theme.ElementStroke, 0.9)

	local hitbox = create.new("TextButton", {
		Parent = built.Frame,
		Name = "Hitbox",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 5,
	})

	window:Connect(hitbox.MouseButton1Click, function()
		self:Set(not self.value)
	end)

	self:Apply(false)
	window:Register(self)
	return self
end

function Toggle:Apply(animate)
	local theme = self.window.theme
	if self.value then
		create.tween(self.track, if animate then 0.25 else 0, {
			BackgroundColor3 = theme.Accent,
			BackgroundTransparency = 0.78,
		})
		create.tween(self.knob, if animate then 0.3 else 0, {
			Position = UDim2.new(1, -19, 0.5, 0),
			BackgroundColor3 = theme.Accent,
			BackgroundTransparency = 0,
		}, Enum.EasingStyle.Exponential)
		create.tween(self.knobStroke, if animate then 0.3 else 0, {
			Color = theme.Accent,
			Transparency = 0.2,
		})
		create.tween(self.track, if animate then 0.3 else 0, {})
	else
		create.tween(self.track, if animate then 0.25 else 0, {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0.9,
		})
		create.tween(self.knob, if animate then 0.3 else 0, {
			Position = UDim2.new(0, 3, 0.5, 0),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0.72,
		}, Enum.EasingStyle.Exponential)
		create.tween(self.knobStroke, if animate then 0.3 else 0, {
			Color = theme.ElementStroke,
			Transparency = 0.9,
		})
	end
end

function Toggle:Set(value, silent)
	value = value == true
	local changed = value ~= self.value
	self.value = value
	self:Apply(true)
	if not silent then
		local ok, err = pcall(self.callback, value)
		if not ok then
			self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
		if changed then
			self.window:_scheduleSave()
		end
	end
end

function Toggle:Get()
	return self.value
end

function Toggle:Destroy()
	self.destroyed = true
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Toggle
