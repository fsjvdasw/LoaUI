# API reference

This page lists every public function in Liquid 1.0.0.

## Library

| Function | Returns | Notes |
| --- | --- | --- |
| `Liquid:CreateWindow(options)` | `Window` | Builds the interface and returns it |
| `Liquid:SetTheme(theme)` | `table` | Merges a table into the theme, or loads a preset by name |
| `Liquid:SetIcons(type)` | none | Sets the Footagesus icon set, default `lucide` |
| `Liquid:Notify(options)` | `Notification` | Shortcut to the last window |
| `Liquid:Toast(options)` | `Toast` | Shortcut to the last window |
| `Liquid:Popup(options)` | `Popup` | Shortcut to the last window |

Fields: `Liquid.Version`, `Liquid.Themes`, `Liquid.Icons`, `Liquid.Saving`.

## Window options

`Title`, `Subtitle`, `Icon`, `Size`, `ToggleKey`, `ConfigName`, `AutoSave`, `Welcome`, `WelcomeText`, `WelcomeAvatar`, `WelcomeDelay`, `WelcomeDuration`, `Theme`.

## Window methods

| Method | Notes |
| --- | --- |
| `Window:CreateTab(options)` | Returns a `Tab` |
| `Window:SelectTab(tab)` | Shows a tab |
| `Window:GetTab(name)` | Returns a `Tab` or `nil` |
| `Window:SetToggleKey(key)` | Changes the show and hide key |
| `Window:SetVisible(boolean)` | Shows or hides the window |
| `Window:Toggle()` | Flips visibility |
| `Window:SetMinimized(boolean)` | Collapses to the title bar |
| `Window:Notify(options)` | Returns a `Notification` |
| `Window:Toast(options)` | Returns a `Toast` |
| `Window:Popup(options)` | Returns a `Popup` |
| `Window:Save(name)` | Returns `ok`, `message` |
| `Window:Load(name)` | Returns `ok`, `message` |
| `Window:Delete(name)` | Returns `ok` |
| `Window:GetConfigs()` | Returns a list of names |
| `Window:SetAutoSave(boolean)` | Turns automatic writes on or off |
| `Window:Destroy()` | Removes the interface |

## Tab methods

`CreateSection`, `CreateButton`, `CreateToggle`, `CreateSlider`, `CreateDropdown`, `CreateInput`, `CreateKeybind`, `CreateColorPicker`, `CreateStat`, `CreateProgress`, `CreateConsole`, `CreateText`, `CreateDivider`, `CreateTag`, `Destroy`.

Fields: `Name`, `Icon`, `selected`, `page`, `button`, `sections`, `elements`.

## Section methods

Same creators as a tab, plus `Destroy`.

Fields: `Name`, `frame`, `items`, `elements`.

## Control objects

Every control has `Name`, `Flag` and `Destroy`.

| Control | Methods |
| --- | --- |
| Button | `Fire()`, `SetText(text)` |
| Toggle | `Set(value, silent)`, `Get()` |
| Slider | `Set(value, silent)`, `Get()` |
| Dropdown | `Set(value, silent)`, `Get()`, `SetOptions(list)`, `Open()`, `Close()` |
| Input | `Set(text, silent)`, `Get()`, `SetPlaceholder(text)` |
| Keybind | `Set(key, silent)`, `Get()` |
| Color picker | `Set(color, silent)`, `Get()` |
| Stat | `Set(value)` |
| Progress | `Set(value)` |
| Console | `Log(text, color)`, `Clear()`, `SetTitle(text)` |
| Text | `SetContent(text)` |
| Tag | `SetText(text)`, `SetColor(color)` |
| Notification | `Close()` |
| Toast | `Close()` |
| Popup | `Close()` |

`silent` applies the value without running the callback. It is useful when you restore state yourself.

## Notify options

`Title`, `Content`, `Type`, `Icon`, `Color`, `Duration`. Types are `info`, `success`, `warning`, `error` and `loading`.

## Popup options

`Title`, `Content`, `Icon`, `Dismissable`, `Buttons`. A button has `Text`, `Style` and `Callback`. Styles are `Primary`, `Secondary` and `Danger`.

## Toast options

`Avatar` (user id), `Icon`, `Title`, `Subtitle`, `Duration`.

## Events

Elements do not expose signals. Pass a `Callback` instead. If a callback raises an error, Liquid catches it and shows an error notification, so one broken feature does not stop the interface.
