local create = require("../utility/create")
local icons = require("../utility/icons")

local Notification = {}
Notification.__index = Notification

local typeIcons = {
	info = "info",
	success = "circle-check",
	warning = "triangle-alert",
	error = "circle-x",
	loading = "loader",
}

local maxAlive = 4

function Notification.new(window, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Notification)
	self.window = window
	self.theme = theme
	self.title = properties.Title or properties.title or "Notification"
	self.content = properties.Content or properties.content or ""
	self.type = properties.Type or properties.type or "info"
	self.icon = properties.Icon or properties.icon or typeIcons[self.type] or "bell"
	self.closed = false
	self.hovered = false

	local accent = properties.Color or theme[({ info = "Info", success = "Success", warning = "Warning", error = "Error" })[self.type] or "Info"]
	if self.type == "error" then
		accent = properties.Color or theme.Error
	end

	local duration = properties.Duration or properties.duration
	if duration == nil then
		duration = math.clamp(3 + #self.content * 0.035, 3, 9)
	end
	self.duration = duration

	self.item = create.new("Frame", {
		Parent = window.notificationContainer,
		Name = "Notification",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
		LayoutOrder = window:NextNotificationOrder(),
	})

	self.card = create.new("CanvasGroup", {
		Parent = self.item,
		Name = "Card",
		BackgroundColor3 = theme.Glass,
		BackgroundTransparency = 0,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 56, 0, 0),
		GroupTransparency = 1,
	})
	create.corner(self.card, UDim.new(0, 14))
	create.gradient(self.card, theme.GlassGradient, 135, theme.GlassGradientTransparency)
	self.stroke = create.stroke(self.card, theme.ElementStroke, 1)
	create.padding(self.card, 13, 14, 13, 13)

	local layout = create.new("UIListLayout", {
		Parent = self.card,
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Top,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 12),
	})
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Left

	local badge = create.new("Frame", {
		Parent = self.card,
		BackgroundColor3 = accent,
		BackgroundTransparency = 0.86,
		Size = UDim2.fromOffset(30, 30),
		BorderSizePixel = 0,
		LayoutOrder = 1,
	})
	create.corner(badge, UDim.new(1, 0))
	create.stroke(badge, accent, 0.82)
	icons.image(badge, self.icon, {
		Size = UDim2.fromOffset(15, 15),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Color = accent,
	})

	local column = create.new("Frame", {
		Parent = self.card,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -42, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
		LayoutOrder = 2,
	})
	create.new("UIListLayout", {
		Parent = column,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 3),
	})

	self.titleLabel = create.text(column, {
		Name = "Title",
		Text = self.title,
		TextSize = 13,
		Font = theme.SemiboldFont,
		TextColor3 = theme.Text,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		LayoutOrder = 1,
	})

	if self.content ~= "" then
		create.text(column, {
			Name = "Content",
			Text = self.content,
			TextSize = 12,
			Font = theme.Font,
			TextColor3 = theme.TextMuted,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true,
			TextTransparency = 0.15,
			LayoutOrder = 2,
		})
	end

	create.corner(self.item, UDim.new(0, 14))

	window:Connect(self.item.MouseEnter, function()
		self.hovered = true
	end)
	window:Connect(self.item.MouseLeave, function()
		self.hovered = false
	end)
	window:Connect(self.item.InputBegan, function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			self:Close()
		end
	end)

	table.insert(window.notifications, self)
	while #window.notifications > maxAlive do
		local oldest = table.remove(window.notifications, 1)
		if oldest and oldest ~= self then
			oldest:Close()
		end
	end

	task.spawn(function()
		create.tween(self.card, 0.5, { GroupTransparency = 0 }, Enum.EasingStyle.Exponential)
		create.tween(self.card, 0.55, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Exponential)
		create.tween(self.stroke, 0.4, { Transparency = theme.ElementStrokeTransparency })
	end)

	task.spawn(function()
		local elapsed = 0
		while elapsed < self.duration and not self.closed and self.item.Parent do
			local delta = task.wait(0.05)
			if not self.hovered then
				elapsed += delta
			end
		end
		self:Close()
	end)

	return self
end

function Notification:Close()
	if self.closed then
		return
	end
	self.closed = true

	for index, current in ipairs(self.window.notifications) do
		if current == self then
			table.remove(self.window.notifications, index)
			break
		end
	end

	if not self.item.Parent then
		return
	end

	create.tween(self.card, 0.3, { GroupTransparency = 1 }, Enum.EasingStyle.Quart)
	create.tween(self.stroke, 0.2, { Transparency = 1 })
	local move = create.tween(self.card, 0.32, { Position = UDim2.new(0, 56, 0, 0) }, Enum.EasingStyle.Quart)
	move.Completed:Wait()
	if self.item.Parent then
		self.item:Destroy()
	end
end

return Notification
