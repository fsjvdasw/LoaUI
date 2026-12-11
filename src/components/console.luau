local create = require("../utility/create")
local icons = require("../utility/icons")

local Console = {}
Console.__index = Console

function Console.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Console)
	self.window = window
	self.name = properties.Name or properties.name or "Console"
	self.lines = {}
	self.maxLines = properties.MaxLines or 200
	self.destroyed = false

	local frame = create.new("Frame", {
		Parent = parent,
		Name = self.name,
		BackgroundColor3 = theme.Field,
		BackgroundTransparency = theme.FieldTransparency,
		Size = UDim2.new(1, 0, 0, properties.Height or 178),
		BorderSizePixel = 0,
		ZIndex = 2,
	})
	create.corner(frame, theme.ElementCorner)
	create.stroke(frame, theme.ElementStroke, theme.ElementStrokeTransparency)
	self.frame = frame

	local header = create.new("Frame", {
		Parent = frame,
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 30),
	})
	self.header = header

	icons.image(header, properties.Icon or "terminal", {
		Size = UDim2.fromOffset(13, 13),
		Position = UDim2.new(0, 12, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Color = theme.TextMuted,
	})

	self.titleLabel = create.text(header, {
		Text = self.name,
		TextSize = 12,
		Font = theme.SemiboldFont,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(1, -80, 1, 0),
		Position = UDim2.new(0, 32, 0, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})

	local clear = create.new("TextButton", {
		Parent = header,
		Name = "Clear",
		BackgroundTransparency = 1,
		Text = "",
		Size = UDim2.fromOffset(22, 22),
		Position = UDim2.new(1, -8, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		AutoButtonColor = false,
	})
	local clearIcon = icons.image(clear, "trash-2", {
		Size = UDim2.fromOffset(13, 13),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Color = theme.TextDim,
	})
	window:Connect(clear.MouseEnter, function()
		if clearIcon then
			create.tween(clearIcon, 0.15, { ImageColor3 = theme.Text })
		end
	end)
	window:Connect(clear.MouseLeave, function()
		if clearIcon then
			create.tween(clearIcon, 0.15, { ImageColor3 = theme.TextDim })
		end
	end)
	window:Connect(clear.MouseButton1Click, function()
		self:Clear()
	end)

	create.new("Frame", {
		Parent = frame,
		Name = "HeaderDivider",
		BackgroundColor3 = theme.Divider,
		BackgroundTransparency = theme.DividerTransparency,
		Size = UDim2.new(1, -24, 0, 1),
		Position = UDim2.new(0, 12, 0, 30),
		BorderSizePixel = 0,
	})

	self.scroll = create.new("ScrollingFrame", {
		Parent = frame,
		Name = "Output",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, -20, 1, -42),
		Position = UDim2.fromOffset(10, 36),
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = theme.TextDim,
		ScrollBarImageTransparency = 0.5,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		ClipsDescendants = true,
	})
	create.new("UIListLayout", {
		Parent = self.scroll,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 2),
	})

	return self
end

function Console:Log(text, color)
	local theme = self.window.theme
	local stamp = "[" .. os.date("%H:%M:%S") .. "]"
	local line = create.new("Frame", {
		Parent = self.scroll,
		Name = "Line",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
		LayoutOrder = #self.lines + 1,
	})
	create.new("UIListLayout", {
		Parent = line,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})

	local label = create.text(line, {
		Text = stamp .. "  " .. tostring(text),
		TextSize = 11,
		Font = theme.MonoFont,
		TextColor3 = color or theme.TextMuted,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
	})

	table.insert(self.lines, line)
	if #self.lines > self.maxLines then
		local oldest = table.remove(self.lines, 1)
		if oldest then
			oldest:Destroy()
		end
	end

	local canvas = self.scroll.AbsoluteCanvasSize
	self.scroll.CanvasPosition = Vector2.new(0, math.max(canvas.Y - self.scroll.AbsoluteWindowSize.Y, 0))
	return label
end

function Console:Clear()
	for _, line in ipairs(self.lines) do
		if line.Parent then
			line:Destroy()
		end
	end
	self.lines = {}
end

function Console:SetTitle(text)
	self.name = text
	if self.titleLabel then
		self.titleLabel.Text = text
	end
end

function Console:Destroy()
	self.destroyed = true
	if self.frame then
		self.frame:Destroy()
	end
end

return Console
