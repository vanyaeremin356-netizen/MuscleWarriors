
-- MUSCLE WARRIORS v2.1
-- Mobile GUI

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
local Delay = 0.5

local GUI = Instance.new("ScreenGui")
GUI.Name = "MuscleWarriorsV21"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(310, 360)
Main.Position = UDim2.new(0.5, -155, 0.5, -180)
Main.BackgroundColor3 = Color3.fromRGB(25, 27, 40)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = GUI

local function MakeButton(parent, text, pos, size, color)
    local b = Instance.new("TextButton")
    b.Position = pos
    b.Size = size
    b.Text = text
    b.TextSize = 15
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = color
    b.Parent = parent
    return b
end

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,45)
Header.BackgroundColor3 = Color3.fromRGB(45,55,80)
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-135,1,0)
Title.Text = "MUSCLE WARRIORS"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 15
Title.BackgroundTransparency = 1
Title.Parent = Header

local Min = MakeButton(Header,"−",UDim2.new(1,-130,0,5),UDim2.fromOffset(38,35),Color3.fromRGB(65,75,100))
local Max = MakeButton(Header,"□",UDim2.new(1,-88,0,5),UDim2.fromOffset(38,35),Color3.fromRGB(65,75,100))
local Close = MakeButton(Header,"X",UDim2.new(1,-45,0,5),UDim2.fromOffset(38,35),Color3.fromRGB(180,45,45))

-- Mobile dragging
local dragging = false
local dragInput
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- Mini icon
local Mini = MakeButton(
    GUI, "M",
    UDim2.new(0,15,0.5,0),
    UDim2.fromOffset(55,55),
    Color3.fromRGB(45,110,220)
)
Mini.Visible = false

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)

Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

-- Fullscreen
local maximized = false
local oldSize = Main.Size
local oldPosition = Main.Position

Max.MouseButton1Click:Connect(function()
    maximized = not maximized

    if maximized then
        oldSize = Main.Size
        oldPosition = Main.Position
        Main.Size = UDim2.fromScale(0.96,0.9)
        Main.Position = UDim2.fromScale(0.02,0.05)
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

-- Egg selector
local Select = MakeButton(
    Main, SelectedEgg.." ▼",
    UDim2.new(0.05,0,0,70),
    UDim2.new(0.9,0,0,45),
    Color3.fromRGB(55,70,100)
)

local index = 1

Select.MouseButton1Click:Connect(function()
    index = index % #Eggs + 1
    SelectedEgg = Eggs[index]
    Select.Text = SelectedEgg.." ▼"
end)

-- Delay display
local DelayLabel = Instance.new("TextLabel")
DelayLabel.Position = UDim2.new(0,0,0,125)
DelayLabel.Size = UDim2.new(1,0,0,35)
DelayLabel.Text = "Delay: 0.5 seconds"
DelayLabel.TextColor3 = Color3.new(1,1,1)
DelayLabel.BackgroundTransparency = 1
DelayLabel.Parent = Main

-- Start / Stop
local Start = MakeButton(
    Main, "START AUTO HATCH",
    UDim2.new(0.05,0,0,170),
    UDim2.new(0.9,0,0,48),
    Color3.fromRGB(35,145,75)
)

local Stop = MakeButton(
    Main, "STOP",
    UDim2.new(0.05,0,0,230),
    UDim2.new(0.9,0,0,48),
    Color3.fromRGB(175,45,45)
)

local Counter = Instance.new("TextLabel")
Counter.Position = UDim2.new(0,0,0,290)
Counter.Size = UDim2.new(1,0,0,40)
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

print("Muscle Warriors v2.1 loaded")
