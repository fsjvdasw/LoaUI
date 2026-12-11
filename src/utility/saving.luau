local HttpService = game:GetService("HttpService")

local saving = {}

saving.root = "Liquid"

local function available()
	return type(writefile) == "function"
		and type(readfile) == "function"
		and type(isfile) == "function"
		and type(makefolder) == "function"
end

function saving.ready()
	return available()
end

local function placeFolder()
	return saving.root .. "/" .. tostring(game.PlaceId)
end

local function configPath(name)
	return placeFolder() .. "/" .. tostring(name) .. ".json"
end

local function ensureFolder()
	if not available() then
		return
	end
	pcall(function()
		if type(isfolder) == "function" and not isfolder(saving.root) then
			makefolder(saving.root)
		end
	end)
	pcall(function()
		if type(isfolder) == "function" and not isfolder(placeFolder()) then
			makefolder(placeFolder())
		end
	end)
end

function saving.save(window, name)
	if not available() then
		return false, "executor does not support file saving"
	end
	name = name or window.configName or "default"
	ensureFolder()

	local data = {}
	for _, control in ipairs(window.controls) do
		if control.Flag and control.Flag ~= "" then
			local ok, value = pcall(function()
				if control.Serialize then
					return control:Serialize()
				end
				return control:Get()
			end)
			if ok then
				data[control.Flag] = value
			end
		end
	end

	local ok, encoded = pcall(function()
		return HttpService:JSONEncode(data)
	end)
	if not ok then
		return false, "could not encode config"
	end

	local written = pcall(function()
		writefile(configPath(name), encoded)
	end)
	if not written then
		return false, "could not write config"
	end
	return true, name
end

function saving.load(window, name)
	if not available() then
		return false, "executor does not support file reading"
	end
	name = name or window.configName or "default"
	if type(isfile) == "function" and not isfile(configPath(name)) then
		return false, "config not found"
	end

	local ok, raw = pcall(function()
		return readfile(configPath(name))
	end)
	if not ok or type(raw) ~= "string" then
		return false, "could not read config"
	end

	local decoded, data = pcall(function()
		return HttpService:JSONDecode(raw)
	end)
	if not decoded or type(data) ~= "table" then
		return false, "config is not valid"
	end

	for _, control in ipairs(window.controls) do
		local value = control.Flag and data[control.Flag]
		if value ~= nil then
			task.spawn(function()
				local applied = pcall(function()
					if control.Deserialize then
						control:Deserialize(value)
					else
						control:Set(value)
					end
				end)
				if not applied and window.Notify then
					window:Notify({
						Title = "Config",
						Content = tostring(control.Flag) .. " could not be loaded",
						Type = "error",
					})
				end
			end)
		end
	end

	return true, name
end

function saving.delete(name)
	if not available() then
		return false, "executor does not support file deletion"
	end
	local target = configPath(name)
	if type(isfile) == "function" and not isfile(target) then
		return false, "config not found"
	end
	if type(delfile) == "function" then
		local ok = pcall(function()
			delfile(target)
		end)
		return ok
	end
	return false, "executor does not support file deletion"
end

function saving.list()
	if not available() or type(listfiles) ~= "function" then
		return {}
	end
	local ok, files = pcall(function()
		return listfiles(placeFolder())
	end)
	if not ok or type(files) ~= "table" then
		return {}
	end
	local names = {}
	for _, path in ipairs(files) do
		local name = tostring(path):match("([^/\\]+)%.json$")
		if name then
			table.insert(names, name)
		end
	end
	table.sort(names)
	return names
end

return saving
