-- MUSCLE WARRIORS v3.4 (Delta Ready - Fixed Auto Delete)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local VIM = game:GetService("VirtualInputManager")

pcall(function() VirtualUser:CaptureController() end)

local Player = Players.LocalPlayer

local Eggs = {
    "Blue Crystal", "Green Crystal", "Frost Crystal",
    "Mythical Crystal", "Inferno Crystal", "Legends Crystal",
    "Dark Nebula Crystal", "Legends Crystal (1M)",
    "The Legends Crystal", "Galaxy Oracle Crystal", "Crystal 10M"
}

local Pets = {
    ["Green Crystal"] = {"Silver Dog","Advanced Aura","Dark Golem","Green Baller","Basic Aura","Crimson Falcon"},
    ["Blue Crystal"] = {"Basic Aura","Orange Hedgehog","Blue Birdie","Red Kitty","Blue Bunny","Dark Vampy"},
    ["Dark Nebula Crystal"] = {"Smiley","Mr. Serious","Mask Of Gold","A. Gnatony","Sir Flame","Sky Hawk"},
    ["The Legends Crystal"] = {"Alien Girl","Green-Fly","Ice Ice","Slitherman","Hank","Gold Warrior"},
    ["Crystal 10M"] = {"Chops","Boy Wonder","Masked Markman","Screaming Banana","Cool Guy Larry"},
    ["Frost Crystal"] = {"Yellow Butterfly","Advanced Aura","Purple Dragon","Rare Aura","Orange Pegasus","Blue Pheonix"},
    ["Legends Crystal"] = {"Epic Aura","Green Repeater","White Pheonix","Unique Aura","Magic Butterfly","Ultra Birdie"},
    ["Legends Crystal (1M)"] = {"Insane Legends Penguin","Phantom Galaxy Dragon","Dark Legends Hercules","Lil Smile Superstar Penguin","Astral Space Bunny","Orchestral Shadow Dragon"},
    ["Mythical Crystal"] = {"Red Dragon","Rare Aura","Purple Falcon","Epic Aura","Blue Firecaster","Golden Pheonix"},
    ["Inferno Crystal"] = {"Epic Aura","Red Firecaster","White Pegasus","Golden Pheonix","Unique Aura","Infernal Dragon"},
    ["Galaxy Oracle Crystal"] = {"Ultra Inferno Aura","Aura Tonitrus Aura","Starfall Strike Lionman","Lightning Strike Phantom","Darkstar Hunter","Muscle King Aura"}
}

local HatchEgg = Eggs[1]
local DeleteEgg = Eggs[1]
local DeleteSelected = {}
local Hatching = false
local Deleting = false
local HatchGen = 0
local DeleteGen = 0
local Maximized = false
local HatchDelay = 0.5

local GUI = Instance.new("ScreenGui")
GUI.Name = "MuscleWarriorsV34"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(340,470)
Main.Position = UDim2.new(0.5,-170,0.5,-235)
Main.BackgroundColor3 = Color3.fromRGB(16,19,35)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = GUI

local function Corner(obj, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 10)
    c.Parent = obj
end
Corner(Main)

local function Button(parent, text, pos, size, color)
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
    Corner(b, 8)
    return b
end

local function BindClick(btn, callback)
    local last = 0
    local function run()
        local now = os.clock()
        if now - last < 0.15 then return end
        last = now
        callback()
    end
    btn.Activated:Connect(run)
    btn.MouseButton1Click:Connect(run)
end

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,48)
Header.BackgroundColor3 = Color3.fromRGB(43,37,75)
Header.BorderSizePixel = 0
Header.Parent = Main
Corner(Header)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-145,1,0)
Title.Position = UDim2.fromOffset(12,0)
Title.Text = "MUSCLE WARRIORS"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Min = Button(Header,"−",UDim2.new(1
