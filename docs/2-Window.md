# Window

Every interface starts with one window. `CreateWindow` returns the window object that owns tabs, notifications, popups and configs.

```lua
local Window = Liquid:CreateWindow({
	Title = "Liquid",
	Subtitle = "Script Hub Interface",
	Icon = "droplets",
	ToggleKey = Enum.KeyCode.RightShift,
	ConfigName = "default",
	Welcome = true,
})
```

## Options

| Option | Type | Default | Meaning |
| --- | --- | --- | --- |
| `Title` | string | `"Liquid"` | Name in the title bar and the welcome toast |
| `Subtitle` | string | `""` | Smaller line under the title |
| `Icon` | string | `"droplets"` | Footagesus icon name for the logo |
| `Size` | `UDim2` | `632 x 442` | Window size |
| `ToggleKey` | `Enum.KeyCode` | none | Key that hides or shows the window |
| `ConfigName` | string | `"config"` | Default file name for saving |
| `AutoSave` | boolean | `true` | Writes a config two seconds after a control changes |
| `Welcome` | boolean | `true` | Shows the welcome toast on open |
| `WelcomeText` | string | `"Welcome to"` | Text before the window title in the toast |
| `WelcomeAvatar` | boolean | `true` | Shows the player headshot |
| `WelcomeDelay` | number | `0.85` | Seconds before the toast appears |
| `WelcomeDuration` | number | `6` | Seconds the toast stays |

## Methods

### Window:CreateTab

```lua
local Tab = Window:CreateTab({ Name = "Main", Icon = "house" })
```

### Window:SelectTab

```lua
Window:SelectTab(Tab)
```

### Window:GetTab

```lua
local Tab = Window:GetTab("Main")
```

### Window:SetToggleKey

```lua
Window:SetToggleKey(Enum.KeyCode.Insert)
```

### Window:SetVisible

```lua
Window:SetVisible(false)
Window:SetVisible(true)
```

### Window:Toggle

```lua
Window:Toggle()
```

### Window:SetMinimized

The window shrinks to a small title bar and keeps its position.

```lua
Window:SetMinimized(true)
Window:SetMinimized(false)
```

### Window:Notify

```lua
Window:Notify({
	Title = "Saved",
	Content = "Your settings are on disk.",
	Type = "success",
	Duration = 4,
})
```

### Window:Popup

```lua
Window:Popup({
	Title = "Delete config",
	Content = "This cannot be undone.",
	Buttons = {
		{ Text = "Cancel", Style = "Secondary" },
		{ Text = "Delete", Style = "Danger", Callback = function()
			Window:Delete()
		end },
	},
})
```

### Window:Toast

```lua
Window:Toast({
	Avatar = game:GetService("Players").LocalPlayer.UserId,
	Title = "Tester",
	Subtitle = "Welcome back",
	Duration = 5,
})
```

### Window:Save, Window:Load, Window:Delete, Window:GetConfigs

See [Saving](7-Saving.md).

### Window:Destroy

```lua
Window:Destroy()
```

This disconnects every connection and removes the interface from the screen.
