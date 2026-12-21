-- Muscle Warriors Auto Hatch
-- GUI v1.0

local Players = game:GetService("Players")
local player = Players.LocalPlayer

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

local GUI = Instance.new("ScreenGui")
GUI.Name = "MuscleWarriors"
GUI.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(280, 260)
Frame.Position = UDim2.new(0.5, -140, 0.5, -130)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Frame.Parent = GUI

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Text = "MUSCLE WARRIORS"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.Parent = Frame

local Select = Instance.new("TextButton")
Select.Size = UDim2.new(0.9, 0, 0, 40)
Select.Position = UDim2.fromOffset(14, 60)
Select.Text = SelectedEgg
Select.Parent = Frame

local i = 1

Select.MouseButton1Click:Connect(function()
    i = i % #Eggs + 1
    SelectedEgg = Eggs[i]
    Select.Text = SelectedEgg
end)

local Start = Instance.new("TextButton")
Start.Size = UDim2.new(0.9, 0, 0, 40)
Start.Position = UDim2.fromOffset(14, 115)
Start.Text = "START AUTO HATCH"
Start.Parent = Frame

local Stop = Instance.new("TextButton")
Stop.Size = UDim2.new(0.9, 0, 0, 40)
Stop.Position = UDim2.fromOffset(14, 165)
Stop.Text = "STOP"
Stop.Parent = Frame

Start.MouseButton1Click:Connect(function()
    Running = true
    print("Selected: " .. SelectedEgg)
end)

Stop.MouseButton1Click:Connect(function()
    Running = false
end)

GUI.Parent = player:WaitForChild("PlayerGui")
