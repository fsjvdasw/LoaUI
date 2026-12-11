# Notifications and Popups

Notifications appear in the top right corner. Popups sit in the center of the screen and block input until the player answers.

## Notifications

```lua
Window:Notify({
	Title = "Script loaded",
	Content = "Use the toggle key to open the menu.",
	Type = "success",
})
```

| Key | Type | Meaning |
| --- | --- | --- |
| `Title` | string | Bold line, default `"Notification"` |
| `Content` | string | Body text |
| `Type` | string | `info`, `success`, `warning`, `error`, `loading` |
| `Icon` | string | Replaces the type icon |
| `Color` | `Color3` | Replaces the badge color |
| `Duration` | number | Seconds on screen. Without it the time grows with the text |

```lua
local note = Window:Notify({
	Title = "Saving",
	Type = "loading",
	Duration = 10,
})

task.wait(2)
note:Close()
```

Click a notification to close it. Hovering pauses its timer. The window keeps four cards and retires the oldest one.

## Popups

```lua
Window:Popup({
	Title = "Delete config",
	Content = "This removes the saved file for this game.",
	Icon = "trash-2",
	Dismissable = true,
	Buttons = {
		{ Text = "Cancel", Style = "Secondary" },
		{ Text = "Delete", Style = "Danger", Callback = function()
			Window:Delete()
		end },
	},
})
```

| Key | Type | Meaning |
| --- | --- | --- |
| `Title` | string | Heading |
| `Content` | string | Body text |
| `Icon` | string | Footagesus icon name |
| `Buttons` | table | Buttons from top to bottom |
| `Dismissable` | boolean | Allows a click on the dark cover to close, default `true` |

Button styles are `Primary`, `Secondary` and `Danger`. The popup closes before the callback runs, so the callback can open another popup.

## Toast

A toast is a glass pill at the top of the screen. Liquid uses it for the welcome message.

```lua
Window:Toast({
	Avatar = game:GetService("Players").LocalPlayer.UserId,
	Title = "Tester",
	Subtitle = "Loaded",
	Duration = 5,
})
```

`Avatar` takes a user id and shows that headshot. Without it, pass `Icon`.

Methods: `Toast:Close()`.
