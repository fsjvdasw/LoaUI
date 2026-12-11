local create = require("../utility/create")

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
