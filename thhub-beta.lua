--[[
=====================================================================
   BLOX FRUITS  |  ALL-IN-ONE SCRIPT  |  UI: Rayfield
   Author : Zaka
   Executor: Delta / Fluxus / Codex / Arceus / Solara / Wave / Hydrogen
---------------------------------------------------------------------
   CACH DUNG:
   1. Copy toan bo file nay
   2. Mo executor -> dan vao -> Execute
   3. UI hien ra, bat chuc nang can dung

   LUU Y:
   - Script chay phia client.
   - Can 1 tool trong backpack de danh (kiem / fruit / gun).
   - Game update co the doi ten folder -> sua o phan CFG ben duoi.
   - Toa do dao trong bang ISLANDS chi la du phong.
=====================================================================
]]

--=============================================================
-- 00. CONFIG  (sua o day neu game update doi ten)
--=============================================================
local CFG = {
    EnemyFolder  = "Enemies",   -- folder chua quai
    ChestKeyword = "Chest",     -- ten chest tren map
    AttackRange  = 65,
    BringRange   = 65,
    ChestRange   = 300,
    LoopDelay    = 0.12,
}

-- Toa do dao (du phong khi khong tim thay object ten dao tren map)
local ISLANDS = {
    -- First Sea
    ["Starter Island"]   = Vector3.new(1040, 16, 1500),
    ["Middle Town"]      = Vector3.new(200, 30, 900),
    ["Jungle"]           = Vector3.new(-1600, 40, 150),
    ["Pirate Village"]   = Vector3.new(-1000, 20, 3800),
    ["Desert"]           = Vector3.new(1100, 20, 4300),
    ["Frozen Village"]   = Vector3.new(-1100, 20, -2000),
    ["Marine Fortress"]  = Vector3.new(-2700, 30, 2100),
    ["Sky Town"]         = Vector3.new(-5000, 200, -2600),
    ["Prison"]           = Vector3.new(5000, 20, 700),
    ["Colosseum"]        = Vector3.new(-1500, 20, -5000),
    ["Magma Village"]    = Vector3.new(-5300, 20, -5000),
    ["Fountain City"]    = Vector3.new(5000, 20, 4000),
    ["Underwater City"]  = Vector3.new(6000, -200, 2000),
    -- Second Sea
    ["Kingdom of Rose"]  = Vector3.new(0, 30, 2500),
    ["Green Zone"]       = Vector3.new(-2300, 30, 500),
    ["Graveyard"]        = Vector3.new(3000, 20, -1500),
    ["Sky Islands"]      = Vector3.new(-4000, 300, -1000),
    ["Snow Mountain"]    = Vector3.new(1500, 60, -4000),
    -- Third Sea
    ["Port Town"]        = Vector3.new(-500, 20, -1000),
    ["Hydra Island"]     = Vector3.new(-2000, 30, 2000),
    ["Great Tree"]       = Vector3.new(3000, 40, 3000),
    ["Castle on the Sea"]= Vector3.new(-3000, 40, -4000),
    ["Floating Turtle"]  = Vector3.new(6000, 60, -3000),
}

--=============================================================
-- 01. SERVICES / GUARDS
--=============================================================
local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local UIS          = game:GetService("UserInputService")
local VirtualUser  = game:GetService("VirtualUser")
local HttpService  = game:GetService("HttpService")
local TeleportSvc  = game:GetService("TeleportService")
local Lighting     = game:GetService("Lighting")

local LP = Players.LocalPlayer
local WS = workspace
local RS = game:GetService("ReplicatedStorage")

local VALID_PLACES = { 2753915549, 4442272183, 7449423635 }
if not table.find(VALID_PLACES, game.PlaceId) then
    return warn("[Zaka] Script nay chi dung cho Blox Fruits.")
end

local Remotes = RS:FindFirstChild("Remotes")
local CommF   = Remotes and Remotes:FindFirstChild("CommF_")

--=============================================================
-- 02. STATE
--=============================================================
local State = {
    AutoFarm    = false,
    AutoChest   = false,
    AutoAttack  = true,
    KillAura    = false,
    BringMobs   = true,
    AutoHaki    = false,
    AutoEquip   = true,
    InfJump     = false,
    Fly         = false,
    Noclip      = false,
    AntiAFK     = true,
    FlySpeed    = 90,
    WalkSpeed   = 16,
    JumpPower   = 50,
    TargetEnemy = nil,
    SavedPos    = nil,
    ESPPlayers  = false,
    ESPChest    = false,
}

--=============================================================
-- 03. UTIL
--=============================================================
local function log(...)
    print("[Zaka]", ...)
end

local function getChar()
    local c = LP.Character
    if c and c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildOfClass("Humanoid") then
        return c
    end
    return nil
end

local function getRoot()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function tpTo(v3)
    local root = getRoot()
    if not root then return false end
    pcall(function() root.CFrame = CFrame.new(v3) end)
    return true
end

local function getEnemies()
    local list = {}
    local folder = WS:FindFirstChild(CFG.EnemyFolder)
    if not folder then return list end
    for _, e in ipairs(folder:GetChildren()) do
        local h = e:FindFirstChildOfClass("Humanoid")
        local hrp = e:FindFirstChild("HumanoidRootPart")
        if h and hrp and h.Health > 0 then
            table.insert(list, e)
        end
    end
    return list
end

local function getEnemyNames()
    local seen, out = {}, {}
    local folder = WS:FindFirstChild(CFG.EnemyFolder)
    if not folder then return out end
    for _, e in ipairs(folder:GetChildren()) do
        if e:FindFirstChildOfClass("Humanoid") and not seen[e.Name] then
            seen[e.Name] = true
            table.insert(out, e.Name)
        end
    end
    table.sort(out)
    return out
end

local function findTarget()
    local root = getRoot()
    if not root then return nil end
    local best, bestD = nil, math.huge
    for _, e in ipairs(getEnemies()) do
        local hrp = e:FindFirstChild("HumanoidRootPart")
        if hrp then
            local pref = (State.TargetEnemy == nil or e.Name == State.TargetEnemy)
            local d = (hrp.Position - root.Position).Magnitude
            if pref and d < bestD then
                best, bestD = e, d
            end
        end
    end
    return best
end

local function attack()
    local c = getChar()
    if not c then return end
    local tool = c:FindFirstChildOfClass("Tool")
    if tool then
        pcall(function() tool:Activate() end)
    end
end

local function equipToolByName(name)
    local bp = LP:FindFirstChild("Backpack")
    if not bp then return false end
    local tool = bp:FindFirstChild(name)
    if not tool then return false end
    local h = getHum()
    if not h then return false end
    pcall(function() h:EquipTool(tool) end)
    return true
end

local BEST_WEAPONS = {
    "Cursed Dual Katana", "Dark Blade", "True Triple Katana", "Soul Cane",
    "Dragon Trident", "Sharkman Karate", "Death Step", "Superhuman",
    "Saber", "Trident", "Dual Katana", "Katana", "Cutlass", "Sword",
}

local function autoEquipWeapon()
    local c = getChar()
    if not c then return end
    local bp = LP:FindFirstChild("Backpack")
    if not bp then return end

    local equipped = c:FindFirstChildOfClass("Tool")
    if equipped and equipped.Name ~= "Buso" and equipped.Name ~= "Ken" then
        return
    end

    for _, name in ipairs(BEST_WEAPONS) do
        if equipToolByName(name) then return end
    end

    for _, t in ipairs(bp:GetChildren()) do
        if t:IsA("Tool") and t.Name ~= "Buso" and t.Name ~= "Ken" then
            local h = getHum()
            if h then pcall(function() h:EquipTool(t) end) end
            return
        end
    end
end

local function autoHakiTick()
    local c = getChar()
    if not c then return end
    local bp = LP:FindFirstChild("Backpack")
    if not bp then return end

    for _, hname in ipairs({ "Buso", "Buso Haki" }) do
        local hk = c:FindFirstChild(hname) or bp:FindFirstChild(hname)
        if hk and hk:IsA("Tool") then
            local h = getHum()
            if h and hk.Parent == bp then
                pcall(function() h:EquipTool(hk) end)
                task.wait(0.05)
            end
            local cur = c:FindFirstChild(hname)
            if cur then pcall(function() cur:Activate() end) end
            return
        end
    end
end

--=============================================================
-- 04. RAYFIELD UI
--=============================================================
local okRay, Rayfield = pcall(function()
    return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not okRay or not Rayfield then
    return warn("[Zaka] Khong load duoc UI (kiem tra mang / executor).")
end

local Win = Rayfield:CreateWindow({
    Name = "Zaka | Blox Fruits",
    LoadingTitle = "Dang khoi dong...",
    LoadingSubtitle = "All-in-One by Zaka",
    Theme = "Default",
    ConfigurationSaving = { Enabled = false },
    KeySystem = false,
})

local function notify(title, content, dur)
    pcall(function()
        Rayfield:Notify({ Title = title, Content = content, Duration = dur or 3 })
    end)
end

local function flagGet(flag)
    local f = Rayfield.Flags and Rayfield.Flags[flag]
    if type(f) == "table" then return f[1] end
    return f
end

---------------------------------------------------------------
-- TAB: FARM
---------------------------------------------------------------
local TabFarm = Win:CreateTab("Farm", "sword")

TabFarm:CreateSection("Muc tieu")

local enemyOptions = getEnemyNames()
if #enemyOptions == 0 then enemyOptions = { "Khong co quai" } end

local EnemyDrop = TabFarm:CreateDropdown({
    Name = "Chon quai",
    Options = enemyOptions,
    CurrentOption = { enemyOptions[1] },
    MultipleOptions = false,
    Flag = "EnemyPick",
    Callback = function(opt)
        local v = type(opt) == "table" and opt[1] or opt
        State.TargetEnemy = v
    end,
})

TabFarm:CreateButton({
    Name = "Refresh danh sach quai",
    Callback = function()
        local list = getEnemyNames()
        if #list == 0 then list = { "Khong co quai" } end
        pcall(function() EnemyDrop:Refresh(list) end)
        notify("Refresh", "Da cap nhat danh sach quai", 2)
    end,
})

TabFarm:CreateSection("Tu dong farm")

TabFarm:CreateToggle({
    Name = "Auto Farm (danh quai da chon)",
    CurrentValue = false,
    Flag = "AutoFarm",
    Callback = function(v) State.AutoFarm = v end,
})

TabFarm:CreateToggle({
    Name = "Auto Attack (tu danh)",
    CurrentValue = true,
    Flag = "AutoAttack",
    Callback = function(v) State.AutoAttack = v end,
})

TabFarm:CreateToggle({
    Name = "Kill Aura",
    CurrentValue = false,
    Flag = "KillAura",
    Callback = function(v) State.KillAura = v end,
})

TabFarm:CreateToggle({
    Name = "Bring Mobs (keo quai)",
    CurrentValue = true,
    Flag = "BringMobs",
    Callback = function(v) State.BringMobs = v end,
})

TabFarm:CreateToggle({
    Name = "Auto Haki (Buso)",
    CurrentValue = false,
    Flag = "AutoHaki",
    Callback = function(v) State.AutoHaki = v end,
})

TabFarm:CreateToggle({
    Name = "Auto Equip vu khi",
    CurrentValue = true,
    Flag = "AutoEquip",
    Callback = function(v) State.AutoEquip = v end,
})

TabFarm:CreateToggle({
    Name = "Auto Chest (mo ruong)",
    CurrentValue = false,
    Flag = "AutoChest",
    Callback = function(v) State.AutoChest = v end,
})

TabFarm:CreateSection("Khac")

TabFarm:CreateButton({
    Name = "Huy quest dang lam",
    Callback = function()
        pcall(function()
            if CommF then CommF:InvokeServer("AbandonQuest") end
        end)
        notify("Quest", "Da gui lenh huy quest", 2)
    end,
})

---------------------------------------------------------------
-- TAB: PLAYER
---------------------------------------------------------------
local TabPlayer = Win:CreateTab("Nhan vat", "user")

TabPlayer:CreateSlider({
    Name = "Walk Speed",
    Min = 16, Max = 350, CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(v)
        State.WalkSpeed = v
        local h = getHum()
        if h then h.WalkSpeed = v end
    end,
})

TabPlayer:CreateSlider({
    Name = "Jump Power",
    Min = 50, Max = 350, CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(v)
        State.JumpPower = v
        local h = getHum()
        if h then
            h.JumpPower = v
            h.UseJumpPower = true
        end
    end,
})

TabPlayer:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Flag = "InfJump",
    Callback = function(v) State.InfJump = v end,
})

TabPlayer:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Flag = "Fly",
    Callback = function(v)
        State.Fly = v
        local root = getRoot()
        if not root then return end
        local bv = root:FindFirstChild("ZakaFly")
        if v and not bv then
            local b = Instance.new("BodyVelocity")
            b.Name = "ZakaFly"
            b.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            b.Velocity = Vector3.zero
            b.Parent = root
        elseif (not v) and bv then
            bv:Destroy()
        end
    end,
})

TabPlayer:CreateSlider({
    Name = "Fly Speed",
    Min = 20, Max = 400, CurrentValue = 90,
    Flag = "FlySpeed",
    Callback = function(v) State.FlySpeed = v end,
})

TabPlayer:CreateToggle({
    Name = "Noclip (xuyen vat)",
    CurrentValue = false,
    Flag = "Noclip",
    Callback = function(v) State.Noclip = v end,
})

TabPlayer:CreateToggle({
    Name = "Anti AFK (chong kick)",
    CurrentValue = true,
    Flag = "AntiAFK",
    Callback = function(v) State.AntiAFK = v end,
})

---------------------------------------------------------------
-- TAB: TELEPORT
---------------------------------------------------------------
local TabTP = Win:CreateTab("Dich chuyen", "map-pin")

TabTP:CreateSection("Teleport toi nguoi choi")

local playerOptions = {}
for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LP then table.insert(playerOptions, p.Name) end
end
if #playerOptions == 0 then playerOptions = { "Khong co ai" } end

local PlayerDrop = TabTP:CreateDropdown({
    Name = "Chon nguoi choi",
    Options = playerOptions,
    CurrentOption = { playerOptions[1] },
    MultipleOptions = false,
    Flag = "PlayerPick",
    Callback = function() end,
})

TabTP:CreateButton({
    Name = "Refresh nguoi choi",
    Callback = function()
        local list = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then table.insert(list, p.Name) end
        end
        if #list == 0 then list = { "Khong co ai" } end
        pcall(function() PlayerDrop:Refresh(list) end)
    end,
})

TabTP:CreateButton({
    Name = "Teleport toi nguoi choi da chon",
    Callback = function()
        local name = flagGet("PlayerPick")
        local target = name and Players:FindFirstChild(name)
        if target and target.Character then
            local hrp = target.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                tpTo(hrp.Position + Vector3.new(0, 3, 0))
                return
            end
        end
        notify("Teleport", "Khong tim thay nguoi choi", 2)
    end,
})

TabTP:CreateSection("Teleport toi quai")

TabTP:CreateButton({
    Name = "Teleport toi quai da chon",
    Callback = function()
        local t = findTarget()
        if t then
            local hrp = t:FindFirstChild("HumanoidRootPart")
            if hrp then tpTo(hrp.Position + Vector3.new(0, 3, 0)) end
        else
            notify("Teleport", "Khong co quai nao", 2)
        end
    end,
})

TabTP:CreateSection("Vi tri")

TabTP:CreateButton({
    Name = "Luu vi tri hien tai",
    Callback = function()
        local root = getRoot()
        if root then
            State.SavedPos = root.Position
            notify("Luu vi tri", tostring(root.Position), 3)
        end
    end,
})

TabTP:CreateButton({
    Name = "Ve vi tri da luu",
    Callback = function()
        if State.SavedPos then
            tpTo(State.SavedPos)
        else
            notify("Vi tri", "Chua luu vi tri nao", 2)
        end
    end,
})

TabTP:CreateSection("Toa do tu nhap")

local coord = { 0, 0, 0 }

TabTP:CreateInput({
    Name = "X",
    PlaceholderText = "0",
    CurrentValue = "0",
    RemoveTextAfterFocusLost = false,
    Flag = "CX",
    Callback = function(t) coord[1] = tonumber(t) or 0 end,
})

TabTP:CreateInput({
    Name = "Y",
    PlaceholderText = "0",
    CurrentValue = "0",
    RemoveTextAfterFocusLost = false,
    Flag = "CY",
    Callback = function(t) coord[2] = tonumber(t) or 0 end,
})

TabTP:CreateInput({
    Name = "Z",
    PlaceholderText = "0",
    CurrentValue = "0",
    RemoveTextAfterFocusLost = false,
    Flag = "CZ",
    Callback = function(t) coord[3] = tonumber(t) or 0 end,
})

TabTP:CreateButton({
    Name = "Teleport toi toa do",
    Callback = function()
        tpTo(Vector3.new(coord[1], coord[2], coord[3]))
        notify("Teleport", "Da di chuyen", 2)
    end,
})

TabTP:CreateSection("Teleport dao")

local islandNames = {}
for name in pairs(ISLANDS) do table.insert(islandNames, name) end
table.sort(islandNames)

TabTP:CreateDropdown({
    Name = "Chon dao",
    Options = islandNames,
    CurrentOption = { islandNames[1] },
    MultipleOptions = false,
    Flag = "IslandPick",
})

TabTP:CreateButton({
    Name = "Teleport toi dao da chon",
    Callback = function()
        local pick = flagGet("IslandPick")
        if not pick then
            notify("Dao", "Chua chon dao", 2)
            return
        end

        local found = WS:FindFirstChild(pick)
        if not found then
            for _, d in ipairs(WS:GetChildren()) do
                if d.Name:lower():find(pick:lower(), 1, true) then
                    found = d
                    break
                end
            end
        end

        if found and found:IsA("BasePart") then
            tpTo(found.Position + Vector3.new(0, 5, 0))
            notify("Dao", "Da teleport toi " .. pick, 2)
            return
        elseif found and found:IsA("Model") then
            local okP, piv = pcall(function() return found:GetPivot().Position end)
            if okP and piv then
                tpTo(piv + Vector3.new(0, 5, 0))
                notify("Dao", "Da teleport toi " .. pick, 2)
                return
            end
        end

        local pos = ISLANDS[pick]
        if pos then
            tpTo(pos + Vector3.new(0, 5, 0))
            notify("Dao", "Teleport theo toa do du phong: " .. pick, 3)
        else
            notify("Dao", "Khong tim thay " .. pick, 2)
        end
    end,
})

---------------------------------------------------------------
-- TAB: VISUAL
---------------------------------------------------------------
local TabVis = Win:CreateTab("Hien thi", "eye")

local hasDrawing = (typeof(Drawing) ~= "nil")

if not hasDrawing then
    TabVis:CreateLabel("Executor khong ho tro Drawing -> ESP tat")
end

local ESP = {}
local ChestESP = {}

local function clearPlayerESP()
    for _, d in pairs(ESP) do
        for _, obj in pairs(d) do
            pcall(function() obj:Remove() end)
        end
    end
    ESP = {}
end

local function clearChestESP()
    for _, d in pairs(ChestESP) do
        pcall(function() d:Remove() end)
    end
    ChestESP = {}
end

if hasDrawing then
    local function newESP()
        return {
            box  = Drawing.new("Square"),
            name = Drawing.new("Text"),
            dist = Drawing.new("Text"),
        }
    end

    local function setupDraw(d, color)
        d.box.Thickness = 1
        d.box.Color = color
        d.box.Filled = false
        d.box.Visible = false
        d.name.Size = 14
        d.name.Center = true
        d.name.Outline = true
        d.name.Color = color
        d.name.Visible = false
        d.dist.Size = 12
        d.dist.Center = true
        d.dist.Outline = true
        d.dist.Color = Color3.fromRGB(255, 255, 255)
        d.dist.Visible = false
    end

    TabVis:CreateToggle({
        Name = "ESP Player",
        CurrentValue = false,
        Flag = "ESPPlayers",
        Callback = function(v)
            State.ESPPlayers = v
            if not v then clearPlayerESP() end
        end,
    })

    TabVis:CreateToggle({
        Name = "ESP Chest",
        CurrentValue = false,
        Flag = "ESPChest",
        Callback = function(v)
            State.ESPChest = v
            if not v then clearChestESP() end
        end,
    })

    task.spawn(function()
        while true do
            task.wait(0.25)
            local cam = WS.CurrentCamera

            if cam and State.ESPPlayers then
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LP and p.Character then
                        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                        local hum = p.Character:FindFirstChildOfClass("Humanoid")
                        if hrp and hum and hum.Health > 0 then
                            if not ESP[p] then
                                ESP[p] = newESP()
                                setupDraw(ESP[p], Color3.fromRGB(255, 60, 60))
                            end
                            local d = ESP[p]
                            local pos, onScreen = cam:WorldToViewportPoint(hrp.Position)
                            local myRoot = getRoot()
                            local dist = myRoot and (myRoot.Position - hrp.Position).Magnitude or 0
                            local scale = 1 / math.max(pos.Z * 0.15, 0.1)

                            if onScreen and pos.Z > 0 then
                                local h = 3.2 * scale * 55
                                local w = h * 0.55
                                d.box.Size = Vector2.new(w, h)
                                d.box.Position = Vector2.new(pos.X - w / 2, pos.Y - h / 2)
                                d.box.Visible = true

                                d.name.Text = p.Name
                                d.name.Position = Vector2.new(pos.X, pos.Y - h / 2 - 18)
                                d.name.Visible = true

                                d.dist.Text = string.format("%d m", math.floor(dist))
                                d.dist.Position = Vector2.new(pos.X, pos.Y + h / 2 + 2)
                                d.dist.Visible = true
                            else
                                d.box.Visible = false
                                d.name.Visible = false
                                d.dist.Visible = false
                            end
                        elseif ESP[p] then
                            for _, obj in pairs(ESP[p]) do
                                pcall(function() obj:Remove() end)
                            end
                            ESP[p] = nil
                        end
                    end
                end
            end

            if cam and State.ESPChest then
                local root = getRoot()
                if root then
                    for _, obj in ipairs(WS:GetChildren()) do
                        if obj:IsA("Model") and obj.Name:find(CFG.ChestKeyword, 1, true) then
                            local part = obj:FindFirstChild("Chest") or obj:FindFirstChildWhichIsA("BasePart")
                            if part then
                                if not ChestESP[obj] then
                                    local dr = Drawing.new("Text")
                                    dr.Size = 13
                                    dr.Center = true
                                    dr.Outline = true
                                    dr.Color = Color3.fromRGB(255, 200, 0)
                                    ChestESP[obj] = dr
                                end
                                local dr = ChestESP[obj]
                                local pos, onScreen = cam:WorldToViewportPoint(part.Position)
                                if onScreen and pos.Z > 0 then
                                    dr.Text = "[Chest] " .. math.floor((part.Position - root.Position).Magnitude) .. "m"
                                    dr.Position = Vector2.new(pos.X, pos.Y)
                                    dr.Visible = true
                                else
                                    dr.Visible = false
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
end

TabVis:CreateToggle({
    Name = "Fullbright (sang map)",
    CurrentValue = false,
    Flag = "Fullbright",
    Callback = function(v)
        if v then
            Lighting.Ambient = Color3.fromRGB(178, 178, 178)
            Lighting.Brightness = 3
            Lighting.ClockTime = 12
            Lighting.FogEnd = 1e6
            pcall(function() Lighting.GlobalShadows = false end)
        else
            Lighting.Ambient = Color3.fromRGB(70, 70, 70)
            Lighting.Brightness = 2
            Lighting.FogEnd = 100000
        end
    end,
})

---------------------------------------------------------------
-- TAB: MISC
---------------------------------------------------------------
local TabMisc = Win:CreateTab("Khac", "settings")

TabMisc:CreateSection("Server")

TabMisc:CreateButton({
    Name = "Server Hop (doi server)",
    Callback = function()
        notify("Server Hop", "Dang tim server...", 3)
        local ok, err = pcall(function()
            local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
            local raw = game:HttpGet(url)
            local data = HttpService:JSONDecode(raw)
            local list = {}
            for _, s in ipairs(data.data or {}) do
                if s.playing < s.maxPlayers and s.id ~= game.JobId then
                    table.insert(list, s.id)
                end
            end
            if #list == 0 then
                notify("Server Hop", "Khong tim thay server trong", 3)
                return
            end
            local picked = list[math.random(1, #list)]
            TeleportSvc:TeleportToPlaceInstance(game.PlaceId, picked, LP)
        end)
        if not ok then
            notify("Server Hop", "Khong lay duoc danh sach server", 3)
            log(err)
        end
    end,
})

TabMisc:CreateButton({
    Name = "Rejoin (vao lai server)",
    Callback = function()
        pcall(function()
            TeleportSvc:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
        end)
    end,
})

TabMisc:CreateSection("Thong tin")

TabMisc:CreateButton({
    Name = "Xem level / tien hien tai",
    Callback = function()
        local data = LP:FindFirstChild("Data")
        local lvl = data and data:FindFirstChild("Level")
        local beli = data and data:FindFirstChild("Beli")
        local frag = data and data:FindFirstChild("Fruit")
        local txt = string.format(
            "Level: %s | Beli: %s | Fragments: %s",
            tostring(lvl and lvl.Value or "?"),
            tostring(beli and beli.Value or "?"),
            tostring(frag and frag.Value or "?")
        )
        notify("Thong tin", txt, 5)
    end,
})

--=============================================================
-- 05. LOOPS
--=============================================================

-- 5.1 Auto Farm
task.spawn(function()
    while true do
        pcall(function()
            if State.AutoFarm then
                local root = getRoot()
                if root then
                    local target = findTarget()
                    if target then
                        local eRoot = target:FindFirstChild("HumanoidRootPart")
                        if eRoot then
                            local d = (eRoot.Position - root.Position).Magnitude
                            if d > 20 or d < 3 then
                                tpTo(eRoot.Position + Vector3.new(math.random(-4, 4), 3, math.random(-4, 4)))
                            end
                            if State.AutoEquip then autoEquipWeapon() end
                            if State.AutoHaki then autoHakiTick() end
                            if State.AutoAttack then attack() end
                        end
                    end
                end
            end
        end)
        task.wait(CFG.LoopDelay)
    end
end)

-- 5.2 Kill Aura
task.spawn(function()
    while true do
        pcall(function()
            if State.KillAura then
                local root = getRoot()
                if root then
                    for _, e in ipairs(getEnemies()) do
                        local eRoot = e:FindFirstChild("HumanoidRootPart")
                        if eRoot then
                            local d = (eRoot.Position - root.Position).Magnitude
                            if d <= CFG.BringRange and State.BringMobs then
                                pcall(function()
                                    eRoot.CFrame = root.CFrame * CFrame.new(0, 0, -2.5)
                                end)
                            end
                        end
                    end
                    if State.AutoAttack then attack() end
                end
            end
        end)
        task.wait(0.15)
    end
end)

-- 5.3 Auto Chest
task.spawn(function()
    while true do
        pcall(function()
            if State.AutoChest then
                local root = getRoot()
                if root then
                    local best, bestD = nil, math.huge
                    for _, obj in ipairs(WS:GetChildren()) do
                        if obj:IsA("Model") and obj.Name:find(CFG.ChestKeyword, 1, true) then
                            local part = obj:FindFirstChild("Chest") or obj:FindFirstChildWhichIsA("BasePart")
                            if part then
                                local d = (part.Position - root.Position).Magnitude
                                if d < CFG.ChestRange and d < bestD then
                                    best, bestD = part, d
                                end
                            end
                        end
                    end
                    if best then
                        tpTo(best.Position + Vector3.new(0, 3, 0))
                        task.wait(0.3)
                        attack()
                    end
                end
            end
        end)
        task.wait(0.6)
    end
end)

-- 5.4 Fly
RunService.RenderStepped:Connect(function()
    if not State.Fly then return end
    local c = getChar()
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    local hum = c:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    local bv = root:FindFirstChild("ZakaFly")
    if not bv then
        bv = Instance.new("BodyVelocity")
        bv.Name = "ZakaFly"
        bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bv.Parent = root
    end
    bv.Velocity = hum.MoveDirection * State.FlySpeed
end)

-- 5.5 Noclip
RunService.Stepped:Connect(function()
    if not State.Noclip then return end
    local c = getChar()
    if not c then return end
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide then
            p.CanCollide = false
        end
    end
end)

-- 5.6 Infinite Jump
UIS.JumpRequest:Connect(function()
    if State.InfJump then
        local h = getHum()
        if h then
            pcall(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end)
        end
    end
end)

-- 5.7 Anti AFK
LP.Idled:Connect(function()
    if State.AntiAFK then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)

-- 5.8 Giu speed khi hoi sinh
local function onChar(c)
    local h = c:WaitForChild("Humanoid", 5)
    if h then
        h.WalkSpeed = State.WalkSpeed
        h.JumpPower = State.JumpPower
        h.UseJumpPower = true
        h.Died:Connect(function()
            task.wait(3)
            local nh = getHum()
            if nh then
                nh.WalkSpeed = State.WalkSpeed
                nh.JumpPower = State.JumpPower
            end
        end)
    end
end

if LP.Character then onChar(LP.Character) end
LP.CharacterAdded:Connect(onChar)

--=============================================================
-- 06. DONE
--=============================================================
notify("Zaka | Blox Fruits", "Load xong. Bat chuc nang o menu ben trai.", 5)
print("[Zaka] Blox Fruits All-in-One loaded.")
