local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local CONFIG = {
	GuiName = "QuantumOnyxLoaderGui",
	Title = "Quantum Onyx",
	Prompt = "Would You Like To Load Quantum Onyx?",
	Supported = "Supported: Blox Fruits",

	-- Exact colors & outline from the Quantum Onyx loader
	Dark = Color3.fromRGB(24, 25, 30),
	Darker = Color3.fromRGB(17, 18, 22),
	White = Color3.fromRGB(240, 240, 245),
	Gray = Color3.fromRGB(145, 148, 158),
	Accent = Color3.fromRGB(125, 105, 255),
	StrokeThickness = 1.15,
	StrokeTransparency = 0.3,

	-- Change this URL (or set LoadstringOverride to a raw Lua string)
	ScriptUrl = "https://raw.githubusercontent.com/OfficialProjectScript/QuantumOnyx/refs/heads/main/loader.lua",
	LoadstringOverride = "",

	PopInTime = 0.28,
	FadeOutTime = 0.2,
}

local CENTER_POS = UDim2.fromScale(0.5, 0.5)

local function getGuiParent(): Instance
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

	return player:WaitForChild("PlayerGui")
end

local guiParent = getGuiParent()

-- Remove any previous instance when spam-executed
local existingGui = guiParent:FindFirstChild(CONFIG.GuiName)
if existingGui then
	existingGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = CONFIG.GuiName
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 10000
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

if typeof(syn) == "table" and typeof(syn.protect_gui) == "function" then
	pcall(syn.protect_gui, screenGui)
end

screenGui.Parent = guiParent

-- Keep GUI enabled if another script turns it off
screenGui:GetPropertyChangedSignal("Enabled"):Connect(function()
	if not screenGui.Enabled then
		screenGui.Enabled = true
	end
end)

-- Main card matching the loader's Dark fill, corner radius, and Accent stroke
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.fromOffset(360, 195)
mainFrame.Position = CENTER_POS
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = CONFIG.Dark
mainFrame.BackgroundTransparency = 1
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.ZIndex = 10
mainFrame.Parent = screenGui

local mainScale = Instance.new("UIScale")
mainScale.Scale = 0.86
mainScale.Parent = mainFrame

-- Re-center if another script shifts the frame
mainFrame:GetPropertyChangedSignal("Position"):Connect(function()
	if mainFrame.Position ~= CENTER_POS then
		mainFrame.Position = CENTER_POS
	end
end)

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 13)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = CONFIG.Accent
mainStroke.Thickness = CONFIG.StrokeThickness
mainStroke.Transparency = 1
mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.Parent = mainFrame

-- Top title
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -24, 0, 34)
titleLabel.Position = UDim2.fromOffset(12, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = CONFIG.Title
titleLabel.TextColor3 = CONFIG.White
titleLabel.TextTransparency = 1
titleLabel.TextSize = 20
titleLabel.TextXAlignment = Enum.TextXAlignment.Center
titleLabel.ZIndex = 11
titleLabel.Parent = mainFrame

-- Prompt text
local promptLabel = Instance.new("TextLabel")
promptLabel.Name = "PromptLabel"
promptLabel.Size = UDim2.new(1, -24, 0, 28)
promptLabel.Position = UDim2.fromOffset(12, 46)
promptLabel.BackgroundTransparency = 1
promptLabel.Font = Enum.Font.Gotham
promptLabel.Text = CONFIG.Prompt
promptLabel.TextColor3 = CONFIG.Gray
promptLabel.TextTransparency = 1
promptLabel.TextSize = 14
promptLabel.TextXAlignment = Enum.TextXAlignment.Center
promptLabel.ZIndex = 11
promptLabel.Parent = mainFrame

-- Buttons container
local buttonRow = Instance.new("Frame")
buttonRow.Name = "ButtonRow"
buttonRow.Size = UDim2.new(1, -36, 0, 42)
buttonRow.Position = UDim2.fromOffset(18, 88)
buttonRow.BackgroundTransparency = 1
buttonRow.ZIndex = 11
buttonRow.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.FillDirection = Enum.FillDirection.Horizontal
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
listLayout.Padding = UDim.new(0, 14)
listLayout.Parent = buttonRow

local function createButton(name: string, text: string, baseColor: Color3, hoverColor: Color3): TextButton
	local btn = Instance.new("TextButton")
	btn.Name = name
	btn.Size = UDim2.fromOffset(145, 40)
	btn.BackgroundColor3 = baseColor
	btn.BackgroundTransparency = 1
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Font = Enum.Font.GothamBold
	btn.Text = text
	btn.TextColor3 = CONFIG.White
	btn.TextTransparency = 1
	btn.TextSize = 15
	btn.ZIndex = 12
	btn.Parent = buttonRow

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = CONFIG.Accent
	stroke.Thickness = CONFIG.StrokeThickness
	stroke.Transparency = 1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = btn

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			BackgroundColor3 = hoverColor,
		}):Play()
	end)

	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			BackgroundColor3 = baseColor,
		}):Play()
	end)

	return btn
end

local loadButton = createButton(
	"LoadButton",
	"Load",
	CONFIG.Darker,
	Color3.fromRGB(52, 48, 86)
)

local unloadButton = createButton(
	"UnloadButton",
	"Unload",
	CONFIG.Darker,
	Color3.fromRGB(78, 36, 44)
)

-- Footer text
local supportLabel = Instance.new("TextLabel")
supportLabel.Name = "SupportLabel"
supportLabel.Size = UDim2.new(1, -24, 0, 24)
supportLabel.Position = UDim2.new(0, 12, 1, -34)
supportLabel.BackgroundTransparency = 1
supportLabel.Font = Enum.Font.GothamMedium
supportLabel.Text = CONFIG.Supported
supportLabel.TextColor3 = CONFIG.Gray
supportLabel.TextTransparency = 1
supportLabel.TextSize = 13
supportLabel.TextXAlignment = Enum.TextXAlignment.Center
supportLabel.ZIndex = 11
supportLabel.Parent = mainFrame

-- Collect transparency targets so pop-in and fade-out stay in sync
local fadeTargets: { { instance: Instance, goalsIn: { [string]: any }, goalsOut: { [string]: any } } } = {
	{
		instance = mainFrame,
		goalsIn = { BackgroundTransparency = 0 },
		goalsOut = { BackgroundTransparency = 1 },
	},
	{
		instance = mainStroke,
		goalsIn = { Transparency = CONFIG.StrokeTransparency },
		goalsOut = { Transparency = 1 },
	},
	{
		instance = titleLabel,
		goalsIn = { TextTransparency = 0 },
		goalsOut = { TextTransparency = 1 },
	},
	{
		instance = promptLabel,
		goalsIn = { TextTransparency = 0 },
		goalsOut = { TextTransparency = 1 },
	},
	{
		instance = supportLabel,
		goalsIn = { TextTransparency = 0 },
		goalsOut = { TextTransparency = 1 },
	},
}

for _, btn in ipairs({ loadButton, unloadButton }) do
	table.insert(fadeTargets, {
		instance = btn,
		goalsIn = { BackgroundTransparency = 0, TextTransparency = 0 },
		goalsOut = { BackgroundTransparency = 1, TextTransparency = 1 },
	})
	local btnStroke = btn:FindFirstChildOfClass("UIStroke")
	if btnStroke then
		table.insert(fadeTargets, {
			instance = btnStroke,
			goalsIn = { Transparency = CONFIG.StrokeTransparency },
			goalsOut = { Transparency = 1 },
		})
	end
end

local function playFade(direction: "In" | "Out", onComplete: (() -> ())?)
	local isIn = direction == "In"
	local duration = isIn and CONFIG.PopInTime or CONFIG.FadeOutTime

	local tweenInfo = TweenInfo.new(
		duration,
		isIn and Enum.EasingStyle.Back or Enum.EasingStyle.Quad,
		isIn and Enum.EasingDirection.Out or Enum.EasingDirection.In
	)

	TweenService:Create(mainScale, tweenInfo, {
		Scale = isIn and 1 or 0.9,
	}):Play()

	local fadeInfo = TweenInfo.new(
		duration * 0.85,
		Enum.EasingStyle.Quad,
		isIn and Enum.EasingDirection.Out or Enum.EasingDirection.In
	)

	local completedCount = 0
	local totalTweens = #fadeTargets
	local fired = false

	local function finishOnce()
		if fired then
			return
		end
		fired = true
		if onComplete then
			onComplete()
		end
	end

	for _, entry in ipairs(fadeTargets) do
		local goals = isIn and entry.goalsIn or entry.goalsOut
		local t = TweenService:Create(entry.instance, fadeInfo, goals)
		t.Completed:Connect(function()
			completedCount += 1
			if completedCount >= totalTweens then
				finishOnce()
			end
		end)
		t:Play()
	end

	-- Fallback timer in case a tween is cancelled/interrupted
	task.delay(duration + 0.1, finishOnce)
end

-- Smooth pop-in on open
playFade("In")

local isClosing = false
local function closeAndDestroy(afterFade: (() -> ())?)
	if isClosing then
		return
	end
	isClosing = true
	loadButton.Active = false
	unloadButton.Active = false

	playFade("Out", function()
		screenGui:Destroy()
		if afterFade then
			task.spawn(afterFade)
		end
	end)
end

local function executeConfiguredScript()
	local ok, err = pcall(function()
		if CONFIG.LoadstringOverride ~= "" then
			local chunk = loadstring(CONFIG.LoadstringOverride)
			if type(chunk) ~= "function" then
				error("Invalid LoadstringOverride")
			end
			chunk()
			return
		end

		local source = game:HttpGet(CONFIG.ScriptUrl, true)
		local chunk = loadstring(source)
		if type(chunk) ~= "function" then
			error("Invalid Lua chunk returned from ScriptUrl")
		end
		chunk()
	end)

	if not ok then
		warn("[Quantum Onyx Loader] Failed to run script:", err)
	end
end

-- Load action: pops out, destroys GUI, and runs configured loadstring
loadButton.MouseButton1Click:Connect(function()
	closeAndDestroy(executeConfiguredScript)
end)

-- Unload action: pops out and destroys GUI
unloadButton.MouseButton1Click:Connect(function()
	closeAndDestroy()
end)
