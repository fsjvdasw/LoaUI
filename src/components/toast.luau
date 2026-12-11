local create = require("../utility/create")
local icons = require("../utility/icons")

local Toast = {}
Toast.__index = Toast

local maxAlive = 3

local function avatarImage(userId)
	if type(userId) ~= "number" then
		return nil
	end
	return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=420&h=420", userId)
end

function Toast.new(window, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Toast)
	self.window = window
	self.closed = false
	self.hovered = false

	local hasAvatar = properties.Avatar ~= nil or properties.UserId ~= nil
	local userId = properties.Avatar or properties.UserId

	self.pill = create.new("CanvasGroup", {
		Parent = window.toastContainer,
		Name = "Toast",
		BackgroundColor3 = theme.Glass,
		BackgroundTransparency = 0,
		Size = UDim2.new(0, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		Position = UDim2.new(0.5, 0, 0, -84),
		AnchorPoint = Vector2.new(0.5, 0),
		BorderSizePixel = 0,
		GroupTransparency = 1,
		ZIndex = 2,
	})
	create.corner(self.pill, UDim.new(1, 0))
	create.gradient(self.pill, theme.GlassGradient, 120, theme.GlassGradientTransparency)
	self.stroke = create.stroke(self.pill, theme.ElementStroke, 1)
	create.padding(self.pill, 11, if hasAvatar then 22 else 20, 11, if hasAvatar then 11 else 20)

	local layout = create.new("UIListLayout", {
		Parent = self.pill,
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 12),
	})
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

	if hasAvatar then
		local holder = create.new("Frame", {
			Parent = self.pill,
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(34, 34),
			LayoutOrder = 1,
		})
		self.avatar = create.new("ImageLabel", {
			Parent = holder,
			Name = "Avatar",
			BackgroundColor3 = theme.Surface,
			BackgroundTransparency = 0.2,
			Image = avatarImage(userId) or "",
			BorderSizePixel = 0,
			Size = UDim2.fromOffset(34, 34),
			ImageTransparency = 1,
		})
		create.corner(self.avatar, UDim.new(1, 0))
		local avatarStroke = create.stroke(self.avatar, theme.Accent, 0.65, 1.5)
		self.avatarStroke = avatarStroke
	elseif properties.Icon then
		local badge = create.new("Frame", {
			Parent = self.pill,
			BackgroundColor3 = theme.Accent,
			BackgroundTransparency = 0.86,
			Size = UDim2.fromOffset(28, 28),
			LayoutOrder = 1,
		})
		create.corner(badge, UDim.new(1, 0))
		icons.image(badge, properties.Icon, {
			Size = UDim2.fromOffset(14, 14),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Color = theme.Accent,
		})
	end

	local column = create.new("Frame", {
		Parent = self.pill,
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY,
		LayoutOrder = 2,
	})
	create.new("UIListLayout", {
		Parent = column,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 1),
	})

	self.titleLabel = create.text(column, {
		Name = "Title",
		Text = properties.Title or "Welcome",
		TextSize = 14,
		Font = theme.SemiboldFont,
		TextColor3 = theme.Text,
		Size = UDim2.fromOffset(0, 17),
		AutomaticSize = true,
		LayoutOrder = 1,
	})

	self.subtitleLabel = create.text(column, {
		Name = "Subtitle",
		Text = properties.Subtitle or "",
		TextSize = 11,
		Font = theme.Font,
		TextColor3 = theme.TextMuted,
		Size = UDim2.fromOffset(0, 14),
		AutomaticSize = true,
		LayoutOrder = 2,
	})

	window:Connect(self.pill.MouseEnter, function()
		self.hovered = true
	end)
	window:Connect(self.pill.MouseLeave, function()
		self.hovered = false
	end)
	window:Connect(self.pill.InputBegan, function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			self:Close()
		end
	end)

	table.insert(window.toasts, self)
	while #window.toasts > maxAlive do
		local oldest = table.remove(window.toasts, 1)
		if oldest and oldest ~= self then
			oldest:Close()
		end
	end

	task.spawn(function()
		create.tween(self.pill, 0.5, { GroupTransparency = 0 }, Enum.EasingStyle.Exponential)
		create.tween(self.pill, 0.65, { Position = UDim2.new(0.5, 0, 0, 20) }, Enum.EasingStyle.Exponential)
		create.tween(self.stroke, 0.4, { Transparency = theme.ElementStrokeTransparency })
		if self.avatar then
			create.tween(self.avatar, 0.4, { ImageTransparency = 0 }, Enum.EasingStyle.Quart, nil, 0.08)
		end
	end)

	task.spawn(function()
		local duration = properties.Duration or 6
		local elapsed = 0
		while elapsed < duration and not self.closed and self.pill.Parent do
			local delta = task.wait(0.05)
			if not self.hovered then
				elapsed += delta
			end
		end
		self:Close()
	end)

	return self
end

function Toast:Close()
	if self.closed then
		return
	end
	self.closed = true

	for index, current in ipairs(self.window.toasts) do
		if current == self then
			table.remove(self.window.toasts, index)
			break
		end
	end

	if not self.pill.Parent then
		return
	end

	create.tween(self.pill, 0.28, { GroupTransparency = 1 }, Enum.EasingStyle.Quart)
	create.tween(self.stroke, 0.2, { Transparency = 1 })
	create.tween(self.pill, 0.42, { Position = UDim2.new(0.5, 0, 0, -84) }, Enum.EasingStyle.Exponential)
	task.delay(0.45, function()
		if self.pill.Parent then
			self.pill:Destroy()
		end
	end)
end

return Toast
