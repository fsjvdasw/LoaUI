local create = require("../utility/create")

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
