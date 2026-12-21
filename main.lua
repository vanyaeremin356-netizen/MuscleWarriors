
-- MUSCLE WARRIORS v3.0
-- Mobile Ultimate Hub
-- GUI and pet selection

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
    ["Green Crystal"] = {
        "Silver Dog", "Advanced Aura", "Dark Golem",
        "Green Baller", "Basic Aura", "Crimson Falcon"
    },
    ["Blue Crystal"] = {
        "Basic Aura", "Sir Spiky (?)", "Blue Bird",
        "Red Kitty", "Blue Bunny", "Dark Vampy"
    },
    ["Dark Nebula Crystal"] = {
        "Smiley", "Mr. Serious", "Mask Of Gold",
        "A. Gnatony", "Sir Flame", "Sky Hawk"
    },
    ["The Legends Crystal"] = {
        "Alien Girl", "Green-Fly", "Ice Ice",
        "Slitherman", "Hank", "Gold Warrior"
    },
    ["Crystal 10M"] = {
        "Chops", "Boy Wonder", "Masked Markman",
        "Screaming (?)", "Cool Guy Larry"
    },
    ["Frost Crystal"] = {
        "Yellow Butterfly", "Advanced Aura", "Purple Dragon",
        "Rare Aura", "Orange Pegasus", "Blue Pheonix"
    },
    ["Legends Crystal"] = {
        "Epic Aura", "Green Repeater", "White Pheonix",
        "Unique Aura", "Magic Butterfly", "Ultra Birdie"
    },
    ["Legends Crystal (1M)"] = {
        "Insane Legends Penguin", "Phantom Galaxy Dragon",
        "Dark Legends Hercules", "Lil Smile Superstar Penguin",
        "Astral Space Bunny", "Orchestral Shadow Dragon"
    },
    ["Mythical Crystal"] = {
        "Red Dragon", "Rare Aura", "Purple Falcon",
        "Epic Aura", "Blue Firecaster", "Golden Pheonix"
    },
    ["Inferno Crystal"] = {
        "Epic Aura", "Red Firecaster", "White Pegasus",
        "Golden Pheonix", "Unique Aura", "Infernal Dragon"
    },
    ["Galaxy Oracle Crystal"] = {
        "Ultra Inferno Aura", "Aura Tonitrus Aura",
        "Starfall Strike Lionman", "Lightning Strike Phantom",
        "Darkstar Hunter", "Muscle King Aura"
    }
}

local SelectedEgg = Eggs[1]
local DeleteSelected = {}
local CurrentTab = "HATCH"
local Running = false
local Count = 0
local Minimized = false
local Maximized = false

local GUI = Instance.new("ScreenGui")
GUI.Name = "MuscleWarriorsV3"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(330, 440)
Main.Position = UDim2.new(0.5, -165, 0.5, -220)
Main.BackgroundColor3 = Color3.fromRGB(16, 19, 35)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 14)
Corner.Parent = Main

local function MakeButton(parent, text, pos, size, color)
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

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0,8)
    c.Parent = b

    return b
end

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,48)
Header.BackgroundColor3 = Color3.fromRGB(43, 37, 75)
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-145,1,0)
Title.Position = UDim2.fromOffset(12,0)
Title.Text = "MUSCLE WARRIORS"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.BackgroundTransparency = 1
Title.Parent = Header

local Min = MakeButton(Header,"−",UDim2.new(1,-132,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Max = MakeButton(Header,"□",UDim2.new(1,-90,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Close = MakeButton(Header,"X",UDim2.new(1,-46,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(170,55,75))

-- Drag helper
local function MakeDraggable(object, handle)
    local dragging = false
    local startInput, startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            startInput = input.Position
            startPosition = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseMovement
        ) then
            local delta = input.Position - startInput
            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

MakeDraggable(Main, Header)

local Mini = MakeButton(
    GUI, "M",
    UDim2.new(0,15,0.5,0),
    UDim2.fromOffset(55,55),
    Color3.fromRGB(112,78,210)
)
Mini.Visible = false
MakeDraggable(Mini, Mini)

Min.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
    Minimized = true
end)

Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
    Minimized = false
end)

local OldSize = Main.Size
local OldPos = Main.Position

Max.MouseButton1Click:Connect(function()
    Maximized = not Maximized

    if Maximized then
        OldSize = Main.Size
        OldPos = Main.Position
        Main.Size = UDim2.new(0.96,0,0.9,0)
        Main.Position = UDim2.new(0.02,0,0.05,0)
    else
        Main.Size = OldSize
        Main.Position = OldPos
    end
end)

Close.MouseButton1Click:Connect(function()
    Running = false
    GUI:Destroy()
end)

local HatchTab = MakeButton(
    Main,"AUTO HATCH",
    UDim2.new(0.04,0,0,60),
    UDim2.new(0.44,0,0,38),
    Color3.fromRGB(105,75,175)
)

local DeleteTab = MakeButton(
    Main,"AUTO DELETE",
    UDim2.new(0.52,0,0,60),
    UDim2.new(0.44,0,0,38),
    Color3.fromRGB(45,85,125)
)

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(12,110)
Content.Size = UDim2.new(1,-24,1,-122)
Content.BackgroundColor3 = Color3.fromRGB(25,29,49)
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 5
Content.CanvasSize = UDim2.new(0,0,0,0)
Content.Parent = Main

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0,10)
ContentCorner.Parent = Content

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,7)
Layout.Parent = Content

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0,8)
Padding.PaddingLeft = UDim.new(0,8)
Padding.PaddingRight = UDim.new(0,8)
Padding.Parent = Content

local function ClearContent()
    for _,v in ipairs(Content:GetChildren()) do
        if v:IsA("GuiObject") and v ~= Layout and v ~= Padding then
            v:Destroy()
        end
    end
end

local function AddLabel(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-5,0,32)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1,1,1)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.Parent = Content
    return label
end

local function AddButton(text, callback)
    local b = MakeButton(
        Content,text,
        UDim2.new(0,0,0,0),
        UDim2.new(1,-5,0,38),
        Color3.fromRGB(48,53,82)
    )
    b.Parent = Content
    b.MouseButton1Click:Connect(callback)
    return b
end

local function ShowHatch()
    CurrentTab = "HATCH"
    ClearContent()

    AddLabel("SELECT CRYSTAL")

    for _,egg in ipairs(Eggs) do
        AddButton(
            (SelectedEgg == egg and "✓  " or "")..egg,
            function()
                SelectedEgg = egg
                ShowHatch()
            end
        )
    end

    AddLabel("OPENING SETTINGS")
    AddLabel("Delay: 0.5 seconds")

    AddButton("START AUTO HATCH",function()
        Running = true
        AddLabel("Ready: "..SelectedEgg)
        AddLabel("Automatic opening requires supported game interaction.")
    end)

    AddButton("STOP",function()
        Running = false
        AddLabel("Auto Hatch stopped")
    end)
end

local function ShowDelete()
    CurrentTab = "DELETE"
    ClearContent()

    AddLabel("SELECT EGG FOR PET LIST")

    for _,egg in ipairs(Eggs) do
        AddButton(egg,function()
            SelectedEgg = egg
            ShowDelete()
        end)
    end

    AddLabel("PET DELETION SETTINGS")

    local list = Pets[SelectedEgg] or {}
    for _,pet in ipairs(list) do
        local key = SelectedEgg.."|"..pet
        local checked = DeleteSelected[key] == true

        AddButton(
            (checked and "☑  " or "☐  ")..pet,
            function()
                DeleteSelected[key] = not checked
                ShowDelete()
            end
        )
    end

    AddLabel("Only personally selected pets are marked.")
    AddLabel("Game deletion integration is not connected.")
end

HatchTab.MouseButton1Click:Connect(ShowHatch)
DeleteTab.MouseButton1Click:Connect(ShowDelete)

ShowHatch()

print("MUSCLE WARRIORS v3.0 LOADED")
