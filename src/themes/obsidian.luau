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
