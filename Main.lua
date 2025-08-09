-- Halo Hub — Visual Freeze Trade GUI (Harmless visual only)
-- Place this LocalScript in StarterGui

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- ---------- ScreenGui ----------
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HaloHubTradeGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

-- ---------- Main menu frame (narrower) ----------
local menuWidth = 230
local menuHeight = 170

local menuFrame = Instance.new("Frame")
menuFrame.Name = "Menu"
menuFrame.Size = UDim2.new(0, menuWidth, 0, menuHeight)
menuFrame.Position = UDim2.new(0.4, 0, 0.28, 0)
menuFrame.BackgroundColor3 = Color3.fromRGB(38, 38, 40) -- night dark gray like your screenshot
menuFrame.BorderSizePixel = 0
menuFrame.Parent = screenGui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 10)
menuCorner.Parent = menuFrame

-- subtle drop shadow (simple)
local shadow = Instance.new("Frame")
shadow.Size = UDim2.new(1, 6, 1, 6)
shadow.Position = UDim2.new(0, -3, 0, -2)
shadow.BackgroundColor3 = Color3.fromRGB(0,0,0)
shadow.BorderSizePixel = 0
shadow.Parent = menuFrame
shadow.ZIndex = menuFrame.ZIndex - 1
shadow.BackgroundTransparency = 0.85
local shadowCorner = Instance.new("UICorner", shadow)
shadowCorner.CornerRadius = UDim.new(0, 12)

-- ---------- Header (compact) ----------
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 28)
header.Position = UDim2.new(0, 0, 0, 0)
header.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
header.BorderSizePixel = 0
header.Parent = menuFrame

local headerCorner = Instance.new("UICorner", header)
headerCorner.CornerRadius = UDim.new(0, 8)

-- Logo (placeholder) at left
local logo = Instance.new("ImageLabel")
logo.Name = "Logo"
logo.Size = UDim2.new(0, 22, 0, 22)
logo.Position = UDim2.new(0, 8, 0, 3)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://REPLACE_WITH_YOUR_DECAL" -- replace this
logo.Parent = header

-- Title centered-ish
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 40, 0, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.Text = "Freeze Trade"
title.TextColor3 = Color3.fromRGB(245,245,245)
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- Close X in header right
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "Close"
closeBtn.Size = UDim2.new(0, 20, 0, 20)
closeBtn.Position = UDim2.new(1, -28, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(50,50,50)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "✕"
closeBtn.Font = Enum.Font.Gotham
closeBtn.TextSize = 14
closeBtn.TextColor3 = Color3.fromRGB(220,220,220)
closeBtn.Parent = header
local closeCorner = Instance.new("UICorner", closeBtn)
closeCorner.CornerRadius = UDim.new(0,6)

-- ---------- Toggles area ----------
local function makeRow(text, yOffset)
	local container = Instance.new("Frame")
	container.Size = UDim2.new(1, -18, 0, 30)
	container.Position = UDim2.new(0, 9, 0, yOffset)
	container.BackgroundTransparency = 1
	container.Parent = menuFrame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.62, 0, 1, 0)
	label.Position = UDim2.new(0, 6, 0, 0)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.Gotham
	label.Text = text
	label.TextSize = 14
	label.TextColor3 = Color3.fromRGB(235,235,235)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = container

	-- toggle background (rounded)
	local toggleBg = Instance.new("TextButton")
	toggleBg.Size = UDim2.new(0, 44, 0, 22)
	toggleBg.Position = UDim2.new(1, -52, 0, 4)
	toggleBg.BackgroundColor3 = Color3.fromRGB(100,100,100) -- off color
	toggleBg.AutoButtonColor = false
	toggleBg.Text = ""
	toggleBg.Parent = container
	local toggleBgCorner = Instance.new("UICorner", toggleBg)
	toggleBgCorner.CornerRadius = UDim.new(1, 0)

	-- circle
	local circle = Instance.new("Frame")
	circle.Size = UDim2.new(0, 18, 0, 18)
	circle.Position = UDim2.new(0, 2, 0, 2)
	circle.BackgroundColor3 = Color3.fromRGB(240,240,240)
	circle.Parent = toggleBg
	local circleCorner = Instance.new("UICorner", circle)
	circleCorner.CornerRadius = UDim.new(1, 0)

	-- state
	local on = false
	local onColor = Color3.fromRGB(0,140,255) -- softer blue
	local offColor = Color3.fromRGB(100,100,100) -- grey
	local offTextColor = Color3.fromRGB(255,80,80) -- softer red for disabled msg

	-- animate toggle
	local function setState(state, instant)
		on = state
		local newBg = on and onColor or offColor
		local newPos = on and UDim2.new(1, -20, 0, 2) or UDim2.new(0, 2, 0, 2)
		local tInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		TweenService:Create(toggleBg, tInfo, {BackgroundColor3 = newBg}):Play()
		TweenService:Create(circle, tInfo, {Position = newPos}):Play()
	end

	toggleBg.MouseButton1Click:Connect(function()
		on = not on
		setState(on)
		if on then
			showNotification(text .. " Enabled!", onColor)
		else
			showNotification(text .. " Disabled!", offTextColor)
		end
	end)

	-- initial state
	setState(false, true)

	return {container = container, toggle = toggleBg, getState = function() return on end}
end

-- place rows (spaced to fit)
local row1 = makeRow("Freeze Trade", 40)
local row2 = makeRow("Anti Detected", 80)
local row3 = makeRow("Trade Failed Bypass", 120)

-- ---------- "Made by" label ----------
local madeBy = Instance.new("TextLabel")
madeBy.Size = UDim2.new(1, -12, 0, 16)
madeBy.Position = UDim2.new(0, 6, 1, -22)
madeBy.BackgroundTransparency = 1
madeBy.Text = "Made by: halo hub"
madeBy.Font = Enum.Font.Gotham
madeBy.TextSize = 12
madeBy.TextColor3 = Color3.fromRGB(170,170,170)
madeBy.TextXAlignment = Enum.TextXAlignment.Right
madeBy.Parent = menuFrame

-- ---------- Notification (small rounded box at bottom center) ----------
local notifW = menuWidth - 20
local notifFrame = Instance.new("Frame")
notifFrame.Size = UDim2.new(0, notifW, 0, 34)
notifFrame.Position = UDim2.new(0.5, -notifW/2, 1, -60)
notifFrame.BackgroundColor3 = Color3.fromRGB(8,8,8)
notifFrame.BackgroundTransparency = 0.35
notifFrame.BorderSizePixel = 0
notifFrame.Visible = false
notifFrame.Parent = screenGui
local notifCorner = Instance.new("UICorner", notifFrame)
notifCorner.CornerRadius = UDim.new(0, 8)

local notifText = Instance.new("TextLabel")
notifText.Size = UDim2.new(1, -12, 1, 0)
notifText.Position = UDim2.new(0, 6, 0, 0)
notifText.BackgroundTransparency = 1
notifText.Font = Enum.Font.GothamBold
notifText.TextSize = 18 -- larger blue text as you wanted
notifText.TextColor3 = Color3.fromRGB(0,140,255)
notifText.TextXAlignment = Enum.TextXAlignment.Center
notifText.Parent = notifFrame

local notifTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

function showNotification(txt, color)
	-- set text + color
	notifText.Text = txt
	notifText.TextColor3 = color
	notifFrame.Position = UDim2.new(0.5, -notifW/2, 1, -30) -- start slightly lower
	notifFrame.Visible = true
	-- slide up + fade in
	notifFrame.BackgroundTransparency = 1
	notifText.TextTransparency = 1
	TweenService:Create(notifFrame, TweenInfo.new(0.18), {Position = UDim2.new(0.5, -notifW/2, 1, -60), BackgroundTransparency = 0.35}):Play()
	TweenService:Create(notifText, TweenInfo.new(0.18), {TextTransparency = 0}):Play()
	-- hide after delay
	delay(2.3, function()
		TweenService:Create(notifFrame, TweenInfo.new(0.18), {BackgroundTransparency = 1}):Play()
		TweenService:Create(notifText, TweenInfo.new(0.18), {TextTransparency = 1}):Play()
		delay(0.18, function()
			notifFrame.Visible = false
		end)
	end)
end

-- ---------- Show/hide small menu button ----------
local menuToggle = Instance.new("TextButton")
menuToggle.Size = UDim2.new(0, 72, 0, 28)
menuToggle.Position = UDim2.new(0, 10, 0, 10)
menuToggle.Text = "Menu"
menuToggle.Font = Enum.Font.Gotham
menuToggle.TextSize = 14
menuToggle.TextColor3 = Color3.fromRGB(245,245,245)
menuToggle.BackgroundColor3 = Color3.fromRGB(40,40,40)
menuToggle.BorderSizePixel = 0
menuToggle.Parent = screenGui
local menuToggleCorner = Instance.new("UICorner", menuToggle)
menuToggleCorner.CornerRadius = UDim.new(0,8)

menuToggle.MouseButton1Click:Connect(function()
	menuFrame.Visible = not menuFrame.Visible
end)

-- header close button also hides
closeBtn.MouseButton1Click:Connect(function()
	menuFrame.Visible = false
end)

-- ---------- Dragging (header) ----------
local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
local function updateDrag(input)
	local delta = input.Position - dragStart
	menuFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = menuFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

header.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		updateDrag(input)
	end
end)

-- ---------- Final: ready ----------
menuFrame.Visible = true
