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
