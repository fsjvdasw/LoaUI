# Liquid

Liquid is a free and open source interface library for Roblox script hubs. It draws a frosted liquid glass window over an obsidian base, ships seventeen elements, saves configs to disk, loads icons from the Footagesus icon set, and greets the player with a welcome toast that shows their avatar and display name.

The whole library is one minified file. Load it with `loadstring`, then build your menu.

## Install

```lua
local Liquid = loadstring(game:HttpGet("https://raw.githubusercontent.com/fsjvdasw/liquid-ui/main/dist/Liquid.luau"))()

local Window = Liquid:CreateWindow({
	Title = "Liquid",
	Subtitle = "v1.0.0",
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

A larger example with every element is in [`example/client.luau`](example/client.luau).

## Elements

- Button, toggle, slider, dropdown, input, keybind, color picker
- Stat, progress, console, text, divider, tag
- Notifications, popups
- Config saving with automatic writes
- Icons from the Footagesus icon library
- Welcome toast with the player avatar and display name

## Docs

Full guides are in [`docs/`](docs) and publish with Moonwave. The build config is [`moonwave.toml`](moonwave.toml).

## Build

The source lives in `src`. The build script joins the modules into one file, then darklua minifies it.

```sh
node scripts/build.mjs
```

Output:

- `dist/Liquid.luau`, the minified file that users load
- `dist/Liquid.debug.luau`, the same file without minification, for reading stack traces

## Test

The smoke test runs the library in a headless Luau runtime with a small Roblox API stub. It builds a window, creates every element, clicks controls, saves and loads a config, then destroys the window.

```sh
node scripts/test.mjs
```

Set `LUAU_BIN` if the Luau interpreter is not at the default path.

## Icons

Icons come from [Footagesus/Icons](https://github.com/Footagesus/Icons). Liquid loads that library at runtime and falls back to text only labels when the executor blocks it.

## License

MIT. See [LICENSE](LICENSE).
