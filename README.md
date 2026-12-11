# LoaUI

A free and open source interface library for Roblox script hubs. LoaUI draws a frosted glass window over an obsidian base, ships seventeen elements, saves configs to disk, and greets the player with a welcome toast that shows their avatar and display name.

## Install

Load the minified file with `loadstring`, then build your menu.

```lua
local LoaUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/fsjvdasw/LoaUI/main/dist/LoaUI.luau"))()

local Window = LoaUI:CreateWindow({
	Title = "LoaUI",
	ToggleKey = Enum.KeyCode.RightShift,
})

local Main = Window:CreateTab({ Name = "Main", Icon = "house" })

Main:CreateButton({
	Name = "Run script",
	Icon = "play",
	Callback = function()
		Window:Notify({ Title = "Started", Type = "success" })
	end,
})
```

## Elements

Button, toggle, slider, dropdown, input, keybind, color picker, stat, progress, console, text, divider, tag, notifications, popups, config saving and icons.

## Docs

Read the guides in the documentation sidebar. Start with [Installation](docs/Installation), then [Window](docs/Window) and [Elements](docs/Elements).

The full example is in [`example/client.luau`](https://github.com/fsjvdasw/LoaUI/blob/main/example/client.luau). Build and test notes are in [`CONTRIBUTING.md`](https://github.com/fsjvdasw/LoaUI/blob/main/CONTRIBUTING.md).

## Credits

Icons come from [Footagesus/Icons](https://github.com/Footagesus/Icons). The build uses [darklua](https://darklua.com).

## License

MIT. See [LICENSE](https://github.com/fsjvdasw/LoaUI/blob/main/LICENSE).
