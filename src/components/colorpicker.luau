local create = require("../utility/create")
local row = require("../utility/row")

local UserInputService = game:GetService("UserInputService")

local ColorPicker = {}
ColorPicker.__index = ColorPicker

local rainbow = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
	ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
	ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
	ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
	ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
})

function ColorPicker.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, ColorPicker)
	self.window = window
	self.name = properties.Name or properties.name or "Color"
	self.Flag = properties.Flag or self.name
	self.callback = properties.Callback or properties.callback or function() end
	self.color = properties.Value or theme.Accent
	self.h, self.s, self.v = Color3.toHSV(self.color)
	self.open = false
	self.dragging = nil
	self.destroyed = false

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 96,
	})
	self.row = built

	local field = create.new("TextButton", {
		Parent = built.Control,
		Name = "Field",
		BackgroundColor3 = theme.Field,
		BackgroundTransparency = theme.FieldTransparency,
		Size = UDim2.new(1, 0, 0, 30),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
	})
	create.corner(field, UDim.new(0, 8))
	self.stroke = create.stroke(field, theme.ElementStroke, theme.FieldStrokeTransparency)
	self.field = field

	self.chip = create.new("Frame", {
		Parent = field,
		Name = "Chip",
		BackgroundColor3 = self.color,
		Size = UDim2.fromOffset(16, 16),
		Position = UDim2.new(0, 7, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BorderSizePixel = 0,
	})
	create.corner(self.chip, UDim.new(0, 5))
	create.stroke(self.chip, theme.ElementStroke, 0.7)

	self.hexLabel = create.text(field, {
		Text = "#FFFFFF",
		TextSize = 10,
		Font = theme.MonoFont,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(1, -32, 1, 0),
		Position = UDim2.fromOffset(29, 0),
	})

	self.panel = create.new("Frame", {
		Parent = window.overlayLayer,
		Name = "ColorPicker",
		BackgroundColor3 = Color3.fromRGB(11, 13, 19),
		BackgroundTransparency = 0.03,
		Size = UDim2.fromOffset(190, 188),
		BorderSizePixel = 0,
		Visible = false,
		ClipsDescendants = true,
		ZIndex = 8,
	})
	create.corner(self.panel, UDim.new(0, 12))
	create.stroke(self.panel, theme.ElementStroke, 0.85)

	self.square = create.new("Frame", {
		Parent = self.panel,
		Name = "Saturation",
		BackgroundColor3 = Color3.fromHSV(self.h, 1, 1),
		Size = UDim2.fromOffset(162, 104),
		Position = UDim2.fromOffset(14, 14),
		BorderSizePixel = 0,
		ClipsDescendants = true,
	})
	create.corner(self.square, UDim.new(0, 8))

	local white = create.new("Frame", {
		Parent = self.square,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
	})
	create.gradient(white, ColorSequence.new(Color3.fromRGB(255, 255, 255)), 0, create.numberSequence({ 0, 1 }))

	local black = create.new("Frame", {
		Parent = self.square,
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
	})
	create.gradient(black, ColorSequence.new(Color3.fromRGB(0, 0, 0)), 90, create.numberSequence({ 1, 0 }))

	self.knob = create.new("Frame", {
		Parent = self.square,
		Name = "Knob",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Size = UDim2.fromOffset(10, 10),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
		ZIndex = 2,
	})
	create.corner(self.knob, UDim.new(1, 0))
	create.stroke(self.knob, Color3.fromRGB(0, 0, 0), 0.5, 1.5)

	self.hue = create.new("Frame", {
		Parent = self.panel,
		Name = "Hue",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Size = UDim2.fromOffset(162, 10),
		Position = UDim2.fromOffset(14, 128),
		BorderSizePixel = 0,
	})
	create.corner(self.hue, UDim.new(1, 0))
	create.gradient(self.hue, rainbow, 0)

	self.hueKnob = create.new("Frame", {
		Parent = self.hue,
		Name = "Knob",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		Size = UDim2.new(0, 4, 1, 4),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		BorderSizePixel = 0,
		ZIndex = 2,
	})
	create.corner(self.hueKnob, UDim.new(1, 0))
	create.stroke(self.hueKnob, Color3.fromRGB(0, 0, 0), 0.5)

	local hexField = create.new("Frame", {
		Parent = self.panel,
		Name = "HexField",
		BackgroundColor3 = theme.Field,
		BackgroundTransparency = theme.FieldTransparency,
		Size = UDim2.fromOffset(162, 26),
		Position = UDim2.fromOffset(14, 148),
		BorderSizePixel = 0,
	})
	create.corner(hexField, UDim.new(0, 7))
	create.stroke(hexField, theme.ElementStroke, theme.FieldStrokeTransparency)

	self.hexBox = create.new("TextBox", {
		Parent = hexField,
		Name = "Hex",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, -16, 1, 0),
		Position = UDim2.fromOffset(8, 0),
		Text = "#FFFFFF",
		TextSize = 11,
		Font = theme.MonoFont,
		TextColor3 = theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
	})

	local function apply(fromInput, kind)
		if kind == "sv" then
			local size = self.square.AbsoluteSize
			if size.X <= 0 or size.Y <= 0 then
				return
			end
			self.s = math.clamp((fromInput.X - self.square.AbsolutePosition.X) / size.X, 0, 1)
			self.v = 1 - math.clamp((fromInput.Y - self.square.AbsolutePosition.Y) / size.Y, 0, 1)
		elseif kind == "hue" then
			local size = self.hue.AbsoluteSize
			if size.X <= 0 then
				return
			end
			self.h = math.clamp((fromInput.X - self.hue.AbsolutePosition.X) / size.X, 0, 1)
		end
		self.color = Color3.fromHSV(self.h, self.s, self.v)
		self:Apply()
		local ok, err = pcall(self.callback, self.color)
		if not ok then
			window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
	end

	window:Connect(self.square.InputBegan, function(input)
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		self.dragging = "sv"
		apply(input.Position, "sv")
	end)

	window:Connect(self.hue.InputBegan, function(input)
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		self.dragging = "hue"
		apply(input.Position, "hue")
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
		apply(input.Position, self.dragging)
	end)

	window:Connect(UserInputService.InputEnded, function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			if self.dragging then
				self.dragging = nil
				window:_scheduleSave()
			end
		end
	end)

	window:Connect(self.hexBox.FocusLost, function()
		local ok, parsed = pcall(function()
			return Color3.fromHex(self.hexBox.Text)
		end)
		if ok and parsed then
			self:Set(parsed)
		else
			self.hexBox.Text = create.hex(self.color)
		end
	end)

	window:Connect(field.MouseButton1Click, function()
		self:Toggle()
	end)
	window:Connect(field.MouseEnter, function()
		if not self.open then
			create.tween(self.stroke, 0.18, { Transparency = 0.75 })
		end
	end)
	window:Connect(field.MouseLeave, function()
		if not self.open then
			create.tween(self.stroke, 0.18, { Transparency = theme.FieldStrokeTransparency })
		end
	end)

	self.scrim = nil
	self:Apply()
	window:Register(self)
	return self
end

function ColorPicker:Apply()
	self.square.BackgroundColor3 = Color3.fromHSV(self.h, 1, 1)
	self.knob.Position = UDim2.fromScale(self.s, 1 - self.v)
	self.hueKnob.Position = UDim2.new(self.h, 0, 0.5, 0)
	self.chip.BackgroundColor3 = self.color
	if not self.hexBox:IsFocused() then
		self.hexBox.Text = create.hex(self.color)
	end
	self.hexLabel.Text = create.hex(self.color)
end

function ColorPicker:Toggle()
	if self.open then
		self:Close()
	else
		self:Open()
	end
end

function ColorPicker:Open()
	if self.open or self.destroyed then
		return
	end
	local theme = self.window.theme
	if self.window.activePicker and self.window.activePicker ~= self then
		self.window.activePicker:Close()
	end
	self.window.activePicker = self
	self.open = true

	local fieldPosition = self.field.AbsolutePosition
	local fieldSize = self.field.AbsoluteSize
	local screen = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)

	local x = fieldPosition.X + fieldSize.X - 190
	local y = fieldPosition.Y + fieldSize.Y + 6
	if y + 188 > screen.Y - 12 then
		y = fieldPosition.Y - 194
	end
	x = math.clamp(x, 8, math.max(screen.X - 198, 8))
	y = math.max(y, 8)

	self.panel.Position = UDim2.fromOffset(x, y)
	self.panel.Visible = true

	self.scrim = create.new("TextButton", {
		Parent = self.window.overlayLayer,
		Name = "ColorScrim",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 7,
	})
	self.window:Connect(self.scrim.MouseButton1Click, function()
		self:Close()
	end)

	create.tween(self.stroke, 0.18, { Color = theme.Accent, Transparency = 0.5 })
end

function ColorPicker:Close()
	if not self.open then
		return
	end
	self.open = false
	self.dragging = nil
	if self.window.activePicker == self then
		self.window.activePicker = nil
	end
	self.panel.Visible = false
	if self.scrim then
		self.scrim:Destroy()
		self.scrim = nil
	end
	if self.stroke then
		create.tween(self.stroke, 0.18, {
			Color = self.window.theme.ElementStroke,
			Transparency = self.window.theme.FieldStrokeTransparency,
		})
	end
end

function ColorPicker:Set(color, silent)
	if typeof(color) ~= "Color3" then
		return
	end
	self.color = color
	self.h, self.s, self.v = Color3.toHSV(color)
	self:Apply()
	if not silent then
		local ok, err = pcall(self.callback, self.color)
		if not ok then
			self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
		self.window:_scheduleSave()
	end
end

function ColorPicker:Get()
	return self.color
end

function ColorPicker:Serialize()
	return create.hex(self.color)
end

function ColorPicker:Deserialize(value)
	local ok, parsed = pcall(function()
		return Color3.fromHex(tostring(value))
	end)
	if ok and parsed then
		self:Set(parsed)
	end
end

function ColorPicker:Destroy()
	self.destroyed = true
	self:Close()
	if self.panel then
		self.panel:Destroy()
	end
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return ColorPicker
