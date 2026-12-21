
-- MUSCLE WARRIORS v3.1
-- Mobile GUI / Fixed Scrolling

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local Eggs = {
    "Blue Crystal", "Green Crystal", "Frost Crystal",
    "Mythical Crystal", "Inferno Crystal", "Legends Crystal",
    "Dark Nebula Crystal", "Legends Crystal (1M)",
    "The Legends Crystal", "Galaxy Oracle Crystal", "Crystal 10M"
}

local Pets = {
    ["Green Crystal"] = {"Silver Dog","Advanced Aura","Dark Golem","Green Baller","Basic Aura","Crimson Falcon"},
    ["Blue Crystal"] = {"Basic Aura","Sir Spiky (?)","Blue Bird","Red Kitty","Blue Bunny","Dark Vampy"},
    ["Dark Nebula Crystal"] = {"Smiley","Mr. Serious","Mask Of Gold","A. Gnatony","Sir Flame","Sky Hawk"},
    ["The Legends Crystal"] = {"Alien Girl","Green-Fly","Ice Ice","Slitherman","Hank","Gold Warrior"},
    ["Crystal 10M"] = {"Chops","Boy Wonder","Masked Markman","Screaming (?)","Cool Guy Larry"},
    ["Frost Crystal"] = {"Yellow Butterfly","Advanced Aura","Purple Dragon","Rare Aura","Orange Pegasus","Blue Pheonix"},
    ["Legends Crystal"] = {"Epic Aura","Green Repeater","White Pheonix","Unique Aura","Magic Butterfly","Ultra Birdie"},
    ["Legends Crystal (1M)"] = {"Insane Legends Penguin","Phantom Galaxy Dragon","Dark Legends Hercules","Lil Smile Superstar Penguin","Astral Space Bunny","Orchestral Shadow Dragon"},
    ["Mythical Crystal"] = {"Red Dragon","Rare Aura","Purple Falcon","Epic Aura","Blue Firecaster","Golden Pheonix"},
    ["Inferno Crystal"] = {"Epic Aura","Red Firecaster","White Pegasus","Golden Pheonix","Unique Aura","Infernal Dragon"},
    ["Galaxy Oracle Crystal"] = {"Ultra Inferno Aura","Aura Tonitrus Aura","Starfall Strike Lionman","Lightning Strike Phantom","Darkstar Hunter","Muscle King Aura"}
}

local SelectedEgg = Eggs[1]
local DeleteSelected = {}
local Running = false
local Maximized = false

local GUI = Instance.new("ScreenGui")
GUI.Name = "MuscleWarriorsV31"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(330,440)
Main.Position = UDim2.new(0.5,-165,0.5,-220)
Main.BackgroundColor3 = Color3.fromRGB(16,19,35)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = GUI

local function Corner(obj)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,10)
    c.Parent = obj
end

Corner(Main)

local function Button(parent,text,pos,size,color)
    local b = Instance.new("TextButton")
    b.Position = pos
    b.Size = size
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.BackgroundColor3 = color
    b.BorderSizePixel = 0
    b.Parent = parent
    Corner(b)
    return b
end

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,48)
Header.BackgroundColor3 = Color3.fromRGB(43,37,75)
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-145,1,0)
Title.Position = UDim2.fromOffset(12,0)
Title.Text = "MUSCLE WARRIORS"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.BackgroundTransparency = 1
Title.Parent = Header

local Min = Button(Header,"−",UDim2.new(1,-132,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Max = Button(Header,"□",UDim2.new(1,-90,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Close = Button(Header,"X",UDim2.new(1,-46,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(170,55,75))

-- Dragging
local function Drag(object,handle)
    local active = false
    local start
    local position

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            active = true
            start = input.Position
            position = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if active and (
            input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseMovement
        ) then
            local delta = input.Position - start
            object.Position = UDim2.new(
                position.X.Scale,position.X.Offset+delta.X,
                position.Y.Scale,position.Y.Offset+delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            active = false
        end
    end)
end

Drag(Main,Header)

local Mini = Button(GUI,"M",UDim2.new(0,15,0.5,0),UDim2.fromOffset(55,55),Color3.fromRGB(112,78,210))
Mini.Visible = false
Drag(Mini,Mini)

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)

Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

local oldSize = Main.Size
local oldPosition = Main.Position

Max.MouseButton1Click:Connect(function()
    Maximized = not Maximized
    if Maximized then
        oldSize = Main.Size
        oldPosition = Main.Position
        Main.Size = UDim2.fromScale(0.96,0.9)
        Main.Position = UDim2.fromScale(0.02,0.05)
    else
        Main.Size = oldSize
        Main.Position = oldPosition
    end
end)

Close.MouseButton1Click:Connect(function()
    Running = false
    GUI:Destroy()
end)

-- Tabs
local HatchTab = Button(Main,"AUTO HATCH",UDim2.new(0.04,0,0,60),UDim2.new(0.44,0,0,38),Color3.fromRGB(105,75,175))
local DeleteTab = Button(Main,"AUTO DELETE",UDim2.new(0.52,0,0,60),UDim2.new(0.44,0,0,38),Color3.fromRGB(45,85,125))

-- Scrolling content
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(12,110)
Content.Size = UDim2.new(1,-24,1,-122)
Content.BackgroundColor3 = Color3.fromRGB(25,29,49)
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 6
Content.ScrollingEnabled = true
Content.ScrollingDirection = Enum.ScrollingDirection.Y
Content.Active = true
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
Content.CanvasSize = UDim2.new(0,0,0,0)
Content.Parent = Main
Corner(Content)

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0,8)
Padding.PaddingLeft = UDim.new(0,8)
Padding.PaddingRight = UDim.new(0,8)
Padding.PaddingBottom = UDim.new(0,8)
Padding.Parent = Content

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,7)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

local function Clear()
    for _,v in ipairs(Content:GetChildren()) do
        if v:IsA("GuiObject") and v ~= Layout and v ~= Padding then
            v:Destroy()
        end
    end
end

local function Label(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-5,0,32)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.GothamBold
    l.TextSize = 13
    l.Parent = Content
end

local function AddButton(text,callback)
    local b = Button(Content,text,UDim2.new(),UDim2.new(1,-5,0,40),Color3.fromRGB(48,53,82))
    b.MouseButton1Click:Connect(callback)
end

local function ShowHatch()
    Clear()
    Label("SELECT CRYSTAL")

    for _,egg in ipairs(Eggs) do
        AddButton((SelectedEgg == egg and "✓  " or "")..egg,function()
            SelectedEgg = egg
            ShowHatch()
        end)
    end

    Label("OPENING SETTINGS")
    Label("Delay: 0.5 seconds")

    AddButton("START AUTO HATCH",function()
        Running = true
        Label("Selected: "..SelectedEgg)
        Label("Game interaction is not connected.")
    end)

    AddButton("STOP",function()
        Running = false
        Label("Auto Hatch stopped")
    end)
end

local function ShowDelete()
    Clear()
    Label("SELECT CRYSTAL")

    for _,egg in ipairs(Eggs) do
        AddButton(egg,function()
            SelectedEgg = egg
            ShowDelete()
        end)
    end

    Label("SELECT PETS TO DELETE")

    for _,pet in ipairs(Pets[SelectedEgg] or {}) do
        local key = SelectedEgg.."|"..pet
        AddButton(
            (DeleteSelected[key] and "☑  " or "☐  ")..pet,
            function()
                DeleteSelected[key] = not DeleteSelected[key]
                ShowDelete()
            end
        )
    end

    Label("Only selected pets are marked.")
    Label("Game deletion is not connected.")
end

HatchTab.MouseButton1Click:Connect(ShowHatch)
DeleteTab.MouseButton1Click:Connect(ShowDelete)

ShowHatch()

print("MUSCLE WARRIORS v3.1 LOADED")
