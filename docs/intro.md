# Introduction

Liquid is a free and open source interface library for Roblox script hubs. It gives your script a dark glass window with seventeen elements, config saving and a welcome toast that greets the player by name.

The library loads with `loadstring`. There is no Studio project and no model to insert.

```lua
local Liquid = loadstring(game:HttpGet("https://raw.githubusercontent.com/fsjvdasw/liquid-ui/main/dist/Liquid.luau"))()

local Window = Liquid:CreateWindow({
	Title = "My Script",
	ToggleKey = Enum.KeyCode.RightShift,
})

local Main = Window:CreateTab({ Name = "Main", Icon = "house" })

Main:CreateButton({
	Name = "Run",
	Icon = "play",
	Callback = function()
		Window:Notify({ Title = "Running", Type = "success" })
	end,
})
```

## What you get

- **Liquid glass surface.** A frosted glass layer over an obsidian gradient, with a soft rim and a wide corner radius.
- **Seventeen elements.** Button, toggle, slider, dropdown, input, keybind, color picker, stat, progress, console, text, divider, tag and more.
- **Icons that look native.** Liquid loads the Footagesus icon library and hides icons cleanly when the executor blocks it.
- **Welcome toast.** The player sees their own avatar and display name when your interface opens.
- **Config saving.** Every flagged control writes to disk and restores on the next run.
- **One file.** The release build is minified with darklua, so loading costs one small request.

## Read next

1. [Installation](1-Installation.md)
2. [Window](2-Window.md)
3. [Tabs and sections](3-Tabs-and-Sections.md)
4. [Elements](4-Elements.md)
5. [Notifications and popups](5-Notifications-and-Popups.md)
6. [Welcome toast](6-Welcome-Toast.md)
7. [Saving](7-Saving.md)
8. [Icons](8-Icons.md)
9. [Theming](9-Theming.md)
10. [API reference](10-API-Reference.md)
