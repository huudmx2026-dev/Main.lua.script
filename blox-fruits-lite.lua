--[[
=====================================================================
  ZAKA | BLOX FRUITS LITE  v2
  Khong dung thu vien ngoai (khong Rayfield, khong HttpGet)
  -> executor nao co GUI co ban la chay duoc
  Cach dung: dan toan bo vao executor -> Execute
  Mo F9 de xem log neu co loi
=====================================================================
]]

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local Lighting   = game:GetService("Lighting")

local VirtualUser = nil
pcall(function() VirtualUser = game:GetService("VirtualUser") end)

local LP = Players.LocalPlayer

if not game:IsLoaded() then game.Loaded:Wait() end
task.wait(1)

local function log(msg)
    pcall(function() print("[Zaka] " .. tostring(msg)) end)
end

local function getHRP()
    local c = LP.Character
    if not c then return nil end
    return c:FindFirstChild("HumanoidRootPart")
end

local function getHum()
    local c = LP.Character
    if not c then return nil end
    return c:FindFirstChildOfClass("Humanoid")
end

local function getTool()
    local c = LP.Character
    if not c then return nil end
    local t = c:FindFirstChildOfClass("Tool")
    if t then return t end
    local bp = LP:FindFirstChild("Backpack")
    if bp then
        for _, v in ipairs(bp:GetChildren()) do
            if v:IsA("Tool") then
                pcall(function() getHum():EquipTool(v) end)
                return v
            end
        end
    end
    return nil
end

log("dang khoi dong...")

--=============================================================
-- GUI
--=============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "ZakaLite"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 999

local parented = pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not parented or not gui.Parent then
    gui.Parent = LP:WaitForChild("PlayerGui")
end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(232, 340)
main.Position = UDim2.new(0, 16, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(18, 19, 26)
main.BorderSizePixel = 0
main.Active = true
main.Parent = gui

local mc = Instance.new("UICorner")
mc.CornerRadius = UDim.new(0, 8)
mc.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(70, 130, 220)
stroke.Thickness = 1
stroke.Transparency = 0.4
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 34)
title.Position = UDim2.new(0, 8, 0, 0)
title.BackgroundTransparency = 1
title.Text = "ZAKA | Blox Fruits"
title.TextColor3 = Color3.fromRGB(120, 180, 255)
title.TextSize = 15
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

-- nut thu nho
local mini = Instance.new("TextButton")
mini.Size = UDim2.fromOffset(26, 22)
mini.Position = UDim2.new(1, -58, 0, 6)
mini.BackgroundColor3 = Color3.fromRGB(40, 42, 55)
mini.Text = "-"
mini.TextColor3 = Color3.fromRGB(220, 220, 230)
mini.TextSize = 16
mini.Font = Enum.Font.GothamBold
mini.BorderSizePixel = 0
mini.Parent = main
local miniC = Instance.new("UICorner")
miniC.CornerRadius = UDim.new(0, 5)
miniC.Parent = mini

-- nut dong
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(26, 22)
close.Position = UDim2.new(1, -28, 0, 6)
close.BackgroundColor3 = Color3.fromRGB(120, 40, 45)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255, 230, 230)
close.TextSize = 13
close.Font = Enum.Font.GothamBold
close.BorderSizePixel = 0
close.Parent = main
local closeC = Instance.new("UICorner")
closeC.CornerRadius = UDim.new(0, 5)
closeC.Parent = close

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -8, 1, -44)
scroll.Position = UDim2.new(0, 4, 0, 38)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = Color3.fromRGB(70, 130, 220)
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingLeft = UDim.new(0, 4)
padding.PaddingRight = UDim.new(0, 4)
padding.PaddingTop = UDim.new(0, 2)
padding.Parent = scroll

local ORDER = 0
local toggles = {}

local function newRow(h)
    ORDER = ORDER + 1
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -6, 0, h or 30)
    b.BackgroundColor3 = Color3.fromRGB(34, 36, 47)
    b.BorderSizePixel = 0
    b.TextColor3 = Color3.fromRGB(225, 228, 238)
    b.TextSize = 13
    b.Font = Enum.Font.GothamMedium
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextTruncate = Enum.TextTruncate.AtEnd
    b.AutoButtonColor = true
    b.LayoutOrder = ORDER
    b.Parent = scroll
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 6)
    c.Parent = b
    return b
end

local function addHeader(text)
    local l = Instance.new("TextLabel")
    ORDER = ORDER + 1
    l.Size = UDim2.new(1, -6, 0, 22)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(110, 160, 235)
    l.TextSize = 11
    l.Font = Enum.Font.GothamBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.LayoutOrder = ORDER
    l.Parent = scroll
    return l
end

local function addToggle(text, default, onChange)
    local b = newRow(30)
    local state = default and true or false
    local function paint()
        b.Text = "  " .. text .. (state and "   [ON]" or "   [OFF]")
        b.BackgroundColor3 = state and Color3.fromRGB(38, 92, 160) or Color3.fromRGB(34, 36, 47)
    end
    paint()
    b.MouseButton1Click:Connect(function()
        state = not state
        paint()
        local ok, err = pcall(onChange, state)
        if not ok then log("Loi toggle " .. text .. ": " .. tostring(err)) end
    end)
    toggles[text] = function() return state end
    return b
end

local function addButton(text, cb)
    local b = newRow(30)
    b.Text = "  " .. text
    b.MouseButton1Click:Connect(function()
        local ok, err = pcall(cb)
        if not ok then log("Loi nut " .. text .. ": " .. tostring(err)) end
    end)
    return b
end

local function isOn(name)
    local f = toggles[name]
    return f ~= nil and f() == true
end

--=============================================================
-- KEo cua so
--=============================================================
local dragging, dragStart, startPos = false, nil, nil
local bar = Instance.new("Frame")
bar.Size = UDim2.new(1, 0, 0, 34)
bar.BackgroundTransparency = 1
bar.Parent = main

bar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inp.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(inp)
    if not dragging then return end
    if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
        local d = inp.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

UIS.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local shown = true
mini.MouseButton1Click:Connect(function()
    shown = not shown
    scroll.Visible = shown
    main.Size = shown and UDim2.fromOffset(232, 340) or UDim2.fromOffset(232, 36)
end)
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

--=============================================================
-- TINH NANG
--=============================================================
addHeader("DI CHUYEN")

addToggle("Speed 120", false, function(s)
    local h = getHum()
    if h then h.WalkSpeed = s and 120 or 16 end
end)

addToggle("Jump 200", false, function(s)
    local h = getHum()
    if h then h.JumpPower = s and 200 or 50 end
end)

addToggle("Infinite Jump", false, function() end)

addToggle("Fly", false, function(s)
    if not s then
        local hrp = getHRP()
        if hrp then
            for _, v in ipairs(hrp:GetChildren()) do
                if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then
                    pcall(function() v:Destroy() end)
                end
            end
        end
    end
end)

addToggle("Noclip", false, function() end)

addToggle("Anti AFK", false, function() end)

addHeader("FARM")

addToggle("Auto Farm", false, function(s)
    if s then log("Auto Farm ON - can cam 1 vu khi trong tay") end
end)

addToggle("Auto Chest", false, function() end)

addButton("TP toi quai gan nhat", function()
    local hrp = getHRP()
    local folder = workspace:FindFirstChild("Enemies")
    if not hrp or not folder then
        log("khong tim thay folder Enemies hoac nhan vat")
        return
    end
    local best, dist = nil, math.huge
    for _, m in ipairs(folder:GetChildren()) do
        local root = m:FindFirstChild("HumanoidRootPart")
        local h = m:FindFirstChildOfClass("Humanoid")
        if root and h and h.Health > 0 then
            local d = (root.Position - hrp.Position).Magnitude
            if d < dist then best, dist = root, d end
        end
    end
    if best then
        hrp.CFrame = CFrame.new(best.Position + Vector3.new(0, 3, 0))
        log("da TP toi quai, cach " .. math.floor(dist) .. " studs")
    else
        log("khong co quai nao trong folder Enemies")
    end
end)

addButton("Len cao 200 studs", function()
    local hrp = getHRP()
    if hrp then hrp.CFrame = hrp.CFrame + Vector3.new(0, 200, 0) end
end)

addButton("Ve dao Starter", function()
    local hrp = getHRP()
    if hrp then hrp.CFrame = CFrame.new(1040, 40, 1500) end
end)

addHeader("Hien thi")

addToggle("ESP Player", false, function(s)
    if not s then
        local f = game:GetService("CoreGui"):FindFirstChild("ZakaESP")
        if f then f:Destroy() end
    end
end)

addToggle("Fullbright", false, function(s)
    if s then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 1e6
        Lighting.OutdoorAmbient = Color3.fromRGB(180, 180, 180)
    else
        Lighting.Brightness = 2
        Lighting.ClockTime = 14.5
        Lighting.GlobalShadows = true
        Lighting.FogEnd = 100000
        Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    end
end)

addHeader("Khac")

addButton("Scan (xem F9)", function()
    log("========== SCAN ==========")
    local e = workspace:FindFirstChild("Enemies")
    log("Folder Enemies: " .. tostring(e ~= nil))
    if e then
        local names = {}
        for i, v in ipairs(e:GetChildren()) do
            if i > 20 then break end
            table.insert(names, v.Name)
        end
        log("Quai: " .. table.concat(names, ", "))
    end
    local bp = LP:FindFirstChild("Backpack")
    if bp then
        local ts = {}
        for _, v in ipairs(bp:GetChildren()) do
            if v:IsA("Tool") then table.insert(ts, v.Name) end
        end
        log("Tool trong balo: " .. table.concat(ts, ", "))
    end
    local hs = {}
    for _, v in ipairs(workspace:GetChildren()) do
        table.insert(hs, v.Name)
    end
    log("Con trong workspace: " .. table.concat(hs, ", "))
    log("==========================")
end)

addButton("Rejoin server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LP)
end)

addButton("Server hop", function()
    local http = game:GetService("HttpService")
    local ok, res = pcall(function()
        return http:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if not ok or not res or not res.data then
        log("khong lay duoc danh sach server")
        return
    end
    for _, srv in ipairs(res.data) do
        if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then
            game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, srv.id, LP)
            return
        end
    end
    log("het server trong")
end)

--=============================================================
-- LOOP XU LY
--=============================================================
-- Infinite jump
UIS.JumpRequest:Connect(function()
    if isOn("Infinite Jump") then
        local h = getHum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- Anti AFK
LP.Idled:Connect(function()
    if isOn("Anti AFK") and VirtualUser then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)

-- Fly + Noclip + Auto farm
local farmClock = 0

RunService.Heartbeat:Connect(function(dt)
    -- Fly
    if isOn("Fly") then
        local hrp = getHRP()
        local cam = workspace.CurrentCamera
        if hrp and cam then
            local bv = hrp:FindFirstChildOfClass("BodyVelocity")
            if not bv then
                bv = Instance.new("BodyVelocity")
                bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
                bv.Velocity = Vector3.zero
                bv.Parent = hrp
            end
            local bg = hrp:FindFirstChildOfClass("BodyGyro")
            if not bg then
                bg = Instance.new("BodyGyro")
                bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
                bg.P = 3000
                bg.Parent = hrp
            end
            bg.CFrame = cam.CFrame
            local mv = UIS:GetMoveVector()
            local dir = cam.CFrame.LookVector * mv.Z + cam.CFrame.RightVector * mv.X
            if dir.Magnitude > 0 then dir = dir.Unit end
            bv.Velocity = dir * 70
            if UIS:IsKeyDown(Enum.KeyCode.Space) then bv.Velocity = bv.Velocity + Vector3.new(0, 70, 0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then bv.Velocity = bv.Velocity - Vector3.new(0, 70, 0) end
        end
    end

    -- Noclip
    if isOn("Noclip") then
        local c = LP.Character
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end

    -- Auto farm
    if isOn("Auto Farm") then
        farmClock = farmClock + dt
        if farmClock >= 0.12 then
            farmClock = 0
            local hrp = getHRP()
            local folder = workspace:FindFirstChild("Enemies")
            if hrp and folder then
                local best, dist = nil, 300
                for _, m in ipairs(folder:GetChildren()) do
                    local root = m:FindFirstChild("HumanoidRootPart")
                    local h = m:FindFirstChildOfClass("Humanoid")
                    if root and h and h.Health > 0 then
                        local d = (root.Position - hrp.Position).Magnitude
                        if d < dist then best, dist = root, d end
                    end
                end
                if best then
                    hrp.CFrame = CFrame.new(best.Position + Vector3.new(0, 3, 0))
                    local tool = getTool()
                    if tool then pcall(function() tool:Activate() end) end
                end
            end
        end
    end

    -- Auto chest
    if isOn("Auto Chest") then
        local hrp = getHRP()
        if hrp then
            for _, obj in ipairs(workspace:GetChildren()) do
                if string.find(string.lower(obj.Name), "chest") and obj:IsA("BasePart") then
                    if (obj.Position - hrp.Position).Magnitude < 120 then
                        hrp.CFrame = CFrame.new(obj.Position + Vector3.new(0, 3, 0))
                        break
                    end
                end
            end
        end
    end
end)

-- ESP
local espFrame = nil

local function rebuildESP()
    if espFrame then espFrame:Destroy() end
    espFrame = Instance.new("Folder")
    espFrame.Name = "ZakaESP"
    local ok = pcall(function() espFrame.Parent = game:GetService("CoreGui") end)
    if not ok then espFrame.Parent = gui end

    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LP and pl.Character then
            local hrp = pl.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local box = Instance.new("BoxHandleAdornment")
                box.Size = Vector3.new(4, 6, 4)
                box.Adornee = hrp
                box.AlwaysOnTop = true
                box.ZIndex = 5
                box.Transparency = 0.5
                box.Color3 = Color3.fromRGB(255, 60, 60)
                box.Parent = espFrame

                local bg = Instance.new("BillboardGui")
                bg.Size = UDim2.fromOffset(140, 34)
                bg.StudsOffset = Vector3.new(0, 3.4, 0)
                bg.AlwaysOnTop = true
                bg.Adornee = hrp
                bg.Parent = espFrame

                local tl = Instance.new("TextLabel")
                tl.Size = UDim2.fromScale(1, 1)
                tl.BackgroundTransparency = 1
                tl.Text = pl.Name
                tl.TextColor3 = Color3.fromRGB(255, 90, 90)
                tl.TextStrokeTransparency = 0
                tl.TextSize = 14
                tl.Font = Enum.Font.GothamBold
                tl.Parent = bg
            end
        end
    end
end

local espClock = 0
RunService.Heartbeat:Connect(function(dt)
    if isOn("ESP Player") then
        espClock = espClock + dt
        if espClock > 1 then
            espClock = 0
            pcall(rebuildESP)
        end
    end
end)

log("SAN SANG. Mo F9 de xem log.")
