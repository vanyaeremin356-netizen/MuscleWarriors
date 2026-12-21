-- MUSCLE WARRIORS v3.4 (Delta Fixed Auto Delete)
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

local Min = Button(Header,"−",UDim2.new(1,-132,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Max = Button(Header,"□",UDim2.new(1,-90,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(75,65,110))
local Close = Button(Header,"X",UDim2.new(1,-46,0,7),UDim2.fromOffset(36,34),Color3.fromRGB(170,55,75))

local function Drag(object, handle)
    local active, start, position = false, nil, nil
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            active = true
            start = input.Position
            position = object.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if active and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = input.Position - start
            object.Position = UDim2.new(position.X.Scale, position.X.Offset + delta.X, position.Y.Scale, position.Y.Offset + delta.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            active = false
        end
    end)
end
Drag(Main, Header)

local Mini = Button(GUI,"M",UDim2.new(0,15,0.5,0),UDim2.fromOffset(55,55),Color3.fromRGB(112,78,210))
Mini.Visible = false
Drag(Mini, Mini)

BindClick(Min, function() Main.Visible = false; Mini.Visible = true end)
BindClick(Mini, function() Main.Visible = true; Mini.Visible = false end)

local oldSize, oldPosition = Main.Size, Main.Position
BindClick(Max, function()
    Maximized = not Maximized
    if Maximized then
        oldSize, oldPosition = Main.Size, Main.Position
        Main.Size = UDim2.fromScale(0.96,0.9)
        Main.Position = UDim2.fromScale(0.02,0.05)
    else
        Main.Size, Main.Position = oldSize, oldPosition
    end
end)

local function StopAll()
    Hatching = false
    Deleting = false
    HatchGen = HatchGen + 1
    DeleteGen = DeleteGen + 1
end

BindClick(Close, function() StopAll(); GUI:Destroy() end)

local HatchTab = Button(Main,"AUTO HATCH",UDim2.new(0.04,0,0,60),UDim2.new(0.44,0,0,38),Color3.fromRGB(105,75,175))
local DeleteTab = Button(Main,"AUTO DELETE",UDim2.new(0.52,0,0,60),UDim2.new(0.44,0,0,38),Color3.fromRGB(45,85,125))

local Status = Instance.new("TextLabel")
Status.Position = UDim2.new(0,12,0,104)
Status.Size = UDim2.new(1,-110,0,22)
Status.BackgroundTransparency = 1
Status.Text = "Готово"
Status.TextColor3 = Color3.fromRGB(180,190,220)
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Main

local StopAllBtn = Button(Main, "STOP ALL", UDim2.new(1,-94,0,102), UDim2.fromOffset(82,24), Color3.fromRGB(190,45,60))
StopAllBtn.TextSize = 12
BindClick(StopAllBtn, function() StopAll(); Status.Text = "Всё остановлено" end)

local function SetStatus(txt) Status.Text = txt end

local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(12,132)
Content.Size = UDim2.new(1,-24,1,-144)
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
        if v:IsA("GuiObject") and v ~= Layout and v ~= Padding then v:Destroy() end
    end
end

local function Label(text)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-5,0,26)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.new(1,1,1)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = Enum.Font.GothamBold
    l.TextSize = 13
    l.Parent = Content
    return l
end

local function AddButton(text, color, callback)
    local b = Button(Content, text, UDim2.new(), UDim2.new(1,-5,0,40), color or Color3.fromRGB(48,53,82))
    BindClick(b, callback)
    return b
end

local function GetBtnText(btn)
    if not btn then return "" end
    local t = btn.Text or ""
    if t == "" and btn:IsA("GuiObject") then
        for _, ch in ipairs(btn:GetDescendants()) do
            if ch:IsA("TextLabel") and ch.Visible and (ch.Text or "") ~= "" then
                t = ch.Text
                break
            end
        end
    end
    return t
end

local function pressE(gen)
    if not Hatching or gen ~= HatchGen then return end
    if keypress and keyrelease then
        pcall(function()
            keypress(0x45); task.wait(0.04); keyrelease(0x45)
        end)
    else
        VIM:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.04)
        VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end
end

local function ClickButton(btn)
    if not btn or not btn.Visible then return end
    local ok = false
    if firesignal then
        ok = pcall(function() firesignal(btn.MouseButton1Click) end)
    end
    if not ok then
        local pos = btn.AbsolutePosition + btn.AbsoluteSize * 0.5
        pcall(function() VirtualUser:ClickButton1(Vector2.new(pos.X, pos.Y)) end)
    end
end

local function FindButton(textPart, exact)
    local target = string.lower(textPart)
    for _, v in ipairs(Player.PlayerGui:GetDescendants()) do
        if v:IsA("GuiButton") and v.Visible and v.AbsoluteSize.X > 0 then
            local t = string.lower(GetBtnText(v))
            if (exact and t == target) or (not exact and string.find(t, target, 1, true)) then
                return v
            end
        end
    end
end

local function FindLabelText(textPart)
    local target = string.lower(textPart)
    for _, v in ipairs(Player.PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Visible then
            local t = string.lower(v.Text or "")
            if string.find(t, target, 1, true) then return v.Text end
        end
    end
end

local function IsCardSelected(card)
    for _, d in ipairs(card:GetDescendants()) do
        if d.Visible and (d:IsA("TextLabel") or d:IsA("TextButton")) then
            local t = (d.Text or ""):upper()
            if t == "X" or t == "✖" or t == "✕" then return true end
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
            if sz.X >= 45 and sz.X <= 170 and sz.Y >= 45 and sz.Y <= 170 then return obj end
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
            if name then wanted[string.lower(name)] = true end
        end
    end
    return wanted
end

local function FindWantedCards(wantedMap)
    local cards, seen = {}, {}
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

local function StartAutoHatch()
    if Hatching then return end
    Hatching = true
    HatchGen = HatchGen + 1
    local gen = HatchGen
    SetStatus("Авто-открытие: " .. HatchEgg)
    task.spawn(function()
        while Hatching and gen == HatchGen do
            pressE(gen)
            task.wait(HatchDelay)
        end
    end)
end

local function StopHatch()
    Hatching = false
    HatchGen = HatchGen + 1
    SetStatus("Авто-открытие остановлено")
end

local function StartAutoDelete()
    local wanted = GetWantedMap()
    if not next(wanted) then
        SetStatus("Отметь питомцев [X] для удаления!")
        return
    end
    if Deleting then return end
    Deleting = true
    DeleteGen = DeleteGen + 1
    local gen = DeleteGen
    local unequipDone = false
    SetStatus("Авто-удаление запущено...")

    task.spawn(function()
        local stuckTicks = 0
        while Deleting and gen == DeleteGen do
            wanted = GetWantedMap()
            if not next(wanted) then
                Deleting = false
                SetStatus("Нет отмеченных питомцев")
                break
            end

            -- 1. Подтверждение YES
            local yesBtn = FindButton("YES", true)
            if yesBtn then
                ClickButton(yesBtn)
                task.wait(0.45)
                stuckTicks = 0
                continue
            end

            -- 2. Кнопка Delete (N)
            local delBtn = FindButton("Delete (")
            if delBtn then
                local txt = GetBtnText(delBtn)
                local num = tonumber(txt:match("%((%d+)%)")) or 0
                if num > 0 then
                    ClickButton(delBtn)
                    task.wait(0.35)
                    stuckTicks = 0
                    continue
                end
            end

            -- 3. Вход в Mass Delete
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
                        continue
                    end
                end
            end

            -- 4. Клик по нужным карточкам
            local cards = FindWantedCards(wanted)
            if #cards > 0 then
                for _, card in ipairs(cards) do
                    if not Deleting or gen ~= DeleteGen then break end
                    ClickButton(card)
                    task.wait(0.15)
                end
                stuckTicks = 0
                continue
            end

            -- 5. Листание страниц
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

            -- 6. Выход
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

local function StopDelete()
    Deleting = false
    DeleteGen = DeleteGen + 1
    SetStatus("Авто-удаление остановлено")
end

local function ShowHatch()
    Clear()
    AddButton("START AUTO HATCH", Color3.fromRGB(45,135,80), function() StartAutoHatch() end)
    AddButton("STOP AUTO HATCH", Color3.fromRGB(165,50,60), function() StopHatch() end)
    AddButton("Задержка: " .. string.format("%.2f", HatchDelay) .. " сек", Color3.fromRGB(70,75,110), function()
        HatchDelay = (HatchDelay == 0.5 and 1.0) or (HatchDelay == 1.0 and 0.25) or 0.5
        ShowHatch()
    end)

    Label("ВЫБЕРИ КРИСТАЛЛ")
    for _,egg in ipairs(Eggs) do
        local col = (HatchEgg == egg) and Color3.fromRGB(45,135,80) or Color3.fromRGB(48,53,82)
        AddButton((HatchEgg == egg and "[X] " or "[ ] ")..egg, col, function()
            HatchEgg = egg
            ShowHatch()
        end)
    end
end

local function ShowDelete()
    Clear()
    AddButton("START AUTO DELETE", Color3.fromRGB(45,135,80), function() StartAutoDelete() end)
    AddButton("STOP AUTO DELETE", Color3.fromRGB(165,50,60), function() StopDelete() end)

    local list = Pets[DeleteEgg] or {}
    local allOn = #list > 0
    for _, pet in ipairs(list) do
        if not DeleteSelected[DeleteEgg.."|"..pet] then allOn = false break end
    end

    AddButton(allOn and "СНЯТЬ ВЫДЕЛЕНИЕ" or "ВЫБРАТЬ ВСЕХ", Color3.fromRGB(70,75,110), function()
        for _, pet in ipairs(Pets[DeleteEgg] or {}) do
            DeleteSelected[DeleteEgg.."|"..pet] = not allOn
        end
        ShowDelete()
    end)

    Label("ВЫБЕРИ КРИСТАЛЛ")
    for _,egg in ipairs(Eggs) do
        local col = (DeleteEgg == egg) and Color3.fromRGB(45,95,145) or Color3.fromRGB(48,53,82)
        AddButton((DeleteEgg == egg and "[X] " or "[ ] ")..egg, col, function()
            DeleteEgg = egg
            ShowDelete()
        end)
    end

    Label("ПИТОМЦЫ ДЛЯ УДАЛЕНИЯ ([X] = удалять)")
    for _,pet in ipairs(Pets[DeleteEgg] or {}) do
        local key = DeleteEgg.."|"..pet
        local selected = DeleteSelected[key] == true
        AddButton(
            (selected and "[X] " or "[ ] ")..pet,
            selected and Color3.fromRGB(35,130,75) or Color3.fromRGB(48,53,82),
            function()
                DeleteSelected[key] = not DeleteSelected[key]
                ShowDelete()
            end
        )
    end
end

BindClick(HatchTab, ShowHatch)
BindClick(DeleteTab, ShowDelete)

ShowHatch()
print("MUSCLE WARRIORS v3.4 LOADED")
