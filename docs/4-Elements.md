# Elements

Every element takes a table. Shared keys are `Name`, `Description`, `Icon` and `Flag`. Elements that hold a value return an object with `Set` and `Get`.

## Button

```lua
local button = Tab:CreateButton({
	Name = "Run script",
	Description = "Starts the feature",
	Icon = "play",
	Callback = function()
		print("clicked")
	end,
})
```

| Key | Type | Meaning |
| --- | --- | --- |
| `Name` | string | Title |
| `Description` | string | Small line under the title |
| `Icon` | string | Footagesus icon name |
| `Callback` | function | Runs on click |
| `Confirm` | boolean | Shows a popup before the callback |
| `ConfirmTitle` | string | Popup title |
| `ConfirmText` | string | Popup body |

Methods: `Button:Fire()`, `Button:SetText(text)`, `Button:Destroy()`.

## Toggle

```lua
local toggle = Tab:CreateToggle({
	Name = "Auto farm",
	Description = "Collects resources",
	Value = false,
	Callback = function(value)
		print(value)
	end,
})
```

| Key | Type | Meaning |
| --- | --- | --- |
| `Value` | boolean | Start state |
| `Callback` | function | Receives the new boolean |
| `Flag` | string | Config key, defaults to `Name` |

Methods: `Toggle:Set(value, silent)`, `Toggle:Get()`.

## Slider

```lua
local slider = Tab:CreateSlider({
	Name = "Walk speed",
	Min = 16,
	Max = 200,
	Value = 32,
	Step = 1,
	Callback = function(value)
		print(value)
	end,
})
```

| Key | Type | Meaning |
| --- | --- | --- |
| `Min` | number | Lowest value |
| `Max` | number | Highest value |
| `Value` | number | Start value |
| `Step` | number | Rounding step, optional |
| `Decimals` | number | Decimal places in the label |

Methods: `Slider:Set(value, silent)`, `Slider:Get()`.

## Dropdown

```lua
local mode = Tab:CreateDropdown({
	Name = "Mode",
	Options = { "Legit", "Blatant", "Silent" },
	Value = "Legit",
	Callback = function(value)
		print(value)
	end,
})
```

Options accept strings, or tables with `Name` and `Value`:

```lua
Options = {
	{ Name = "Low", Value = 1 },
	{ Name = "High", Value = 10 },
}
```

Multi select returns a table:

```lua
local targets = Tab:CreateDropdown({
	Name = "Targets",
	Multi = true,
	Options = { "Players", "NPCs", "Objects" },
	Callback = function(values)
		print(table.concat(values, ", "))
	end,
})
```

Methods: `Dropdown:Set(value, silent)`, `Dropdown:Get()`, `Dropdown:SetOptions(list)`, `Dropdown:Open()`, `Dropdown:Close()`.

## Input

```lua
local input = Tab:CreateInput({
	Name = "Webhook",
	Placeholder = "https://discord.com/api/webhooks/...",
	Callback = function(text)
		print(text)
	end,
})
```

| Key | Type | Meaning |
| --- | --- | --- |
| `Placeholder` | string | Hint text |
| `ClearTextOnFocus` | boolean | Clears the field when clicked |
| `ReadOnly` | boolean | Blocks typing |
| `Callback` | function | Runs when the field loses focus |

Methods: `Input:Set(text, silent)`, `Input:Get()`, `Input:SetPlaceholder(text)`.

## Keybind

```lua
local bind = Tab:CreateKeybind({
	Name = "Panic key",
	Default = Enum.KeyCode.P,
	Callback = function(key)
		print("pressed", key)
	end,
})
```

Click the field to listen for a key. Press `Escape` to cancel. The callback runs on the bound key while no text box has focus.

Methods: `Keybind:Set(key, silent)`, `Keybind:Get()`.

## Color picker

```lua
local accent = Tab:CreateColorPicker({
	Name = "Accent",
	Value = Color3.fromRGB(130, 201, 255),
	Callback = function(color)
		print(color)
	end,
})
```

The panel has a saturation and value square, a hue strip and a hex field.

Methods: `ColorPicker:Set(color, silent)`, `ColorPicker:Get()`.

## Stat

```lua
local stat = Tab:CreateStat({
	Name = "Players",
	Value = "12",
})
stat:Set("18")
```

Method: `Stat:Set(value)`.

## Progress

```lua
local progress = Tab:CreateProgress({
	Name = "Loading",
	Value = 0,
})
progress:Set(0.45)
```

`Set` takes `0` to `1`. A value above `1` is read as a percent, so `Set(45)` also works.

## Console

```lua
local console = Tab:CreateConsole({
	Name = "Console",
	Height = 178,
})

console:Log("Script loaded")
console:Log("Something failed", Color3.fromRGB(255, 140, 148))
```

| Key | Type | Meaning |
| --- | --- | --- |
| `Height` | number | Panel height in pixels |
| `MaxLines` | number | Lines kept before the oldest is removed, default 200 |

Methods: `Console:Log(text, color)`, `Console:Clear()`, `Console:SetTitle(text)`.

## Text

```lua
Tab:CreateText({
	Title = "About",
	Content = "Liquid is a free interface library.",
})
```

## Divider

```lua
Tab:CreateDivider()
Tab:CreateDivider("Diagnostics")
```

## Tag

```lua
local tag = Tab:CreateTag({
	Text = "Live",
	Icon = "dot",
	Color = Color3.fromRGB(112, 232, 186),
})

tag:SetText("Updated")
tag:SetColor(Color3.fromRGB(250, 206, 128))
```

## Element flags

Add `Flag = "value_key"` to any control to choose its name in the saved config. Without a flag, the `Name` is used.
