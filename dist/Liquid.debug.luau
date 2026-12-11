local __m2 = (function()
local icons = {}

icons.url = "https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"

local library = nil
local attempted = false
local cache = {}

local function loadLibrary()
	if attempted then
		return library
	end
	attempted = true
	local ok, result = pcall(function()
		local loader = loadstring
		if type(loader) ~= "function" or type(game.HttpGetAsync) ~= "function" then
			return nil
		end
		return loader(game:HttpGetAsync(icons.url))()
	end)
	if ok and type(result) == "table" then
		library = result
		pcall(function()
			library.SetIconsType("lucide")
		end)
	end
	return library
end

function icons.setType(iconType)
	local current = loadLibrary()
	if current then
		pcall(function()
			current.SetIconsType(iconType)
		end)
		cache = {}
	end
end

function icons.ready()
	return loadLibrary() ~= nil
end

function icons.get(name)
	if type(name) ~= "string" or name == "" then
		return nil
	end
	if cache[name] then
		return cache[name]
	end
	local current = loadLibrary()
	if not current then
		return nil
	end
	local ok, asset = pcall(function()
		return current.GetIcon(name)
	end)
	if ok and type(asset) == "string" and asset ~= "" then
		cache[name] = asset
		return asset
	end
	return nil
end

function icons.image(parent, name, props)
	props = props or {}
	local asset = icons.get(name)
	local label = Instance.new("ImageLabel")
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.Image = asset or ""
	label.ImageTransparency = if asset then (props.Transparency or 0) else 1
	label.Size = props.Size or UDim2.fromOffset(16, 16)
	label.Position = props.Position
	label.AnchorPoint = props.AnchorPoint
	label.ImageColor3 = props.Color or Color3.fromRGB(255, 255, 255)
	label.ZIndex = props.ZIndex
	label.Name = props.Name or "Icon"
	label.Visible = asset ~= nil
	label.ScaleType = Enum.ScaleType.Fit
	label.Parent = parent
	return label
end

return icons

end)()
local __m3 = (function()
local HttpService = game:GetService("HttpService")

local saving = {}

saving.root = "Liquid"

local function available()
	return type(writefile) == "function"
		and type(readfile) == "function"
		and type(isfile) == "function"
		and type(makefolder) == "function"
end

function saving.ready()
	return available()
end

local function placeFolder()
	return saving.root .. "/" .. tostring(game.PlaceId)
end

local function configPath(name)
	return placeFolder() .. "/" .. tostring(name) .. ".json"
end

local function ensureFolder()
	if not available() then
		return
	end
	pcall(function()
		if type(isfolder) == "function" and not isfolder(saving.root) then
			makefolder(saving.root)
		end
	end)
	pcall(function()
		if type(isfolder) == "function" and not isfolder(placeFolder()) then
			makefolder(placeFolder())
		end
	end)
end

function saving.save(window, name)
	if not available() then
		return false, "executor does not support file saving"
	end
	name = name or window.configName or "default"
	ensureFolder()

	local data = {}
	for _, control in ipairs(window.controls) do
		if control.Flag and control.Flag ~= "" then
			local ok, value = pcall(function()
				if control.Serialize then
					return control:Serialize()
				end
				return control:Get()
			end)
			if ok then
				data[control.Flag] = value
			end
		end
	end

	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(data)
	end)
	if not ok then
		return false, "could not encode config"
	end

	local written = pcall(function()
		writefile(configPath(name), encoded)
	end)
	if not written then
		return false, "could not write config"
	end
	return true, name
end

function saving.load(window, name)
	if not available() then
		return false, "executor does not support file reading"
	end
	name = name or window.configName or "default"
	if type(isfile) == "function" and not isfile(configPath(name)) then
		return false, "config not found"
	end

	local ok, raw = pcall(function()
		return readfile(configPath(name))
	end)
	if not ok or type(raw) ~= "string" then
		return false, "could not read config"
	end

	local decoded, data = pcall(function()
		return HttpService:JSONDecode(raw)
	end)
	if not decoded or type(data) ~= "table" then
		return false, "config is not valid"
	end

	for _, control in ipairs(window.controls) do
		local value = control.Flag and data[control.Flag]
		if value ~= nil then
			task.spawn(function()
				local applied = pcall(function()
					if control.Deserialize then
						control:Deserialize(value)
					else
						control:Set(value)
					end
				end)
				if not applied and window.Notify then
					window:Notify({
						Title = "Config",
						Content = tostring(control.Flag) .. " could not be loaded",
						Type = "error",
					})
				end
			end)
		end
	end

	return true, name
end

function saving.delete(name)
	if not available() then
		return false, "executor does not support file deletion"
	end
	local target = configPath(name)
	if type(isfile) == "function" and not isfile(target) then
		return false, "config not found"
	end
	if type(delfile) == "function" then
		local ok = pcall(function()
			delfile(target)
		end)
		return ok
	end
	return false, "executor does not support file deletion"
end

function saving.list()
	if not available() or type(listfiles) ~= "function" then
		return {}
	end
	local ok, files = pcall(function()
		return listfiles(placeFolder())
	end)
	if not ok or type(files) ~= "table" then
		return {}
	end
	local names = {}
	for _, path in ipairs(files) do
		local name = tostring(path):match("([^/\\]+)%.json$")
		if name then
			table.insert(names, name)
		end
	end
	table.sort(names)
	return names
end

return saving

end)()
local __m4 = (function()
local theme = {}

theme.Name = "Obsidian"
theme.Version = "1.0.0"

theme.Background = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 7, 11)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 12, 18)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 18, 26)),
})
theme.BackgroundRotation = 120
theme.BackgroundTransparency = 0.02
theme.WindowTransparency = 0.04

theme.Glass = Color3.fromRGB(255, 255, 255)
theme.GlassTransparency = 0.958
theme.GlassGradient = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.42, Color3.fromRGB(214, 226, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
theme.GlassGradientTransparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.88),
	NumberSequenceKeypoint.new(0.45, 0.975),
	NumberSequenceKeypoint.new(1, 0.93),
})

theme.Surface = Color3.fromRGB(255, 255, 255)
theme.SurfaceTransparency = 0.955
theme.SurfaceHoverTransparency = 0.915
theme.SurfaceActiveTransparency = 0.88

theme.Field = Color3.fromRGB(10, 12, 18)
theme.FieldTransparency = 0.35
theme.FieldStrokeTransparency = 0.86

theme.ElementStroke = Color3.fromRGB(255, 255, 255)
theme.ElementStrokeTransparency = 0.94
theme.ElementStrokeHoverTransparency = 0.86
theme.RimTransparency = 0.82
theme.Divider = Color3.fromRGB(255, 255, 255)
theme.DividerTransparency = 0.93

theme.Text = Color3.fromRGB(242, 245, 252)
theme.TextMuted = Color3.fromRGB(150, 158, 178)
theme.TextDim = Color3.fromRGB(104, 112, 132)
theme.TextDisabled = Color3.fromRGB(84, 91, 108)

theme.Accent = Color3.fromRGB(130, 201, 255)
theme.AccentDeep = Color3.fromRGB(74, 148, 214)
theme.AccentTransparency = 0
theme.AccentGlow = 0.58
theme.AccentShadow = Color3.fromRGB(96, 178, 255)
theme.AccentText = Color3.fromRGB(8, 18, 28)

theme.Success = Color3.fromRGB(112, 232, 186)
theme.Warning = Color3.fromRGB(250, 206, 128)
theme.Error = Color3.fromRGB(255, 140, 148)
theme.Info = Color3.fromRGB(130, 201, 255)

theme.Font = Enum.Font.Gotham
theme.SemiboldFont = Enum.Font.GothamSemibold
theme.TitleFont = Enum.Font.GothamBold
theme.MonoFont = Enum.Font.Code

theme.Corner = UDim.new(0, 12)
theme.ElementCorner = UDim.new(0, 10)
theme.WindowCorner = UDim.new(0, 18)
theme.PillCorner = UDim.new(1, 0)

theme.WindowSize = UDim2.fromOffset(632, 442)
theme.SidebarWidth = 158
theme.HeaderHeight = 54
theme.StrokeThickness = 1

return theme

end)()
local __m6 = (function()
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")

local create = {}

create.shadowAsset = "rbxassetid://1316045217"

function create.new(className, props, children)
	local instance = Instance.new(className)
	for key, value in pairs(props or {}) do
		if key ~= "Parent" then
			pcall(function()
				instance[key] = value
			end)
		end
	end
	if children then
		for _, child in ipairs(children) do
			child.Parent = instance
		end
	end
	if props and props.Parent then
		instance.Parent = props.Parent
	end
	return instance
end

function create.corner(parent, radius)
	return create.new("UICorner", {
		Parent = parent,
		CornerRadius = radius or UDim.new(0, 12),
	})
end

function create.stroke(parent, color, transparency, thickness)
	return create.new("UIStroke", {
		Parent = parent,
		Color = color or Color3.fromRGB(255, 255, 255),
		Transparency = transparency or 0,
		Thickness = thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

function create.gradient(parent, color, rotation, transparency)
	return create.new("UIGradient", {
		Parent = parent,
		Color = color or ColorSequence.new(Color3.fromRGB(255, 255, 255)),
		Rotation = rotation or 90,
		Transparency = transparency or NumberSequence.new(0),
	})
end

function create.padding(parent, top, right, bottom, left)
	return create.new("UIPadding", {
		Parent = parent,
		PaddingTop = UDim.new(0, top or 0),
		PaddingRight = UDim.new(0, right or 0),
		PaddingBottom = UDim.new(0, bottom or 0),
		PaddingLeft = UDim.new(0, left or 0),
	})
end

function create.list(parent, props)
	props = props or {}
	return create.new("UIListLayout", {
		Parent = parent,
		Padding = props.Padding or UDim.new(0, 0),
		FillDirection = props.FillDirection or Enum.FillDirection.Vertical,
		HorizontalAlignment = props.HorizontalAlignment or Enum.HorizontalAlignment.Left,
		VerticalAlignment = props.VerticalAlignment or Enum.VerticalAlignment.Top,
		SortOrder = props.SortOrder or Enum.SortOrder.LayoutOrder,
	})
end

function create.text(parent, props)
	props = props or {}
	local label = create.new(props.ClassName or "TextLabel", {
		Parent = parent,
		Name = props.Name,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = props.Text or "",
		TextSize = props.TextSize or 14,
		Font = props.Font or Enum.Font.Gotham,
		TextColor3 = props.TextColor3 or Color3.fromRGB(255, 255, 255),
		TextTransparency = props.TextTransparency or 0,
		TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left,
		TextYAlignment = props.TextYAlignment or Enum.TextYAlignment.Center,
		Size = props.Size or UDim2.new(1, 0, 1, 0),
		Position = props.Position,
		AnchorPoint = props.AnchorPoint,
		TextWrapped = props.TextWrapped,
		TextTruncate = props.TextTruncate,
		AutomaticSize = props.AutomaticSize,
		TextScaled = props.TextScaled,
		ZIndex = props.ZIndex,
		LayoutOrder = props.LayoutOrder,
		ClipsDescendants = props.ClipsDescendants,
	})
	label.RichText = props.RichText == true
	return label
end

function create.sequence(colors)
	local keypoints = {}
	for index, color in ipairs(colors) do
		local alpha = if #colors == 1 then 0 else (index - 1) / (#colors - 1)
		table.insert(keypoints, ColorSequenceKeypoint.new(alpha, color))
	end
	return ColorSequence.new(keypoints)
end

function create.numberSequence(values)
	local keypoints = {}
	for index, value in ipairs(values) do
		local alpha = if #values == 1 then 0 else (index - 1) / (#values - 1)
		table.insert(keypoints, NumberSequenceKeypoint.new(alpha, value))
	end
	return NumberSequence.new(keypoints)
end

function create.tween(instance, time, goals, style, direction, delay)
	local info = TweenInfo.new(
		time or 0.25,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out,
		0,
		false,
		delay or 0
	)
	local tween = TweenService:Create(instance, info, goals)
	tween:Play()
	return tween
end

function create.shadow(parent, spread, transparency)
	return create.new("ImageLabel", {
		Parent = parent,
		Name = "Shadow",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = create.shadowAsset,
		ImageColor3 = Color3.fromRGB(0, 0, 0),
		ImageTransparency = transparency or 0.45,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(250, 250, 250, 250),
		Size = UDim2.new(1, spread or 64, 1, spread or 64),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		ZIndex = 0,
	})
end

function create.textWidth(font, size, text)
	local ok, result = pcall(function()
		return TextService:GetTextSize(text or "", size, font, Vector2.new(100000, 100000)).X
	end)
	if ok then
		return result
	end
	return #tostring(text or "") * size * 0.55
end

function create.drag(handle, target, options)
	options = options or {}
	local dragging = false
	local startInput = nil
	local startPosition = nil
	local connections = {}

	local function isIgnored(instance)
		for _, ignored in ipairs(options.ignore or {}) do
			if instance == ignored or instance:IsDescendantOf(ignored) then
				return true
			end
		end
		return false
	end

	local function finish()
		dragging = false
		startInput = nil
		if options.onEnd then
			options.onEnd()
		end
	end

	table.insert(
		connections,
		handle.InputBegan:Connect(function(input)
			if
				input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch
			then
				return
			end
			if input.Target and isIgnored(input.Target) then
				return
			end
			dragging = true
			startInput = input.Position
			startPosition = target.Position
			if options.onStart then
				options.onStart()
			end
			table.insert(
				connections,
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						finish()
					end
				end)
			)
		end)
	)

	table.insert(
		connections,
		UserInputService.InputChanged:Connect(function(input)
			if not dragging or not startInput or not startPosition then
				return
			end
			if
				input.UserInputType ~= Enum.UserInputType.MouseMovement
				and input.UserInputType ~= Enum.UserInputType.Touch
			then
				return
			end
			local delta = input.Position - startInput
			local x = startPosition.X.Offset + delta.X
			local y = startPosition.Y.Offset + delta.Y
			if options.viewport then
				local viewport = target.Parent and target.Parent.AbsoluteSize or Vector2.new(1920, 1080)
				x = math.clamp(x, -viewport.X / 2 + 80, viewport.X / 2 - 80)
				y = math.clamp(y, -viewport.Y / 2 + 30, viewport.Y / 2 - 30)
			end
			target.Position = UDim2.new(startPosition.X.Scale, x, startPosition.Y.Scale, y)
		end)
	)

	return connections
end

function create.hex(color)
	local ok, result = pcall(function()
		return color:ToHex()
	end)
	if ok then
		return "#" .. result:upper()
	end
	return "#FFFFFF"
end

return create

end)()
local __m7 = (function()
local create = __m6
local icons = __m2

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

end)()
local __m8 = (function()
local create = __m6
local icons = __m2

local Popup = {}
Popup.__index = Popup

function Popup.new(window, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Popup)
	self.window = window
	self.theme = theme
	self.closed = false
	self.dismissable = properties.Dismissable ~= false

	self.scrim = create.new("TextButton", {
		Parent = window.overlayLayer,
		Name = "PopupScrim",
		BackgroundColor3 = Color3.fromRGB(2, 3, 6),
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 20,
	})
	self.scrimGroup = nil

	local card = create.new("CanvasGroup", {
		Parent = self.scrim,
		Name = "Popup",
		BackgroundColor3 = theme.Glass,
		BackgroundTransparency = 0,
		Size = UDim2.fromOffset(348, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BorderSizePixel = 0,
		GroupTransparency = 1,
		ZIndex = 21,
	})
	create.corner(card, UDim.new(0, 16))
	create.gradient(card, theme.GlassGradient, 135, theme.GlassGradientTransparency)
	self.stroke = create.stroke(card, theme.ElementStroke, 1)
	create.padding(card, 18, 18, 16, 18)

	create.new("UIListLayout", {
		Parent = card,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 8),
	})

	local header = create.new("Frame", {
		Parent = card,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 22),
		LayoutOrder = 1,
	})
	icons.image(header, properties.Icon or "circle-alert", {
		Size = UDim2.fromOffset(17, 17),
		Position = UDim2.new(0, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Color = theme.Accent,
	})
	self.titleLabel = create.text(header, {
		Text = properties.Title or "Are you sure?",
		TextSize = 15,
		Font = theme.SemiboldFont,
		TextColor3 = theme.Text,
		Size = UDim2.new(1, -26, 1, 0),
		Position = UDim2.new(0, 24, 0, 0),
		TextXAlignment = Enum.TextXAlignment.Left,
	})

	if properties.Content and properties.Content ~= "" then
		create.text(card, {
			Name = "Content",
			Text = properties.Content,
			TextSize = 13,
			Font = theme.Font,
			TextColor3 = theme.TextMuted,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = true,
			TextWrapped = true,
			LayoutOrder = 2,
		})
	end

	local spacer = create.new("Frame", {
		Parent = card,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 4),
		LayoutOrder = 3,
	})

	local buttons = properties.Buttons
	if type(buttons) ~= "table" or #buttons == 0 then
		buttons = { { Text = "Close", Style = "Secondary" } }
	end

	local buttonList = create.new("Frame", {
		Parent = card,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 4,
	})
	create.new("UIListLayout", {
		Parent = buttonList,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 7),
	})

	self.connections = {}

	for index, spec in ipairs(buttons) do
		local primary = spec.Style == "Primary" or (index == #buttons and #buttons > 1)
		local danger = spec.Style == "Danger"
		local button = create.new("TextButton", {
			Parent = buttonList,
			Name = "Button",
			BackgroundColor3 = if danger
				then theme.Error
				elseif primary then theme.Accent
				else theme.Surface,
			BackgroundTransparency = if primary or danger then 0.82 else 0.95,
			Size = UDim2.new(1, 0, 0, 34),
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			LayoutOrder = index,
		})
		create.corner(button, UDim.new(0, 10))
		local buttonStroke = create.stroke(
			button,
			if danger then theme.Error elseif primary then theme.Accent else theme.ElementStroke,
			if primary or danger then 0.7 else theme.ElementStrokeTransparency
		)
		local label = create.text(button, {
			Text = spec.Text or "Confirm",
			TextSize = 13,
			Font = theme.SemiboldFont,
			TextColor3 = if primary or danger then theme.Text else theme.TextMuted,
			TextXAlignment = Enum.TextXAlignment.Center,
			Size = UDim2.fromScale(1, 1),
		})

		table.insert(
			self.connections,
			window:Connect(button.MouseEnter, function()
				create.tween(button, 0.18, {
					BackgroundTransparency = if primary or danger then 0.72 else 0.9,
				})
				create.tween(label, 0.18, { TextColor3 = theme.Text })
			end)
		)
		table.insert(
			self.connections,
			window:Connect(button.MouseLeave, function()
				create.tween(button, 0.18, {
					BackgroundTransparency = if primary or danger then 0.82 else 0.95,
				})
				create.tween(label, 0.18, { TextColor3 = if primary or danger then theme.Text else theme.TextMuted })
			end)
		)
		table.insert(
			self.connections,
			window:Connect(button.MouseButton1Click, function()
				local callback = spec.Callback
				self:Close()
				if type(callback) == "function" then
					task.spawn(function()
						local ok, err = pcall(callback)
						if not ok then
							window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
						end
					end)
				end
			end)
		)
	end

	if self.dismissable then
		table.insert(
			self.connections,
			window:Connect(self.scrim.MouseButton1Click, function()
				self:Close()
			end)
		)
	end

	create.tween(self.scrim, 0.25, { BackgroundTransparency = 0.45 })
	create.tween(card, 0.4, { GroupTransparency = 0 }, Enum.EasingStyle.Exponential)
	create.tween(self.stroke, 0.35, { Transparency = theme.ElementStrokeTransparency })

	return self
end

function Popup:Close()
	if self.closed then
		return
	end
	self.closed = true

	for _, connection in ipairs(self.connections) do
		if connection.Connected then
			connection:Disconnect()
		end
	end

	if not self.scrim.Parent then
		return
	end

	local card = self.scrim:FindFirstChild("Popup")
	create.tween(self.scrim, 0.2, { BackgroundTransparency = 1 })
	if card then
		create.tween(card, 0.22, { GroupTransparency = 1 })
		create.tween(self.stroke, 0.22, { Transparency = 1 })
	end
	task.delay(0.25, function()
		if self.scrim.Parent then
			self.scrim:Destroy()
		end
	end)
end

return Popup

end)()
local __m9 = (function()
local create = __m6
local icons = __m2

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

end)()
local __m12 = (function()
local create = __m6
local icons = __m2

local row = {}

function row.new(window, parent, config)
	config = config or {}
	local theme = window.theme
	local hasDescription = type(config.Description) == "string" and config.Description ~= ""
	local height = config.Height or (hasDescription and 56 or 46)
	local hasIcon = config.Icon ~= nil
	local controlWidth = config.ControlWidth or 0
	local leftPadding = if hasIcon then 40 else 14
	local rightPadding = 14

	local frame = create.new("Frame", {
		Parent = parent,
		Name = config.Name or "Element",
		BackgroundColor3 = theme.Surface,
		BackgroundTransparency = theme.SurfaceTransparency,
		Size = UDim2.new(1, 0, 0, height),
		BorderSizePixel = 0,
		ZIndex = config.ZIndex or 1,
	})
	create.corner(frame, theme.ElementCorner)
	local stroke = create.stroke(frame, theme.ElementStroke, theme.ElementStrokeTransparency)

	local info = create.new("Frame", {
		Parent = frame,
		Name = "Info",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -(leftPadding + rightPadding + controlWidth), 0, height),
		Position = UDim2.new(0, leftPadding, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
	})

	local infoLayout = create.new("UIListLayout", {
		Parent = info,
		FillDirection = Enum.FillDirection.Vertical,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 2),
	})
	infoLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left

	local title = create.text(info, {
		Name = "Title",
		Text = config.Name == nil and "" or config.Name,
		TextSize = 14,
		Font = theme.Font,
		TextColor3 = theme.Text,
		Size = UDim2.new(1, 0, 0, 16),
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 1,
	})

	local description = nil
	if hasDescription then
		description = create.text(info, {
			Name = "Description",
			Text = config.Description,
			TextSize = 12,
			Font = theme.Font,
			TextColor3 = theme.TextMuted,
			Size = UDim2.new(1, 0, 0, 14),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			LayoutOrder = 2,
		})
	end

	local icon = nil
	if hasIcon then
		icon = icons.image(frame, config.Icon, {
			Size = UDim2.fromOffset(17, 17),
			Position = UDim2.new(0, 14, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			Color = config.IconColor or theme.TextMuted,
		})
	end

	local control = create.new("Frame", {
		Parent = frame,
		Name = "Control",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(controlWidth, 30),
		Position = UDim2.new(1, -14, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
	})

	local hovered = false
	local function setHovered(value)
		hovered = value
		create.tween(frame, 0.2, {
			BackgroundTransparency = value and theme.SurfaceHoverTransparency or theme.SurfaceTransparency,
		})
		create.tween(stroke, 0.2, {
			Transparency = value and theme.ElementStrokeHoverTransparency or theme.ElementStrokeTransparency,
		})
	end

	frame.MouseEnter:Connect(function()
		setHovered(true)
	end)
	frame.MouseLeave:Connect(function()
		setHovered(false)
	end)

	local result = {
		Frame = frame,
		Stroke = stroke,
		Info = info,
		Control = control,
		Title = title,
		Description = description,
		Icon = icon,
		Hovered = function()
			return hovered
		end,
	}

	function result:SetName(name)
		title.Text = name
	end

	function result:SetDescription(text)
		if description then
			description.Text = text
		end
	end

	function result:SetIconColor(color)
		if icon then
			icon.ImageColor3 = color
		end
	end

	return result
end

function row.header(window, parent, text, iconName)
	local theme = window.theme
	local frame = create.new("Frame", {
		Parent = parent,
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 24),
	})

	if iconName then
		icons.image(frame, iconName, {
			Size = UDim2.fromOffset(13, 13),
			Position = UDim2.new(0, 2, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			Color = theme.Accent,
		})
	end

	local label = create.text(frame, {
		Text = text,
		TextSize = 12,
		Font = theme.SemiboldFont,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(1, -(if iconName then 24 else 4) - 12, 0, 16),
		Position = UDim2.new(0, if iconName then 22 else 2, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})

	create.new("Frame", {
		Parent = frame,
		BackgroundColor3 = theme.Divider,
		BackgroundTransparency = theme.DividerTransparency,
		BorderSizePixel = 0,
		Size = UDim2.new(0, 16, 0, 1),
		Position = UDim2.new(1, -2, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
	})

	return label
end

return row

end)()
local __m13 = (function()
local create = __m6
local icons = __m2
local row = __m12

local Button = {}
Button.__index = Button

function Button.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Button)
	self.window = window
	self.name = properties.Name or properties.name or "Button"
	self.callback = properties.Callback or properties.callback or function() end

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 20,
	})
	self.row = built
	self.destroyed = false

	local chevron = icons.image(built.Control, "chevron-right", {
		Size = UDim2.fromOffset(15, 15),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Color = theme.TextDim,
	})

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

	window:Connect(hitbox.MouseEnter, function()
		if chevron then
			create.tween(chevron, 0.2, { ImageColor3 = theme.Accent })
		end
	end)
	window:Connect(hitbox.MouseLeave, function()
		if chevron then
			create.tween(chevron, 0.2, { ImageColor3 = theme.TextDim })
		end
	end)
	window:Connect(hitbox.MouseButton1Down, function()
		create.tween(built.Frame, 0.12, {
			Size = UDim2.new(1, -6, 0, built.Frame.Size.Y.Offset),
		})
	end)
	window:Connect(hitbox.MouseButton1Up, function()
		create.tween(built.Frame, 0.2, {
			Size = UDim2.new(1, 0, 0, built.Frame.Size.Y.Offset),
		}, Enum.EasingStyle.Exponential)
	end)
	window:Connect(hitbox.MouseButton1Click, function()
		if properties.Confirm then
			window:Popup({
				Title = properties.ConfirmTitle or self.name,
				Content = properties.ConfirmText or "This action cannot be undone.",
				Icon = properties.Icon or "circle-alert",
				Buttons = {
					{ Text = "Cancel", Style = "Secondary" },
					{ Text = "Confirm", Style = "Primary", Callback = function()
						self:Fire()
					end },
				},
			})
			return
		end
		self:Fire()
	end)

	return self
end

function Button:Fire()
	if self.destroyed then
		return
	end
	task.spawn(function()
		local ok, err = pcall(self.callback)
		if not ok then
			self.window:Notify({
				Title = "Callback error",
				Content = tostring(err),
				Type = "error",
			})
		end
	end)
end

function Button:SetText(text)
	self.name = text
	self.row:SetName(text)
end

function Button:Destroy()
	self.destroyed = true
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Button

end)()
local __m14 = (function()
local create = __m6
local row = __m12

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

end)()
local __m15 = (function()
local create = __m6
local row = __m12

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

end)()
local __m16 = (function()
local create = __m6
local icons = __m2
local row = __m12

local Dropdown = {}
Dropdown.__index = Dropdown

local function normalize(options)
	local list = {}
	for _, option in ipairs(options or {}) do
		if type(option) == "table" then
			table.insert(list, {
				Label = tostring(option.Name or option.Label or option.Value or ""),
				Value = if option.Value ~= nil then option.Value else (option.Name or option.Label),
			})
		else
			table.insert(list, { Label = tostring(option), Value = option })
		end
	end
	return list
end

function Dropdown.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Dropdown)
	self.window = window
	self.name = properties.Name or properties.name or "Dropdown"
	self.Flag = properties.Flag or self.name
	self.callback = properties.Callback or properties.callback or function() end
	self.multi = properties.Multi == true
	self.options = normalize(properties.Options or properties.options)
	self.value = if self.multi then {} else nil
	self.selected = if self.multi then {} else {}
	self.open = false
	self.destroyed = false

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 150,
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

	self.label = create.text(field, {
		Text = "Select",
		TextSize = 12,
		Font = theme.Font,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(1, -30, 1, 0),
		Position = UDim2.fromOffset(9, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})

	self.chevron = icons.image(field, "chevron-down", {
		Size = UDim2.fromOffset(13, 13),
		Position = UDim2.new(1, -9, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		Color = theme.TextDim,
	})

	self.panel = create.new("Frame", {
		Parent = window.overlayLayer,
		Name = "DropdownMenu",
		BackgroundColor3 = Color3.fromRGB(11, 13, 19),
		BackgroundTransparency = 0.03,
		Size = UDim2.fromOffset(150, 40),
		BorderSizePixel = 0,
		Visible = false,
		ClipsDescendants = true,
		ZIndex = 8,
	})
	create.corner(self.panel, UDim.new(0, 10))
	create.stroke(self.panel, theme.ElementStroke, 0.85)
	create.padding(self.panel, 5, 4, 5, 4)

	self.scroll = create.new("ScrollingFrame", {
		Parent = self.panel,
		Name = "Options",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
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
		Padding = UDim.new(0, 1),
	})

	self.scrim = nil
	self.optionButtons = {}
	self:_buildOptions()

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

	if self.multi then
		self.value = {}
	elseif properties.Value ~= nil then
		self:Set(properties.Value, true)
	end

	window:Register(self)
	return self
end

function Dropdown:_buildOptions()
	for _, button in ipairs(self.optionButtons) do
		button:Destroy()
	end
	self.optionButtons = {}

	local theme = self.window.theme

	for index, option in ipairs(self.options) do
		local button = create.new("TextButton", {
			Parent = self.scroll,
			Name = "Option",
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 28),
			BorderSizePixel = 0,
			Text = "",
			AutoButtonColor = false,
			LayoutOrder = index,
		})
		create.corner(button, UDim.new(0, 7))

		local label = create.text(button, {
			Text = option.Label,
			TextSize = 12,
			Font = theme.Font,
			TextColor3 = theme.TextMuted,
			Size = UDim2.new(1, -26, 1, 0),
			Position = UDim2.fromOffset(8, 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
		})

		local check = icons.image(button, "check", {
			Size = UDim2.fromOffset(12, 12),
			Position = UDim2.new(1, -8, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			Color = theme.Accent,
			Transparency = 1,
		})

		self.window:Connect(button.MouseEnter, function()
			create.tween(button, 0.15, { BackgroundTransparency = 0.93 })
		end)
		self.window:Connect(button.MouseLeave, function()
			create.tween(button, 0.15, { BackgroundTransparency = 1 })
		end)
		self.window:Connect(button.MouseButton1Click, function()
			self:_select(option)
		end)

		table.insert(self.optionButtons, button)
		self:_syncOption(index, label, check)
	end
end

function Dropdown:_isSelected(option)
	if self.multi then
		for _, value in ipairs(self.selected) do
			if value == option.Value then
				return true
			end
		end
		return false
	end
	return self.selected[1] == option.Value
end

function Dropdown:_syncOption(index, label, check)
	local theme = self.window.theme
	local selected = self:_isSelected(self.options[index])
	if label and check then
		label.TextColor3 = if selected then theme.Text else theme.TextMuted
		check.ImageTransparency = if selected then 0 else 1
	end
end

function Dropdown:_refresh()
	local theme = self.window.theme
	for index, button in ipairs(self.optionButtons) do
		local label = button:FindFirstChildOfClass("TextLabel")
		local check = button:FindFirstChild("Icon")
		self:_syncOption(index, label, check)
	end

	if self.multi then
		if #self.selected == 0 then
			self.label.Text = "Select"
			self.label.TextColor3 = theme.TextMuted
		elseif #self.selected == 1 then
			for _, option in ipairs(self.options) do
				if option.Value == self.selected[1] then
					self.label.Text = option.Label
					break
				end
			end
			self.label.TextColor3 = theme.Text
		else
			self.label.Text = tostring(#self.selected) .. " selected"
			self.label.TextColor3 = theme.Text
		end
		if self.value then
			self.value = table.clone(self.selected)
		end
	else
		local found = nil
		for _, option in ipairs(self.options) do
			if option.Value == self.selected[1] then
				found = option
				break
			end
		end
		self.label.Text = if found then found.Label else "Select"
		self.label.TextColor3 = if found then theme.Text else theme.TextMuted
		self.value = if found then found.Value else nil
	end
end

function Dropdown:_select(option)
	local theme = self.window.theme
	if self.multi then
		local found = table.find(self.selected, option.Value)
		if found then
			table.remove(self.selected, found)
		else
			table.insert(self.selected, option.Value)
		end
		self:_refresh()
		local ok, err = pcall(self.callback, table.clone(self.selected))
		if not ok then
			self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
		self.window:_scheduleSave()
		return
	end

	self.selected = { option.Value }
	self.value = option.Value
	self:_refresh()
	self:Close()
	local ok, err = pcall(self.callback, option.Value)
	if not ok then
		self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
	end
	self.window:_scheduleSave()
end

function Dropdown:Toggle()
	if self.open then
		self:Close()
	else
		self:Open()
	end
end

function Dropdown:Open()
	if self.open or self.destroyed then
		return
	end
	local theme = self.window.theme
	if self.window.activeDropdown and self.window.activeDropdown ~= self then
		self.window.activeDropdown:Close()
	end
	self.window.activeDropdown = self
	self.open = true

	local height = math.min(#self.options * 29 + 10, 172)
	self.panel.Size = UDim2.fromOffset(150, height)
	self.scroll.CanvasSize = UDim2.fromOffset(0, 0)

	local fieldPosition = self.field.AbsolutePosition
	local fieldSize = self.field.AbsoluteSize
	local screen = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)

	local x = fieldPosition.X + fieldSize.X - 150
	local y = fieldPosition.Y + fieldSize.Y + 6
	if y + height > screen.Y - 12 then
		y = fieldPosition.Y - height - 6
	end
	x = math.clamp(x, 8, math.max(screen.X - 158, 8))
	y = math.max(y, 8)

	self.panel.Position = UDim2.fromOffset(x, y)
	self.panel.Visible = true

	self.scrim = create.new("TextButton", {
		Parent = self.window.overlayLayer,
		Name = "DropdownScrim",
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
	create.tween(self.chevron, 0.22, { Rotation = 180 })
end

function Dropdown:Close()
	if not self.open then
		return
	end
	self.open = false
	if self.window.activeDropdown == self then
		self.window.activeDropdown = nil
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
	if self.chevron then
		create.tween(self.chevron, 0.22, { Rotation = 0 })
	end
end

function Dropdown:Set(value, silent)
	if self.multi then
		local list = {}
		if type(value) == "table" then
			for _, item in ipairs(value) do
				table.insert(list, item)
			end
		elseif value ~= nil then
			table.insert(list, value)
		end
		self.selected = list
	else
		self.selected = if value ~= nil then { value } else {}
	end
	self:_refresh()
	if not silent then
		local ok, err = pcall(self.callback, if self.multi then table.clone(self.selected) else self.value)
		if not ok then
			self.window:Notify({ Title = "Callback error", Content = tostring(err), Type = "error" })
		end
		self.window:_scheduleSave()
	end
end

function Dropdown:Get()
	return if self.multi then table.clone(self.selected) else self.value
end

function Dropdown:SetOptions(options, silent)
	self.options = normalize(options)
	if self.multi then
		self.selected = {}
	end
	self:_buildOptions()
	self:_refresh()
	if not silent and self.scroll then
		self.scroll.CanvasPosition = Vector2.new(0, 0)
	end
end

function Dropdown:Destroy()
	self.destroyed = true
	self:Close()
	if self.panel then
		self.panel:Destroy()
	end
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Dropdown

end)()
local __m17 = (function()
local create = __m6
local row = __m12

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

end)()
local __m18 = (function()
local create = __m6
local row = __m12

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

end)()
local __m19 = (function()
local create = __m6
local row = __m12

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

end)()
local __m20 = (function()
local create = __m6
local row = __m12

local Stat = {}
Stat.__index = Stat

function Stat.new(window, parent, properties)
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Stat)
	self.window = window
	self.name = properties.Name or properties.name or "Stat"
	self.value = tostring(properties.Value or "")
	self.Flag = properties.Flag

	local built = row.new(window, parent, {
		Name = self.name,
		Description = properties.Description,
		Icon = properties.Icon,
		ControlWidth = 132,
		Height = if properties.Description then 56 else 46,
	})
	self.row = built

	self.valueLabel = create.text(built.Control, {
		Name = "Value",
		Text = self.value,
		TextSize = 14,
		Font = theme.SemiboldFont,
		TextColor3 = theme.Accent,
		TextXAlignment = Enum.TextXAlignment.Right,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Size = UDim2.new(1, 0, 1, 0),
	})

	return self
end

function Stat:Set(value, silent)
	self.value = tostring(value)
	self.valueLabel.Text = self.value
	if not silent then
		self.window:_scheduleSave()
	end
end

function Stat:Get()
	return self.value
end

function Stat:Destroy()
	if self.row and self.row.Frame then
		self.row.Frame:Destroy()
	end
end

return Stat

end)()
local __m21 = (function()
local create = __m6
local row = __m12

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

end)()
local __m22 = (function()
local create = __m6
local icons = __m2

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

end)()
local __m23 = (function()
local create = __m6

local Text = {}
Text.__index = Text

function Text.new(window, parent, properties)
	if type(properties) == "string" then
		properties = { Content = properties }
	end
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Text)
	self.window = window
	self.name = properties.Name or "Text"

	local frame = create.new("Frame", {
		Parent = parent,
		Name = self.name,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
	})
	self.frame = frame
	create.new("UIListLayout", {
		Parent = frame,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 3),
	})

	if properties.Title and properties.Title ~= "" then
		create.text(frame, {
			Text = properties.Title,
			TextSize = 13,
			Font = theme.SemiboldFont,
			TextColor3 = theme.Text,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true,
			LayoutOrder = 1,
		})
	end

	self.label = create.text(frame, {
		Text = properties.Content or properties.Text or "",
		TextSize = 12,
		Font = theme.Font,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		LayoutOrder = 2,
	})

	return self
end

function Text:SetContent(text)
	self.label.Text = text
end

function Text:Destroy()
	if self.frame then
		self.frame:Destroy()
	end
end

return Text

end)()
local __m24 = (function()
local create = __m6

local Divider = {}
Divider.__index = Divider

function Divider.new(window, parent, properties)
	if type(properties) == "string" then
		properties = { Text = properties }
	end
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Divider)
	self.window = window

	local frame = create.new("Frame", {
		Parent = parent,
		Name = "Divider",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, properties.Text and 24 or 14),
		BorderSizePixel = 0,
	})
	self.frame = frame

	if properties.Text and properties.Text ~= "" then
		local label = create.text(frame, {
			Text = properties.Text,
			TextSize = 11,
			Font = theme.Font,
			TextColor3 = theme.TextDim,
			TextXAlignment = Enum.TextXAlignment.Center,
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
		})
		local width = create.textWidth(theme.Font, 11, properties.Text)
		for _, offset in ipairs({ -1, 1 }) do
			local segment = create.new("Frame", {
				Parent = frame,
				BackgroundColor3 = theme.Divider,
				BackgroundTransparency = theme.DividerTransparency,
				Size = UDim2.new(0.5, -width / 2 - 18, 0, 1),
				Position = UDim2.new(if offset == 1 then 0.5 else 0, if offset == 1 then 14 else -14, 0.5, 0),
				BorderSizePixel = 0,
			})
			if offset == -1 then
				segment.AnchorPoint = Vector2.new(1, 0.5)
				segment.Position = UDim2.new(0.5, -width / 2 - 12, 0.5, 0)
			else
				segment.Position = UDim2.new(0.5, width / 2 + 12, 0.5, 0)
			end
		end
		self.label = label
	else
		create.new("Frame", {
			Parent = frame,
			BackgroundColor3 = theme.Divider,
			BackgroundTransparency = theme.DividerTransparency,
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.fromScale(0, 0.5),
			BorderSizePixel = 0,
		})
	end

	return self
end

function Divider:Destroy()
	if self.frame then
		self.frame:Destroy()
	end
end

return Divider

end)()
local __m25 = (function()
local create = __m6
local icons = __m2

local Tag = {}
Tag.__index = Tag

function Tag.new(window, parent, properties)
	if type(properties) == "string" then
		properties = { Text = properties }
	end
	properties = properties or {}
	local theme = window.theme

	local self = setmetatable({}, Tag)
	self.window = window
	self.color = properties.Color or theme.Accent
	self.text = properties.Text or properties.Name or "Tag"

	local holder = create.new("Frame", {
		Parent = parent,
		Name = "Tag",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 24),
		BorderSizePixel = 0,
	})
	self.holder = holder

	local pill = create.new("Frame", {
		Parent = holder,
		Name = "Pill",
		BackgroundColor3 = self.color,
		BackgroundTransparency = 0.86,
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		Position = UDim2.fromOffset(0, 0),
		BorderSizePixel = 0,
	})
	create.corner(pill, UDim.new(1, 0))
	create.stroke(pill, self.color, 0.7)
	create.padding(pill, 0, 10, 0, 10)
	self.pill = pill
	self.stroke = pill:FindFirstChildOfClass("UIStroke")

	self.icon = nil
	if properties.Icon then
		self.icon = icons.image(pill, properties.Icon, {
			Size = UDim2.fromOffset(11, 11),
			Position = UDim2.fromOffset(0, 0),
			Color = self.color,
		})
	end

	create.new("UIListLayout", {
		Parent = pill,
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 5),
	})

	self.label = create.text(pill, {
		Text = self.text,
		TextSize = 11,
		Font = theme.SemiboldFont,
		TextColor3 = self.color,
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		LayoutOrder = 2,
	})

	return self
end

function Tag:SetText(text)
	self.text = text
	self.label.Text = text
end

function Tag:SetColor(color)
	self.color = color
	self.pill.BackgroundColor3 = color
	self.label.TextColor3 = color
	if self.icon then
		self.icon.ImageColor3 = color
	end
	if self.stroke then
		self.stroke.Color = color
	end
end

function Tag:Destroy()
	if self.holder then
		self.holder:Destroy()
	end
end

return Tag

end)()
local __m11 = (function()
local create = __m6
local row = __m12

local button = __m13
local toggle = __m14
local slider = __m15
local dropdown = __m16
local input = __m17
local keybind = __m18
local colorpicker = __m19
local stat = __m20
local progress = __m21
local console = __m22
local text = __m23
local divider = __m24
local tag = __m25

local Section = {}
Section.__index = Section

function Section.new(tab, parent, properties)
	if type(properties) == "string" then
		properties = { Name = properties }
	end
	properties = properties or {}
	local window = tab.window
	local theme = window.theme

	local self = setmetatable({}, Section)
	self.window = window
	self.tab = tab
	self.name = properties.Name or "Section"
	self.elements = {}

	local frame = create.new("Frame", {
		Parent = parent,
		Name = self.name,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
	})
	self.frame = frame

	create.new("UIListLayout", {
		Parent = frame,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 4),
	})

	row.header(window, frame, self.name, properties.Icon)

	local items = create.new("Frame", {
		Parent = frame,
		Name = "Items",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BorderSizePixel = 0,
	})
	self.items = items
	create.new("UIListLayout", {
		Parent = items,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 7),
	})

	if properties.Collapsible then
		frame.LegacyCollapsible = true
	end

	return self
end

function Section:CreateButton(properties)
	local element = button.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateToggle(properties)
	local element = toggle.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateSlider(properties)
	local element = slider.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateDropdown(properties)
	local element = dropdown.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateInput(properties)
	local element = input.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateKeybind(properties)
	local element = keybind.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateColorPicker(properties)
	local element = colorpicker.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateStat(properties)
	local element = stat.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateProgress(properties)
	local element = progress.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateConsole(properties)
	local element = console.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateText(properties)
	local element = text.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateDivider(properties)
	local element = divider.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:CreateTag(properties)
	local element = tag.new(self.window, self.items, properties)
	table.insert(self.elements, element)
	return element
end

function Section:Destroy()
	if self.frame then
		self.frame:Destroy()
	end
end

return Section

end)()
local __m10 = (function()
local create = __m6
local icons = __m2
local section = __m11

local button = __m13
local toggle = __m14
local slider = __m15
local dropdown = __m16
local input = __m17
local keybind = __m18
local colorpicker = __m19
local stat = __m20
local progress = __m21
local console = __m22
local text = __m23
local divider = __m24
local tag = __m25

local Tab = {}
Tab.__index = Tab

function Tab.new(window, properties)
	properties = properties or {}
	local self = setmetatable({}, Tab)
	self.window = window
	self.name = properties.Name or properties.name or "Tab"
	self.icon = properties.Icon or properties.icon
	self.order = properties.Order or (#window.tabs + 1)
	self.elements = {}
	self.sections = {}
	self.selected = false

	self:_buildButton()
	self:_buildPage()
	return self
end

function Tab:_buildButton()
	local theme = self.window.theme

	local frame = create.new("TextButton", {
		Parent = self.window.tabScroll,
		Name = self.name,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 34),
		BorderSizePixel = 0,
		Text = "",
		AutoButtonColor = false,
		LayoutOrder = self.order,
	})
	create.corner(frame, UDim.new(0, 9))
	self.button = frame
	self.stroke = create.stroke(frame, theme.ElementStroke, 1)

	self.bar = create.new("Frame", {
		Parent = frame,
		Name = "Accent",
		BackgroundColor3 = theme.Accent,
		BackgroundTransparency = 0,
		Size = UDim2.new(0, 2, 0, 14),
		Position = UDim2.new(0, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BorderSizePixel = 0,
		Visible = false,
	})
	create.corner(self.bar, UDim.new(1, 0))

	self.iconLabel = icons.image(frame, self.icon or "circle", {
		Size = UDim2.fromOffset(15, 15),
		Position = UDim2.new(0, 12, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		Color = theme.TextMuted,
	})

	self.label = create.text(frame, {
		Text = self.name,
		TextSize = 13,
		Font = theme.Font,
		TextColor3 = theme.TextMuted,
		Size = UDim2.new(1, -38, 1, 0),
		Position = UDim2.fromOffset(36, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})

	self.window:Connect(frame.MouseButton1Click, function()
		self.window:SelectTab(self)
	end)

	self.window:Connect(frame.MouseEnter, function()
		if not self.selected then
			create.tween(frame, 0.18, { BackgroundTransparency = 0.955 })
			create.tween(self.label, 0.18, { TextColor3 = theme.Text })
			if self.iconLabel then
				create.tween(self.iconLabel, 0.18, { ImageColor3 = theme.TextMuted })
			end
		end
	end)

	self.window:Connect(frame.MouseLeave, function()
		if not self.selected then
			create.tween(frame, 0.18, { BackgroundTransparency = 1 })
			create.tween(self.label, 0.18, { TextColor3 = theme.TextMuted })
			if self.iconLabel then
				create.tween(self.iconLabel, 0.18, { ImageColor3 = theme.TextMuted })
			end
		end
	end)

	self:UpdateAppearance()
end

function Tab:_buildPage()
	local page = create.new("ScrollingFrame", {
		Parent = self.window.content,
		Name = self.name,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.fromOffset(0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2,
		ScrollBarImageColor3 = self.window.theme.TextDim,
		ScrollBarImageTransparency = 0.4,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		ClipsDescendants = true,
		Visible = false,
	})
	create.padding(page, 14, 10, 18, 14)
	create.new("UIListLayout", {
		Parent = page,
		FillDirection = Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 10),
	})
	self.page = page
end

function Tab:UpdateAppearance()
	local theme = self.window.theme
	if not self.button then
		return
	end
	if self.selected then
		create.tween(self.button, 0.22, { BackgroundTransparency = 0.88 })
		create.tween(self.stroke, 0.22, { Transparency = 0.9 })
		create.tween(self.label, 0.22, { TextColor3 = theme.Text })
		if self.iconLabel then
			create.tween(self.iconLabel, 0.22, { ImageColor3 = theme.Accent })
		end
		self.bar.Visible = true
	else
		create.tween(self.button, 0.22, { BackgroundTransparency = 1 })
		create.tween(self.stroke, 0.22, { Transparency = 1 })
		create.tween(self.label, 0.22, { TextColor3 = theme.TextMuted })
		if self.iconLabel then
			create.tween(self.iconLabel, 0.22, { ImageColor3 = theme.TextMuted })
		end
		self.bar.Visible = false
	end
end

function Tab:_target()
	if #self.sections > 0 then
		return self.sections[#self.sections].items
	end
	return self.page
end

function Tab:CreateSection(properties)
	local created = section.new(self, self.page, properties)
	table.insert(self.sections, created)
	return created
end

function Tab:CreateButton(properties)
	local element = button.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateToggle(properties)
	local element = toggle.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateSlider(properties)
	local element = slider.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateDropdown(properties)
	local element = dropdown.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateInput(properties)
	local element = input.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateKeybind(properties)
	local element = keybind.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateColorPicker(properties)
	local element = colorpicker.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateStat(properties)
	local element = stat.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateProgress(properties)
	local element = progress.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateConsole(properties)
	local element = console.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateText(properties)
	local element = text.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateDivider(properties)
	local element = divider.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:CreateTag(properties)
	local element = tag.new(self.window, self:_target(), properties)
	table.insert(self.elements, element)
	return element
end

function Tab:Destroy()
	for _, element in ipairs(self.elements) do
		if element.Destroy then
			element:Destroy()
		end
	end
	if self.page then
		self.page:Destroy()
	end
	if self.button then
		self.button:Destroy()
	end
end

return Tab

end)()
local __m5 = (function()
local create = __m6
local icons = __m2
local saving = __m3
local notification = __m7
local popup = __m8
local toast = __m9
local tabModule = __m10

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

end)()
local icons = __m2
local saving = __m3
local obsidian = __m4
local windowModule = __m5

local Liquid = {}
Liquid.__index = Liquid

Liquid.Version = "1.0.0"
Liquid.Themes = {
	Obsidian = obsidian,
}
Liquid.Icons = icons
Liquid.Saving = saving

local library = setmetatable({}, Liquid)
library.theme = obsidian
library.window = nil
library.Version = Liquid.Version
library.Themes = Liquid.Themes

function Liquid:SetTheme(themeTable)
	if type(themeTable) == "string" then
		local preset = Liquid.Themes[themeTable]
		if preset then
			self.theme = preset
		end
		return self.theme
	end
	if type(themeTable) == "table" then
		for key, value in pairs(themeTable) do
			self.theme[key] = value
		end
	end
	return self.theme
end

function Liquid:SetIcons(iconType)
	icons.setType(iconType)
end

function Liquid:CreateWindow(properties)
	local window = windowModule.new(self, properties)
	self.window = window
	return window
end

function Liquid:Notify(properties)
	if self.window then
		return self.window:Notify(properties)
	end
	return nil
end

function Liquid:Toast(properties)
	if self.window then
		return self.window:Toast(properties)
	end
	return nil
end

function Liquid:Popup(properties)
	if self.window then
		return self.window:Popup(properties)
	end
	return nil
end

return library

