local create = require("../utility/create")
local icons = require("../utility/icons")
local row = require("../utility/row")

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
