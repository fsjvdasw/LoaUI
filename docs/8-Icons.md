# Icons

Liquid uses the [Footagesus icon library](https://github.com/Footagesus/Icons). The library downloads once when the first icon is needed, then keeps a cache.

```lua
Liquid:SetIcons("lucide")
```

Supported sets include `lucide`, `craft`, `geist`, `solar` and `sfsymbols`. The default is `lucide`.

## Use an icon

Pass an icon name to any element:

```lua
Tab:CreateButton({ Name = "Run", Icon = "play" })
Tab:CreateToggle({ Name = "Auto farm", Icon = "sparkles" })
Tab:CreateSlider({ Name = "Speed", Icon = "gauge" })
Tab:CreateTab({ Name = "Status", Icon = "activity" })
```

Set a prefix to pick a set for one icon:

```lua
Icon = "geist:accessibility-unread"
Icon = "sfsymbols:HouseFill"
```

## Use an icon outside the library

```lua
local asset = Liquid.Icons.get("house")

local image = Instance.new("ImageLabel")
image.Image = asset or ""
image.Size = UDim2.fromOffset(20, 20)
image.Parent = parent
```

`Liquid.Icons.get` returns `nil` when the name is unknown or when the executor blocks the download.

## Fallback

When the icon library cannot load, Liquid hides the image labels and keeps the text. Nothing in the layout moves and no error reaches your script.

## Icon names

Browse the full list in the [Footagesus repository](https://github.com/Footagesus/Icons). Common names:

`house`, `settings`, `play`, `pause`, `trash-2`, `save`, `upload`, `download`, `sparkles`, `gauge`, `users`, `activity`, `terminal`, `palette`, `keyboard`, `list`, `crosshair`, `circle-alert`, `circle-check`, `circle-x`, `triangle-alert`, `chevron-right`, `chevron-down`, `check`, `x`, `minus`, `link`, `droplets`.
