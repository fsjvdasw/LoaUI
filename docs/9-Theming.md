# Theming

Liquid ships one theme called `Obsidian`. It pairs a dark glass window with a cool accent and a soft white rim. You can change any color before you create the window.

## Change one color

```lua
Liquid:SetTheme({ Accent = Color3.fromRGB(180, 150, 255) })

local Window = Liquid:CreateWindow({ Title = "Violet" })
```

`SetTheme` merges the table into the active theme. Keys you leave out stay the same.

## Load a preset

```lua
Liquid:SetTheme("Obsidian")
```

## Theme keys

| Key | Type | Use |
| --- | --- | --- |
| `Background` | `ColorSequence` | Window gradient base |
| `BackgroundRotation` | number | Gradient angle |
| `WindowTransparency` | number | Window base transparency |
| `Glass` | `Color3` | Glass overlay color |
| `GlassGradient` | `ColorSequence` | Glass sheen color |
| `GlassGradientTransparency` | `NumberSequence` | Glass sheen strength |
| `Surface` | `Color3` | Element row fill |
| `SurfaceTransparency` | number | Element row rest transparency |
| `SurfaceHoverTransparency` | number | Element row hover transparency |
| `Field` | `Color3` | Input, keybind, dropdown field fill |
| `FieldTransparency` | number | Field transparency |
| `FieldStrokeTransparency` | number | Field rim transparency |
| `ElementStroke` | `Color3` | Row and field rim color |
| `ElementStrokeTransparency` | number | Row rim rest transparency |
| `ElementStrokeHoverTransparency` | number | Row rim hover transparency |
| `Divider` | `Color3` | Divider color |
| `DividerTransparency` | number | Divider transparency |
| `Text` | `Color3` | Primary text |
| `TextMuted` | `Color3` | Secondary text and descriptions |
| `TextDim` | `Color3` | Hints, footer, scrollbars |
| `Accent` | `Color3` | Selection, fill and glow color |
| `AccentDeep` | `Color3` | Gradient end for slider and progress fill |
| `AccentText` | `Color3` | Text on top of the accent |
| `Success` | `Color3` | Success notification badge |
| `Warning` | `Color3` | Warning notification badge |
| `Error` | `Color3` | Error notification badge |
| `Info` | `Color3` | Info notification badge |
| `Font` | `Enum.Font` | Body font |
| `SemiboldFont` | `Enum.Font` | Titles |
| `TitleFont` | `Enum.Font` | Window title |
| `MonoFont` | `Enum.Font` | Console and hex field |
| `Corner` | `UDim` | Default corner radius |
| `ElementCorner` | `UDim` | Row corner radius |
| `WindowCorner` | `UDim` | Window corner radius |
| `WindowSize` | `UDim2` | Default window size |
| `SidebarWidth` | number | Sidebar width in pixels |
| `HeaderHeight` | number | Header height in pixels |

## Build a theme

```lua
local cyan = {
	Name = "Cyan",
	Accent = Color3.fromRGB(96, 226, 255),
	AccentDeep = Color3.fromRGB(44, 144, 214),
	Glass = Color3.fromRGB(255, 255, 255),
	GlassTransparency = 0.95,
	SurfaceTransparency = 0.94,
	Text = Color3.fromRGB(240, 248, 255),
	TextMuted = Color3.fromRGB(142, 160, 178),
	Background = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(4, 10, 14)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 26, 34)),
	}),
}

Liquid:SetTheme(cyan)
local Window = Liquid:CreateWindow({ Title = "Cyan build" })
```

Set the theme before the first window. Controls read the colors when they are built, so a later change only affects new elements.
