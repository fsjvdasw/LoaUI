local create = require("../utility/create")
local row = require("../utility/row")

local UserInputService = game:GetService("UserInputService")

local Keybind = {}
Keybind.__index = Keybind

function Keybind.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Keybind)
	self.window = window
	self.name = properties.Name or properties.name or "Keybind"
	self.Flag = properties.Flag or self.name
	self.callback = properties.Callback or properties.callback or function() end
	self.key = properties.Default or properties.Value or Enum.KeyCode.Unknown
	self.listening = false
	self.destroyed = false

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 132,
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

	self.label = create.text(field, {
		Text = "None",
		TextSize = 12,
		Font = theme.SemiboldFont,
		TextColor3 = theme.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Center,
		Size = UDim2.fromScale(1, 1),
	})

	window:Connect(field.MouseButton1Click, function()
		self.listening = not self.listening
		self:Apply()
	end)

	window:Connect(field.MouseEnter, function()
		if not self.listening then
			create.tween(self.stroke, 0.18, { Transparency = 0.75 })
		end
	end)
	window:Connect(field.MouseLeave, function()
		if not self.listening then
			create.tween(self.stroke, 0.18, { Transparency = theme.FieldStrokeTransparency })
		end
	end)

	self.connection = UserInputService.InputBegan:Connect(function(input, processed)
		if self.destroyed or processed then
			return
		end
		if UserInputService:GetFocusedTextBox() then
			return
		end
		local key = input.KeyCode
		if key == Enum.KeyCode.Unknown then
			return
		end
		if self.listening then
			if key == Enum.KeyCode.Escape then
				self.listening = false
				self:Apply()
				return
			end
			self.key = key
			self.listening = false
			self:Apply()
			local ok, err = pcall(self.callback, key)
			if not ok then
				window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
			end
			window:_scheduleSave()
			return
		end
		if key == self.key and self.key ~= Enum.KeyCode.Unknown then
			local ok, err = pcall(self.callback, key)
			if not ok then
				window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
			end
			create.tween(self.label, 0.1, { TextColor3 = theme.Accent })
			task.delay(0.18, function()
				if not self.destroyed then
					create.tween(self.label, 0.25, { TextColor3 = theme.Text })
				end
			end)
		end
	end)

	self:Apply()
	window:Register(self)
	return self
end

function Keybind:Apply()
	local theme = self.window.theme
	if self.listening then
		self.label.Text = "Press a key"
		self.label.TextColor3 = theme.Accent
		create.tween(self.stroke, 0.2, { Color = theme.Accent, Transparency = 0.55 })
		return
	end
	self.label.Text = if self.key ~= Enum.KeyCode.Unknown then self.key.Name else "None"
	self.label.TextColor3 = if self.key ~= Enum.KeyCode.Unknown then theme.Text else theme.TextMuted
	create.tween(self.stroke, 0.2, {
		Color = theme.ElementStroke,
		Transparency = theme.FieldStrokeTransparency,
	})
end

function Keybind:Set(key, silent)
	self.key = key or Enum.KeyCode.Unknown
	self.listening = false
	self:Apply()
	if not silent then
		local ok, err = pcall(self.callback, self.key)
		if not ok then
			self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
		self.window:_scheduleSave()
	end
end

function Keybind:Get()
	return self.key
end

function Keybind:Serialize()
	return if self.key ~= Enum.KeyCode.Unknown then self.key.Name else nil
end

function Keybind:Deserialize(value)
	local ok, key = pcall(function()
		return Enum.KeyCode[value]
	end)
	if ok and key then
		self:Set(key)
	end
end

function Keybind:Destroy()
	self.destroyed = true
	if self.connection then
		self.connection:Disconnect()
	end
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Keybind
