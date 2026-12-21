-- MUSCLE WARRIORS v4.0 (Fixed ScrollingFrame .Text crash)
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
GUI.Name = "MuscleWarriorsV40"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 10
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
Title.Text = "MUSCLE WARRIORS v4.0"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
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
            active = true; start = input.Position; position = object.Position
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

local Mini = Button(GUI,"M",UDim2.new(0,15,0.5,0),UDim2.fromOffset(60,60),Color3.fromRGB(112,78,210))
Mini.Visible = false
Mini.TextSize = 16
Drag(Mini, Mini)

BindClick(Min, function() Main.Visible = false; Mini.Visible = true end)
BindClick(Mini, function()
    if Deleting or Hatching then
        Hatching = false; Deleting = false
        HatchGen = HatchGen + 1; DeleteGen = DeleteGen + 1
    end
    Main.Visible = true; Mini.Visible = false
end)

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
    Hatching = false; Deleting = false
    HatchGen = HatchGen + 1; DeleteGen = DeleteGen + 1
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
Status.TextSize = 11
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.TextTruncate = Enum.TextTruncate.AtEnd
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
Padding.PaddingTop = UDim.new(0,8); Padding.PaddingLeft = UDim.new(0,8)
Padding.PaddingRight = UDim.new(0,8); Padding.PaddingBottom = UDim.new(0,8)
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

-- ===== SAFE VISIBILITY & SEARCH =====

local function IsFromOurGui(v)
    return v == GUI or v:IsDescendantOf(GUI)
end

local function IsVisible(obj)
    if not obj then return false end
    if obj:IsA("LayerCollector") then
        if not obj.Enabled then return false end
    elseif obj:IsA("GuiObject") then
        if not obj.Visible then return false end
    end
    local p = obj.Parent
    while p and p ~= game do
        if p:IsA("LayerCollector") then
            if not p.Enabled then return false end
        elseif p:IsA("GuiObject") then
            if not p.Visible then return false end
        end
        p = p.Parent
    end
    return true
end

local function GetRoots()
    local roots = {Player.PlayerGui}
    pcall(function()
        local cg = game:GetService("CoreGui")
        if cg then table.insert(roots, cg) end
    end)
    return roots
end

local function IterateGameObjects()
    local list = {}
    for _, root in ipairs(GetRoots()) do
        local ok, desc = pcall(function() return root:GetDescendants() end)
        if ok and desc then
            for _, v in ipairs(desc) do
                if not IsFromOurGui(v) then table.insert(list, v) end
            end
        end
    end
    return list
end

local function CleanText(t)
    if not t then return "" end
    return (tostring(t):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", ""))
end

-- SAFE: GuiObject/ScrollingFrame may not have .Text
local function GetObjText(obj)
    if not obj then return "" end
    local ok, val = pcall(function() return obj.Text end)
    if ok and type(val) == "string" then return CleanText(val) end
    return ""
end

local function GetBtnText(btn)
    if not btn then return "" end
    local t = GetObjText(btn)
    if t == "" and btn:IsA("GuiObject") then
        for _, ch in ipairs(btn:GetDescendants()) do
            if ch:IsA("TextLabel") and IsVisible(ch) then
                local ct = GetObjText(ch)
                if ct ~= "" then t = ct; break end
            end
        end
    end
    return t
end

local function IsClickable(v)
    return v:IsA("GuiButton") or (v:IsA("GuiObject") and v.Active == true)
end

local function FindButton(textPart, exact)
    local target = string.lower(textPart)
    for _, v in ipairs(IterateGameObjects()) do
        if IsVisible(v) and IsClickable(v) and v.AbsoluteSize.X > 0 and v.AbsoluteSize.Y > 0 then
            local t = string.lower(GetBtnText(v))
            if t ~= "" and ((exact and t == target) or (not exact and string.find(t, target, 1, true))) then
                return v
            end
        end
    end
end

local function FindLabelText(textPart)
    local target = string.lower(textPart)
    for _, v in ipairs(IterateGameObjects()) do
        if v:IsA("TextLabel") and IsVisible(v) then
            local t = string.lower(CleanText(v.Text))
            if string.find(t, target, 1, true) then return CleanText(v.Text) end
        end
    end
end

local function GetPetCard(lbl)
    local obj = lbl.Parent
    for _ = 1, 6 do
        if not obj or obj == Player.PlayerGui or IsFromOurGui(obj) then break end
        if obj:IsA("GuiObject") and IsVisible(obj) then
            local sz = obj.AbsoluteSize
            if sz.X >= 40 and sz.X <= 240 and sz.Y >= 40 and sz.Y <= 240 then
                if obj:IsA("GuiButton") then return obj end
            end
        end
        obj = obj.Parent
    end
    obj = lbl.Parent
    for _ = 1, 6 do
        if not obj or obj == Player.PlayerGui or IsFromOurGui(obj) then break end
        if obj:IsA("GuiObject") and IsVisible(obj) then
            local sz = obj.AbsoluteSize
            if sz.X >= 40 and sz.X <= 240 and sz.Y >= 40 and sz.Y <= 240 then
                return obj
            end
        end
        obj = obj.Parent
    end
    return nil
end

local function GetWantedMap()
    local wanted = {}
    for key, on in pairs(DeleteSelected) do
        if on then
            local name = key:match("|(.+)$")
            if name then wanted[string.lower(CleanText(name))] = true end
        end
    end
    return wanted
end

local function IsCardSelected(card)
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("TextLabel") and IsVisible(d) then
            local t = string.upper(CleanText(d.Text))
            if t == "X" or t == "✖" or t == "✕" then return true end
        end
        if d:IsA("ImageLabel") and IsVisible(d) and string.lower(d.Name) == "x" then return true end
    end
    return false
end

local function CardMatchesWanted(card, wantedMap)
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("TextLabel") and IsVisible(d) then
            local t = string.lower(CleanText(d.Text))
            if wantedMap[t] then return true end
        end
    end
    return false
end

local function FindAllPetCards()
    local cards, seen = {}, {}
    local skip = {"level","evolved","capacity","page","delete","select","cancel","mass","unequip","open","unlock","pets","auras","boosts","items"}
    for _, v in ipairs(IterateGameObjects()) do
        if v:IsA("TextLabel") and IsVisible(v) then
            local txt = CleanText(v.Text)
            local low = string.lower(txt)
            local bad = (txt == "")
            for _, w in ipairs(skip) do
                if string.find(low, w, 1, true) then bad = true; break end
            end
            if not bad and #txt <= 32 then
                local card = GetPetCard(v)
                if card and not seen[card] then
                    seen[card] = true
                    table.insert(cards, card)
                end
            end
        end
    end
    return cards
end

-- ===== CLICK =====

local function ClickButton(btn)
    if not btn or not IsVisible(btn) then return false end
    local fired = false

    local function trySignal(sig)
        if not sig then return end
        if firesignal then
            local ok = pcall(function() firesignal(sig) end)
            if ok then fired = true end
        end
        if getconnections then
            local okc, conns = pcall(getconnections, sig)
            if okc and conns then
                for _, conn in ipairs(conns) do
                    if conn.Function then
                        pcall(function() task.spawn(conn.Function) end)
                        fired = true
                    end
                end
            end
        end
    end

    trySignal(btn.MouseButton1Click)
    if not fired then trySignal(btn.Activated) end

    if not fired then
        local pos = btn.AbsolutePosition + btn.AbsoluteSize * 0.5
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(Vector2.new(pos.X, pos.Y))
        end)
    end

    task.wait(0.1)
    return fired
end

-- ===== HATCH =====

local function pressE(gen)
    if not Hatching or gen ~= HatchGen then return end
    if keypress and keyrelease then
        pcall(function() keypress(0x45); task.wait(0.04); keyrelease(0x45) end)
    else
        VIM:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.04)
        VIM:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end
end

local function StartAutoHatch()
    if Hatching then return end
    Hatching = true; HatchGen = HatchGen + 1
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
    Hatching = false; HatchGen = HatchGen + 1
    SetStatus("Авто-открытие остановлено")
end

-- ===== AUTO DELETE =====

local function StartAutoDelete()
    local wanted = GetWantedMap()
    if not next(wanted) then
        SetStatus("Отметь питомцев [X]!")
        return
    end
    if Deleting then return end
    Deleting = true; DeleteGen = DeleteGen + 1
    local gen = DeleteGen
    local unequipDone = false

    Main.Visible = false
    Mini.Visible = true
    Mini.Text = "STOP"
    Mini.TextSize = 14
    Mini.BackgroundColor3 = Color3.fromRGB(190,45,60)

    print("[MW] === AUTO DELETE START ===")

    task.spawn(function()
        local ok, err = pcall(function()
            local stuck = 0
            local lastInfo = ""

            while Deleting and gen == DeleteGen do
                wanted = GetWantedMap()
                if not next(wanted) then
                    Deleting = false
                    print("[MW] wanted empty")
                    break
                end

                local yesBtn = FindButton("YES", true)
                if yesBtn then
                    print("[MW] found YES")
                    ClickButton(yesBtn)
                    task.wait(0.55)
                    stuck = 0
                    continue
                end

                local delBtn = FindButton("Delete (")
                if delBtn then
                    local txt = GetBtnText(delBtn)
                    local num = tonumber(txt:match("%((%d+)%)")) or 0
                    print("[MW] found Delete btn text="..txt.." num="..num)
                    if num > 0 then
                        ClickButton(delBtn)
                        task.wait(0.5)
                        stuck = 0
                        continue
                    end
                end

                local selectAll = FindButton("Select All")
                local inMass = (selectAll ~= nil) or (delBtn ~= nil)
                if inMass then
                    print("[MW] in mass delete mode")
                    local cards = FindAllPetCards()
                    local matched = 0
                    for _, card in ipairs(cards) do
                        if not Deleting or gen ~= DeleteGen then break end
                        if CardMatchesWanted(card, wanted) and not IsCardSelected(card) then
                            print("[MW] clicking card for pet")
                            ClickButton(card)
                            matched = matched + 1
                            task.wait(0.18)
                        end
                    end
                    lastInfo = "C:"..#cards.." M:"..matched
                    if matched > 0 then
                        print("[MW] selected "..matched.." ("..lastInfo..")")
                        task.wait(0.35)
                        stuck = 0
                        continue
                    end

                    local pageTxt = FindLabelText("Page ")
                    local cur, total = 1, 1
                    if pageTxt then
                        cur = tonumber(pageTxt:match("Page%s*(%d+)")) or 1
                        total = tonumber(pageTxt:match("/(%d+)")) or 1
                    end
                    if cur < total then
                        local nxt = FindButton("NEXT")
                        if nxt then
                            print("[MW] NEXT page")
                            ClickButton(nxt)
                            task.wait(0.4)
                            stuck = stuck + 1
                            if stuck > total + 2 then
                                local c = FindButton("Cancel")
                                if c then ClickButton(c) end
                                Deleting = false
                                break
                            end
                            continue
                        end
                    end

                    local c = FindButton("Cancel")
                    if c then ClickButton(c) end
                    Deleting = false
                    print("[MW] DONE "..lastInfo)
                    break
                end

                local massBtn = FindButton("Mass Delete")
                if massBtn then
                    print("[MW] found Mass Delete")
                    if not unequipDone then
                        local ue = FindButton("Unequip All")
                        if ue then ClickButton(ue); task.wait(0.3) end
                        unequipDone = true
                    end
                    ClickButton(massBtn)
                    task.wait(0.5)
                    stuck = 0
                    continue
                end

                local petsTab = FindButton("Pets")
                if petsTab then
                    print("[MW] found Pets tab")
                    ClickButton(petsTab)
                    task.wait(0.4)
                    stuck = 0
                    continue
                end

                task.wait(0.3)
                stuck = stuck + 1
                print("[MW] waiting, stuck="..stuck)
                if stuck > 30 then
                    Deleting = false
                    print("[MW] nothing found, abort")
                    break
                end
            end

            Main.Visible = true
            Mini.Visible = false
            Mini.Text = "M"
            Mini.TextSize = 16
            Mini.BackgroundColor3 = Color3.fromRGB(112,78,210)
            SetStatus("Готово "..lastInfo)
            print("[MW] === AUTO DELETE END ===")
        end)
        if not ok then
            warn("[MW] AutoDelete error: "..tostring(err))
            Deleting = false
            Main.Visible = true
            Mini.Visible = false
            SetStatus("Ошибка: "..tostring(err))
        end
    end)
end

local function StopDelete()
    Deleting = false; DeleteGen = DeleteGen + 1
    Main.Visible = true; Mini.Visible = false
    Mini.Text = "M"
    Mini.TextSize = 16
    Mini.BackgroundColor3 = Color3.fromRGB(112,78,210)
    SetStatus("Авто-удаление остановлено")
end

-- ===== DUMP =====

local function DumpButtons()
    print("[MW] === DUMP BUTTONS ===")
    local count = 0
    for _, v in ipairs(IterateGameObjects()) do
        if IsVisible(v) and IsClickable(v) and v.AbsoluteSize.X > 5 and v.AbsoluteSize.Y > 5 then
            local txt = GetBtnText(v)
            local pos = v.AbsolutePosition
            local sz = v.AbsoluteSize
            print(string.format("[MW] btn text='%s' pos=(%d,%d) size=(%d,%d) class=%s",
                tostring(txt), pos.X, pos.Y, sz.X, sz.Y, v.ClassName))
            count = count + 1
            if count > 80 then break end
        end
    end
    print("[MW] total: "..count)
end

-- ===== UI =====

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
            HatchEgg = egg; ShowHatch()
        end)
    end
end

local function ShowDelete()
    Clear()
    AddButton("START AUTO DELETE", Color3.fromRGB(45,135,80), function() StartAutoDelete() end)
    AddButton("STOP AUTO DELETE", Color3.fromRGB(165,50,60), function() StopDelete() end)
    AddButton("DUMP BUTTONS (F9)", Color3.fromRGB(90,60,120), function() DumpButtons() end)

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
            DeleteEgg = egg; ShowDelete()
        end)
    end

    Label("ПИТОМЦЫ ([X] = удалять)")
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
print("MUSCLE WARRIORS v4.0 LOADED")
