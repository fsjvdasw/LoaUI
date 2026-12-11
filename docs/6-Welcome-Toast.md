# Welcome toast

When a player runs your script, Liquid slides a glass pill down from the top of the screen. The pill shows the player headshot, their display name and the name of your interface. The animation fades in, settles, waits, then lifts away.

The toast turns on by default.

```lua
local Window = Liquid:CreateWindow({
	Title = "My Script",
	Welcome = true,
	WelcomeText = "Welcome back to",
})
```

## Options

| Option | Type | Default | Meaning |
| --- | --- | --- | --- |
| `Welcome` | boolean | `true` | Set `false` to turn the toast off |
| `WelcomeText` | string | `"Welcome to"` | Text before the window title |
| `WelcomeAvatar` | boolean | `true` | Shows the player headshot |
| `WelcomeDelay` | number | `0.85` | Seconds to wait after the window opens |
| `WelcomeDuration` | number | `6` | Seconds the toast stays |

The pill reads from `Players.LocalPlayer`, so the name is always local. It uses the `AvatarHeadShot` thumbnail at `420` by `420` pixels, which stays sharp on high density screens.

## Behavior

- The pill starts above the screen and slides down with an exponential curve.
- Hovering pauses the timer.
- Clicking the pill closes it early.
- Liquid keeps three toasts at once and closes the oldest.

## Show it again

```lua
local Players = game:GetService("Players")
local player = Players.LocalPlayer

Window:Toast({
	Avatar = player.UserId,
	Title = player.DisplayName,
	Subtitle = "Welcome back to My Script",
	Duration = 6,
})
```

For a toast without an avatar, pass `Icon` instead. For a plain message, use [notifications](5-Notifications-and-Popups.md).
