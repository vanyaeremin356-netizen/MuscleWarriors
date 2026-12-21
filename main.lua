-- MUSCLE WARRIORS v3.2
-- Mobile GUI / Auto Hatch (E) / Auto Delete Selected

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local VIM = game:GetService("VirtualInputManager")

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
local Maximized = false
local HatchDelay = 0.5
local CurrentTab = "Hatch"

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "MuscleWarriorsV32"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(330,460)
Main.Position = UDim2.new(0.5,-165,0.5,-230)
Main.BackgroundColor3 = Color3.fromRGB(16,19,35)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = GUI

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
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

local Min = Button(Header,"−",UDim2.new(1,-132,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Max = Button(Header,"□",UDim2.new(1,-90,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Close = Button(Header,"X",UDim2.new(1,-46,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(170,55,75))

-- Dragging
local function Drag(object, handle)
    local active = false
    local start, position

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
                position.X.Scale, position.X.Offset + delta.X,
                position.Y.Scale, position.Y.Offset + delta.Y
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

Drag(Main, Header)

local Mini = Button(GUI,"M",UDim2.new(0,15,0.5,0),UDim2.fromOffset(55,55),Color3.fromRGB(112,78,210))
Mini.Visible = false
Drag(Mini, Mini)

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
    Hatching = false
    Deleting = false
    GUI:Destroy()
end)

-- Tabs
local HatchTab = Button(Main,"AUTO HATCH",UDim2.new(0.04,0,0,60),UDim2.new(0.44,0,0,38),Color3.fromRGB(105,75,175))
local DeleteTab = Button(Main,"AUTO DELETE",UDim2.new(0.52,0,0,60),UDim2.new(0.44,0,0,38),Color3.fromRGB(45,85,125))

-- Status label
local Status = Instance.new("TextLabel")
Status.Position = UDim2.new(0,12,0,102)
Status.Size = UDim2.new(1,-24,0,20)
Status.BackgroundTransparency = 1
Status.Text = "Готово"
Status.TextColor3 = Color3.fromRGB(180,190,220)
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Main

local function SetStatus(txt)
    Status.Text = txt
end

-- Scrolling content
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(12,126)
Content.Size = UDim2.new(1,-24,1,-138)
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
    l.Size = UDim2.new(1,-5,0,28)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.GothamBold
    l.TextSize = 13
    l.Parent = Content
    return l
end

local function AddButton(text, callback)
    local b = Button(Content,text,UDim2.new(),UDim2.new(1,-5,0,40),Color3.fromRGB(48,53,82))
    b.MouseButton1Click:Connect(callback)
    return b
end

-- Helpers
local function pressE()
    if keypress and keyrelease then
        pcall(function()
            keypress(0x45)
            task.wait(0.05)
            keyrelease(0x45)
        end)
    else
        VIM:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.05)
        VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end
end

local function ClickButton(btn)
    if not btn or not btn.Visible then return end
    local pos = btn.AbsolutePosition + btn.AbsoluteSize * 0.5
    pcall(function()
        VirtualUser:ClickButton1(Vector2.new(pos.X, pos.Y))
    end)
end

local function FindButton(textPart, exact)
    local target = string.lower(textPart)
    for _, v in ipairs(Player.PlayerGui:GetDescendants()) do
        if v:IsA("GuiButton") and v.Visible and v.AbsoluteSize.X > 0 then
            local t = string.lower(v.Text or "")
            if (exact and t == target) or (not exact and string.find(t, target, 1, true)) then
                return v
            end
            for _, ch in ipairs(v:GetChildren()) do
                if ch:IsA("TextLabel") and ch.Visible then
                    local ct = string.lower(ch.Text or "")
                    if (exact and ct == target) or (not exact and string.find(ct, target, 1, true)) then
                        return v
                    end
                end
            end
        end
    end
end

local function FindLabelText(textPart)
    local target = string.lower(textPart)
    for _, v in ipairs(Player.PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Visible then
            local t = string.lower(v.Text or "")
            if string.find(t, target, 1, true) then
                return v.Text
            end
        end
    end
end

local function IsCardSelected(card)
    for _, d in ipairs(card:GetDescendants()) do
        if d.Visible and (d:IsA("TextLabel") or d:IsA("TextButton")) then
            if (d.Text or ""):upper() == "X" then
                return true
            end
        end
    end
    return false
end

local function GetPetCard(lbl)
    local obj = lbl
    for _ = 1, 4 do
        if not obj or obj == Player.PlayerGui then break end
        if obj:IsA("GuiObject") then
            local sz = obj.AbsoluteSize
            if sz.X >= 45 and sz.X <= 170 and sz.Y >= 45 and sz.Y <= 170 then
                return obj
            end
        end
        obj = obj.Parent
    end
    return lbl.Parent
end

local function GetWantedMap()
    local wanted = {}
    for key, on in pairs(DeleteSelected) do
        if on then
            local name = key:match("|(.+)$")
            if name then
                wanted[string.lower(name)] = true
            end
        end
    end
    return wanted
end

local function FindWantedCards(wantedMap)
    local cards = {}
    local seen = {}
    for _, v in ipairs(Player.PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Visible then
            local txt = (v.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
            if wantedMap[string.lower(txt)] then
                local card = GetPetCard(v)
                if card and not seen[card] and not IsCardSelected(card) then
                    seen[card] = true
                    table.insert(cards, card)
                end
            end
        end
    end
    return cards
end

-- Auto Hatch Loop
local function StartAutoHatch()
    Hatching = true
    SetStatus("Авто-открытие: " .. HatchEgg)
    task.spawn(function()
        while Hatching do
            pressE()
            task.wait(HatchDelay)
        end
    end)
end

-- Auto Delete Loop
local unequipDone = false

local function StartAutoDelete()
    local wanted = GetWantedMap()
    if not next(wanted) then
        SetStatus("Отметь галочками питомцев для удаления!")
        return
    end
    Deleting = true
    unequipDone = false
    SetStatus("Авто-удаление запущено...")

    task.spawn(function()
        local stuckTicks = 0
        while Deleting do
            wanted = GetWantedMap()
            if not next(wanted) then
                Deleting = false
                SetStatus("Нет отмеченных питомцев")
                break
            end

            -- Если открыто окно подтверждения "Delete X pet?" -> YES
            local yesBtn = FindButton("YES", true)
            if yesBtn then
                ClickButton(yesBtn)
                task.wait(0.45)
                stuckTicks = 0
                continue
            end

            -- Если есть кнопка Delete (N)
            local delBtn = FindButton("Delete (")
            if delBtn then
                local num = tonumber((delBtn.Text or ""):match("%((%d+)%)")) or 0
                if num > 0 then
                    ClickButton(delBtn)
                    task.wait(0.35)
                    stuckTicks = 0
                    continue
                end
            end

            -- Если не в режиме Mass Delete -> заходим в него
            if not delBtn then
                local massBtn = FindButton("Mass Delete")
                if massBtn then
                    if not unequipDone then
                        local unequipBtn = FindButton("Unequip All")
                        if unequipBtn then
                            ClickButton(unequipBtn)
                            task.wait(0.25)
                        end
                        unequipDone = true
                    end
                    ClickButton(massBtn)
                    task.wait(0.35)
                    stuckTicks = 0
                    continue
                else
                    local petsTab = FindButton("Pets")
                    if petsTab then
                        ClickButton(petsTab)
                        task.wait(0.35)
                    end
                end
            end

            -- Выбираем подходящих питомцев на текущей странице
            local cards = FindWantedCards(wanted)
            if #cards > 0 then
                for _, card in ipairs(cards) do
                    ClickButton(card)
                    task.wait(0.15)
                end
                stuckTicks = 0
                continue
            end

            -- Листаем страницы
            local pageText = FindLabelText("Page ")
            local curPage, totalPages = 1, 1
            if pageText then
                curPage = tonumber(pageText:match("Page%s*(%d+)")) or 1
                totalPages = tonumber(pageText:match("/(%d+)")) or 1
            end

            if curPage < totalPages then
                local nextBtn = FindButton("NEXT")
                if nextBtn then
                    ClickButton(nextBtn)
                    task.wait(0.35)
                    stuckTicks = stuckTicks + 1
                    if stuckTicks > totalPages + 2 then
                        ClickButton(FindButton("Cancel"))
                        Deleting = false
                        SetStatus("Авто-удаление завершено")
                        break
                    end
                    continue
                end
            end

            -- Закончили
            local cancelBtn = FindButton("Cancel")
            if cancelBtn then
                ClickButton(cancelBtn)
                task.wait(0.2)
            end
            Deleting = false
            SetStatus("Авто-удаление завершено!")
        end
    end)
end

-- GUI Tabs Logic
local function ShowHatch()
    CurrentTab = "Hatch"
    Clear()
    Label("ВЫБЕРИ КРИСТАЛЛ")

    for _,egg in ipairs(Eggs) do
        AddButton((HatchEgg == egg and "✓  " or "")..egg, function()
            HatchEgg = egg
            ShowHatch()
        end)
    end

    Label("НАСТРОЙКИ ОТКРЫТИЯ")
    AddButton("Задержка: " .. string.format("%.1f", HatchDelay) .. " сек", function()
        HatchDelay = (HatchDelay == 0.5 and 1.0) or (HatchDelay == 1.0 and 0.25) or 0.5
        ShowHatch()
    end)

    AddButton("START AUTO HATCH", function()
        if not Hatching then StartAutoHatch() end
    end)

    AddButton("STOP", function()
        Hatching = false
        SetStatus("Авто-открытие остановлено")
    end)
end

local function ShowDelete()
    CurrentTab = "Delete"
    Clear()
    Label("ВЫБЕРИ КРИСТАЛЛ")

    for _,egg in ipairs(Eggs) do
        AddButton((DeleteEgg == egg and "✓  " or "")..egg, function()
            DeleteEgg = egg
            ShowDelete()
        end)
    end

    Label("ВЫБЕРИ ПИТОМЦЕВ ДЛЯ УДАЛЕНИЯ")

    for _,pet in ipairs(Pets[DeleteEgg] or {}) do
        local key = DeleteEgg.."|"..pet
        local btn = AddButton((DeleteSelected[key] and "☑  " or "☐  ")..pet, function()
            DeleteSelected[key] = not DeleteSelected[key]
            btn.Text = (DeleteSelected[key] and "☑  " or "☐  ")..pet
        end)
    end

    AddButton("START AUTO DELETE", function()
        if not Deleting then StartAutoDelete() end
    end)

    AddButton("STOP", function()
        Deleting = false
        SetStatus("Авто-удаление остановлено")
    end)
end

HatchTab.MouseButton1Click:Connect(ShowHatch)
DeleteTab.MouseButton1Click:Connect(ShowDelete)

ShowHatch()
print("MUSCLE WARRIORS v3.2 LOADED")
