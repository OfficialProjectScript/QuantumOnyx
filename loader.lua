--========================================--
--             QUANTUM ONYX
--              Creator: Flazhy
--========================================--

local CONFIG = {
	Total = 14892,
	LoadingTime = 4,
	LoadDelay = 1, -- Wait 1 second after "Successfully Loaded" before running loadstring
	SuccessTime = 2,

	-- Change either one:
	-- 1) Direct loadstring code (leave Url empty "" to use this)
	Loadstring = [[
		loadstring(game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua", true))()
	]],

	-- 2) Or set a URL to auto-fetch + run (overrides Loadstring if non-empty)
	Url = "",
}

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

-- COLORS

local Dark = Color3.fromRGB(24, 25, 30)
local Darker = Color3.fromRGB(17, 18, 22)
local White = Color3.fromRGB(240, 240, 245)
local Gray = Color3.fromRGB(145, 148, 158)
local Accent = Color3.fromRGB(125, 105, 255)

-- EXECUTOR GUI PARENT

local function getGuiParent()
	if typeof(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and hui then
			return hui
		end
	end

	local ok = pcall(function()
		return CoreGui.Name
	end)
	if ok then
		return CoreGui
	end

	return Player:WaitForChild("PlayerGui")
end

local GuiParent = getGuiParent()

-- HELPERS

local function formatComma(n)
	local s = tostring(math.floor(n))
	while true do
		local k
		s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then break end
	end
	return s
end

local function tween(obj, time, properties, style, direction)
	local info = TweenInfo.new(
		time,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	)
	local t = TweenService:Create(obj, info, properties)
	t:Play()
	return t
end

local function createCorner(obj, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = obj
end

local function createGui(name)
	local existing = GuiParent:FindFirstChild(name)
	if existing then
		existing:Destroy()
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = name
	gui.IgnoreGuiInset = true
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	if typeof(syn) == "table" and typeof(syn.protect_gui) == "function" then
		pcall(syn.protect_gui, gui)
	end

	gui.Parent = GuiParent
	return gui
end

local function buildCard(parent, size, cornerRadius, strokeTransparency)
	local frame = Instance.new("Frame")
	frame.Size = size
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.BackgroundColor3 = Dark
	frame.BackgroundTransparency = 1
	frame.ClipsDescendants = true
	frame.Parent = parent

	createCorner(frame, cornerRadius)

	local scale = Instance.new("UIScale")
	scale.Scale = 0.88
	scale.Parent = frame

	local stroke = Instance.new("UIStroke")
	stroke.Color = Accent
	stroke.Thickness = 1.15
	stroke.Transparency = 1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = frame

	return frame, scale, stroke, strokeTransparency or 0.3
end

--========================================--
--             LOADING GUI
--========================================--

local gui = createGui("QuantumOnyxLoader")
local frame, scale, stroke, targetStrokeAlpha = buildCard(gui, UDim2.fromOffset(340, 165), 13, 0.3)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 36)
title.Position = UDim2.fromOffset(0, 10)
title.BackgroundTransparency = 1
title.Text = "QUANTUM ONYX"
title.TextColor3 = White
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.TextTransparency = 1
title.Parent = frame

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 25)
subtitle.Position = UDim2.fromOffset(0, 43)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Loading..."
subtitle.TextColor3 = Gray
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 13
subtitle.TextTransparency = 1
subtitle.Parent = frame

local counter = Instance.new("TextLabel")
counter.Size = UDim2.new(1, -40, 0, 20)
counter.Position = UDim2.fromOffset(20, 72)
counter.BackgroundTransparency = 1
counter.Text = "(0/" .. formatComma(CONFIG.Total) .. ")"
counter.TextColor3 = White
counter.TextXAlignment = Enum.TextXAlignment.Right
counter.Font = Enum.Font.GothamMedium
counter.TextSize = 11
counter.TextTransparency = 1
counter.Parent = frame

local barBackground = Instance.new("Frame")
barBackground.Size = UDim2.new(1, -40, 0, 7)
barBackground.Position = UDim2.fromOffset(20, 101)
barBackground.BackgroundColor3 = Darker
barBackground.BackgroundTransparency = 1
barBackground.Parent = frame
createCorner(barBackground, 10)

local bar = Instance.new("Frame")
bar.Size = UDim2.new(0, 0, 1, 0)
bar.BackgroundColor3 = Accent
bar.BackgroundTransparency = 1
bar.Parent = barBackground
createCorner(bar, 10)

local creator = Instance.new("TextLabel")
creator.Size = UDim2.new(1, -40, 0, 18)
creator.Position = UDim2.fromOffset(20, 125)
creator.BackgroundTransparency = 1
creator.Text = "Creator: Flazhy"
creator.TextColor3 = Color3.fromRGB(125, 125, 135)
creator.Font = Enum.Font.Gotham
creator.TextSize = 10
creator.TextTransparency = 1
creator.Parent = frame

-- OPEN ANIMATION

tween(frame, 0.45, { BackgroundTransparency = 0 })
tween(stroke, 0.45, { Transparency = targetStrokeAlpha })
tween(scale, 0.45, { Scale = 1 })
tween(barBackground, 0.45, { BackgroundTransparency = 0 })
tween(bar, 0.45, { BackgroundTransparency = 0 })

for _, label in ipairs({ title, subtitle, counter, creator }) do
	tween(label, 0.4, { TextTransparency = 0 })
end

-- SMOOTH LOADING LOOP

local start = os.clock()
local totalFormatted = formatComma(CONFIG.Total)

while true do
	local elapsed = os.clock() - start
	local linear = math.clamp(elapsed / CONFIG.LoadingTime, 0, 1)
	local easedBar = 1 - (1 - linear) ^ 1.35
	local amount = math.floor(linear * CONFIG.Total)

	counter.Text = "(" .. formatComma(amount) .. "/" .. totalFormatted .. ")"
	bar.Size = UDim2.new(easedBar, 0, 1, 0)

	if linear >= 1 then
		break
	end

	RunService.RenderStepped:Wait()
end

counter.Text = "(" .. totalFormatted .. "/" .. totalFormatted .. ")"
bar.Size = UDim2.new(1, 0, 1, 0)
subtitle.Text = "Complete"

-- FIRST GUI FADE OUT

task.wait(0.15)

tween(frame, 0.35, { BackgroundTransparency = 1 })
tween(stroke, 0.35, { Transparency = 1 })
tween(scale, 0.35, { Scale = 0.92 })

for _, obj in ipairs(frame:GetDescendants()) do
	if obj:IsA("TextLabel") then
		tween(obj, 0.3, { TextTransparency = 1 })
	elseif obj:IsA("Frame") then
		tween(obj, 0.3, { BackgroundTransparency = 1 })
	end
end

task.wait(0.38)
gui:Destroy()

--========================================--
--       SUCCESS GUI (BEFORE LOADSTRING)
--========================================--

local successGui = createGui("QuantumOnyxSuccess")
local successFrame, successScale, successStroke, successStrokeAlpha = buildCard(
	successGui,
	UDim2.fromOffset(300, 76),
	12,
	0.3
)

local successText = Instance.new("TextLabel")
successText.Size = UDim2.new(1, -24, 1, 0)
successText.Position = UDim2.fromOffset(12, 0)
successText.BackgroundTransparency = 1
successText.Text = "✓ Successfully Loaded"
successText.TextColor3 = White
successText.Font = Enum.Font.GothamBold
successText.TextSize = 15
successText.TextTransparency = 1
successText.Parent = successFrame

tween(successFrame, 0.35, { BackgroundTransparency = 0 })
tween(successScale, 0.35, { Scale = 1 })
tween(successStroke, 0.35, { Transparency = successStrokeAlpha })
tween(successText, 0.35, { TextTransparency = 0 })

task.wait(CONFIG.SuccessTime)

tween(successFrame, 0.35, { BackgroundTransparency = 1 })
tween(successScale, 0.35, { Scale = 0.92 })
tween(successStroke, 0.35, { Transparency = 1 })
tween(successText, 0.35, { TextTransparency = 1 })

task.wait(0.38)
successGui:Destroy()

--========================================--
--        LOADSTRING INIT (1s DELAY)
--========================================--

task.wait(CONFIG.LoadDelay)

local function runLoadstring()
	if CONFIG.Url ~= "" then
		local source = game:HttpGet(CONFIG.Url, true)
		local fn = loadstring(source)
		if type(fn) ~= "function" then
			error("Invalid chunk from URL")
		end
		return fn()
	end

	if CONFIG.Loadstring ~= "" then
		local fn = loadstring(CONFIG.Loadstring)
		if type(fn) ~= "function" then
			error("Invalid CONFIG.Loadstring code")
		end
		return fn()
	end

	error("No Url or Loadstring configured")
end

local loadedOk, loadErr = pcall(runLoadstring)
if not loadedOk then
	warn("[Quantum Onyx] Load failed:", loadErr)
end
