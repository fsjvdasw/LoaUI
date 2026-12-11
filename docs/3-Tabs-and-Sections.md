# Tabs and Sections

Tabs sit in the left sidebar. Sections group elements inside a tab.

## Create a tab

```lua
local Main = Window:CreateTab({ Name = "Main", Icon = "house" })
local Settings = Window:CreateTab({ Name = "Settings", Icon = "settings" })
```

The first tab opens by itself. `Name` and `Icon` are both optional.

## Create a section

```lua
local Combat = Main:CreateSection({ Name = "Combat", Icon = "swords" })
local Visuals = Main:CreateSection({ Name = "Visuals", Icon = "eye" })
```

Sections draw a small header and a divider line. A new section becomes the target for the next elements you create on the tab.

```lua
local Combat = Main:CreateSection("Combat")

Combat:CreateButton({ Name = "Aim assist" })
Combat:CreateToggle({ Name = "Auto parry" })

Main:CreateSection("Visuals")
Main:CreateToggle({ Name = "Boxes" })
```

Elements created with `Main:Create...` go into the most recent section. Sections created with `Combat:Create...` always go into that section.

## Element creators

Tabs and sections share the same creator names:

| Creator | Element |
| --- | --- |
| `CreateButton` | [Button](4-Elements.md) |
| `CreateToggle` | [Toggle](4-Elements.md) |
| `CreateSlider` | [Slider](4-Elements.md) |
| `CreateDropdown` | [Dropdown](4-Elements.md) |
| `CreateInput` | [Input](4-Elements.md) |
| `CreateKeybind` | [Keybind](4-Elements.md) |
| `CreateColorPicker` | [Color picker](4-Elements.md) |
| `CreateStat` | [Stat](4-Elements.md) |
| `CreateProgress` | [Progress](4-Elements.md) |
| `CreateConsole` | [Console](4-Elements.md) |
| `CreateText` | [Text](4-Elements.md) |
| `CreateDivider` | [Divider](4-Elements.md) |
| `CreateTag` | [Tag](4-Elements.md) |
