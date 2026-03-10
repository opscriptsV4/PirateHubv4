local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))

-- Toggle Button (mobile friendly)
local toggle = Instance.new("TextButton")
toggle.Parent = gui
toggle.Size = UDim2.new(0,120,0,40)
toggle.Position = UDim2.new(0,20,0.5,0)
toggle.Text = "Pirate Hub"
toggle.TextScaled = true
toggle.BackgroundColor3 = Color3.fromRGB(30,30,30)
toggle.TextColor3 = Color3.new(1,1,1)

local toggleCorner = Instance.new("UICorner",toggle)
toggleCorner.CornerRadius = UDim.new(0,10)

-- Main Frame
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,320,0,320)
frame.Position = UDim2.new(0.5,-160,0.5,-160)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Visible = false
frame.Active = true
frame.Draggable = true

local frameCorner = Instance.new("UICorner",frame)
frameCorner.CornerRadius = UDim.new(0,12)

-- Title
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,50)
title.BackgroundTransparency = 1
title.Text = "Pirate Hub"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold

-- Version
local version = Instance.new("TextLabel")
version.Parent = frame
version.Size = UDim2.new(1,0,0,20)
version.Position = UDim2.new(0,0,0,40)
version.BackgroundTransparency = 1
version.Text = "v4"
version.TextColor3 = Color3.fromRGB(200,200,200)
version.TextScaled = true

-- Button Creator
local function createButton(text,pos,color1,color2)
	local btn = Instance.new("TextButton")
	btn.Parent = frame
	btn.Size = UDim2.new(0.8,0,0,55)
	btn.Position = pos
	btn.Text = text
	btn.TextScaled = true
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.GothamBold
	btn.BackgroundColor3 = color1
	
	local corner = Instance.new("UICorner",btn)
	corner.CornerRadius = UDim.new(0,10)
	
	local grad = Instance.new("UIGradient",btn)
	grad.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0,color1),
		ColorSequenceKeypoint.new(1,color2)
	}
end

-- Buttons
createButton(
	"Force Accept",
	UDim2.new(0.1,0,0.28,0),
	Color3.fromRGB(0,180,255),
	Color3.fromRGB(0,120,255)
)

createButton(
	"Freeze Victim",
	UDim2.new(0.1,0,0.50,0),
	Color3.fromRGB(255,70,70),
	Color3.fromRGB(200,40,40)
)

createButton(
	"Force Give Best Fruits",
	UDim2.new(0.1,0,0.72,0),
	Color3.fromRGB(170,80,255),
	Color3.fromRGB(110,40,255)
)

-- Toggle Logic
toggle.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)
