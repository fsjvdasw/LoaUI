local create = require("../utility/create")
local icons = require("../utility/icons")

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
