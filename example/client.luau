local Liquid = loadstring(game:HttpGet("https://raw.githubusercontent.com/fsjvdasw/liquid-ui/main/dist/Liquid.luau"))()

Liquid:SetIcons("lucide")

local Window = Liquid:CreateWindow({
	Title = "Liquid",
	Subtitle = "Script Hub Interface",
	Icon = "droplets",
	ToggleKey = Enum.KeyCode.RightShift,
	ConfigName = "example",
	Welcome = true,
	WelcomeText = "Welcome back to",
})

local Main = Window:CreateTab({ Name = "Main", Icon = "house" })

local General = Main:CreateSection({ Name = "General", Icon = "sliders-horizontal" })

General:CreateButton({
	Name = "Run script",
	Description = "Starts the current feature",
	Icon = "play",
	Callback = function()
		Window:Notify({
			Title = "Script started",
			Content = "The feature is now running.",
			Type = "success",
		})
	end,
})

General:CreateToggle({
	Name = "Auto farm",
	Description = "Collects resources in the background",
	Icon = "sparkles",
	Value = false,
	Callback = function(value)
		print("auto farm", value)
	end,
})

General:CreateSlider({
	Name = "Walk speed",
	Icon = "gauge",
	Min = 16,
	Max = 200,
	Value = 32,
	Step = 1,
	Callback = function(value)
		print("walk speed", value)
	end,
})

General:CreateDropdown({
	Name = "Mode",
	Description = "Pick one option",
	Icon = "list",
	Options = { "Legit", "Blatant", "Silent" },
	Value = "Legit",
	Callback = function(value)
		print("mode", value)
	end,
})

General:CreateDropdown({
	Name = "Targets",
	Description = "Pick many options",
	Icon = "crosshair",
	Multi = true,
	Options = { "Players", "NPCs", "Objects" },
	Callback = function(values)
		print("targets", table.concat(values, ", "))
	end,
})

General:CreateInput({
	Name = "Webhook",
	Icon = "link",
	Placeholder = "https://",
	Callback = function(text)
		print("webhook", text)
	end,
})

General:CreateKeybind({
	Name = "Toggle menu",
	Icon = "keyboard",
	Default = Enum.KeyCode.RightShift,
	Callback = function(key)
		print("key", key)
	end,
})

General:CreateColorPicker({
	Name = "Accent",
	Icon = "palette",
	Value = Color3.fromRGB(130, 201, 255),
	Callback = function(color)
		print("color", color)
	end,
})

local Status = Window:CreateTab({ Name = "Status", Icon = "activity" })

Status:CreateStat({
	Name = "Players",
	Icon = "users",
	Value = "12",
})

local progress = Status:CreateProgress({
	Name = "Loading assets",
	Icon = "download",
	Value = 0,
})

Status:CreateDivider("Diagnostics")

Status:CreateTag({ Text = "Live", Icon = "dot", Color = Color3.fromRGB(112, 232, 186) })

Status:CreateText({
	Title = "About this build",
	Content = "Liquid is a free and open source interface library for script hubs.",
})

local log = Status:CreateConsole({
	Name = "Console",
	Icon = "terminal",
	Height = 178,
})

Status:CreateButton({
	Name = "Add log line",
	Icon = "plus",
	Callback = function()
		log:Log("Task finished at " .. tostring(workspace:GetServerTimeNow()))
	end,
})

Status:CreateButton({
	Name = "Show popup",
	Icon = "circle-alert",
	Callback = function()
		Window:Popup({
			Title = "Confirm action",
			Content = "This shows how a popup looks inside the window.",
			Buttons = {
				{ Text = "Cancel", Style = "Secondary" },
				{ Text = "Continue", Style = "Primary", Callback = function()
					Window:Notify({ Title = "Confirmed", Type = "success" })
				end },
			},
		})
	end,
})

local Config = Window:CreateTab({ Name = "Config", Icon = "save" })

Config:CreateButton({
	Name = "Save config",
	Icon = "save",
	Callback = function()
		local ok, name = Window:Save()
		Window:Notify({
			Title = if ok then "Config saved" else "Could not save",
			Content = tostring(name),
			Type = if ok then "success" else "error",
		})
	end,
})

Config:CreateButton({
	Name = "Load config",
	Icon = "upload",
	Callback = function()
		local ok, name = Window:Load()
		Window:Notify({
			Title = if ok then "Config loaded" else "Could not load",
			Content = tostring(name),
			Type = if ok then "success" else "error",
		})
	end,
})

Config:CreateButton({
	Name = "Delete config",
	Icon = "trash-2",
	Confirm = true,
	Callback = function()
		Window:Delete()
	end,
})

task.spawn(function()
	for step = 1, 10 do
		progress:Set(step / 10)
		log:Log("Loaded chunk " .. step .. "/10")
		task.wait(0.4)
	end
end)
