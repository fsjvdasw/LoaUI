local create = require("./create")
local icons = require("./icons")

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
