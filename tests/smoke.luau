local checked = 0
local function check(condition, message)
	checked += 1
	if not condition then
		error("check failed: " .. message, 0)
	end
end

local window = Liquid:CreateWindow({
	Title = "Liquid",
	Subtitle = "Smoke",
	Icon = "droplets",
	ToggleKey = Enum.KeyCode.RightShift,
	ConfigName = "smoke",
	Welcome = true,
	WelcomeText = "Welcome to",
})

check(#window.tabs == 0, "window starts without tabs")

local tab = window:CreateTab({ Name = "Main", Icon = "house" })
check(tab.selected == true, "first tab is selected")
check(#window.tabs == 1, "tab was registered")

local section = tab:CreateSection({ Name = "General", Icon = "sliders-horizontal" })
check(#tab.sections == 1, "section was registered")

local clicked = 0
local button = section:CreateButton({
	Name = "Run script",
	Description = "Runs the feature",
	Icon = "play",
	Callback = function()
		clicked += 1
	end,
})
check(button.row.Frame ~= nil, "button row exists")

local hitbox = button.row.Frame:FindFirstChildOfClass("TextButton")
check(hitbox ~= nil, "button hitbox exists")
fire(hitbox, "MouseButton1Click")
check(clicked == 1, "button callback ran")

local toggle = section:CreateToggle({
	Name = "Auto farm",
	Description = "Farms for you",
	Icon = "sparkles",
})
check(toggle:Get() == false, "toggle starts off")
local toggleHitbox = toggle.row.Frame:FindFirstChildOfClass("TextButton")
fire(toggleHitbox, "MouseButton1Click")
check(toggle:Get() == true, "toggle switched on")
toggle:Set(false, true)
check(toggle:Get() == false, "toggle set off silently")

local slider = section:CreateSlider({ Name = "Speed", Min = 0, Max = 100, Value = 12 })
check(slider:Get() == 12, "slider keeps the start value")
slider:Set(64)
check(slider:Get() == 64, "slider value set")
slider:Set(400)
check(slider:Get() == 100, "slider clamps high")
slider:Set(-20)
check(slider:Get() == 0, "slider clamps low")

local dropdown = section:CreateDropdown({
	Name = "Mode",
	Options = { "Legit", "Blatant" },
	Value = "Legit",
})
check(dropdown:Get() == "Legit", "dropdown keeps the start value")
fire(dropdown.field, "MouseButton1Click")
check(dropdown.open == true, "dropdown opens")
local option = dropdown.optionButtons[2]
fire(option, "MouseButton1Click")
check(dropdown:Get() == "Blatant", "dropdown selection works")
check(dropdown.open == false, "dropdown closes after a pick")

local multi = section:CreateDropdown({
	Name = "Targets",
	Multi = true,
	Options = { "Players", "NPCs" },
})
fire(multi.field, "MouseButton1Click")
fire(multi.optionButtons[1], "MouseButton1Click")
fire(multi.optionButtons[2], "MouseButton1Click")
local selected = multi:Get()
check(#selected == 2, "multi dropdown collects values")
multi:Set({ "Players" })
check(#multi:Get() == 1, "multi dropdown set works")
fire(multi.field, "MouseButton1Click")

local input = section:CreateInput({ Name = "Webhook", Placeholder = "https://" })
input:Set("https://example.com")
check(input:Get() == "https://example.com", "input value set")

local keybind = section:CreateKeybind({ Name = "Bind", Default = Enum.KeyCode.F })
check(keybind:Get() == Enum.KeyCode.F, "keybind keeps the default")
keybind:Set(Enum.KeyCode.G)
check(keybind:Get() == Enum.KeyCode.G, "keybind set works")
check(keybind:Serialize() == "G", "keybind serializes to a name")

local picker = section:CreateColorPicker({ Name = "Accent", Value = Color3.fromRGB(255, 0, 0) })
picker:Set(Color3.fromRGB(0, 255, 0))
local color = picker:Get()
check(math.floor(color.G * 255 + 0.5) == 255, "color picker set works")
check(picker:Serialize() == "#00FF00", "color picker serializes to hex")
picker:Deserialize("#0000FF")
check(math.floor(picker:Get().B * 255 + 0.5) == 255, "color picker deserializes hex")
fire(picker.field, "MouseButton1Click")
check(picker.open == true, "color picker opens")
picker:Close()

local stat = section:CreateStat({ Name = "Players", Value = "3" })
stat:Set("9")
check(stat:Get() == "9", "stat value set")

local progress = section:CreateProgress({ Name = "Loading", Value = 0 })
progress:Set(0.4)
check(math.abs(progress:Get() - 0.4) < 0.001, "progress set works")
progress:Set(80)
check(math.abs(progress:Get() - 0.8) < 0.001, "progress accepts percent")

local console = section:CreateConsole({ Name = "Console" })
console:Log("first line")
console:Log("second line", Color3.fromRGB(255, 255, 255))
check(#console.lines == 2, "console logged lines")
console:Clear()
check(#console.lines == 0, "console cleared")

section:CreateText({ Title = "About", Content = "Liquid is free." })
section:CreateDivider("More")
section:CreateTag({ Text = "Live", Icon = "dot" })
check(#section.elements >= 14, "section holds every element")

local other = window:CreateTab({ Name = "Status", Icon = "activity" })
window:SelectTab(other)
check(other.selected == true, "tab switch works")
check(tab.selected == false, "old tab is not selected")
window:SelectTab(tab)

window:Notify({ Title = "Ready", Content = "All elements rendered.", Type = "success" })
check(#window.notifications == 1, "notification was queued")

window:Popup({
	Title = "Confirm",
	Content = "Continue?",
	Buttons = {
		{ Text = "Cancel", Style = "Secondary" },
		{ Text = "Continue", Style = "Primary" },
	},
})
check(#window.overlayLayer:GetChildren() >= 1, "popup was added")

window:Toast({ Avatar = 1234, Title = "Tester", Subtitle = "Welcome to Liquid" })
check(#window.toasts == 1, "toast was queued")

local saved = window:Save("smoke")
check(saved == true, "config saved")
local loaded = window:Load("smoke")
check(loaded == true, "config loaded")
local configs = window:GetConfigs()
check(#configs == 1, "config list works")

window:SetMinimized(true)
check(window.minimized == true, "window minimizes")
window:SetMinimized(false)
check(window.minimized == false, "window restores")

window:SetVisible(false)
check(window.visible == false, "window hides")
window:SetVisible(true)
check(window.visible == true, "window shows")

settle(200)

console:Log("after settle")
window:Destroy()
check(window.destroyed == true, "window destroys")
settle(20)

print("smoke ok: " .. tostring(checked) .. " checks")
