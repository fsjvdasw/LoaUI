local signalMethods = {}
signalMethods.__index = signalMethods

local function newSignal()
	return setmetatable({ handlers = {} }, signalMethods)
end

function signalMethods:Connect(callback)
	table.insert(self.handlers, callback)
	return {
		Connected = true,
		Disconnect = function(connection)
			connection.Connected = false
		end,
	}
end

function signalMethods:Wait()
	return true
end

function signalMethods:Fire(...)
	for _, callback in ipairs(self.handlers) do
		callback(...)
	end
end

local Vector2 = {}
Vector2.__index = Vector2
Vector2.__type = "Vector2"

function Vector2.new(x, y)
	return setmetatable({ X = x or 0, Y = y or 0 }, Vector2)
end

Vector2.__sub = function(a, b)
	return Vector2.new(a.X - b.X, a.Y - b.Y)
end

Vector2.__add = function(a, b)
	return Vector2.new(a.X + b.X, a.Y + b.Y)
end

local UDim = {}
UDim.__index = UDim
UDim.__type = "UDim"

function UDim.new(scale, offset)
	return setmetatable({ Scale = scale or 0, Offset = offset or 0 }, UDim)
end

local UDim2 = {}
UDim2.__index = UDim2
UDim2.__type = "UDim2"

function UDim2.new(xScale, xOffset, yScale, yOffset)
	return setmetatable({
		X = UDim.new(xScale, xOffset),
		Y = UDim.new(yScale, yOffset),
	}, UDim2)
end

function UDim2.fromScale(x, y)
	return UDim2.new(x, 0, y, 0)
end

function UDim2.fromOffset(x, y)
	return UDim2.new(0, x, 0, y)
end

local Color3 = {}
Color3.__index = Color3
Color3.__type = "Color3"

function Color3.new(r, g, b)
	return setmetatable({ R = r or 0, G = g or 0, B = b or 0 }, Color3)
end

function Color3.fromRGB(r, g, b)
	return Color3.new((r or 0) / 255, (g or 0) / 255, (b or 0) / 255)
end

function Color3.fromHSV(h, s, v)
	h = (h % 1) * 6
	local i = math.floor(h)
	local f = h - i
	local p = v * (1 - s)
	local q = v * (1 - f * s)
	local t = v * (1 - (1 - f) * s)
	if i == 0 then
		return Color3.new(v, t, p)
	elseif i == 1 then
		return Color3.new(q, v, p)
	elseif i == 2 then
		return Color3.new(p, v, t)
	elseif i == 3 then
		return Color3.new(p, q, v)
	elseif i == 4 then
		return Color3.new(t, p, v)
	end
	return Color3.new(v, p, q)
end

function Color3.toHSV(color)
	local r, g, b = color.R, color.G, color.B
	local max = math.max(r, g, b)
	local min = math.min(r, g, b)
	local delta = max - min
	local h = 0
	if delta > 0 then
		if max == r then
			h = ((g - b) / delta) % 6
		elseif max == g then
			h = (b - r) / delta + 2
		else
			h = (r - g) / delta + 4
		end
		h = h / 6
	end
	local s = if max == 0 then 0 else delta / max
	return h, s, max
end

function Color3.fromHex(hex)
	local value = tostring(hex):gsub("#", "")
	return Color3.fromRGB(
		tonumber(value:sub(1, 2), 16) or 0,
		tonumber(value:sub(3, 4), 16) or 0,
		tonumber(value:sub(5, 6), 16) or 0
	)
end

function Color3:ToHex()
	return string.format("%02X%02X%02X", math.floor(self.R * 255 + 0.5), math.floor(self.G * 255 + 0.5), math.floor(self.B * 255 + 0.5))
end

local ColorSequence = {}
ColorSequence.__type = "ColorSequence"

function ColorSequence.new(a, b)
	if type(a) == "table" and a[1] then
		return setmetatable({ keypoints = a }, ColorSequence)
	end
	return setmetatable({ keypoints = { a, b } }, ColorSequence)
end

local ColorSequenceKeypoint = {}
function ColorSequenceKeypoint.new(time, color)
	return { Time = time, Value = color }
end

local NumberSequence = {}
NumberSequence.__type = "NumberSequence"

function NumberSequence.new(a, b)
	if type(a) == "table" and a[1] then
		return setmetatable({ keypoints = a }, NumberSequence)
	end
	return setmetatable({ keypoints = { a, b } }, NumberSequence)
end

local NumberSequenceKeypoint = {}
function NumberSequenceKeypoint.new(time, value)
	return { Time = time, Value = value }
end

local Rect = {}
Rect.__type = "Rect"

function Rect.new(minX, minY, maxX, maxY)
	return setmetatable({ Min = Vector2.new(minX, minY), Max = Vector2.new(maxX, maxY) }, Rect)
end

local TweenInfo = {}
TweenInfo.__type = "TweenInfo"

function TweenInfo.new(time, style, direction, repeatCount, reverses, delay)
	return { Time = time, Style = style, Direction = direction, Delay = delay }
end

local enumGroup = {}
enumGroup.__index = function(self, name)
	local item = setmetatable({ Name = name, Value = 0 }, { __type = "EnumItem" })
	rawset(self, name, item)
	return item
end

Enum = setmetatable({}, {
	__index = function(self, key)
		local group = setmetatable({}, enumGroup)
		rawset(self, key, group)
		return group
	end,
})

local instanceMethods = {}
local instanceDefaults = {}
local eventNames = {
	MouseEnter = true,
	MouseLeave = true,
	MouseMoved = true,
	InputBegan = true,
	InputChanged = true,
	InputEnded = true,
	MouseButton1Click = true,
	MouseButton1Down = true,
	MouseButton1Up = true,
	Focused = true,
	FocusLost = true,
	Changed = true,
	Activated = true,
}

local instanceMeta = {
	__index = function(self, key)
		local raw = rawget(self, key)
		if raw ~= nil then
			return raw
		end
		local method = instanceMethods[key]
		if method then
			return method
		end
		if eventNames[key] then
			local signals = rawget(self, "_signals")
			if not signals then
				signals = {}
				rawset(self, "_signals", signals)
			end
			if not signals[key] then
				signals[key] = newSignal()
			end
			return signals[key]
		end
		local default = instanceDefaults[key]
		if type(default) == "function" then
			return default(self)
		end
		return default
	end,
	__newindex = function(self, key, value)
		if key == "Parent" then
			local previous = rawget(self, "_parent")
			if previous then
				local siblings = rawget(previous, "_children")
				local index = table.find(siblings, self)
				if index then
					table.remove(siblings, index)
				end
			end
			rawset(self, "_parent", value)
			if value then
				local siblings = rawget(value, "_children")
				table.insert(siblings, self)
			end
			return
		end
		rawset(self, key, value)
	end,
	__type = "Instance",
}

Instance = {}

function Instance.new(className, parent)
	local object = setmetatable({
		ClassName = className,
		Name = className,
		_children = {},
		_parent = nil,
	}, instanceMeta)
	if parent then
		object.Parent = parent
	end
	return object
end

function instanceMethods:FindFirstChild(name)
	for _, child in ipairs(rawget(self, "_children")) do
		if child.Name == name then
			return child
		end
	end
	return nil
end

function instanceMethods:FindFirstChildOfClass(className)
	for _, child in ipairs(rawget(self, "_children")) do
		if child.ClassName == className then
			return child
		end
	end
	return nil
end

function instanceMethods:FindFirstChildWhichIsA(className)
	return self:FindFirstChildOfClass(className)
end

function instanceMethods:GetChildren()
	return table.clone(rawget(self, "_children"))
end

function instanceMethods:GetDescendants()
	local out = {}
	local function walk(parent)
		for _, child in ipairs(rawget(parent, "_children")) do
			table.insert(out, child)
			walk(child)
		end
	end
	walk(self)
	return out
end

function instanceMethods:IsDescendantOf(target)
	local current = rawget(self, "_parent")
	while current do
		if current == target then
			return true
		end
		current = rawget(current, "_parent")
	end
	return false
end

function instanceMethods:IsFocused()
	return false
end

function instanceMethods:Destroy()
	self.Parent = nil
end

function instanceMethods:GetPropertyChangedSignal(property)
	local signals = rawget(self, "_propertySignals")
	if not signals then
		signals = {}
		rawset(self, "_propertySignals", signals)
	end
	if not signals[property] then
		signals[property] = newSignal()
	end
	return signals[property]
end

function instanceMethods:WaitForChild(name)
	return self:FindFirstChild(name)
end

instanceDefaults.Parent = function(self)
	return rawget(self, "_parent")
end
instanceDefaults.AbsolutePosition = Vector2.new(120, 160)
instanceDefaults.AbsoluteSize = Vector2.new(240, 32)
instanceDefaults.AbsoluteWindowSize = Vector2.new(300, 300)
instanceDefaults.AbsoluteCanvasSize = Vector2.new(0, 0)
instanceDefaults.CanvasPosition = Vector2.new(0, 0)
instanceDefaults.TextBounds = function(self)
	return Vector2.new(#tostring(rawget(self, "Text") or "") * 7, 16)
end

local TweenService = {}
function TweenService:Create(instance, info, goals)
	for key, value in pairs(goals or {}) do
		instance[key] = value
	end
	return {
		Play = function() end,
		Cancel = function() end,
		Completed = newSignal(),
	}
end

local UserInputService = {
	InputBegan = newSignal(),
	InputChanged = newSignal(),
	InputEnded = newSignal(),
	GetFocusedTextBox = function()
		return nil
	end,
}

local TextService = {}
function TextService:GetTextSize(text, size)
	return Vector2.new(#tostring(text) * size * 0.55, size)
end

local HttpService = {}
function HttpService:JSONEncode(value)
	return "{}"
end
function HttpService:JSONDecode(value)
	return {}
end
function HttpService:GenerateGUID()
	return "guid"
end
function HttpService:HttpGetAsync()
	return "return nil"
end

local Players = {
	LocalPlayer = {
		Name = "Tester",
		DisplayName = "Tester",
		UserId = 1234,
	},
}

workspace = {
	CurrentCamera = {
		ViewportSize = Vector2.new(1280, 720),
	},
	GetServerTimeNow = function()
		return 0
	end,
}

local services = {
	TweenService = TweenService,
	UserInputService = UserInputService,
	TextService = TextService,
	HttpService = HttpService,
	Players = Players,
	CoreGui = Instance.new("Folder"),
	RunService = { Heartbeat = newSignal() },
}

game = {
	PlaceId = 0,
	GetService = function(_, name)
		return services[name] or Instance.new("Folder")
	end,
	HttpGetAsync = function()
		return "return nil"
	end,
}

local files = {}

function writefile(path, data)
	files[path] = data
end

function readfile(path)
	return files[path]
end

function isfile(path)
	return files[path] ~= nil
end

function makefolder() end

function isfolder()
	return true
end

function listfiles()
	local out = {}
	for path in pairs(files) do
		table.insert(out, path)
	end
	return out
end

function delfile(path)
	files[path] = nil
end

local Task = { threads = {} }

function Task.spawn(callback, ...)
	local thread = coroutine.create(callback)
	table.insert(Task.threads, thread)
	local ok, err = coroutine.resume(thread, ...)
	if not ok then
		error(err, 0)
	end
	return thread
end

function Task.wait(seconds)
	coroutine.yield(seconds)
	return seconds or 0
end

function Task.delay(seconds, callback, ...)
	local args = table.pack(...)
	Task.spawn(function()
		Task.wait(seconds)
		callback(table.unpack(args, 1, args.n))
	end)
end

function Task.defer(callback, ...)
	Task.spawn(callback, ...)
end

task = Task

function settle(steps)
	for _ = 1, steps or 40 do
		local snapshot = table.clone(Task.threads)
		for _, thread in ipairs(snapshot) do
			if coroutine.status(thread) == "suspended" then
				local ok, err = coroutine.resume(thread)
				if not ok then
					error(err, 0)
				end
			end
		end
	end
end

function fire(instance, name)
	local signals = rawget(instance, "_signals")
	if signals and signals[name] then
		signals[name]:Fire()
	end
end

function typeof(value)
	local kind = type(value)
	if kind == "table" then
		local meta = getmetatable(value)
		if meta and meta.__type then
			return meta.__type
		end
	end
	return kind
end
