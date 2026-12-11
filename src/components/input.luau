local create = require("../utility/create")
local row = require("../utility/row")

local Input = {}
Input.__index = Input

function Input.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Input)
	self.window = window
	self.name = properties.Name or properties.name or "Input"
	self.Flag = properties.Flag or self.name
	self.callback = properties.Callback or properties.callback or function() end
	self.destroyed = false

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 160,
	})
	self.row = built

	local field = create.new("Frame", {
		Parent = built.Control,
		Name = "Field",
		BackgroundColor3 = theme.Field,
		BackgroundTransparency = theme.FieldTransparency,
		Size = UDim2.new(1, 0, 0, 30),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
	})
	create.corner(field, UDim.new(0, 8))
	self.stroke = create.stroke(field, theme.ElementStroke, theme.FieldStrokeTransparency)

	self.box = create.new("TextBox", {
		Parent = field,
		Name = "TextBox",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, -16, 1, 0),
		Position = UDim2.fromOffset(8, 0),
		Text = properties.Value and tostring(properties.Value) or "",
		PlaceholderText = properties.Placeholder or "Type here",
		PlaceholderColor3 = theme.TextDim,
		TextSize = 12,
		Font = theme.Font,
		TextColor3 = theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ClearTextOnFocus = properties.ClearTextOnFocus == true,
		TextEditable = properties.ReadOnly ~= true,
	})

	window:Connect(self.box.Focused, function()
		create.tween(self.stroke, 0.2, { Color = theme.Accent, Transparency = 0.55 })
	end)

	window:Connect(self.box.FocusLost, function(enterPressed)
		create.tween(self.stroke, 0.2, {
			Color = theme.ElementStroke,
			Transparency = theme.FieldStrokeTransparency,
		})
		if enterPressed then
			local ok, err = pcall(self.callback, self.box.Text)
			if not ok then
				window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
			end
			window:_scheduleSave()
		end
	end)

	window:Connect(self.box:GetPropertyChangedSignal("Text"), function()
		if self.box.TextBounds.X >= self.box.AbsoluteSize.X - 8 then
			self.box.TextXAlignment = Enum.TextXAlignment.Right
		else
			self.box.TextXAlignment = Enum.TextXAlignment.Left
		end
	end)

	window:Register(self)
	return self
end

function Input:Set(text, silent)
	self.box.Text = tostring(text)
	if not silent then
		local ok, err = pcall(self.callback, self.box.Text)
		if not ok then
			self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
		self.window:_scheduleSave()
	end
end

function Input:Get()
	return self.box.Text
end

function Input:SetPlaceholder(text)
	self.box.PlaceholderText = text
end

function Input:Destroy()
	self.destroyed = true
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Input
