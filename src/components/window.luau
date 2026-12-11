local create = require("../utility/create")
local icons = require("../utility/icons")
local saving = require("../utility/saving")
local notification = require("./notification")
local popup = require("./popup")
local toast = require("./toast")
local tabModule = require("./tab")

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Window = {}
Window.__index = Window

local function guiContainer()
	local getGui = gethui
	if type(getGui) == "function" then
		local ok, container = pcall(getGui)
		if ok and container then
			return container
		end
	end
	local coreGui = game:GetService("CoreGui")
	local allowed = pcall(function()
		local probe = Instance.new("Folder")
		probe.Parent = coreGui
		probe:Destroy()
	end)
	if allowed then
		return coreGui
	end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

function Window.new(library, properties)
	properties = properties or {}

	local self = setmetatable({}, Window)
	self.library = library
	self.theme = properties.Theme or library.theme
	self.properties = properties
	self.title = properties.Title or properties.title or "Liquid"
	self.subtitle = properties.Subtitle or properties.subtitle or ""
	self.icon = properties.Icon or properties.icon or "droplets"
	self.size = properties.Size or self.theme.WindowSize
	self.configName = properties.ConfigName or "config"
	self.autoSave = properties.AutoSave ~= false
	self.toggleKey = properties.ToggleKey
	self.tabs = {}
	self.controls = {}
	self.connections = {}
	self.notifications = {}
	self.toasts = {}
	self.notificationOrder = 0
	self.visible = false
	self.minimized = false
	self.destroyed = false
	self.saveToken = 0

	self:_createGui()
	self:_buildBody()
	self:_buildHeader()
	self:_buildSidebar()
	self:_buildContent()
	self:_bindInput()
	self:_intro()

	if properties.Welcome ~= false then
		task.delay(properties.WelcomeDelay or 0.85, function()
			if self.destroyed or not self.visible then
				return
			end
			local player = Players.LocalPlayer
			local displayName = player.DisplayName
			local subtitle = properties.WelcomeText or "Welcome to"
			self:Toast({
				Avatar = if properties.WelcomeAvatar == false then nil else player.UserId,
				Title = displayName,
				Subtitle = subtitle .. " " .. self.title,
				Duration = properties.WelcomeDuration or 6,
			})
		end)
	end

	return self
end

function Window:_createGui()
	local container = guiContainer()
	self.screenGui = create.new("ScreenGui", {
		Name = "Liquid_" .. tostring(math.random(100000, 999999)),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 500,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		ClipToDeviceSafeArea = false,
	})
	self.screenGui.Parent = container

	self.overlayLayer = create.new("Frame", {
		Parent = self.screenGui,
		Name = "Overlay",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 50,
		Active = false,
	})

	self.notificationContainer = create.new("Frame", {
		Parent = self.screenGui,
		Name = "Notifications",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(320, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.new(1, -16, 0, 16),
		AnchorPoint = Vector2.new(1, 0),
		ZIndex = 80,
	})
	create.new("UIListLayout", {
		Parent = self.notificationContainer,
		FillDirection = Enum.FillDirection.Vertical,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
	})

	self.toastContainer = create.new("Frame", {
		Parent = self.screenGui,
		Name = "Toasts",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 180),
		Position = UDim2.fromOffset(0, 0),
		ZIndex = 75,
	})

	self.holder = create.new("Frame", {
		Parent = self.screenGui,
		Name = "Window",
		BackgroundTransparency = 1,
		Size = self.size,
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		ZIndex = 1,
	})

	self.shadow = create.shadow(self.holder, 74, 1)
	self.shadow.ZIndex = 1

	self.body = create.new("CanvasGroup", {
		Parent = self.holder,
		Name = "Body",
		BackgroundColor3 = Color3.fromRGB(8, 9, 14),
		BackgroundTransparency = self.theme.WindowTransparency,
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 2,
	})
	create.corner(self.body, self.theme.WindowCorner)
	create.gradient(self.body, self.theme.Background, self.theme.BackgroundRotation)

	self.rim = create.stroke(self.body, Color3.fromRGB(255, 255, 255), 0, 1)
	create.gradient(
		self.rim,
		ColorSequence.new(Color3.fromRGB(255, 255, 255)),
		120,
		create.numberSequence({ 0.62, 0.9, 0.74 })
	)

	local glass = create.new("Frame", {
		Parent = self.body,
		Name = "Glass",
		BackgroundColor3 = self.theme.Glass,
		BackgroundTransparency = 0,
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
		ZIndex = 0,
	})
	create.gradient(glass, self.theme.GlassGradient, 135, self.theme.GlassGradientTransparency)

	local sheen = create.new("Frame", {
		Parent = self.body,
		Name = "Sheen",
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0,
		Size = UDim2.new(1, -44, 0, 1),
		Position = UDim2.new(0, 22, 0, 1),
		BorderSizePixel = 0,
		ZIndex = 0,
	})
	create.gradient(
		sheen,
		ColorSequence.new(Color3.fromRGB(255, 255, 255)),
		0,
		create.numberSequence({ 1, 0.55, 1 })
	)
end

function Window:_buildBody()
	self.header = create.new("Frame", {
		Parent = self.body,
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, self.theme.HeaderHeight),
		ZIndex = 4,
	})

	self.headerDivider = create.new("Frame", {
		Parent = self.body,
		Name = "HeaderDivider",
		BackgroundColor3 = self.theme.Divider,
		BackgroundTransparency = self.theme.DividerTransparency,
		Size = UDim2.new(1, -32, 0, 1),
		Position = UDim2.new(0, 16, 0, self.theme.HeaderHeight),
		BorderSizePixel = 0,
		ZIndex = 4,
	})
end

function Window:_buildHeader()
	local theme = self.theme

	local logo = create.new("Frame", {
		Parent = self.header,
		Name = "Logo",
		BackgroundColor3 = theme.Accent,
		BackgroundTransparency = 0.86,
		Size = UDim2.fromOffset(30, 30),
		Position = UDim2.new(0, 16, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BorderSizePixel = 0,
		ZIndex = 5,
	})
	create.corner(logo, UDim.new(0, 9))
	create.stroke(logo, theme.Accent, 0.72)
	icons.image(logo, self.icon, {
		Size = UDim2.fromOffset(16, 16),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Color = theme.Accent,
	})

	create.text(self.header, {
		Name = "Title",
		Text = self.title,
		TextSize = 14,
		Font = theme.SemiboldFont,
		TextColor3 = theme.Text,
		Size = UDim2.new(0.5, 0, 0, 17),
		Position = UDim2.new(0, 56, 0.5, -8),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 5,
	})

	self.subtitleLabel = create.text(self.header, {
		Name = "Subtitle",
		Text = self.subtitle,
		TextSize = 11,
		Font = theme.Font,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(0.5, 0, 0, 14),
		Position = UDim2.new(0, 56, 0.5, 9),
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 5,
	})

	self.buttons = {}

	local function addButton(name, iconName, offset, callback)
		local button = create.new("TextButton", {
			Parent = self.header,
			Name = name,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0.97,
			Size = UDim2.fromOffset(26, 26),
			Position = UDim2.new(1, offset, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 6,
		})
		create.corner(button, UDim.new(0, 8))
		local buttonStroke = create.stroke(button, theme.ElementStroke, 0.94)
		local tint = icons.image(button, iconName, {
			Size = UDim2.fromOffset(13, 13),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Color = theme.TextMuted,
		})
		self:Connect(button.MouseEnter, function()
			create.tween(button, 0.18, { BackgroundTransparency = 0.88 })
			create.tween(buttonStroke, 0.18, { Transparency = 0.8 })
			create.tween(tint, 0.18, { ImageColor3 = theme.Text })
		end)
		self:Connect(button.MouseLeave, function()
			create.tween(button, 0.18, { BackgroundTransparency = 0.97 })
			create.tween(buttonStroke, 0.18, { Transparency = 0.94 })
			create.tween(tint, 0.18, { ImageColor3 = theme.TextMuted })
		end)
		self:Connect(button.MouseButton1Click, callback)
		table.insert(self.buttons, button)
		return button
	end

	addButton("Minimize", "minus", -46, function()
		self:SetMinimized(not self.minimized)
	end)
	addButton("Close", "x", -14, function()
		self:SetVisible(false)
	end)

	self:Connect(self.header.InputBegan, function(input)
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		local target = input.Target
		if target then
			for _, button in ipairs(self.buttons) do
				if target == button or target:IsDescendantOf(button) then
					return
				end
			end
		end
		self.dragging = true
		self.dragStart = input.Position
		self.dragOrigin = self.holder.Position
		self:Connect(input.Changed, function()
			if input.UserInputState == Enum.UserInputState.End then
				self.dragging = false
			end
		end)
	end)

	self:Connect(UserInputService.InputChanged, function(input)
		if not self.dragging or not self.dragStart or not self.dragOrigin then
			return
		end
		if
			input.UserInputType ~= Enum.UserInputType.MouseMovement
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end
		local delta = input.Position - self.dragStart
		self.holder.Position = UDim2.new(
			self.dragOrigin.X.Scale,
			self.dragOrigin.X.Offset + delta.X,
			self.dragOrigin.Y.Scale,
			self.dragOrigin.Y.Offset + delta.Y
		)
	end)
end

function Window:_buildSidebar()
	local theme = self.theme

	self.sidebar = create.new("Frame", {
		Parent = self.body,
		Name = "Sidebar",
		BackgroundTransparency = 1,
		Size = UDim2.new(0, theme.SidebarWidth, 1, -theme.HeaderHeight),
		Position = UDim2.new(0, 0, 0, theme.HeaderHeight),
		ZIndex = 3,
	})

	self.sidebarDivider = create.new("Frame", {
		Parent = self.body,
		Name = "SidebarDivider",
		BackgroundColor3 = theme.Divider,
		BackgroundTransparency = theme.DividerTransparency,
		Size = UDim2.new(0, 1, 1, -theme.HeaderHeight - 24),
		Position = UDim2.new(0, theme.SidebarWidth, 0, theme.HeaderHeight + 12),
		BorderSizePixel = 0,
		ZIndex = 3,
	})

	self.tabScroll = create.new("ScrollingFrame", {
		Parent = self.sidebar,
		Name = "Tabs",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, -14, 1, -30),
		Position = UDim2.fromOffset(8, 12),
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = theme.TextDim,
		ScrollBarImageTransparency = 0.5,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		ZIndex = 3,
	})
	create.new("UIListLayout", {
		Parent = self.tabScroll,
		FillDirection = Enum.FillDirection.Vertical,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 5),
	})
	create.padding(self.tabScroll, 0, 4, 8, 0)

	create.text(self.sidebar, {
		Name = "Footer",
		Text = self.title .. "  " .. self.library.Version,
		TextSize = 10,
		Font = theme.Font,
		TextColor3 = theme.TextDim,
		TextXAlignment = Enum.TextXAlignment.Center,
		Size = UDim2.new(1, -14, 0, 14),
		Position = UDim2.new(0, 8, 1, -22),
		ZIndex = 3,
	})
end

function Window:_buildContent()
	self.content = create.new("Frame", {
		Parent = self.body,
		Name = "Content",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -self.theme.SidebarWidth, 1, -self.theme.HeaderHeight),
		Position = UDim2.new(0, self.theme.SidebarWidth, 0, self.theme.HeaderHeight),
		ClipsDescendants = true,
		ZIndex = 3,
	})
end

function Window:_bindInput()
	self:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end
		if not self.toggleKey or input.KeyCode ~= self.toggleKey then
			return
		end
		local focused = UserInputService:GetFocusedTextBox()
		if focused then
			return
		end
		self:SetVisible(not self.visible)
	end)
end

function Window:_intro()
	self.holder.Visible = true
	self.holder.Size = UDim2.fromOffset(self.size.X.Offset - 26, self.size.Y.Offset - 18)
	self.body.GroupTransparency = 1
	self.visible = true
	create.tween(self.body, 0.55, { GroupTransparency = 0 }, Enum.EasingStyle.Quint)
	create.tween(self.holder, 0.6, { Size = self.size }, Enum.EasingStyle.Exponential)
	create.tween(self.shadow, 0.6, { ImageTransparency = 0.4 }, Enum.EasingStyle.Quint)
end

function Window:Connect(signal, callback)
	local connection = signal:Connect(callback)
	table.insert(self.connections, connection)
	return connection
end

function Window:NextNotificationOrder()
	self.notificationOrder += 1
	return self.notificationOrder
end

function Window:CreateTab(properties)
	if type(properties) == "string" then
		properties = { Name = properties }
	end
	properties = properties or {}
	local tab = tabModule.new(self, properties)
	table.insert(self.tabs, tab)
	if #self.tabs == 1 then
		self:SelectTab(tab)
	end
	return tab
end

function Window:SelectTab(target)
	for _, tab in ipairs(self.tabs) do
		local selected = tab == target
		tab.selected = selected
		tab.page.Visible = selected
		tab:UpdateAppearance()
	end
	if target and target.page then
		target.page.CanvasPosition = Vector2.new(0, 0)
	end
end

function Window:GetTab(name)
	for _, tab in ipairs(self.tabs) do
		if tab.name == name then
			return tab
		end
	end
	return nil
end

function Window:SetToggleKey(key)
	self.toggleKey = key
end

function Window:SetVisible(value)
	if self.destroyed then
		return
	end
	value = if value == nil then not self.visible else value
	if value == self.visible then
		return
	end
	self.visible = value

	local target = if self.minimized
		then UDim2.fromOffset(232, self.theme.HeaderHeight)
		else self.size

	self.holder.Visible = true
	if value then
		self.holder.Size = UDim2.fromOffset(target.X.Offset - 18, target.Y.Offset - 12)
		self.body.GroupTransparency = 1
		create.tween(self.body, 0.4, { GroupTransparency = 0 }, Enum.EasingStyle.Quint)
		create.tween(self.holder, 0.45, { Size = target }, Enum.EasingStyle.Exponential)
	else
		create.tween(self.body, 0.25, { GroupTransparency = 1 }, Enum.EasingStyle.Quart)
		create.tween(self.holder, 0.3, {
			Size = UDim2.fromOffset(target.X.Offset - 18, target.Y.Offset - 12),
		}, Enum.EasingStyle.Quint)
		task.delay(0.32, function()
			if not self.visible and not self.destroyed then
				self.holder.Visible = false
			end
		end)
	end
end

function Window:Toggle()
	self:SetVisible(not self.visible)
end

function Window:SetMinimized(value)
	if self.destroyed then
		return
	end
	value = if value == nil then not self.minimized else value
	if value == self.minimized then
		return
	end
	self.minimized = value

	self.sidebar.Visible = not value
	self.sidebarDivider.Visible = not value
	self.headerDivider.Visible = not value
	self.content.Visible = not value

	local target = if value then UDim2.fromOffset(232, self.theme.HeaderHeight) else self.size
	create.tween(self.holder, 0.45, { Size = target }, Enum.EasingStyle.Exponential)
end

function Window:Notify(properties)
	return notification.new(self, properties)
end

function Window:Toast(properties)
	return toast.new(self, properties)
end

function Window:Popup(properties)
	return popup.new(self, properties)
end

function Window:Register(control)
	table.insert(self.controls, control)
	if self.autoSave and type(writefile) == "function" then
		self:_scheduleSave()
	end
	return control
end

function Window:_scheduleSave()
	self.saveToken += 1
	local token = self.saveToken
	task.delay(2, function()
		if self.destroyed or token ~= self.saveToken or not self.autoSave then
			return
		end
		saving.save(self, self.configName)
	end)
end

function Window:Save(name)
	return saving.save(self, name or self.configName)
end

function Window:Load(name)
	return saving.load(self, name or self.configName)
end

function Window:Delete(name)
	return saving.delete(name or self.configName)
end

function Window:GetConfigs()
	return saving.list()
end

function Window:SetAutoSave(value)
	self.autoSave = value
end

function Window:Destroy()
	if self.destroyed then
		return
	end
	self.destroyed = true
	for _, connection in ipairs(self.connections) do
		pcall(function()
			connection:Disconnect()
		end)
	end
	self.connections = {}
	if self.screenGui then
		self.screenGui:Destroy()
	end
end

return Window
