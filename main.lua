local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local running = false
local speed = 5

local function getEquippedTool()
	local char = player.Character
	if not char then return nil end

	for _, v in pairs(char:GetChildren()) do
		if v:IsA("Tool") then
			return v
		end
	end

	return nil
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SKRHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- MAIN FRAME
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,270,0,240)
frame.Position = UDim2.new(0.5,-135,0.5,-120)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Active = true

local frameCorner = Instance.new("UICorner")
frameCorner.Parent = frame
frameCorner.CornerRadius = UDim.new(0,12)

local frameStroke = Instance.new("UIStroke")
frameStroke.Parent = frame
frameStroke.Thickness = 2

-- TITLE
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "SKR HUB - DEAD RAILS"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- SUBTITLE
local subtitle = Instance.new("TextLabel")
subtitle.Parent = frame
subtitle.Size = UDim2.new(1,0,0,20)
subtitle.Position = UDim2.new(0,0,0,28)
subtitle.BackgroundTransparency = 1
subtitle.Text = "By demon - raquelitaflori"
subtitle.TextColor3 = Color3.fromRGB(180,180,180)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 13

-- TOGGLE BUTTON
local toggleBtn = Instance.new("TextButton")
toggleBtn.Parent = frame
toggleBtn.Size = UDim2.new(0.85,0,0,40)
toggleBtn.Position = UDim2.new(0.075,0,0.28,0)
toggleBtn.Text = "FAST ATTACK: OFF"
toggleBtn.BackgroundColor3 = Color3.fromRGB(90,90,90)
toggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 15

local toggleCorner = Instance.new("UICorner")
toggleCorner.Parent = toggleBtn
toggleCorner.CornerRadius = UDim.new(0,10)

-- LABEL
local speedLabel = Instance.new("TextLabel")
speedLabel.Parent = frame
speedLabel.Size = UDim2.new(1,0,0,25)
speedLabel.Position = UDim2.new(0,0,0.52,0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Swing Amount | Max - 500👺"
speedLabel.TextColor3 = Color3.fromRGB(255,255,255)
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = 14

-- INPUT
local speedBox = Instance.new("TextBox")
speedBox.Parent = frame
speedBox.Size = UDim2.new(0.7,0,0,35)
speedBox.Position = UDim2.new(0.15,0,0.65,0)
speedBox.BackgroundColor3 = Color3.fromRGB(35,35,35)
speedBox.TextColor3 = Color3.fromRGB(255,255,255)
speedBox.PlaceholderText = "Enter amount..."
speedBox.PlaceholderColor3 = Color3.fromRGB(120,120,120)
speedBox.Text = tostring(speed)
speedBox.Font = Enum.Font.GothamBold
speedBox.TextSize = 16
speedBox.ClearTextOnFocus = false

local speedCorner = Instance.new("UICorner")
speedCorner.Parent = speedBox
speedCorner.CornerRadius = UDim.new(0,8)

-- CONFIRM BUTTON
local confirmBtn = Instance.new("TextButton")
confirmBtn.Parent = frame
confirmBtn.Size = UDim2.new(0.7,0,0,35)
confirmBtn.Position = UDim2.new(0.15,0,0.82,0)
confirmBtn.Text = "CONFIRM"
confirmBtn.BackgroundColor3 = Color3.fromRGB(0,170,0)
confirmBtn.TextColor3 = Color3.fromRGB(255,255,255)
confirmBtn.Font = Enum.Font.GothamBold
confirmBtn.TextSize = 15

local confirmCorner = Instance.new("UICorner")
confirmCorner.Parent = confirmBtn
confirmCorner.CornerRadius = UDim.new(0,8)

-- IMAGE BUTTON
local imageBtn = Instance.new("ImageButton")
imageBtn.Parent = gui
imageBtn.Size = UDim2.new(0,60,0,60)
imageBtn.Position = UDim2.new(0,20,0.5,-30)
imageBtn.BackgroundColor3 = Color3.fromRGB(15,15,15)
imageBtn.BorderSizePixel = 0
imageBtn.AutoButtonColor = true
imageBtn.Image = "rbxthumb://type=Asset&id=112725788533263&w=420&h=420"
imageBtn.ScaleType = Enum.ScaleType.Crop

local imgCorner = Instance.new("UICorner")
imgCorner.Parent = imageBtn
imgCorner.CornerRadius = UDim.new(1,0)

-- ATTACK LOOP
task.spawn(function()
	while true do
		if running then
			local tool = getEquippedTool()

			if tool then
				local args = {
					tool,
					os.clock(),
					Vector3.new(-0.8, -0.4, 0.2)
				}

				RS:WaitForChild("Shared")
					:WaitForChild("Universe")
					:WaitForChild("Network")
					:WaitForChild("RemoteEvent")
					:WaitForChild("SwingMelee")
					:FireServer(unpack(args))
			end

			task.wait(1 / speed)
		else
			task.wait(0.1)
		end
	end
end)

-- TOGGLE FAST ATTACK
toggleBtn.MouseButton1Click:Connect(function()
	running = not running

	if running then
		toggleBtn.Text = "FAST ATTACK: ON"
	else
		toggleBtn.Text = "FAST ATTACK: OFF"
		toggleBtn.BackgroundColor3 = Color3.fromRGB(90,90,90)
	end
end)

-- CONFIRM SPEED
confirmBtn.MouseButton1Click:Connect(function()

	local num = tonumber(speedBox.Text)

	if num then

		-- MAX LIMIT
		if num >= 501 then
			speedBox.Text = "Max - 500👺"
			return
		end

		-- VALID SPEED
		if num >= 1 then
			speed = num
			speedBox.Text = tostring(speed)
		end
	end
end)

-- OPEN/CLOSE MENU
imageBtn.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- DRAG MENU
local dragging = false
local dragStart
local startPos

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then

		dragging = true
		dragStart = input.Position
		startPos = frame.Position
	end
end)

frame.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then

		dragging = false
	end
end)

-- DRAG IMAGE BUTTON
local btnDragging = false
local btnDragStart
local btnStartPos

imageBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then

		btnDragging = true
		btnDragStart = input.Position
		btnStartPos = imageBtn.Position
	end
end)

imageBtn.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then

		btnDragging = false
	end
end)

UIS.InputChanged:Connect(function(input)

	-- MOVE MENU
	if dragging and (
		input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch
	) then

		local delta = input.Position - dragStart

		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end

	-- MOVE IMAGE BUTTON
	if btnDragging and (
		input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch
	) then

		local delta = input.Position - btnDragStart

		imageBtn.Position = UDim2.new(
			btnStartPos.X.Scale,
			btnStartPos.X.Offset + delta.X,
			btnStartPos.Y.Scale,
			btnStartPos.Y.Offset + delta.Y
		)
	end
end)

-- RAINBOW EFFECT
task.spawn(function()
	local hue = 0

	while true do
		hue = hue + 0.003

		if hue >= 1 then
			hue = 0
		end

		local rainbow = Color3.fromHSV(hue, 1, 1)

		frameStroke.Color = rainbow
		title.TextColor3 = rainbow
		confirmBtn.BackgroundColor3 = rainbow

		if running then
			toggleBtn.BackgroundColor3 = rainbow
		end

		task.wait(0.03)
	end
end)
