
-- MUSCLE WARRIORS v2.0
-- Movable GUI / Minimize / Maximize / Close

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local Eggs = {
    "Blue Crystal",
    "Green Crystal",
    "Frost Crystal",
    "Mythical Crystal",
    "Inferno Crystal",
    "Legends Crystal",
    "Dark Nebula Crystal",
    "Legends Crystal (1M)",
    "The Legends Crystal",
    "Galaxy Oracle Crystal",
    "Crystal 10M"
}

local SelectedEgg = Eggs[1]
local Running = false
local Count = 0

local GUI = Instance.new("ScreenGui")
GUI.Name = "MuscleWarriorsV2"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(300, 330)
Main.Position = UDim2.new(0.5, -150, 0.5, -165)
Main.BackgroundColor3 = Color3.fromRGB(25, 27, 38)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = GUI

local function Button(parent, text, size, pos, color)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = color
    b.Parent = parent
    return b
end

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,42)
Header.BackgroundColor3 = Color3.fromRGB(42,48,68)
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-120,1,0)
Title.Text = "MUSCLE WARRIORS"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.Parent = Header

local Min = Button(Header,"−",UDim2.fromOffset(38,35),UDim2.new(1,-120,0,3),Color3.fromRGB(65,75,95))
local Max = Button(Header,"□",UDim2.fromOffset(38,35),UDim2.new(1,-80,0,3),Color3.fromRGB(65,75,95))
local Close = Button(Header,"X",UDim2.fromOffset(38,35),UDim2.new(1,-40,0,3),Color3.fromRGB(170,45,45))

local Mini = Button(GUI,"M",UDim2.fromOffset(55,55),UDim2.new(0,15,0.5,0),Color3.fromRGB(45,100,210))
Mini.Visible = false

-- Window dragging
local dragging = false
local dragStart, startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Minimize
Min.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)

Mini.MouseButton1Click:Connect(function()
    Mini.Visible = false
    Main.Visible = true
end)

-- Maximize
local maximized = false
local oldSize = Main.Size
local oldPosition = Main.Position

Max.MouseButton1Click:Connect(function()
    maximized = not maximized
    if maximized then
        oldSize = Main.Size
        oldPosition = Main.Position
        Main.Size = UDim2.fromScale(0.95,0.9)
        Main.Position = UDim2.fromScale(0.025,0.05)
    else
        Main.Size = oldSize
        Main.Position = oldPosition
    end
end)

-- Close
Close.MouseButton1Click:Connect(function()
    Running = false
    GUI:Destroy()
end)

-- Egg selection
local Select = Button(Main,SelectedEgg.." ▼",
    UDim2.new(0.9,0,0,42),UDim2.new(0.05,0,0,65),
    Color3.fromRGB(55,65,90))

local index = 1

Select.MouseButton1Click:Connect(function()
    index = index % #Eggs + 1
    SelectedEgg = Eggs[index]
    Select.Text = SelectedEgg.." ▼"
end)

-- Start / Stop
local Start = Button(Main,"START AUTO HATCH",
    UDim2.new(0.9,0,0,45),UDim2.new(0.05,0,0,125),
    Color3.fromRGB(35,145,75))

local Stop = Button(Main,"STOP",
    UDim2.new(0.9,0,0,45),UDim2.new(0.05,0,0,180),
    Color3.fromRGB(170,45,45))

local Counter = Instance.new("TextLabel")
Counter.Size = UDim2.new(1,0,0,40)
Counter.Position = UDim2.new(0,0,0,245)
Counter.Text = "Opened: 0"
Counter.TextColor3 = Color3.new(1,1,1)
Counter.BackgroundTransparency = 1
Counter.Parent = Main

Start.MouseButton1Click:Connect(function()
    Running = true
    Counter.Text = "Selected: "..SelectedEgg
end)

Stop.MouseButton1Click:Connect(function()
    Running = false
    Counter.Text = "Stopped | Opened: "..Count
end)

print("Muscle Warriors v2.0 loaded")
