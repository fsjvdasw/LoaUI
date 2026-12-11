local icons = {}

icons.url = "https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"

local library = nil
local attempted = false
local cache = {}

local function loadLibrary()
	if attempted then
		return library
	end
	attempted = true
	local ok, result = pcall(function()
		local loader = loadstring
		if type(loader) ~= "function" or type(game.HttpGetAsync) ~= "function" then
			return nil
		end
		return loader(game:HttpGetAsync(icons.url))()
	end)
	if ok and type(result) == "table" then
		library = result
		pcall(function()
			library.SetIconsType("lucide")
		end)
	end
	return library
end

function icons.setType(iconType)
	local current = loadLibrary()
	if current then
		pcall(function()
			current.SetIconsType(iconType)
		end)
		cache = {}
	end
end

function icons.ready()
	return loadLibrary() ~= nil
end

function icons.get(name)
	if type(name) ~= "string" or name == "" then
		return nil
	end
	if cache[name] then
		return cache[name]
	end
	local current = loadLibrary()
	if not current then
		return nil
	end
	local ok, asset = pcall(function()
		return current.GetIcon(name)
	end)
	if ok and type(asset) == "string" and asset ~= "" then
		cache[name] = asset
		return asset
	end
	return nil
end

function icons.image(parent, name, props)
	props = props or {}
	local asset = icons.get(name)
	local label = Instance.new("ImageLabel")
	label.BackgroundTransparency = 1
	label.BorderSizePixel = 0
	label.Image = asset or ""
	label.ImageTransparency = if asset then (props.Transparency or 0) else 1
	label.Size = props.Size or UDim2.fromOffset(16, 16)
	label.Position = props.Position
	label.AnchorPoint = props.AnchorPoint
	label.ImageColor3 = props.Color or Color3.fromRGB(255, 255, 255)
	label.ZIndex = props.ZIndex
	label.Name = props.Name or "Icon"
	label.Visible = asset ~= nil
	label.ScaleType = Enum.ScaleType.Fit
	label.Parent = parent
	return label
end

return icons
