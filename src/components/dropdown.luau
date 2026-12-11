local create = require("../utility/create")
local icons = require("../utility/icons")
local row = require("../utility/row")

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
