# Saving

Liquid writes every flagged control to a JSON file, then restores the values later. This works without extra code because each control registers itself when you create it.

## Automatic saving

`AutoSave` is on by default. Two seconds after the last change, Liquid writes a file named after `ConfigName`.

```lua
local Window = Liquid:CreateWindow({
	Title = "My Script",
	ConfigName = "main",
	AutoSave = true,
})
```

Files live in `Liquid/<PlaceId>/<ConfigName>.json`. The place id keeps configs from different games apart.

## Manual saving

```lua
local ok, name = Window:Save("combat")
local loaded, message = Window:Load("combat")
local deleted = Window:Delete("combat")
local names = Window:GetConfigs()
```

`Save` and `Load` return `true` or `false`, plus a name or an error message.

## Turn off automatic saving

```lua
Window:SetAutoSave(false)
```

## Flags

A control is saved under `Flag`. Without a flag, Liquid uses `Name`.

```lua
Tab:CreateSlider({
	Name = "Walk speed",
	Flag = "walk_speed",
})
```

```lua
Tab:CreateColorPicker({
	Name = "Accent",
	Flag = "accent",
})
```

Colors are stored as `#RRGGBB` strings. Keybinds are stored as key names. Multi dropdowns are stored as a list.

## Loading a config button

```lua
Tab:CreateButton({
	Name = "Load last config",
	Icon = "upload",
	Callback = function()
		local ok, message = Window:Load()
		Window:Notify({
			Title = if ok then "Config loaded" else "Load failed",
			Content = tostring(message),
			Type = if ok then "success" else "error",
		})
	end,
})
```

Loaded values apply to the controls and run their callbacks, so your features update at once.

## When saving is not available

Some executors block file functions. Liquid checks `writefile`, `readfile`, `isfile` and `makefolder` before it writes. When they are missing, `Save` returns `false` and a message. The window and every control keep working.
