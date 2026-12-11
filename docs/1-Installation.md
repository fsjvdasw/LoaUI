# Installation

LoaUI is one file. You do not add it to Roblox Studio. Your script loads it at runtime with `loadstring`.

## Load the library

```lua
local LoaUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/fsjvdasw/LoaUI/main/dist/LoaUI.luau"))()
```

`dist/LoaUI.luau` is the minified build. If you want readable stack traces while you develop, load `dist/LoaUI.debug.luau` instead. Both files export the same API.

## Requirements

| Feature | Requirement |
| --- | --- |
| Core window | `loadstring` and `game:HttpGet` |
| Icons | The same executor access, plus the Footagesus icon library |
| Config saving | `writefile`, `readfile`, `isfile` and `makefolder` |
| Popup and dropdown layering | No extra requirement |

LoaUI checks for file functions before it writes anything. If the executor blocks them, saving returns `false` and the UI keeps working.

## First window

```lua
local LoaUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/fsjvdasw/LoaUI/main/dist/LoaUI.luau"))()

local Window = LoaUI:CreateWindow({
	Title = "My Script",
	Subtitle = "v1.0.0",
	Icon = "droplets",
	ToggleKey = Enum.KeyCode.RightShift,
})

local Tab = Window:CreateTab({ Name = "Main", Icon = "house" })

Tab:CreateButton({
	Name = "Hello",
	Icon = "hand",
	Callback = function()
		Window:Notify({
			Title = "Hello",
			Content = "The window works.",
			Type = "success",
		})
	end,
})
```

Press the toggle key to hide or show the window. The default position is the center of the screen. Drag the title bar to move it.

## Next steps

- [Window options](2-Window.md)
- [Tabs and sections](3-Tabs-and-Sections.md)
- [Elements](4-Elements.md)
