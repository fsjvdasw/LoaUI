local create = require("../utility/create")
local row = require("../utility/row")

local UserInputService = game:GetService("UserInputService")

local Slider = {}
Slider.__index = Slider

function Slider.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Slider)
	self.window = window
	self.name = properties.Name or properties.name or "Slider"
	self.Flag = properties.Flag or self.name
	self.callback = properties.Callback or properties.callback or function() end
	self.min = properties.Min or properties.min or 0
	self.max = properties.Max or properties.max or 100
	self.decimals = properties.Decimals or (properties.Step and 2 or 0)
	self.destroyed = false
	self.dragging = false
	self.value = properties.Value or self.min

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 62,
		Height = if properties.Description then 66 else 56,
	})
	self.row = built

	self.valueLabel = create.text(built.Control, {
		Name = "Value",
		Text = "0",
		TextSize = 13,
		Font = theme.SemiboldFont,
		TextColor3 = theme.Accent,
		TextXAlignment = Enum.TextXAlignment.Right,
		Size = UDim2.new(1, 0, 1, 0),
	})

	local track = create.new("Frame", {
		Parent = built.Frame,
		Name = "Track",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.88,
		Size = UDim2.new(1, -28, 0, 4),
		Position = UDim2.new(0, 14, 1, -15),
		BorderSizePixel = 0,
		ZIndex = 3,
	})
	create.corner(track, UDim.new(1, 0))
	self.track = track

	local fill = create.new("Frame", {
		Parent = track,
		Name = "Fill",
		BackgroundColor3 = theme.Accent,
		BackgroundTransparency = 0,
		Size = UDim2.new(0, 0, 1, 0),
		BorderSizePixel = 0,
	})
	create.corner(fill, UDim.new(1, 0))
	create.gradient(
		fill,
		create.sequence({ theme.AccentDeep, theme.Accent }),
		0,
		create.numberSequence({ 0.1, 0 })
	)
	self.fill = fill

	local knob = create.new("Frame", {
		Parent = track,
		Name = "Knob",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Size = UDim2.fromOffset(12, 12),
		Position = UDim2.new(0, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
		ZIndex = 4,
	})
	create.corner(knob, UDim.new(1, 0))
	create.stroke(knob, theme.Accent, 0.2)
	self.knob = knob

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

	local function applyFromInput(positionX)
		local width = track.AbsoluteSize.X
		if width <= 0 then
			return
		end
		local ratio = math.clamp((positionX - track.AbsolutePosition.X) / width, 0, 1)
		local raw = self.min + (self.max - self.min) * ratio
		local step = properties.Step
		if step and step > 0 then
			raw = math.floor(raw / step + 0.5) * step
		elseif self.decimals > 0 then
			local multiplier = 10 ^ self.decimals
			raw = math.floor(raw * multiplier + 0.5) / multiplier
		end
		self:Set(raw)
	end

	window:Connect(hitbox.InputBegan, function(input)
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		self.dragging = true
		applyFromInput(input.Position.X)
		create.tween(knob, 0.15, { Size = UDim2.fromOffset(14, 14) })
	end)

	window:Connect(UserInputService.InputChanged, function(input)
		if not self.dragging then
			return
		end
		if
			input.UserInputType ~= Enum.UserInputType.MouseMovement
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		applyFromInput(input.Position.X)
	end)

	window:Connect(UserInputService.InputEnded, function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			if self.dragging then
				self.dragging = false
				create.tween(knob, 0.2, { Size = UDim2.fromOffset(12, 12) })
			end
		end
	end)

	self:Apply()
	window:Register(self)
	return self
end

function Slider:Format(value)
	return string.format("%." .. tostring(self.decimals) .. "f", value)
end

function Slider:Apply()
	local ratio = if self.max ~= self.min then (self.value - self.min) / (self.max - self.min) else 0
	ratio = math.clamp(ratio, 0, 1)
	self.fill.Size = UDim2.new(ratio, 0, 1, 0)
	self.knob.Position = UDim2.new(ratio, 0, 0.5, 0)
	self.valueLabel.Text = self:Format(self.value)
end

function Slider:Set(value, silent)
	local numeric = tonumber(value)
	if not numeric then
		return
	end
	self.value = math.clamp(numeric, self.min, self.max)
	self:Apply()
	if not silent then
		local ok, err = pcall(self.callback, self.value)
		if not ok then
			self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
		self.window:_scheduleSave()
	end
end

function Slider:Get()
	return self.value
end

function Slider:Destroy()
	self.destroyed = true
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Slider
