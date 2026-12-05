local Library = (function()
    local WindUI = (function()
local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}
a.IS=function()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local V2, U2, UD = Vector2.new, UDim2.new, UDim.new
local QUAD, BACK = Enum.EasingStyle.Quad, Enum.EasingStyle.Back
local EIN, EOUT = Enum.EasingDirection.In, Enum.EasingDirection.Out
local FONT, FONTB = Enum.Font.MontserratMedium, Enum.Font.MontserratBold
local BASE_H = 1008
local SPEC = {
        Idle = { W = 148, H = 38, R = 19 },
        Wide = { W = 428, H = 100, R = 50 },
        Task = { W = 428, H = 150, R = 46 },
        Result = { W = 148, H = 150, R = 46 },
        Large = { W = 311, H = 170, R = 36 },
        Panel = { W = 311, H = 148, R = 34 },
        Square = { W = 70, H = 70, R = 22 },
        Card = { W = 340, H = 206, R = 38 },
        CardS = { W = 340, H = 194, R = 38 },
        TimerPill = { W = 184 },
        PillH = 38,
        Bubble = { D = 38, Gap = 17, Break = 11.5, Carve = 22 },
}
local SPR = {
        Expand = { r = 0.30, d = 0.80 },
        Shrink = { r = 0.22, d = 0.74 },
        Radius = { r = 0.22, d = 0.90 },
        Split = { r = 0.30, d = 0.50 },
        Merge = { r = 0.28, d = 0.92 },
        BubOpen = { r = 0.4056, d = 0.452 },
        BubClose = { r = 0.4056, d = 0.968 },
        Press = { r = 0.20, d = 0.72 },
}
local C = {
        Black = Color3.fromRGB(0, 0, 0),
        White = Color3.fromRGB(255, 255, 255),
        Sub = Color3.fromRGB(150, 150, 156),
        Dim = Color3.fromRGB(44, 44, 46),
        Tile = Color3.fromRGB(14, 28, 46),
        Track = Color3.fromRGB(70, 70, 74),
        Blue = Color3.fromRGB(74, 144, 226),
        Green = Color3.fromRGB(48, 209, 88),
        Red = Color3.fromRGB(255, 69, 58),
        Gold = Color3.fromRGB(10, 132, 255),
        GoldTile = Color3.fromRGB(10, 30, 52),
        StRed = Color3.fromRGB(254, 89, 87),
        StYellow = Color3.fromRGB(74, 144, 226),
        StGreen = Color3.fromRGB(80, 228, 130),
}
local IS = {}
local function new(class, props, kids)
        local o = Instance.new(class)
        local parent
        if class == "TextButton" or class == "ImageButton" then
                o.Selectable = false
        end
        for k, v in pairs(props or {}) do
                if k == "Parent" then
                        parent = v
                else
                        o[k] = v
                end
        end
        for _, c in ipairs(kids or {}) do
                c.Parent = o
        end
        if parent then
                o.Parent = parent
        end
        return o
end
local function frame(props, kids)
        if props.BorderSizePixel == nil then
                props.BorderSizePixel = 0
        end
        return new("Frame", props, kids)
end
local function corner(p, r)
        return new("UICorner", { CornerRadius = r and UD(0, r) or UD(0.5, 0), Parent = p })
end
local function tw(o, t, props, style, dir)
        local tween = TweenService:Create(o, TweenInfo.new(t, style or QUAD, dir or EOUT), props)
        tween:Play()
        return tween
end
local function label(parent, p)
        p.BackgroundTransparency = 1
        p.Font = p.Font or FONT
        p.TextColor3 = p.TextColor3 or C.White
        p.Parent = parent
        return new("TextLabel", p)
end
local function textW(text, size, font)
        local ok, res = pcall(function()
                return TextService:GetTextSize(text, size, font, V2(1000, 100)).X
        end)
        if ok and res then
                return res
        end
        return #text * size * 0.62
end
local function fmt(t)
        t = math.max(0, math.floor(t))
        return string.format("%d:%02d", math.floor(t / 60), t % 60)
end
local RAINBOW7 = {
        Color3.fromRGB(255, 59, 48), Color3.fromRGB(255, 149, 0), Color3.fromRGB(10, 132, 255), Color3.fromRGB(52, 199, 89),
        Color3.fromRGB(10, 132, 255), Color3.fromRGB(88, 86, 214), Color3.fromRGB(175, 82, 222),
}
local function rainbowAt(t, period, fade)
        period, fade = period or 10, fade or 2
        local x = t / period
        local i = math.floor(x)
        local f = x - i
        local a = RAINBOW7[i % 7 + 1]
        local b = RAINBOW7[(i + 1) % 7 + 1]
        local k = math.clamp((f * period - (period - fade)) / fade, 0, 1)
        k = k * k * (3 - 2 * k)
        return a:Lerp(b, k)
end
local LUCIDE = {
        play = "play", pause = "pause", x = "x", check = "check", prev = "skip-back",
        next = "skip-forward", down = "chevron-down", menu = "menu", wind = "wind",
}
local function lucide(Creator, name)
        if not (Creator and Creator.Icon) then
                return nil
        end
        local ok, res = pcall(Creator.Icon, name)
        if ok and type(res) == "table" and res[1] and type(res[2]) == "table" and res[2].ImageRectPosition then
                return res
        end
        return nil
end
local function applyIcon(lbl, icon, Creator)
        if icon == nil or icon == "" then
                return false
        end
        local s = tostring(icon)
        if tonumber(s) then
                s = "rbxassetid://" .. s
        end
        if s:find("rbxassetid") or s:find("roblox%.com/asset") then
                lbl.Image = s
                lbl.ImageRectOffset = V2(0, 0)
                lbl.ImageRectSize = V2(0, 0)
                lbl.ImageColor3 = C.White
                return true, "asset"
        end
        local res = lucide(Creator, s)
        if res then
                lbl.Image = res[1]
                lbl.ImageRectOffset = res[2].ImageRectPosition
                lbl.ImageRectSize = res[2].ImageRectSize
                return true, "lucide"
        end
        return false
end
local function bar(h, cx, cy, len, rot, thick, color)
        local f = frame({
                BackgroundColor3 = color, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(cx, cy),
                Size = UDim2.fromOffset(len, thick), Rotation = rot, Parent = h,
        })
        corner(f)
        return f
end
local function glyph(parent, kind, px, color, Creator)
        local h = new("Frame", {
                Name = "Glyph_" .. kind, BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(px, px), Parent = parent,
        })
        local res = LUCIDE[kind] and lucide(Creator, LUCIDE[kind])
        if res then
                new("ImageLabel", {
                        BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = res[1],
                        ImageRectOffset = res[2].ImageRectPosition, ImageRectSize = res[2].ImageRectSize,
                        ImageColor3 = color, Parent = h,
                })
                return h
        end
        local t = math.max(2, px * 0.13)
        if kind == "x" then
                bar(h, 0.5, 0.5, px * 0.95, 45, t, color)
                bar(h, 0.5, 0.5, px * 0.95, -45, t, color)
        elseif kind == "check" then
                bar(h, 0.36, 0.62, px * 0.4, 45, t, color)
                bar(h, 0.6, 0.5, px * 0.78, -50, t, color)
        elseif kind == "pause" then
                for _, x in ipairs({ 0.34, 0.66 }) do
                        local b = frame({
                                BackgroundColor3 = color, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(x, 0.5),
                                Size = UDim2.fromOffset(px * 0.22, px * 0.8), Parent = h,
                        })
                        corner(b, 2)
                end
        elseif kind == "play" then
                bar(h, 0.32, 0.5, px * 0.82, 90, t, color)
                bar(h, 0.58, 0.3, px * 0.72, 34, t, color)
                bar(h, 0.58, 0.7, px * 0.72, -34, t, color)
        elseif kind == "prev" or kind == "next" then
                local d = kind == "prev" and -1 or 1
                for _, x in ipairs({ 0.36, 0.64 }) do
                        bar(h, x, 0.34, px * 0.5, d * -45, t, color)
                        bar(h, x, 0.66, px * 0.5, d * 45, t, color)
                end
        elseif kind == "down" then
                bar(h, 0.36, 0.5, px * 0.55, 45, t, color)
                bar(h, 0.64, 0.5, px * 0.55, -45, t, color)
        else
                for _, y in ipairs({ 0.25, 0.5, 0.75 }) do
                        bar(h, 0.5, y, px * 0.8, 0, t, color)
                end
        end
        return h
end
local function recolor(h, color)
        for _, d in ipairs(h:GetDescendants()) do
                if d:IsA("ImageLabel") then
                        d.ImageColor3 = color
                elseif d:IsA("Frame") then
                        d.BackgroundColor3 = color
                end
        end
end
local function isPress(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
local function pressFx(btn, scaleObj, amt)
        btn.InputBegan:Connect(function(i)
                if isPress(i) then
                        tw(scaleObj, 0.1, { Scale = amt })
                end
        end)
        btn.InputEnded:Connect(function(i)
                if isPress(i) then
                        tw(scaleObj, 0.28, { Scale = 1 }, BACK, EOUT)
                end
        end)
end
local Spring = {}
Spring.__index = Spring
function Spring.new(x, p)
        return setmetatable({ x = x, v = 0, t = x, resp = p and p.r or 0.45, damp = p and p.d or 0.8 }, Spring)
end
function Spring:to(t, p)
        self.t = t
        if p then
                self.resp, self.damp = p.r, p.d
        end
        if self.onTo then
                self.onTo()
        end
end
function Spring:snap(x)
        self.x, self.t, self.v = x, x, 0
        if self.onTo then
                self.onTo()
        end
end
function Spring:step(dt)
        local w = 2 * math.pi / self.resp
        local k, c = w * w, 2 * self.damp * w
        local n = math.max(1, math.ceil(dt / 0.005))
        local h = dt / n
        for _ = 1, n do
                local a = -k * (self.x - self.t) - c * self.v
                self.v = self.v + a * h
                self.x = self.x + self.v * h
        end
end
function IS.Attach(window, WindUI, userCfg)
        if userCfg == false then
                return nil
        end
        local cfg = {
                Top = 10, Scale = 1, Bubble = true, OpenPill = false, IdleText = "T.H HUB",
                ReplaceNotify = true, HoldTime = 0.38, DefaultDuration = 1.5,
                CollapseAfter = 1.5, LiveIntro = 3.2, BubbleIcon = nil,
        }
        if type(userCfg) == "table" then
                for k, v in pairs(userCfg) do
                        cfg[k] = v
                end
        end
        if cfg.Enabled == false then
                return nil
        end
        local Creator = WindUI and WindUI.Creator
        local Island = { Config = cfg, Spec = SPEC }
        local destroyed = false
        local parent = (WindUI and WindUI.ScreenGui and WindUI.ScreenGui.Parent)
                or (gethui and gethui())
                or Players.LocalPlayer:WaitForChild("PlayerGui")
        local old = parent:FindFirstChild("WindUI/DynamicIsland")
        if old then
                old:Destroy()
        end
        local gui = new("ScreenGui", {
                Name = "WindUI/DynamicIsland", ResetOnSpawn = false, IgnoreGuiInset = true,
                DisplayOrder = 999999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        pcall(function()
                gui.ScreenInsets = Enum.ScreenInsets.None
        end)
        local prot = protectgui or (syn and syn.protect_gui)
        if prot then
                pcall(prot, gui)
        end
        gui.Parent = parent
        Island.Gui = gui
        local root = new("Frame", {
                Name = "Root", BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0),
                Position = U2(0.5, 0, 0, 0), Parent = gui,
        })
        local uiScale = new("UIScale", { Scale = 1, Parent = root })
        local function boostOn()
                local f = _G.FARMX
                return cfg.TouchBoost ~= false and not (f and f.Enable and f.Enable.IslandTouchBoost == false)
        end
        local function fit()
                local cam = workspace.CurrentCamera
                local vp = cam and cam.ViewportSize or V2(1920, 1008)
                local s = (vp.Y / BASE_H) * cfg.Scale
                local lo = 0.45
                if boostOn() then
                        if UserInputService.TouchEnabled then
                                s = math.max(s * (cfg.TouchScale or 1.25), (cfg.MinTouchPx or 46) / SPEC.Bubble.D)
                                lo = 0.8
                        else
                                s = s * (cfg.PCScale or 1.08)
                        end
                end
                local maxS = (vp.X - 12) / (SPEC.Wide.W + 2 * (SPEC.Bubble.D + SPEC.Bubble.Gap))
                Island._base74 = math.clamp(math.min(s, maxS * cfg.Scale), lo, 2)
                uiScale.Scale = Island._base74 * (Island._k74 or 1) * (Island._lxShellOpen and (Island._lxShellScale or 1) or 1)
                root.Position = U2(0.5, 0, 0, cfg.Top * uiScale.Scale)
        end
        fit()
        local camConn
        if workspace.CurrentCamera then
                camConn = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
        end
        local island = frame({
                Name = "Island", BackgroundColor3 = C.Black, AnchorPoint = V2(0.5, 0),
                Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(SPEC.Idle.W, SPEC.Idle.H),
                ClipsDescendants = true, ZIndex = 2, Parent = root,
        })
        local islandCorner = corner(island, SPEC.Idle.R)
        if Creator and Creator.LGApply then
                pcall(Creator.LGApply, island, { corner = islandCorner.CornerRadius, link = islandCorner, sheen = false, touch = false, always = true })
        end
        local islandScale = new("UIScale", { Scale = 1, Parent = island })
        local GLOW = { frames = {}, corners = {}, pads = { 3, 6, 10, 15, 21, 28 }, trans = { 0.80, 0.86, 0.90, 0.93, 0.96, 0.985 }, on = false, color = nil, rimTween = nil }
        for gi = 1, #GLOW.pads do
                local gf = frame({
                        Name = "Glow" .. gi, BackgroundColor3 = Color3.fromRGB(215, 232, 245), BackgroundTransparency = 1,
                        AnchorPoint = V2(0.5, 0), Position = UDim2.fromOffset(0, -GLOW.pads[gi]), Size = UDim2.fromOffset(0, 0),
                        ZIndex = 1, Visible = false, Parent = root,
                })
                GLOW.corners[gi] = corner(gf, 20)
                GLOW.frames[gi] = gf
        end
        local rimStroke = new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = island })
        local rimGrad = new("UIGradient", {
                Rotation = 0,
                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 160, 185)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)) }),
                Parent = rimStroke,
        })
        local RING_MARGIN = 4
        local RING_THICK = 2.5
        local ringHolder = new("Frame", {
                Name = "IslandRing", BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0),
                Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(SPEC.Idle.W, SPEC.Idle.H),
                Visible = false, ZIndex = 0, Parent = root,
        })
        local ringScale = new("UIScale", { Scale = 1, Parent = ringHolder })
        local ring = {
                holder = ringHolder, scale = ringScale, segments = {}, visible = false,
                progress = 1, mode = "drain", source = nil, color = C.White, dirty = true, token = 0,
        }
        local function ringMaskSeq(t, after)
                if t <= 0.002 then
                        return NumberSequence.new(after and 0 or 1)
                elseif t >= 0.998 then
                        return NumberSequence.new(after and 1 or 0)
                end
                local high = math.min(t + 0.002, 1)
                if after then
                        return NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                NumberSequenceKeypoint.new(t, 1),
                                NumberSequenceKeypoint.new(high, 0),
                                NumberSequenceKeypoint.new(1, 0),
                        })
                end
                return NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(t, 0),
                        NumberSequenceKeypoint.new(high, 1),
                        NumberSequenceKeypoint.new(1, 1),
                })
        end
        for i = 1, 5 do
                local vertical = (i == 2 or i == 4)
                local clip = frame({
                        Name = "RingClip" .. i, BackgroundTransparency = 1, ClipsDescendants = true,
                        Size = UDim2.fromOffset(0, 0), Visible = false, Parent = ringHolder,
                })
                local full = frame({
                        Name = "RingFull" .. i, BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), Parent = clip,
                })
                corner(full)
                local stroke = new("UIStroke", {
                        Thickness = RING_THICK, Color = C.White, Transparency = 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = full,
                })
                local mask = new("UIGradient", {
                        Transparency = NumberSequence.new(1), Rotation = vertical and 90 or 0, Parent = stroke,
                })
                ring.segments[i] = { clip = clip, full = full, stroke = stroke, mask = mask }
        end
        local function ringUpdate()
                local W = math.max(sp.W.x, 1)
                local H = math.max(sp.H.x, 1)
                local radius = H / 2
                local straight = math.max(W - H, 0)
                local half = straight / 2
                local arc = math.pi * radius
                local total = half * 2 + arc * 2 + straight
                local fill = ring.mode == "fill"
                local used = (fill and ring.progress or 1 - ring.progress) * total
                local margin = RING_MARGIN
                local starts = { 0, half, half + arc, half + arc + straight, half + arc * 2 + straight }
                local lengths = { half, arc, straight, arc, half }
                local boxes = {
                        { W / 2, -margin, half, radius + margin },
                        { W - radius, -margin, radius + margin, H + margin * 2 },
                        { radius, radius, straight, radius + margin },
                        { -margin, -margin, radius + margin, H + margin * 2 },
                        { radius, -margin, half, radius + margin },
                }
                for i = 1, 5 do
                        local seg = ring.segments[i]
                        local length = lengths[i]
                        local f
                        if length > 0.01 then
                                f = math.clamp((used - starts[i]) / length, 0, 1)
                        else
                                f = fill and 0 or 1
                        end
                        local hidden = (fill and f <= 0) or (not fill and f >= 1)
                        seg.clip.Visible = not hidden
                        if not hidden then
                                local b = boxes[i]
                                seg.clip.Position = UDim2.fromOffset(b[1], b[2])
                                seg.clip.Size = UDim2.fromOffset(b[3], b[4])
                                seg.full.Position = UDim2.fromOffset(-b[1], -b[2])
                                seg.full.Size = UDim2.fromOffset(W, H)
                                seg.stroke.Color = ring.color
                                local threshold, after
                                if i == 1 then
                                        threshold = (W / 2 + f * half) / W
                                        after = true
                                elseif i == 2 then
                                        threshold = radius * (1 - math.cos(f * math.pi)) / H
                                        after = true
                                elseif i == 3 then
                                        threshold = (W - radius - f * straight) / W
                                        after = false
                                elseif i == 4 then
                                        threshold = radius * (1 + math.cos(f * math.pi)) / H
                                        after = false
                                else
                                        threshold = (radius + f * half) / W
                                        after = true
                                end
                                if fill then after = not after end
                                seg.mask.Transparency = ringMaskSeq(threshold, after)
                        end
                end
                ring.dirty = false
        end
        local function ringShow(color, source, mode)
                local f = _G.FARMX
                if f and f.Enable and f.Enable.DimRing == false then return end
                ring.token = ring.token + 1
                ring.source = source
                ring.mode = mode or "drain"
                ring.progress = math.clamp(source and source() or 1, 0, 1)
                ring.color = color or C.White
                if not ring.visible then
                        ring.holder.Visible = true
                end
                ring.visible = true
                ring.dirty = true
                for _, seg in ipairs(ring.segments) do
                        seg.stroke.Color = ring.color
                        tw(seg.stroke, 0.3, { Transparency = 0 })
                end
                ringUpdate()
        end
        local function ringHide()
                if not ring.visible then return end
                ring.token = ring.token + 1
                local tok = ring.token
                for _, seg in ipairs(ring.segments) do
                        tw(seg.stroke, 0.25, { Transparency = 1 })
                end
                task.delay(0.32, function()
                        if ring.token == tok then
                                ring.visible = false
                                ring.holder.Visible = false
                        end
                end)
        end
        Island.Ring = { Show = ringShow, Hide = ringHide, Update = ringUpdate, ring = ring }
        local hit = new("TextButton", {
                Name = "Hit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = island,
        })
        local HITPAD = 8
        local hitPad = new("TextButton", {
                Name = "HitPad", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                AnchorPoint = V2(0.5, 0), Position = UDim2.fromOffset(0, -HITPAD),
                Size = UDim2.fromOffset(SPEC.Idle.W + HITPAD * 2, SPEC.Idle.H + HITPAD * 2), ZIndex = 1, Parent = root,
        })
        local neck = frame({
                Name = "Neck", BackgroundColor3 = C.Black, AnchorPoint = V2(0, 0.5), Visible = false, ZIndex = 1, Parent = root,
        })
        corner(neck)
        local bubble = new("TextButton", {
                Name = "MenuBubble", BackgroundColor3 = C.Black, AutoButtonColor = false, Text = "", AnchorPoint = V2(0.5, 0.5),
                Size = UDim2.fromOffset(SPEC.Bubble.D, SPEC.Bubble.D), BorderSizePixel = 0, Visible = false, ZIndex = 1, Parent = root,
        })
        local bubbleCorner = corner(bubble)
        if Creator and Creator.LGApply then
                pcall(Creator.LGApply, bubble, { corner = bubbleCorner.CornerRadius, link = bubbleCorner, sheen = false, touch = false, always = true })
        end
        local bubbleScale = new("UIScale", { Scale = 1, Parent = bubble })
        local bubblePad = new("TextButton", {
                Name = "BubblePad", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, HITPAD * 2, 1, HITPAD * 2), ZIndex = 1, Parent = bubble,
        })
        local bubbleIcon = new("ImageLabel", {
                BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(18, 18), ImageTransparency = 1, Parent = bubble,
        })
        local bubbleFallback
        if not (applyIcon(bubbleIcon, cfg.BubbleIcon, Creator) or applyIcon(bubbleIcon, window.Icon, Creator) or applyIcon(bubbleIcon, "wind", Creator)) then
                bubbleIcon.Visible = false
                bubbleFallback = glyph(bubble, "menu", 16, C.White, Creator)
        end
        local DIM = { On = false, skin = nil, result = nil, downAt = 0, changedAt = 0, Glow = false, CycleSec = 3, MinShow = 0.35, Acts = nil, Promote = nil, Cards = false, Overview = false, Ctl = nil }
        local ACT_COL = {
                farm = Color3.fromRGB(10, 132, 255), track = Color3.fromRGB(10, 132, 255), media = Color3.fromRGB(10, 132, 255),
                timer = Color3.fromRGB(255, 159, 10), stopwatch = Color3.fromRGB(191, 90, 242), result = Color3.fromRGB(48, 209, 88),
                red = Color3.fromRGB(255, 69, 58), yellow = Color3.fromRGB(10, 132, 255), green = Color3.fromRGB(48, 209, 88),
        }
        Island.Dim = DIM
        DIM.Tick = function() end
        DIM.PromoteLive = function() end
        DIM.SetGlow = function() end
        local bubbleRing = new("UIStroke", { Thickness = 2, Color = Color3.fromRGB(10, 132, 255), Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bubble })
        local bubbleAct = new("ImageLabel", {
                BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(18, 18), ImageTransparency = 1, Visible = false, Parent = bubble,
        })
        local bubbleActText = new("TextLabel", {
                BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(34, 18), Text = "", TextColor3 = C.White, TextSize = 12, Font = FONTB,
                TextTransparency = 1, Visible = false, Parent = bubble,
        })
        local actScaleI = new("UIScale", { Scale = 1, Parent = bubbleAct })
        local actScaleT = new("UIScale", { Scale = 1, Parent = bubbleActText })
        local MT_FALLBACK = { media = "M", track = ">", farm = "Q", result = "OK", timer = "T", stopwatch = "S" }
        local bubbleShownKey, bubbleShownText, bubbleShownColor
        function DIM.SetBubbleSkin(sk)
                if sk == nil then
                        bubbleShownKey, bubbleShownText, bubbleShownColor = nil, nil, nil
                        bubbleAct.Visible, bubbleActText.Visible = false, false
                        return
                end
                if sk.color ~= bubbleShownColor then
                        bubbleShownColor = sk.color
                        tw(bubbleRing, 0.2, { Color = sk.color or Color3.fromRGB(10, 132, 255) })
                end
                if sk.key ~= bubbleShownKey or sk.text ~= bubbleShownText then
                        if sk.key ~= bubbleShownKey then
                                actScaleI.Scale, actScaleT.Scale = 0.7, 0.7
                                tw(actScaleI, 0.3, { Scale = 1 }, BACK, EOUT)
                                tw(actScaleT, 0.3, { Scale = 1 }, BACK, EOUT)
                        end
                        bubbleShownKey, bubbleShownText = sk.key, sk.text
                        if sk.text then
                                bubbleAct.Visible = false
                                bubbleActText.Text = sk.text
                                bubbleActText.Visible = true
                        else
                                local okI = false
                                pcall(function() okI = applyIcon(bubbleAct, sk.icon, Creator) and true or false end)
                                bubbleAct.Visible = okI
                                bubbleActText.Text = okI and "" or (MT_FALLBACK[sk.kind] or "")
                                bubbleActText.Visible = not okI
                        end
                end
        end
        local sp = {
                W = Spring.new(SPEC.Idle.W, SPR.Expand), H = Spring.new(SPEC.Idle.H, SPR.Expand),
                R = Spring.new(SPEC.Idle.R, SPR.Radius), Bubble = Spring.new(0, SPR.Split),
                Press = Spring.new(1, SPR.Press), BPress = Spring.new(1, SPR.Press), Carve = Spring.new(0, SPR.Split),
        }
        for _, s in pairs(sp) do
                s.onTo = function()
                        local w = Island.Wake
                        if w then
                                w()
                        end
                end
        end
        local windowOpen = not (window.Closed == true)
        local compactNow = true
        local bubbleShown = false
        if not windowOpen and cfg.Bubble ~= false then
                sp.Bubble:snap(1)
                sp.Carve:snap(0)
                bubbleShown = true
        end
        local function setSize(W, H, R)
                local grow = (W * H) >= (sp.W.t * sp.H.t)
                local p = grow and SPR.Expand or SPR.Shrink
                sp.W:to(W, p)
                sp.H:to(H, p)
                sp.R:to(R, SPR.Radius)
        end
        local function refreshBubble()
                local show = cfg.Bubble ~= false and not Island._lxShellOpen and (not windowOpen or (DIM.On and DIM.skin ~= nil))
                if show == bubbleShown then
                        return
                end
                bubbleShown = show
                if show then
                        sp.Bubble:to(1, SPR.BubOpen)
                        sp.Press.v = -1.1
                else
                        sp.Bubble:to(0, SPR.BubClose)
                        sp.Press.v = -2.0
                end
        end
        local views = {}
        local currentView = nil
        local XC = {}
        local current, live = nil, nil
        local function makeView(name, W, H)
                local viewClass = name == "Card" and "Frame" or "CanvasGroup"
                local props = {
                        Name = name, BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H), Visible = false, ZIndex = 5, Parent = island,
                }
                if viewClass == "CanvasGroup" then props.GroupTransparency = 1 end
                local f = new(viewClass, props)
                local s = new("UIScale", { Scale = 1, Parent = f })
                return { name = name, frame = f, scale = s, W = W, H = H, token = 0 }
        end
        local function makeBody(v, bw, bh, k)
                local b = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(bw, bh), Parent = v.frame,
                })
                new("UIScale", { Scale = k, Parent = b })
                return b
        end
        local function navBar(parent, W, H, withChev)
                local hh = withChev and 22 or 12
                local holder = new("Frame", {
                        Name = "WANav", BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0),
                        Position = UDim2.fromOffset(W / 2, H - hh), Size = UDim2.fromOffset(64, hh), ZIndex = 10, Parent = parent,
                })
                holder.Active = false
                local bar = frame({
                        Name = "WANavBar", BackgroundColor3 = C.White, BackgroundTransparency = 0.38, AnchorPoint = V2(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, withChev and 13 or 3), Size = UDim2.fromOffset(46, 4), ZIndex = 10, Parent = holder,
                })
                bar.Active = false
                corner(bar)
                pcall(function()
                        TweenService:Create(bar, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.12 }):Play()
                end)
                if withChev then
                        local okG, chev = pcall(glyph, holder, "down", 10, C.White, Creator)
                        if okG and chev then
                                chev.Rotation = 180
                                chev.Position = UDim2.new(0.5, 0, 0, 8)
                                pcall(function()
                                        TweenService:Create(chev, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = UDim2.new(0.5, 0, 0, 3) }):Play()
                                end)
                        end
                end
                return holder
        end
        local function tweenViewAlpha(view, alpha, duration, style, direction)
                if view.frame:IsA("CanvasGroup") then
                        if math.abs(view.frame.GroupTransparency - alpha) > 0.02 then
                                tw(view.frame, duration, { GroupTransparency = alpha }, style or QUAD, direction or EOUT)
                        end
                        return
                end
                for _, child in ipairs(view.frame:GetChildren()) do
                        if child:IsA("CanvasGroup") and child.Visible and math.abs(child.GroupTransparency - alpha) > 0.02 then
                                tw(child, duration, { GroupTransparency = alpha }, style or QUAD, direction or EOUT)
                        end
                end
        end
        local function showView(v)
                if v == currentView then
                        if v and v.frame.Parent then
                                v.frame.Visible = true
                                tweenViewAlpha(v, 0, 0.14, QUAD, EOUT)
                                if math.abs(v.scale.Scale - 1) > 0.02 then
                                        tw(v.scale, 0.2, { Scale = 1 }, BACK, EOUT)
                                end
                        end
                        return
                end
                local oldv = currentView
                currentView = v
                if oldv then
                        oldv.token = oldv.token + 1
                        local t = oldv.token
                        tweenViewAlpha(oldv, 1, 0.12, QUAD, EIN)
                        tw(oldv.scale, 0.16, { Scale = 0.92 }, QUAD, EIN)
                        task.delay(0.18, function()
                                if oldv.token == t then
                                        oldv.frame.Visible = false
                                end
                        end)
                end
                if v then
                        v.token = v.token + 1
                        local t = v.token
                        v.frame.Visible = true
                        tweenViewAlpha(v, 1, 0.01, QUAD, EIN)
                        v.scale.Scale = 0.88
                        task.delay(0.08, function()
                                if destroyed or v.token ~= t then
                                        return
                                end
                                tweenViewAlpha(v, 0, 0.2, QUAD, EOUT)
                                tw(v.scale, 0.34, { Scale = 1 }, BACK, EOUT)
                        end)
                end
        end
        local function present(v, W, H, R, opts)
                opts = opts or {}
                compactNow = opts.compact == true
                setSize(W, H, R)
                showView(v)
                refreshBubble()
        end
        local function getView(name, builder)
                if not views[name] then
                        views[name] = builder()
                end
                return views[name]
        end
        local fpsAcc, fpsN, fpsVal = 0, 0, 60
        local function buildIdleClassic()
                local v = makeView("Idle", SPEC.Idle.W, SPEC.Idle.H)
                local f = v.frame
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(17, 17), ImageColor3 = C.Blue, Parent = f,
                })
                local ok, kind = applyIcon(icon, window.Icon, Creator)
                if not ok then
                        ok, kind = applyIcon(icon, "wind", Creator)
                end
                if ok and kind == "lucide" then
                        icon.ImageColor3 = C.Blue
                end
                local right = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(120, 18), Text = "",
                })
                local acc = 0.5
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.5 then
                                return
                        end
                        acc = 0
                        if cfg.IdleText == "fps" then
                                right.Text = tostring(math.floor(fpsVal + 0.5)) .. " fps"
                        elseif cfg.IdleText == "title" then
                                right.Text = tostring(window.Title or "")
                        else
                                right.Text = ""
                        end
                end
                return v
        end
        local function buildIdle()
                if cfg.IdleStyle == "classic" then
                        return buildIdleClassic()
                end
                local v = makeView("Idle", SPEC.Idle.W, SPEC.Idle.H)
                local f = v.frame
                local bg = frame({ BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1), Parent = f })
                new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(38, 38, 42), Color3.fromRGB(4, 4, 6)), Parent = bg })
                corner(bg, SPEC.Idle.R)
                new("UIStroke", { Thickness = 1.2, Color = Color3.new(1, 1, 1), Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bg })
                local idleSp = frame({ BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 2), Size = U2(1, -20, 0.4, 0), Parent = bg })
                idleSp.Active = false
                corner(idleSp)
                new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0, 1), Parent = idleSp })
                local dot = frame({
                        BackgroundColor3 = Color3.fromRGB(235, 235, 240), AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(12, 12), Parent = f,
                })
                corner(dot)
                local lab = label(f, {
                        Font = FONT, TextSize = 13, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 36, 0.5, 0), Size = UDim2.fromOffset(110, 18), Text = "FPS",
                })
                local right = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(80, 18), Text = "",
                })
                local acc = 0.5
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.5 then
                                return
                        end
                        acc = 0
                        if cfg.IdleText == "fps" then
                                local fv = math.floor(fpsVal + 0.5)
                                lab.Text, right.Text = "FPS", tostring(fv)
                                dot.BackgroundColor3 = fv >= 60 and C.StGreen or (fv >= 30 and C.StYellow or C.Red)
                        elseif cfg.IdleText == "title" then
                                lab.Text, right.Text = tostring(window.Title or ""), ""
                        else
                                lab.Text, right.Text = "", ""
                        end
                end
                return v
        end
        local function buildPill()
                local v = makeView("Pill", 330, SPEC.PillH)
                local f = v.frame
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(17, 17), Parent = f,
                })
                local lb = label(f, {
                        Font = FONTB, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0), Size = UDim2.fromOffset(100, 18),
                })
                local right = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(60, 18),
                })
                local bat = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0),
                        Size = UDim2.fromOffset(26, 13), Visible = false, Parent = f,
                })
                local shell = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(23, 13), Parent = bat })
                corner(shell, 4)
                new("UIStroke", { Color = C.White, Transparency = 0.65, Thickness = 1, Parent = shell })
                local fill = frame({
                        BackgroundColor3 = C.Green, Position = UDim2.fromOffset(2, 2), Size = UDim2.fromOffset(19, 9), Parent = shell,
                })
                corner(fill, 2.5)
                local cap = frame({
                        BackgroundColor3 = C.White, BackgroundTransparency = 0.65, Position = UDim2.fromOffset(24, 4.5),
                        Size = UDim2.fromOffset(2, 4), Parent = bat,
                })
                corner(cap, 1)
                local dotF = frame({
                        BackgroundColor3 = C.White, AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(13, 13), Visible = false, Parent = f,
                })
                corner(dotF, 7)
                local AL = {}
                do
                        local GL = Color3.fromRGB(12, 12, 16)
                        AL.glow = frame({ Name = "WAAlGlow", BackgroundColor3 = C.White, BackgroundTransparency = 0.8, AnchorPoint = V2(0.5, 0.5),
                                Position = U2(0, 32, 0.5, 0), Size = UDim2.fromOffset(52, 52), Visible = false, Parent = f })
                        corner(AL.glow)
                        AL.pulse = frame({ Name = "WAAlPulse", BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                                Position = U2(0, 32, 0.5, 0), Size = UDim2.fromOffset(36, 36), Visible = false, Parent = f })
                        corner(AL.pulse)
                        AL.pst = new("UIStroke", { Color = C.White, Thickness = 2, Transparency = 1, Parent = AL.pulse })
                        AL.disc = frame({ Name = "WAAlDisc", BackgroundColor3 = C.White, AnchorPoint = V2(0.5, 0.5),
                                Position = U2(0, 32, 0.5, 0), Size = UDim2.fromOffset(36, 36), Visible = false, Parent = f })
                        corner(AL.disc)
                        AL.ds = new("UIScale", { Scale = 1, Parent = AL.disc })
                        AL.gi = new("ImageLabel", { BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                                Size = UDim2.fromOffset(20, 20), ImageColor3 = GL, Parent = AL.disc })
                        AL.gt = label(AL.disc, { Font = FONTB, TextSize = 16, TextColor3 = GL, Size = UDim2.fromScale(1, 1), Text = "", Visible = false })
                        AL.sub = label(f, { Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                                TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = U2(0, 50, 0.5, 9),
                                Size = UDim2.fromOffset(100, 14), Visible = false })
                        AL.bar = frame({ Name = "WAAlBar", BackgroundColor3 = C.White, BackgroundTransparency = 0.15, AnchorPoint = V2(0.5, 1),
                                Position = U2(0.5, 0, 1, -2), Size = U2(1, -36, 0, 2), Visible = false, Parent = f })
                        corner(AL.bar)
                        AL.badge = label(f, { Font = FONTB, TextSize = 11, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Right,
                                AnchorPoint = V2(1, 0), Position = U2(1, -12, 0, 5), Size = UDim2.fromOffset(30, 12), Text = "", Visible = false })
                        -- [QM-GL] P78 nen den + liquid glass sang dan ve cuoi pill (thay glass xam)
                        AL.glass = frame({ Name = "WAAlGlass", BackgroundColor3 = C.White, BackgroundTransparency = 0, Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = -1, Parent = f })
                        AL.glass.Active = false
                        new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = AL.glass })
                        new("UIGradient", {
                                Rotation = 0,
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.99), NumberSequenceKeypoint.new(0.78, 0.94), NumberSequenceKeypoint.new(1, 0.86) }),
                                Parent = AL.glass,
                        })
                        local alst = new("UIStroke", { Color = C.White, Thickness = 1, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = AL.glass })
                        new("UIGradient", {
                                Rotation = 0,
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.95), NumberSequenceKeypoint.new(0.8, 0.55), NumberSequenceKeypoint.new(1, 0.3) }),
                                Parent = alst,
                        })
                        AL.tok = 0
                        AL.col = C.White
                        AL.kind = "green"
                end
                local AL_ICON = { red = "x", yellow = "triangle-alert", green = "check" }
                local AL_TXT = { red = "\195\151", yellow = "!", green = "+" }
                local function alertShow(b)
                        AL.glow.Visible, AL.pulse.Visible, AL.disc.Visible, AL.bar.Visible = b, b, b, b
                        AL.glass.Visible = b
                        if not b then
                                lb.TextSize = 13
                                AL.sub.TextSize = 11
                                AL.sub.Visible = false
                                AL.badge.Visible = false
                        end
                end
                function v.Badge(n)
                        AL.badge.Visible = AL.disc.Visible and (n or 0) > 0
                        AL.badge.Text = "+" .. tostring(n or 0)
                end
                function v.Play(dur)
                        if not AL.disc.Visible then
                                return
                        end
                        AL.tok = AL.tok + 1
                        local tk = AL.tok
                        AL.ds.Scale = 0.3
                        tw(AL.ds, 0.5, { Scale = 1 }, BACK, EOUT)
                        AL.pulse.Size = UDim2.fromOffset(36, 36)
                        AL.pst.Transparency = 0.1
                        tw(AL.pulse, 0.7, { Size = UDim2.fromOffset(88, 88) }, QUAD, EOUT)
                        tw(AL.pst, 0.7, { Transparency = 1 }, QUAD, EOUT)
                        AL.glow.BackgroundTransparency = 0.45
                        tw(AL.glow, 0.9, { BackgroundTransparency = 0.82 }, QUAD, EOUT)
                        AL.bar.Size = U2(1, -36, 0, 2)
                        if dur and dur > 0 then
                                tw(AL.bar, dur, { Size = U2(0, 0, 0, 2) }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
                        end
                        local kd = AL.kind
                        if kd == "red" then
                                task.spawn(function()
                                        for _, dx in ipairs({ 6, -5, 4, -3, 2, 0 }) do
                                                if AL.tok ~= tk then return end
                                                AL.disc.Position = U2(0, 32 + dx, 0.5, 0)
                                                task.wait(0.045)
                                        end
                                end)
                        elseif kd == "yellow" then
                                task.spawn(function()
                                        for _, ang in ipairs({ -16, 13, -9, 5, 0 }) do
                                                if AL.tok ~= tk then return end
                                                AL.disc.Rotation = ang
                                                task.wait(0.06)
                                        end
                                end)
                        end
                end
                local function setAlert(d)
                        local col = d.Dot
                        do
                                local fxA = _G.FARMX
                                if not (fxA and fxA.Enable and fxA.Enable.AlertBlack == false) then
                                        col = Color3.fromRGB(236, 236, 240)
                                end
                        end
                        local kd = d.Kind or "green"
                        AL.col, AL.kind = col, kd
                        alertShow(true)
                        icon.Visible, dotF.Visible, bat.Visible = false, false, false
                        right.Text = ""
                        AL.disc.BackgroundColor3, AL.glow.BackgroundColor3, AL.pst.Color, AL.bar.BackgroundColor3 = col, col, col, col
                        AL.badge.TextColor3 = col
                        AL.disc.Rotation = 0
                        AL.disc.Position = U2(0, 32, 0.5, 0)
                        local okI = false
                        pcall(function()
                                okI = applyIcon(AL.gi, AL_ICON[kd] or "info", Creator) and true or false
                        end)
                        AL.gi.Visible = okI
                        AL.gt.Visible = not okI
                        AL.gt.Text = AL_TXT[kd] or "i"
                        AL.gi.ImageColor3 = Color3.fromRGB(12, 12, 16)
                        -- [QM-BC] P77 thong bao kieu boncuti: 2 dong (tieu de 14 + noi dung 12), cao 64, disc 36, rong 230..360
                        local title = tostring(d.Text or "")
                        local sub = d.Sub and tostring(d.Sub) or ""
                        if sub == "" or sub == title then
                                sub = ({ red = "Có lỗi xảy ra", yellow = "Chú ý", green = "Hoàn tất" })[kd] or ""
                        end
                        local two = true
                        lb.Text, lb.TextColor3 = title, d.TextColor or C.White
                        lb.TextSize = 14
                        AL.sub.TextSize = 12
                        AL.sub.Text = sub
                        AL.sub.Visible = true
                        local H = 64
                        local x0 = 62
                        local lw = textW(title, 14, FONTB)
                        local sw = textW(sub, 12, FONT)
                        local W = math.clamp(x0 + math.max(lw, sw) + 30, 230, 360)
                        f.Size = UDim2.fromOffset(W, H)
                        lb.Position = U2(0, x0, 0.5, -11)
                        lb.Size = UDim2.fromOffset(W - x0 - 22, 20)
                        AL.sub.Position = U2(0, x0, 0.5, 11)
                        AL.sub.Size = UDim2.fromOffset(W - x0 - 22, 16)
                        v.W, v.H = W, H
                        return W
                end
                function v.Set(d)
                        if d.Dot ~= nil then
                                return setAlert(d)
                        end
                        alertShow(false)
                        v.H = nil
                        local hasIcon, kind = applyIcon(icon, d.Icon, Creator)
                        if hasIcon and kind == "lucide" then
                                icon.ImageColor3 = d.Color or C.Blue
                        end
                        local hasDot = d.Dot ~= nil
                        dotF.Visible = hasDot
                        if hasDot then
                                dotF.BackgroundColor3 = d.Dot
                                hasIcon = true
                        end
                        icon.Visible = hasIcon == true and not hasDot
                        local text = tostring(d.Text or "")
                        lb.Text = text
                        lb.TextColor3 = d.TextColor or C.White
                        local rt = d.Right
                        local hasBat = d.Value ~= nil
                        if hasBat then
                                local val = math.clamp(d.Value, 0, 1)
                                fill.Size = UDim2.fromOffset(math.max(2, 19 * val), 9)
                                fill.BackgroundColor3 = d.Color or C.Green
                                rt = rt or string.format("%d%%", math.floor(val * 100 + 0.5))
                        end
                        bat.Visible = hasBat
                        right.Text = rt or ""
                        right.TextColor3 = d.Color or (hasBat and C.Green or C.Blue)
                        local lw = textW(text, 13, FONTB)
                        local rw = rt and textW(rt, 14, FONTB) or 0
                        local x0 = 16 + (hasIcon and 27 or 0)
                        local extra = (rt and (rw + 14) or 0) + (hasBat and 32 or 0)
                        local W = math.clamp(x0 + lw + 16 + extra, 148, 300)
                        f.Size = UDim2.fromOffset(W, SPEC.PillH)
                        lb.Position = U2(0, x0, 0.5, 0)
                        lb.Size = UDim2.fromOffset(math.max(20, W - x0 - 16 - extra), 18)
                        right.Position = U2(1, -16 - (hasBat and 32 or 0), 0.5, 0)
                        right.Size = UDim2.fromOffset(rw + 4, 18)
                        v.W = W
                        return W
                end
                return v
        end
        local function buildWide()
                local v = makeView("Wide", SPEC.Wide.W, SPEC.Wide.H)
                local f = v.frame
                local tile = frame({
                        BackgroundColor3 = C.Tile, AnchorPoint = V2(0, 0.5), Position = U2(0, 28, 0.5, 0),
                        Size = UDim2.fromOffset(50, 50), Parent = f,
                })
                corner(tile, 14)
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(25, 25), Parent = tile,
                })
                local letter = label(tile, {
                        Font = FONTB, TextSize = 22, TextColor3 = C.Blue, Size = UDim2.fromScale(1, 1), Text = "",
                })
                local title = label(f, {
                        Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 39), Size = UDim2.fromOffset(220, 20),
                })
                local sub = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 63),
                        Size = UDim2.fromOffset(220, 16),
                })
                local value = label(f, {
                        Font = FONTB, TextSize = 16, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(410, 42), Size = UDim2.fromOffset(90, 20),
                })
                local unit = label(f, {
                        Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(410, 63), Size = UDim2.fromOffset(90, 14),
                })
                function v.Set(d)
                        local has, kind = applyIcon(icon, d.Icon, Creator)
                        if has and kind == "lucide" then
                                icon.ImageColor3 = d.Color or C.Blue
                        end
                        icon.Visible = has == true
                        letter.Visible = not has
                        letter.Text = tostring(d.Title or "!"):sub(1, 1):upper()
                        title.Text = tostring(d.Title or "")
                        sub.Text = tostring(d.Content or "")
                        value.Text = tostring(d.Value or "")
                        unit.Text = tostring(d.Unit or "")
                        value.TextColor3 = d.Color or C.Blue
                        local hasRight = d.Value ~= nil and tostring(d.Value) ~= ""
                        local tw_ = hasRight and 220 or 300
                        title.Size = UDim2.fromOffset(tw_, 20)
                        sub.Size = UDim2.fromOffset(tw_, 16)
                        if not (d.Content and tostring(d.Content) ~= "") then
                                title.Position = UDim2.fromOffset(94, 50)
                        else
                                title.Position = UDim2.fromOffset(94, 39)
                        end
                end
                return v
        end
        local function buildVerify()
                local v = makeView("Verify", SPEC.Square.W, SPEC.Square.H)
                local f = v.frame
                local ring = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(32, 32), Parent = f,
                })
                corner(ring)
                local st = new("UIStroke", { Color = C.White, Thickness = 3, Parent = ring })
                local grad = new("UIGradient", {
                        Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.1),
                                NumberSequenceKeypoint.new(0.55, 0.95), NumberSequenceKeypoint.new(1, 0.9),
                        }),
                        Parent = st,
                })
                local okIcon = glyph(f, "check", 20, C.Green, Creator)
                local badIcon = glyph(f, "x", 18, C.Red, Creator)
                okIcon.Visible, badIcon.Visible = false, false
                local okScale = new("UIScale", { Scale = 0, Parent = okIcon })
                local badScale = new("UIScale", { Scale = 0, Parent = badIcon })
                v.state = "loading"
                function v.Set(state)
                        v.state = state
                        if state == "loading" then
                                grad.Enabled = true
                                st.Color = C.White
                                okIcon.Visible, badIcon.Visible = false, false
                        elseif state == "success" then
                                grad.Enabled = false
                                st.Color = C.Green
                                okIcon.Visible = true
                                okScale.Scale = 0
                                tw(okScale, 0.45, { Scale = 1 }, BACK, EOUT)
                                badIcon.Visible = false
                        else
                                grad.Enabled = false
                                st.Color = C.Red
                                badIcon.Visible = true
                                badScale.Scale = 0
                                tw(badScale, 0.45, { Scale = 1 }, BACK, EOUT)
                                okIcon.Visible = false
                                task.spawn(function()
                                        for _, x in ipairs({ 5, -5, 3, -3, 0 }) do
                                                f.Position = UDim2.new(0.5, x, 0.5, 0)
                                                task.wait(0.045)
                                        end
                                end)
                        end
                end
                function v.Tick()
                        if v.state == "loading" then
                                grad.Rotation = (os.clock() * 360) % 360
                        end
                end
                function v.Smooth()
                        return v.state == "loading"
                end
                return v
        end
        local function buildMedia()
                local v = makeView("Media", SPEC.Large.W, SPEC.Large.H)
                local f = makeBody(v, 366, 200, 0.85)
                local cover = frame({
                        BackgroundColor3 = C.Dim, Position = UDim2.fromOffset(20, 22), Size = UDim2.fromOffset(64, 64), Parent = f,
                })
                corner(cover, 10)
                local cimg = new("ImageLabel", {
                        BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Parent = cover,
                })
                corner(cimg, 10)
                local title = label(f, {
                        Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(103, 31), Size = UDim2.fromOffset(200, 22),
                })
                local artist = label(f, {
                        Font = FONT, TextSize = 13, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(103, 56), Size = UDim2.fromOffset(200, 20),
                })
                local wave = {}
                for i = 1, 4 do
                        local b = frame({
                                BackgroundColor3 = C.Sub, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(318 + (i - 1) * 5, 44),
                                Size = UDim2.fromOffset(2.5, 4), Parent = f,
                        })
                        corner(b)
                        wave[i] = b
                end
                local tl = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(20, 104), Size = UDim2.fromOffset(34, 16), Text = "0:00",
                })
                local tr = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        Position = UDim2.fromOffset(310, 104), Size = UDim2.fromOffset(36, 16), Text = "-0:00",
                })
                local track = frame({
                        BackgroundColor3 = C.Track, Position = UDim2.fromOffset(58, 109.5), Size = UDim2.fromOffset(246, 5), Parent = f,
                })
                corner(track)
                local fillbar = frame({
                        BackgroundColor3 = Color3.fromRGB(190, 190, 195), Size = UDim2.fromScale(0, 1), Parent = track,
                })
                corner(fillbar)
                local function ctrl(cx, kind, px)
                        local b = new("TextButton", {
                                BackgroundTransparency = 1, Text = "", AutoButtonColor = false, AnchorPoint = V2(0.5, 0.5),
                                Position = UDim2.fromOffset(cx, 157), Size = UDim2.fromOffset(40, 40), ZIndex = 6, Parent = f,
                        })
                        local s = new("UIScale", { Scale = 1, Parent = b })
                        glyph(b, kind, px, C.White, Creator)
                        pressFx(b, s, 0.86)
                        return b
                end
                v.Prev = ctrl(112, "prev", 20)
                v.Next = ctrl(251, "next", 20)
                v.Collapse = ctrl(319, "down", 18)
                recolor(v.Collapse, C.Sub)
                local playBtn = new("TextButton", {
                        BackgroundColor3 = Color3.fromRGB(40, 40, 42), Text = "", AutoButtonColor = false, AnchorPoint = V2(0.5, 0.5),
                        Position = UDim2.fromOffset(183, 157), Size = UDim2.fromOffset(42, 42), ZIndex = 6, Parent = f,
                })
                corner(playBtn)
                local pscale = new("UIScale", { Scale = 1, Parent = playBtn })
                local gPlay = glyph(playBtn, "play", 18, C.White, Creator)
                local gPause = glyph(playBtn, "pause", 18, C.White, Creator)
                v.Play = playBtn
                pressFx(playBtn, pscale, 0.88)
                v.data = nil
                function v.Set(d)
                        v.data = d
                        local has = applyIcon(cimg, d.Cover, Creator)
                        cimg.Visible = has == true
                        title.Text = tostring(d.Title or "Not Playing")
                        artist.Text = tostring(d.Artist or "")
                        gPlay.Visible = not d.Playing
                        gPause.Visible = d.Playing == true
                end
                function v.Tick()
                        local d = v.data
                        if not d then
                                return
                        end
                        local pos, len = d.Position, d.Length
                        if type(d.Progress) == "function" then
                                local ok, p, l = pcall(d.Progress)
                                if ok then
                                        pos, len = p, l
                                end
                        end
                        if pos and len and len > 0 then
                                fillbar.Size = UDim2.fromScale(math.clamp(pos / len, 0, 1), 1)
                                tl.Text = fmt(pos)
                                tr.Text = "-" .. fmt(len - pos)
                        end
                        local now = os.clock()
                        for i = 1, 4 do
                                local h = d.Playing and (4 + math.abs(math.sin(now * 6 + i * 0.9)) * 9) or 3
                                wave[i].Size = UDim2.fromOffset(2.5, h)
                        end
                end
                function v.Smooth()
                        local dd = v.data
                        return dd ~= nil and dd.Playing == true
                end
                return v
        end
        local function buildLive()
                local v = makeView("Live", SPEC.Idle.W, SPEC.PillH)
                local f = v.frame
                local cov = new("ImageLabel", {
                        BackgroundColor3 = C.Dim, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(10, SPEC.PillH / 2),
                        Size = UDim2.fromOffset(24, 24), ScaleType = Enum.ScaleType.Crop, Parent = f,
                })
                corner(cov, 7)
                local name = label(f, {
                        Font = FONTB, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(44, SPEC.PillH / 2), Size = UDim2.new(1, -96, 0, 18),
                })
                local wave = {}
                for i = 1, 4 do
                        local b = frame({
                                BackgroundColor3 = C.Blue, AnchorPoint = V2(0.5, 0.5), Position = U2(1, -34 + (i - 1) * 5, 0.5, 0),
                                Size = UDim2.fromOffset(2.5, 4), Parent = f,
                        })
                        corner(b)
                        wave[i] = b
                end
                function v.Set()
                        local lv = live
                        if not lv then
                                return
                        end
                        local has = applyIcon(cov, lv.data.Cover, Creator)
                        cov.Visible = has == true
                        name.Text = tostring(lv.data.Title or "")
                end
                function v.Tick()
                        local lv = live
                        if not lv then
                                return
                        end
                        local now = os.clock()
                        for i, b in ipairs(wave) do
                                local h = lv.data.Playing and (4 + math.abs(math.sin(now * 6 + i * 0.9)) * 9) or 3
                                b.Size = UDim2.fromOffset(2.5, h)
                        end
                end
                function v.Smooth()
                        local lv = live
                        return lv ~= nil and lv.data ~= nil and lv.data.Playing == true
                end
                return v
        end
        local function buildPanel()
                local v = makeView("Panel", SPEC.Panel.W, SPEC.Panel.H)
                local f = makeBody(v, 366, 158, 0.85)
                local tile = frame({
                        BackgroundColor3 = C.Tile, Position = UDim2.fromOffset(18, 16), Size = UDim2.fromOffset(42, 42), Parent = f,
                })
                corner(tile, 12)
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(22, 22), Parent = tile,
                })
                local ok, kind = applyIcon(icon, window.Icon, Creator)
                if ok and kind == "lucide" then
                        icon.ImageColor3 = C.Blue
                end
                label(f, {
                        Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(72, 18), Size = UDim2.fromOffset(270, 20), Text = tostring(window.Title or "WindUI"),
                })
                label(f, {
                        Font = FONT, TextSize = 12, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(72, 38), Size = UDim2.fromOffset(270, 18),
                        Text = tostring(window.Author or ""),
                })
                local vals = {}
                for i, name in ipairs({ "FPS", "PING", "TIME" }) do
                        local x = 18 + (i - 1) * 110
                        label(f, {
                                Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                                Position = UDim2.fromOffset(x, 70), Size = UDim2.fromOffset(100, 14), Text = name,
                        })
                        vals[name] = label(f, {
                                Font = FONTB, TextSize = 18, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Left,
                                Position = UDim2.fromOffset(x, 84), Size = UDim2.fromOffset(100, 24), Text = "--",
                        })
                end
                local function pillBtn(x, w, text, bg)
                        local b = new("TextButton", {
                                BackgroundColor3 = bg, Text = "", AutoButtonColor = false, Position = UDim2.fromOffset(x, 120),
                                Size = UDim2.fromOffset(w, 28), ZIndex = 6, Parent = f,
                        })
                        corner(b)
                        local s = new("UIScale", { Scale = 1, Parent = b })
                        label(b, { Font = FONTB, TextSize = 12, Size = UDim2.fromScale(1, 1), Text = text, ZIndex = 7 })
                        pressFx(b, s, 0.93)
                        return b
                end
                v.Toggle = pillBtn(18, 160, "Toggle Menu", Color3.fromRGB(10, 100, 200))
                v.Done = pillBtn(190, 158, "Done", C.Dim)
                local acc = 0
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.25 then
                                return
                        end
                        acc = 0
                        vals.FPS.Text = tostring(math.floor(fpsVal + 0.5))
                        local ping = "--"
                        pcall(function()
                                ping = string.format("%dms", math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5))
                        end)
                        vals.PING.Text = ping
                        vals.TIME.Text = os.date("%H:%M")
                end
                navBar(v.frame, SPEC.Panel.W, SPEC.Panel.H, false)
                return v
        end
        local function buildTrack()
                local v = makeView("Track", SPEC.Idle.W, SPEC.PillH)
                local f = v.frame
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = U2(0, 16, 0.5, 0),
                        Size = UDim2.fromOffset(17, 17), ImageColor3 = C.Blue, Parent = f,
                })
                local val = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Blue, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.new(1, -46, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd, Text = "",
                })
                function v.Set()
                        local lv = live
                        if not lv or lv.kind == "media" then
                                return
                        end
                        local d = lv.data
                        local color = d.Color or (lv.kind == "farm" and C.Gold or C.Blue)
                        local has, kind = applyIcon(icon, d.Icon or (lv.kind == "farm" and "swords" or "navigation"), Creator)
                        icon.Visible = has == true
                        if has and kind == "lucide" then
                                icon.ImageColor3 = color
                        end
                        val.Text = tostring(d.Compact or d.Value or "")
                        val.TextColor3 = color
                end
                return v
        end
        local function buildTask()
                local v = makeView("Task", SPEC.Task.W, SPEC.Task.H)
                local f = v.frame
                local tile = frame({
                        BackgroundColor3 = C.GoldTile, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(28, 50),
                        Size = UDim2.fromOffset(50, 50), Parent = f,
                })
                corner(tile, 15)
                local icon = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromOffset(26, 26), ImageColor3 = C.Gold, Parent = tile,
                })
                local title = label(f, {
                        Font = FONTB, TextSize = 15, TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 40),
                        Size = UDim2.fromOffset(210, 20), Text = "",
                })
                local sub = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(94, 62),
                        Size = UDim2.fromOffset(210, 16), Text = "",
                })
                local value = label(f, {
                        Font = FONTB, TextSize = 16, TextColor3 = C.Gold, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(400, 41), Size = UDim2.fromOffset(120, 20), Text = "",
                })
                local unit = label(f, {
                        Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(400, 62), Size = UDim2.fromOffset(120, 14), Text = "",
                })
                local track = frame({
                        BackgroundColor3 = C.Track, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(28, 104),
                        Size = UDim2.fromOffset(372, 4), Parent = f,
                })
                corner(track)
                local fill = frame({ BackgroundColor3 = C.Gold, Size = UDim2.fromScale(0, 1), Parent = track })
                corner(fill)
                local star = XC.comet(track, C.Gold)
                local capL = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(28, 126), Size = UDim2.fromOffset(180, 16), Text = "",
                })
                local capR = label(f, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = UDim2.fromOffset(400, 126), Size = UDim2.fromOffset(180, 16), Text = "",
                })
                local shown = 0
                function v.Set(d)
                        v.data = d
                        local color = d.Color or C.Gold
                        local has, kind = applyIcon(icon, d.Icon or "swords", Creator)
                        icon.Visible = has == true
                        if has and kind == "lucide" then
                                icon.ImageColor3 = color
                        end
                        tile.BackgroundColor3 = d.TileColor or C.GoldTile
                        title.Text = tostring(d.Title or "")
                        sub.Text = tostring(d.Content or "")
                        value.Text = tostring(d.Value or "")
                        value.TextColor3 = color
                        unit.Text = tostring(d.Unit or "")
                        fill.BackgroundColor3 = color
                        XC.cometColor(star, color)
                        capL.Text = tostring(d.Left or "")
                        capR.Text = tostring(d.Right or "")
                end
                function v.Tick(dt)
                        local d = v.data
                        if not d then
                                return
                        end
                        local p = d.Progress
                        if type(p) == "function" then
                                local ok, r = pcall(p)
                                p = ok and r or nil
                        end
                        if type(p) == "number" then
                                local target = math.clamp(p, 0, 1)
                                if target >= shown then
                                        local fx = _G.FARMX
                                        local sec = tonumber(fx and fx.Cfg and fx.Cfg.IslandBarSec) or 18
                                        shown = math.min(target, shown + dt / math.max(4, sec))
                                else
                                        shown = shown + (target - shown) * math.min(1, dt * 10)
                                end
                                fill.Size = UDim2.fromScale(shown, 1)
                                star.Position = U2(shown, 0, 0.5, 0)
                                star.Visible = shown > 0.01
                        end
                end
                function v.Restart()
                        shown = 0
                        fill.Size = UDim2.fromScale(0, 1)
                        star.Position = U2(0, 0, 0.5, 0)
                        star.Visible = false
                end
                function v.Smooth()
                        local d = v.data
                        if not d then
                                return false
                        end
                        local p = d.Progress
                        if type(p) == "function" then
                                local ok, r = pcall(p)
                                p = ok and r or nil
                        end
                        return type(p) == "number" and math.abs(math.clamp(p, 0, 1) - shown) > 0.002
                end
                navBar(v.frame, SPEC.Task.W, SPEC.Task.H, false)
                return v
        end
        local function buildResult()
                local v = makeView("Result", SPEC.Result.W, SPEC.Result.H)
                local f = v.frame
                local ring = new("Frame", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(74, 50),
                        Size = UDim2.fromOffset(52, 52), Parent = f,
                })
                corner(ring)
                local stroke = new("UIStroke", { Color = C.Green, Thickness = 3, Parent = ring })
                local ringScale = new("UIScale", { Scale = 1, Parent = ring })
                local good = glyph(f, "check", 26, C.Green, Creator)
                good.Position = UDim2.fromOffset(74, 50)
                local bad = glyph(f, "x", 22, C.Red, Creator)
                bad.Position = UDim2.fromOffset(74, 50)
                local goodS = new("UIScale", { Scale = 0, Parent = good })
                local badS = new("UIScale", { Scale = 0, Parent = bad })
                local title = label(f, {
                        Font = FONTB, TextSize = 14, TextColor3 = C.Green, TextXAlignment = Enum.TextXAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(74, 101),
                        Size = UDim2.fromOffset(132, 20), Text = "",
                })
                local sub = label(f, {
                        Font = FONT, TextSize = 10, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(74, 122),
                        Size = UDim2.fromOffset(132, 14), Text = "",
                })
                function v.Set(d)
                        local ok = d.Success ~= false
                        local color = d.Color or (ok and C.Green or C.Red)
                        stroke.Color = color
                        good.Visible = ok
                        bad.Visible = not ok
                        recolor(ok and good or bad, color)
                        title.Text = tostring(d.Title or "")
                        title.TextColor3 = color
                        sub.Text = tostring(d.Content or "")
                        ringScale.Scale = 0.6
                        tw(ringScale, 0.5, { Scale = 1 }, BACK, EOUT)
                        goodS.Scale, badS.Scale = 0, 0
                        tw(ok and goodS or badS, 0.5, { Scale = 1 }, BACK, EOUT)
                end
                return v
        end
        local queue = {}
        local lives = {}
        local LIVE_ORDER = { "timer", "stopwatch", "farm", "track", "media" }
        local runJob, dismissJob, goIdle, showLive
        local lastTouch = os.clock()
        local function touch()
                lastTouch = os.clock()
                XC.touched = lastTouch
        end
        local function pickLive()
                live = nil
                for _, k in ipairs(LIVE_ORDER) do
                        if lives[k] and not (DIM.On and k == "media") then
                                live = lives[k]
                                break
                        end
                end
        end
        local function removeQueued(job)
                for i, j in ipairs(queue) do
                        if j == job then
                                table.remove(queue, i)
                                return
                        end
                end
        end
        local function buildActPill(kind)
                local isT = kind == "timer"
                local col = ACT_COL[kind]
                local v = makeView(isT and "TimerPill" or "WatchPill", SPEC.TimerPill.W, SPEC.PillH)
                local f = v.frame
                local bg = frame({ BackgroundColor3 = isT and Color3.fromRGB(53, 40, 20) or Color3.fromRGB(40, 28, 50), Size = UDim2.fromScale(1, 1), Parent = f })
                corner(bg, SPEC.Idle.R)
                new("UIStroke", { Thickness = 3, Color = col, Transparency = 0.15, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bg })
                local dot = frame({
                        BackgroundColor3 = col, AnchorPoint = V2(0.5, 0.5), Position = U2(0, 21, 0.5, 0),
                        Size = UDim2.fromOffset(10, 10), Parent = f,
                })
                corner(dot)
                local dscale = new("UIScale", { Scale = 1, Parent = dot })
                local ico = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = U2(0, 13, 0.5, 0),
                        Size = UDim2.fromOffset(18, 18), ImageColor3 = col, Visible = false, Parent = f,
                })
                local icoScale = new("UIScale", { Scale = 1, Parent = ico })
                local hasIco = false
                for _, nm in ipairs(isT and { "hourglass", "timer", "alarm-clock" } or { "timer", "alarm-clock", "clock" }) do
                        local okI = false
                        pcall(function() okI = applyIcon(ico, nm, Creator) and true or false end)
                        if okI then
                                hasIco = true
                                break
                        end
                end
                ico.Visible = hasIco
                dot.Visible = not hasIco
                if hasIco then ico.ImageColor3 = col end
                label(f, {
                        Font = FONT, TextSize = 13, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, hasIco and 38 or 34, 0.5, 0), Size = UDim2.fromOffset(84, 18), Text = isT and "Timer" or "Watch",
                })
                local val = label(f, {
                        Font = FONTB, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Right,
                        AnchorPoint = V2(1, 0.5), Position = U2(1, -16, 0.5, 0), Size = UDim2.fromOffset(56, 18), Text = "",
                })
                TweenService:Create(hasIco and icoScale or dscale, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Scale = hasIco and 1.14 or 1.25 }):Play()
                local acc, last = 1, nil
                function v.Set()
                        acc = 1
                end
                function v.Tick(dt)
                        acc = acc + dt
                        if acc < 0.25 then
                                return
                        end
                        acc = 0
                        local okA, acts = pcall(function() return DIM.Acts and DIM.Acts() or {} end)
                        if not okA or type(acts) ~= "table" then
                                return
                        end
                        for _, a in ipairs(acts) do
                                if a.kind == kind and a.text ~= last then
                                        last = a.text
                                        val.Text = a.text or ""
                                end
                        end
                end
                return v
        end
        local CARD_ORDER = { "home", "music", "timer", "watch", "cross" }
        local function buildCard()
                local v = makeView("Card", SPEC.Card.W, SPEC.Card.H)
                local f = v.frame
                v.page, v.pages, v.dots = nil, {}, {}
                local ORANGE, PURPLE, RED = ACT_COL.timer, ACT_COL.stopwatch, C.Red
                local WHITE, SUB = Color3.new(1, 1, 1), C.Sub
                local function pageH(name)
                        return SPEC.Card.H
                end
                local function idxOf(name)
                        for i, n in ipairs(CARD_ORDER) do
                                if n == name then
                                        return i
                                end
                        end
                        return 1
                end
                local function actOf(kind)
                        local ok, acts = pcall(function() return DIM.Acts and DIM.Acts() or {} end)
                        if ok and type(acts) == "table" then
                                for _, a in ipairs(acts) do
                                        if a.kind == kind then
                                                return a
                                        end
                                end
                        end
                        return nil
                end
                local function avail()
                        -- Overview, Music and Longxgen are permanent pages.
                        -- Live activities remain independently promotable to the adjacent bubble.
                        local out = { "home", "music" }
                        if actOf("timer") then out[#out + 1] = "timer" end
                        if actOf("stopwatch") then out[#out + 1] = "watch" end
                        out[#out + 1] = "cross"
                        return out
                end
                local function newPage(name, c1, c2, c3)
                        local pg = new("CanvasGroup", {
                                Name = "Page_" .. name, BackgroundTransparency = 1, GroupTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(SPEC.Card.W, pageH(name)), Visible = false, Parent = f,
                        })
                        local bgf = frame({ BackgroundColor3 = WHITE, Size = UDim2.fromScale(1, 1), Parent = pg })
                        corner(bgf, SPEC.Card.R)
                        new("UIGradient", {
                                Rotation = 90,
                                Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, c1), ColorSequenceKeypoint.new(0.5, c2), ColorSequenceKeypoint.new(1, c3) }),
                                Parent = bgf,
                        })
                        v.pages[name] = { frame = pg, bgf = bgf }
                        return pg
                end
                local function section(parent)
                        return new("CanvasGroup", { BackgroundTransparency = 1, GroupTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = parent })
                end
                local function grabber(parent)
                        corner(frame({
                                BackgroundColor3 = Color3.fromRGB(150, 150, 156), BackgroundTransparency = 0.45,
                                Position = UDim2.fromOffset(152, 6), Size = UDim2.fromOffset(36, 4), Parent = parent,
                        }))
                end
                local function mkBtn(parent, x, y, w, h, color, text, size)
                        local b = new("TextButton", {
                                BackgroundColor3 = color, Text = text, Font = FONTB, TextSize = size or 15, TextColor3 = WHITE,
                                AutoButtonColor = false, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Parent = parent,
                        })
                        corner(b, math.floor(h / 2))
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.94)
                        XC.glass(b)
                        return b
                end
                local function addTabs(parent)
                        local seg = frame({
                                BackgroundColor3 = Color3.fromRGB(18, 12, 38), BackgroundTransparency = 0.38,
                                Position = UDim2.fromOffset(109, 151), Size = UDim2.fromOffset(122, 28), Parent = parent,
                        })
                        corner(seg)
                        new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.82, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = seg })
                        local sel = frame({
                                BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.68,
                                Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(56, 22), Parent = seg,
                        })
                        sel.Active = false
                        corner(sel)
                        new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(205, 196, 238)), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.4) }), Parent = sel })
                        local lrim = new("UIStroke", { Thickness = 1.2, Color = Color3.new(1, 1, 1), Transparency = 0.2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = sel })
                        new("UIGradient", { Rotation = 45, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.7), NumberSequenceKeypoint.new(0.62, 0.86), NumberSequenceKeypoint.new(1, 0.15) }), Parent = lrim })
                        local lsp = frame({ BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.85, AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 1), Size = U2(1, -10, 0.4, 0), Parent = sel })
                        lsp.Active = false
                        corner(lsp)
                        new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0, 1), Parent = lsp })
                        local scl = new("UIScale", { Scale = 1, Parent = sel })
                        local function tabBtn(x, text, col)
                                return new("TextButton", {
                                        BackgroundTransparency = 1, Text = text, Font = FONTB, TextSize = 11, TextColor3 = col, AutoButtonColor = false,
                                        Position = UDim2.fromOffset(x, 3), Size = UDim2.fromOffset(56, 22), Visible = true, ZIndex = 3, Parent = seg,
                                })
                        end
                        local t1, t2, t3 = tabBtn(3, "Overview", WHITE), tabBtn(61, "Music", SUB), tabBtn(119, "Longxgen", SUB)
                        t3.TextScaled = true
                        new("UITextSizeConstraint", { MaxTextSize = 11, MinTextSize = 7, Parent = t3 })
                        t3.Visible = true
                        local names = { "home", "music", "cross" }
                        local function slots()
                                return t3.Visible and 3 or 2
                        end
                        local function nearest(x)
                                return math.clamp(math.floor((x - 3) / 58 + 0.5) + 1, 1, slots())
                        end
                        local drag = nil
                        local enabled = true
                        local buttons = { t1, t2, t3 }
                        local function snapToCurrent()
                                local cur = v.page == "music" and 2 or (v.page == "cross" and 3 or 1)
                                tw(sel, 0.22, { Position = UDim2.fromOffset(3 + 58 * (cur - 1), 3) }, Enum.EasingStyle.Quint, EOUT)
                        end
                        local function setActive(on)
                                enabled = on == true
                                for _, b in ipairs(buttons) do
                                        b.Active = enabled and b.Visible
                                end
                                if not enabled and drag then
                                        local d = drag
                                        drag = nil
                                        v.dragging = false
                                        for _, c in ipairs(d.conns) do
                                                pcall(function() c:Disconnect() end)
                                        end
                                        tw(scl, 0.2, { Scale = 1 }, Enum.EasingStyle.Quint, EOUT)
                                        tw(sel, 0.2, { BackgroundTransparency = 0.68 })
                                        snapToCurrent()
                                end
                        end
                        local function begin(idx, inp)
                                local ut = inp.UserInputType
                                if not enabled or (ut ~= Enum.UserInputType.MouseButton1 and ut ~= Enum.UserInputType.Touch) or drag then
                                        return
                                end
                                local k = seg.AbsoluteSize.X / math.max(seg.Size.X.Offset, 1)
                                if k <= 0 then
                                        k = 1
                                end
                                local d = { x0 = inp.Position.X, l0 = sel.Position.X.Offset, k = k, moved = false, idx = idx, conns = {} }
                                drag = d
                                v.dragging = true
                                touch()
                                tw(scl, 0.18, { Scale = 1.16 }, Enum.EasingStyle.Back, EOUT)
                                tw(sel, 0.18, { BackgroundTransparency = 0.58 })
                                local function fin()
                                        if drag ~= d then
                                                return
                                        end
                                        drag = nil
                                        v.dragging = false
                                        touch()
                                        for _, c in ipairs(d.conns) do
                                                c:Disconnect()
                                        end
                                        tw(scl, 0.3, { Scale = 1 }, Enum.EasingStyle.Back, EOUT)
                                        tw(sel, 0.2, { BackgroundTransparency = 0.68 })
                                        tw(sel, 0.3, { Size = UDim2.fromOffset(56, 22) }, Enum.EasingStyle.Back, EOUT)
                                        if not enabled then
                                                snapToCurrent()
                                                return
                                        end
                                        local target = d.moved and nearest(d.lastTx or sel.Position.X.Offset) or d.idx
                                        local name = names[target]
                                        if name and name ~= v.page and currentView == v then
                                                touch()
                                                v.Go(name)
                                        else
                                                snapToCurrent()
                                        end
                                end
                                d.conns[1] = UserInputService.InputChanged:Connect(function(i)
                                        if i ~= inp and not (ut == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement) then
                                                return
                                        end
                                        touch()
                                        local dx = i.Position.X - d.x0
                                        if not d.moved and math.abs(dx) < 6 then
                                                return
                                        end
                                        d.moved = true
                                        local tx = math.clamp(d.l0 + dx / d.k, 3, 3 + 58 * (slots() - 1))
                                        local vx = tx - (d.lastTx or tx)
                                        d.lastTx = tx
                                        local sw = math.min(math.abs(vx) * 1.8, 14)
                                        d.sTok = (d.sTok or 0) + 1
                                        local stk = d.sTok
                                        tw(sel, 0.1, { Position = UDim2.fromOffset(tx - sw / 2, 3 - sw * 0.06), Size = UDim2.fromOffset(56 + sw, 22 - sw * 0.12) }, Enum.EasingStyle.Quad, EOUT)
                                        task.delay(0.12, function()
                                                if drag == d and d.sTok == stk then
                                                        tw(sel, 0.22, { Position = UDim2.fromOffset(tx, 3), Size = UDim2.fromOffset(56, 22) }, Enum.EasingStyle.Back, EOUT)
                                                end
                                        end)
                                end)
                                d.conns[2] = UserInputService.InputEnded:Connect(function(i)
                                        if i == inp or (ut == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseButton1) then
                                                fin()
                                        end
                                end)
                        end
                        t1.InputBegan:Connect(function(i) begin(1, i) end)
                        t2.InputBegan:Connect(function(i) begin(2, i) end)
                        t3.InputBegan:Connect(function(i) begin(3, i) end)
                        return { seg = seg, sel = sel, t1 = t1, t2 = t2, t3 = t3, SetActive = setActive }
                end
                local function tabLayout(tabs)
                        -- Keep all three navigation destinations available at all times.
                        tabs.seg.Size = UDim2.fromOffset(180, 28)
                        tabs.seg.Position = UDim2.fromOffset(80, 151)
                        tabs.t1.Visible, tabs.t2.Visible, tabs.t3.Visible = true, true, true
                end
                local function tabSet(tabs, name)
                        local idx = name == "music" and 2 or (name == "cross" and 3 or 1)
                        tw(tabs.sel, 0.45, { Position = UDim2.fromOffset(3 + 58 * (idx - 1), 3) }, Enum.EasingStyle.Back, EOUT)
                        tw(tabs.t1, 0.2, { TextColor3 = idx == 1 and WHITE or Color3.fromRGB(208, 198, 232) })
                        tw(tabs.t2, 0.2, { TextColor3 = idx == 2 and WHITE or Color3.fromRGB(208, 198, 232) })
                        tw(tabs.t3, 0.2, { TextColor3 = idx == 3 and WHITE or Color3.fromRGB(208, 198, 232) })
                end
                function v.UpdateDots()
                        local a = avail()
                        for _, ds in pairs(v.dots) do
                                local totalW = 0
                                for i = 1, #a do
                                        totalW = totalW + ((a[i] == v.page) and 16 or 6) + (i > 1 and 6 or 0)
                                end
                                local x = (SPEC.Card.W - totalW) / 2
                                for i = 1, 5 do
                                        local d = ds[i]
                                        if a[i] then
                                                local cur = a[i] == v.page
                                                local w = cur and 16 or 6
                                                d.Visible = true
                                                tw(d, 0.25, {
                                                        Position = UDim2.fromOffset(x, 160), Size = UDim2.fromOffset(w, 6),
                                                        BackgroundColor3 = cur and Color3.fromRGB(247, 245, 243) or Color3.fromRGB(143, 123, 93),
                                                })
                                                x = x + w + 6
                                        else
                                                d.Visible = false
                                        end
                                end
                        end
                end
                local function ctl()
                        return DIM.Ctl
                end
                local function fluxFor(name, pg, ribs, blobCol, bx, by)
                        local en = _G.FARMX and _G.FARMX.Enable
                        if en and en.IslandFlux == false then
                                return
                        end
                        local bgf = v.pages[name].bgf
                        bgf.ClipsDescendants = true
                        corner(pg, SPEC.Card.R)
                        v.fluxT = v.fluxT or {}
                        local list = {}
                        v.fluxT[name] = list
                        local fl = { ribs = {}, blob = nil }
                        v.fluxG = v.fluxG or {}
                        v.fluxG[name] = fl
                        local NSK = NumberSequenceKeypoint.new
                        for _, d in ipairs(ribs) do
                                local w, h, rot, cx, cy, ca, cb, tr, drift = d[1], d[2], d[3], d[4], d[5], d[6], d[7], d[8], d[9]
                                local rb = frame({
                                        Name = "WAFlux", BackgroundColor3 = Color3.new(1, 1, 1), AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(cx, cy),
                                        Size = UDim2.fromOffset(w, h), Rotation = rot, Parent = bgf,
                                })
                                rb.Active = false
                                corner(rb, math.floor(h / 2))
                                local rg = new("UIGradient", { Color = ColorSequence.new(ca, cb), Transparency = NumberSequence.new({ NSK(0, 1), NSK(0.5, tr), NSK(1, 1) }), Parent = rb })
                                fl.ribs[#fl.ribs + 1] = { g = rg }
                                if drift and not (en and en.IslandFluxDrift == false) then
                                        list[#list + 1] = TweenService:Create(rb, TweenInfo.new(6.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Position = UDim2.fromOffset(cx + drift[1], cy + drift[2]) })
                                end
                        end
                        local blob = frame({ Name = "WAFlux", BackgroundColor3 = blobCol, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(bx, by), Size = UDim2.fromOffset(150, 150), Parent = bgf })
                        blob.Active = false
                        corner(blob)
                        new("UIGradient", { Rotation = 45, Transparency = NumberSequence.new({ NSK(0, 0.55), NSK(1, 1) }), Parent = blob })
                        fl.blob = blob
                end
                local function glassText(l, tint)
                        new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), tint), Parent = l })
                        new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.55, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = l })
                end
                local home = newPage("home", Color3.fromRGB(128, 64, 216), Color3.fromRGB(80, 40, 172), Color3.fromRGB(28, 14, 96))
                grabber(home)
                fluxFor("home", home, {
                        { 470, 84, -24, 80, 40, Color3.fromRGB(255, 110, 214), Color3.fromRGB(150, 92, 255), 0.3, { 24, 12 } },
                        { 440, 96, 22, 270, 150, Color3.fromRGB(92, 160, 255), Color3.fromRGB(190, 110, 255), 0.34, { -22, -10 } },
                        { 300, 70, 35, 330, 40, Color3.fromRGB(255, 160, 96), Color3.fromRGB(255, 90, 170), 0.42, { -18, 14 } },
                        { 360, 60, -10, 200, 110, Color3.fromRGB(255, 170, 230), Color3.fromRGB(120, 100, 255), 0.46, nil },
                }, Color3.fromRGB(255, 140, 210), 300, 14)
                local hTop, hMid, hBot = section(home), section(home), section(home)
                local clock = label(hTop, {
                        Font = FONTB, TextSize = 40, TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(20, 14), Size = UDim2.fromOffset(160, 48), Text = "00:00",
                })
                new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(206, 190, 255)), Parent = clock })
                new("UIStroke", { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.55, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = clock })
                local dateL = label(hTop, {
                        Font = FONT, TextSize = 13, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(22, 64), Size = UDim2.fromOffset(160, 18), Text = "",
                })
                local function chip(y)
                        local c = frame({ BackgroundColor3 = WHITE, BackgroundTransparency = 0.8, Position = UDim2.fromOffset(216, y), Size = UDim2.fromOffset(108, 28), Parent = hTop })
                        corner(c)
                        XC.glass(c)
                        local d = frame({ BackgroundColor3 = C.Green, AnchorPoint = V2(0, 0.5), Position = U2(0, 12, 0.5, 0), Size = UDim2.fromOffset(8, 8), Parent = c })
                        corner(d)
                        local t = label(c, {
                                Font = FONTB, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
                                AnchorPoint = V2(0, 0.5), Position = U2(0, 28, 0.5, 0), Size = UDim2.fromOffset(76, 18), Text = "",
                        })
                        return d, t
                end
                local fpsDot, fpsT = chip(16)
                local pingDot, pingT = chip(48)
                local tiles = {}
                local function tile(i, title, color)
                        local b = new("TextButton", {
                                BackgroundColor3 = color or Color3.fromRGB(255, 255, 255), BackgroundTransparency = color and 0.16 or 0.8, Text = "", AutoButtonColor = false,
                                Position = UDim2.fromOffset(18 + (i - 1) * 78, 93), Size = UDim2.fromOffset(70, 50), Parent = hMid,
                        })
                        corner(b, 16)
                        XC.glass(b)
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.94)
                        label(b, { Font = FONTB, TextSize = 13, AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 8), Size = UDim2.fromOffset(68, 18), Text = title })
                        local sub = label(b, { Font = FONT, TextSize = 12, TextColor3 = Color3.fromRGB(226, 216, 252), AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 27), Size = UDim2.fromOffset(68, 16), Text = "" })
                        tiles[i] = { b = b, sub = sub }
                        return b
                end
                local tWin, tTim, tWat, tMus = tile(1, "Window", Color3.fromRGB(25, 135, 243)), tile(2, "Timer"), tile(3, "Stopwatch"), tile(4, "Music")
                tWin.Activated:Connect(function() touch() local fxo = _G.FARMX if fxo and fxo.Enable and fxo.Enable.OnlyBubbleOpens ~= false then return end if window.Open and not destroyed then window:Open() end end)
                tTim.Activated:Connect(function()
                        touch()
                        local c = ctl()
                        if c and c.Timer then
                                if c.Timer.state == "idle" then
                                        c.TimerStart(c.minutes)
                                end
                                task.delay(0.3, function()
                                        if v.page == "home" then
                                                v.Go("timer")
                                        end
                                end)
                        end
                end)
                tWat.Activated:Connect(function() touch() local c = ctl() if c and c.WatchToggle then c.WatchToggle() end end)
                tMus.Activated:Connect(function() touch() if actOf("media") then v.Go("music") end end)
                local tabsH = addTabs(hBot)
                local music = newPage("music", Color3.fromRGB(56, 56, 61), Color3.fromRGB(53, 39, 21), Color3.fromRGB(84, 54, 7))
                fluxFor("music", music, {
                        { 470, 84, -24, 80, 36, Color3.fromRGB(255, 170, 60), Color3.fromRGB(255, 90, 120), 0.5, { 24, 12 } },
                        { 440, 96, 22, 270, 130, Color3.fromRGB(255, 120, 80), Color3.fromRGB(200, 80, 200), 0.56, { -22, -10 } },
                        { 360, 60, -10, 200, 100, Color3.fromRGB(255, 200, 120), Color3.fromRGB(255, 110, 150), 0.66, nil },
                }, Color3.fromRGB(255, 150, 80), 300, 10)
                grabber(music)
                local cover = frame({ BackgroundColor3 = WHITE, Position = UDim2.fromOffset(17, 14), Size = UDim2.fromOffset(54, 54), Parent = music })
                corner(cover, 10)
                new("UIGradient", { Rotation = 45, Color = ColorSequence.new(ORANGE, RED), Parent = cover })
                new("UIStroke", { Thickness = 1.2, Color = Color3.new(1, 1, 1), Transparency = 0.45, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = cover })
                local note = label(cover, { Font = FONTB, TextSize = 26, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = "" })
                pcall(function()
                    local musicIcon = new("ImageLabel", { BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(26, 26), ImageColor3 = C.White, Parent = cover })
                    applyIcon(musicIcon, "music", Creator)
                end)
                local cimg = new("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Visible = false, Parent = cover })
                corner(cimg, 10)
                local mTitle = label(music, { Font = FONTB, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(82, 18), Size = UDim2.fromOffset(200, 22), Text = "Not Playing" })
                local mArtist = label(music, { Font = FONT, TextSize = 13, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(82, 41), Size = UDim2.fromOffset(200, 18), Text = "" })
                local eq = {}
                for i = 1, 5 do
                        local b = frame({ BackgroundColor3 = ORANGE, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(302 + (i - 1) * 5.5, 40), Size = UDim2.fromOffset(3, 4), Parent = music })
                        corner(b)
                        eq[i] = b
                end
                local mTrack = frame({ BackgroundColor3 = Color3.fromRGB(93, 79, 59), Position = UDim2.fromOffset(17, 80), Size = UDim2.fromOffset(306, 5), Parent = music })
                corner(mTrack)
                local mFill = frame({ BackgroundColor3 = Color3.fromRGB(10, 132, 255), Size = UDim2.fromScale(0, 1), Parent = mTrack })
                corner(mFill)
                local knob = XC.comet(mTrack, Color3.fromRGB(10, 132, 255))
                local tl = label(music, { Font = FONT, TextSize = 11, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(17, 92), Size = UDim2.fromOffset(60, 14), Text = "0:00" })
                local tr = label(music, { Font = FONT, TextSize = 11, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Right, Position = UDim2.fromOffset(263, 92), Size = UDim2.fromOffset(60, 14), Text = "0:00" })
                local function circleBtn(cx, d, color, alpha)
                        local b = new("TextButton", {
                                BackgroundColor3 = color, BackgroundTransparency = alpha, Text = "", AutoButtonColor = false, AnchorPoint = V2(0.5, 0.5),
                                Position = UDim2.fromOffset(cx, 122), Size = UDim2.fromOffset(d, d), ZIndex = 6, Parent = music,
                        })
                        corner(b)
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.88)
                        XC.glass(b)
                        return b
                end
                local function sym(parent, text, size, col)
                        return label(parent, { Font = FONTB, TextSize = size, TextColor3 = col, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = text, ZIndex = 7 })
                end
                local prevB = circleBtn(108, 40, Color3.fromRGB(60, 48, 32), 0.15)
                local playB = circleBtn(170, 52, WHITE, 0)
                local nextB = circleBtn(231, 40, Color3.fromRGB(60, 48, 32), 0.15)
                sym(prevB, "|<", 14, WHITE)
                sym(nextB, ">|", 14, WHITE)
                local playSym = sym(playB, ">", 22, C.Black)
                local pauseSym = glyph(playB, "pause", 20, C.Black, Creator)
                pauseSym.ZIndex = 7
                local function md()
                        return lives.media and lives.media.data or nil
                end
                playB.Activated:Connect(function()
                        touch()
                        local dd = md()
                        if not dd then return end
                        dd.Playing = not dd.Playing
                        if dd.OnPlay then task.spawn(pcall, dd.OnPlay, dd.Playing) end
                end)
                prevB.Activated:Connect(function() touch() local dd = md() if dd and dd.OnPrev then task.spawn(pcall, dd.OnPrev) end end)
                nextB.Activated:Connect(function() touch() local dd = md() if dd and dd.OnNext then task.spawn(pcall, dd.OnNext) end end)
                local tabsM = addTabs(music)
                local timer = newPage("timer", Color3.fromRGB(56, 56, 61), Color3.fromRGB(53, 39, 21), Color3.fromRGB(84, 54, 7))
                fluxFor("timer", timer, {
                        { 440, 70, -22, 80, 30, Color3.fromRGB(255, 170, 60), Color3.fromRGB(255, 90, 120), 0.5, { 22, 10 } },
                        { 420, 80, 20, 270, 120, Color3.fromRGB(255, 120, 80), Color3.fromRGB(200, 80, 200), 0.56, { -20, -8 } },
                }, Color3.fromRGB(255, 150, 80), 300, 10)
                label(timer, { Font = FONTB, TextSize = 12, TextColor3 = ORANGE, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(22, 16), Size = UDim2.fromOffset(100, 16), Text = "Timer" })
                local tBig = label(timer, { Font = FONTB, TextSize = 48, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(300, 60), Text = "0:00" })
                glassText(tBig, Color3.fromRGB(255, 224, 190))
                local tTrack = frame({ BackgroundColor3 = Color3.fromRGB(93, 79, 59), Position = UDim2.fromOffset(18, 84), Size = UDim2.fromOffset(304, 8), Parent = timer })
                corner(tTrack)
                local tFill = frame({ BackgroundColor3 = ORANGE, Size = UDim2.fromScale(1, 1), Parent = tTrack })
                corner(tFill)
                local tStar = XC.comet(tTrack, ORANGE)
                local stopB = mkBtn(timer, 18, 100, 148, 36, RED, "Stop timer", 15)
                local addB = mkBtn(timer, 174, 100, 148, 36, Color3.fromRGB(98, 76, 44), "+30s", 15)
                stopB.Activated:Connect(function() touch() local c = ctl() if c and c.TimerStop then c.TimerStop() end end)
                addB.Activated:Connect(function() touch() local c = ctl() if c and c.TimerAdd then c.TimerAdd(30) end end)
                local tabsT = addTabs(timer)
                local watch = newPage("watch", Color3.fromRGB(56, 56, 60), Color3.fromRGB(43, 28, 55), Color3.fromRGB(64, 31, 82))
                fluxFor("watch", watch, {
                        { 440, 70, -22, 80, 30, Color3.fromRGB(170, 90, 255), Color3.fromRGB(255, 100, 200), 0.5, { 22, 10 } },
                        { 420, 80, 20, 270, 120, Color3.fromRGB(110, 120, 255), Color3.fromRGB(220, 100, 255), 0.56, { -20, -8 } },
                }, Color3.fromRGB(200, 110, 255), 300, 10)
                label(watch, { Font = FONTB, TextSize = 12, TextColor3 = PURPLE, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(22, 16), Size = UDim2.fromOffset(120, 16), Text = "Stopwatch" })
                local wBig = label(watch, { Font = FONTB, TextSize = 44, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(310, 54), Text = "00:00.00" })
                glassText(wBig, Color3.fromRGB(226, 205, 255))
                local lapL = label(watch, { Font = FONT, TextSize = 12, TextColor3 = SUB, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(22, 74), Size = UDim2.fromOffset(300, 16), Text = "" })
                local pauseB = mkBtn(watch, 18, 96, 96, 36, PURPLE, "Start", 15)
                local lapB = mkBtn(watch, 122, 96, 96, 36, Color3.fromRGB(80, 59, 91), "Lap", 15)
                local resetB = mkBtn(watch, 226, 96, 96, 36, Color3.fromRGB(80, 59, 91), "Reset", 15)
                pauseB.Activated:Connect(function() touch() local c = ctl() if c and c.WatchToggle then c.WatchToggle() end end)
                lapB.Activated:Connect(function() touch() local c = ctl() if c and c.WatchLap then c.WatchLap() end end)
                resetB.Activated:Connect(function() touch() local c = ctl() if c and c.WatchReset then c.WatchReset() end end)
                local tabsW = addTabs(watch)
                local crossPg = newPage("cross", Color3.fromRGB(60, 60, 64), Color3.fromRGB(60, 56, 54), Color3.fromRGB(10, 50, 100))
                grabber(crossPg)
                v.cross = XC.mountCard(crossPg, v.pages.cross.bgf:FindFirstChildOfClass("UIGradient")) or {}
                fluxFor("cross", crossPg, {
                        { 440, 70, -22, 90, 36, Color3.fromRGB(255, 110, 214), Color3.fromRGB(150, 92, 255), 0.5, { 22, 10 } },
                        { 420, 80, 20, 260, 128, Color3.fromRGB(92, 160, 255), Color3.fromRGB(190, 110, 255), 0.55, { -20, -8 } },
                        { 340, 56, -8, 190, 100, Color3.fromRGB(255, 170, 230), Color3.fromRGB(120, 100, 255), 0.66, nil },
                }, Color3.fromRGB(255, 140, 210), 300, 12)
                v.cross.flux = (function()
                        local gs = {}
                        for _, ch in ipairs(v.pages.cross.bgf:GetChildren()) do
                                if ch.Name == "WAFlux" then
                                        local g = ch:FindFirstChildOfClass("UIGradient")
                                        if g then
                                                gs[#gs + 1] = g
                                        end
                                end
                        end
                        local hv = Instance.new("NumberValue")
                        hv.Value = 0.78
                        local function col(h, dh, sat, val)
                                return Color3.fromHSV((h + dh) % 1, sat, val)
                        end
                        local function apply(h)
                                if gs[1] then gs[1].Color = ColorSequence.new(col(h, 0, 0.7, 1), col(h, 0.12, 0.65, 1)) end
                                if gs[2] then gs[2].Color = ColorSequence.new(col(h, 0.5, 0.6, 1), col(h, 0.62, 0.65, 1)) end
                                if gs[3] then gs[3].Color = ColorSequence.new(col(h, 0.08, 0.5, 1), col(h, -0.1, 0.6, 1)) end
                                if gs[4] then gs[4].Color = ColorSequence.new(col(h, -0.04, 0.7, 1)) end
                        end
                        hv.Changed:Connect(apply)
                        apply(hv.Value)
                        return function(c)
                                local th = c:ToHSV()
                                local cur = hv.Value % 1
                                local delta = ((th - cur + 0.5) % 1) - 0.5
                                TweenService:Create(hv, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Value = hv.Value + delta }):Play()
                        end
                end)()
                local tabsC = addTabs(crossPg)
                -- [QM-GL] P76 liquid glass boncuti (Sheen/Caustic/Rim) + flux cho music/timer/watch/cross | nguon: boncuti Glass.Skin | gan tai: truoc pageTransitionToken
                do
                        local fxg = _G.FARMX
                        if not (fxg and fxg.Enable and fxg.Enable.PageGlass == false) then
                                v.fluxT = v.fluxT or {}
                                local function glassFor(name, accent)
                                        local pg = v.pages[name]
                                        local host = pg and pg.bgf
                                        if not host or not (Creator and Creator.LGApply) then
                                                return
                                        end
                                        Creator.LGApply(host, { corner = UD(0, SPEC.Card.R), touch = false, always = true })
                                end
                                pcall(glassFor, "music", Color3.fromRGB(255, 176, 80))
                                pcall(glassFor, "timer", Color3.fromRGB(255, 150, 80))
                                pcall(glassFor, "watch", Color3.fromRGB(200, 120, 255))
                                pcall(glassFor, "cross", Color3.fromRGB(120, 180, 255))
                        end
                end
                local pageTransitionToken = 0
                local pageTabs = { home = tabsH, music = tabsM, cross = tabsC, timer = tabsT, watch = tabsW }
                local function activatePageTabs(name)
                        for pageName, tabs in pairs(pageTabs) do
                                tabs.SetActive(pageName == name)
                        end
                end
                function v.Go(name, instant)
                        local newp = v.pages[name]
                        if not newp then
                                return
                        end
                        if v.page == name then
                                local currentPage = v.pages[name]
                                if currentPage then
                                        currentPage.frame.Visible = true
                                        if currentPage.frame.GroupTransparency > 0.02 then
                                                tw(currentPage.frame, 0.14, { GroupTransparency = 0 }, QUAD, EOUT)
                                        end
                                        currentPage.frame.Position = UDim2.fromScale(0.5, 0.5)
                                end
                                activatePageTabs(name)
                                return
                        end
                        pageTransitionToken = pageTransitionToken + 1
                        local thisTransition = pageTransitionToken
                        local oldName = v.page
                        local oldp = oldName and v.pages[oldName]
                        local way = oldName and ((idxOf(name) >= idxOf(oldName)) and 1 or -1) or 1
                        activatePageTabs(name)
                        v.page = name
                        if currentView == v then
                                setSize(SPEC.Card.W, pageH(name), SPEC.Card.R)
                        end
                        for pageName, pageData in pairs(v.pages) do
                                if pageName ~= name and pageName ~= oldName and pageData.frame.Visible then
                                        pageData.frame.Visible = false
                                        pageData.frame.GroupTransparency = 1
                                        pageData.frame.Position = UDim2.fromScale(0.5, 0.5)
                                end
                        end
                        if oldp then
                                tw(oldp.frame, 0.16, { GroupTransparency = 1, Position = UDim2.new(0.5, -way * 20, 0.5, 0) }, QUAD, EIN)
                                task.delay(0.18, function()
                                        if pageTransitionToken == thisTransition and v.page ~= oldName then
                                                oldp.frame.Visible = false
                                                oldp.frame.GroupTransparency = 1
                                                oldp.frame.Position = UDim2.fromScale(0.5, 0.5)
                                        end
                                end)
                        end
                        newp.frame.Visible = true
                        if instant or not oldp then
                                newp.frame.Position = UDim2.fromScale(0.5, 0.5)
                                newp.frame.GroupTransparency = 0
                        else
                                newp.frame.Position = UDim2.new(0.5, way * 28, 0.5, 0)
                                newp.frame.GroupTransparency = 1
                                tw(newp.frame, 0.34, { GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5) }, Enum.EasingStyle.Quint, EOUT)
                        end
                        if pageTabs[name] then
                                -- [QM-NAV] P76 timer/stopwatch nam trong Overview (thanh Overview/Music/AI luon hien)
                                local eff = (name == "timer" or name == "watch") and "home" or name
                                for _, tb in pairs(pageTabs) do
                                        tabLayout(tb)
                                end
                                activatePageTabs(name)
                                tabSet(pageTabs[name], eff)
                                local px = UDim2.fromOffset(3 + 58 * (eff == "music" and 1 or (eff == "cross" and 2 or 0)), 3)
                                for _, tb in pairs(pageTabs) do
                                        tb.sel.Position = px
                                end
                        end
                        if v.fluxT then
                                for pn, list in pairs(v.fluxT) do
                                        for _, t in ipairs(list) do
                                                if pn == name then t:Play() else t:Pause() end
                                        end
                                end
                        end
                        if name == "cross" then
                                XC.cardShow(v.cross, function() return v.page == "cross" and not destroyed end)
                        else
                                XC.cardHide()
                        end
                        if name == "home" then
                                for i, sec in ipairs({ hTop, hMid, hBot }) do
                                        sec.GroupTransparency = 1
                                        task.delay(0.04 * (i - 1) + 0.05, function()
                                                if not destroyed and v.page == "home" then
                                                        tw(sec, 0.25, { GroupTransparency = 0 })
                                                end
                                        end)
                                end
                        else
                                for _, sec in ipairs({ hTop, hMid, hBot }) do
                                        sec.GroupTransparency = 0
                                end
                        end
                        v.UpdateDots()
                        -- [QM-FIX] P83e: sau khi chuyen trang, dua moi thu ve trang thai cuoi (tween bi huy khi keo qua lai nhanh)
                        task.delay(0.45, function()
                                if destroyed or pageTransitionToken ~= thisTransition or v.page ~= name then
                                        return
                                end
                                for pn, pd in pairs(v.pages) do
                                        if pn == name then
                                                pd.frame.Visible = true
                                                if pd.frame.GroupTransparency > 0.02 then
                                                        pd.frame.GroupTransparency = 0
                                                end
                                                pd.frame.Position = UDim2.fromScale(0.5, 0.5)
                                        elseif pd.frame.Visible then
                                                pd.frame.Visible = false
                                                pd.frame.GroupTransparency = 1
                                        end
                                end
                                if name == "home" then
                                        for _, sec in ipairs({ hTop, hMid, hBot }) do
                                                if sec.GroupTransparency > 0.02 then
                                                        sec.GroupTransparency = 0
                                                end
                                        end
                                end
                                if currentView == v then
                                        setSize(SPEC.Card.W, pageH(name), SPEC.Card.R)
                                end
                                local eff = (name == "timer" or name == "watch") and "home" or name
                                local px = UDim2.fromOffset(3 + 58 * (eff == "music" and 1 or (eff == "cross" and 2 or 0)), 3)
                                for _, tb in pairs(pageTabs) do
                                        tb.sel.Position = px
                                end
                        end)
                end
                function v.Open(page)
                        page = v.pages[page] and page or "home"
                        pageTransitionToken = pageTransitionToken + 1
                        for _, p in pairs(v.pages) do
                                p.frame.Visible = false
                                p.frame.GroupTransparency = 1
                                p.frame.Position = UDim2.fromScale(0.5, 0.5)
                        end
                        v.page = nil
                        v.Go(page, true)
                        present(v, SPEC.Card.W, pageH(page), SPEC.Card.R, {})
                end
                function v.activeKind()
                        local p = v.page
                        return p == "music" and "media" or (p == "timer" and "timer" or (p == "watch" and "stopwatch" or nil))
                end
                function v.Set() end
                function v.Smooth()
                        return v.page ~= nil
                end
                local accA, accF, accH, accW = 1, 1, 1, 1
                local accR, lastRB = 1, nil
                local function applyRainbow(c)
                        if lastRB and math.abs(lastRB.R - c.R) + math.abs(lastRB.G - c.G) + math.abs(lastRB.B - c.B) < 0.012 then
                                return
                        end
                        lastRB = c
                        local fg = v.fluxG and v.fluxG.music
                        local h, sat = c:ToHSV()
                        if fg then
                                for i, r in ipairs(fg.ribs) do
                                        r.g.Color = ColorSequence.new(Color3.fromHSV(h, math.clamp(sat * 0.8, 0, 1), 1), Color3.fromHSV((h + 0.05 * i) % 1, math.clamp(sat * 0.65, 0, 1), 1))
                                end
                                if fg.blob then fg.blob.BackgroundColor3 = c end
                        end
                        mFill.BackgroundColor3 = c
                        XC.cometColor(knob, c)
                        for i = 1, #eq do eq[i].BackgroundColor3 = c end
                end
                local fAcc, fN, fV, pingV = 0, 0, 60, 0
                local lastLaps, lastTxt = 0, {}
                local function setTxt(key, obj, text)
                        if lastTxt[key] ~= text then
                                lastTxt[key] = text
                                obj.Text = text
                        end
                end
                function v.Tick(dt)
                        fAcc, fN = fAcc + dt, fN + 1
                        if fAcc >= 0.5 then
                                fV, fAcc, fN = fN / fAcc, 0, 0
                        end
                        local pg = v.page
                        if not pg or destroyed then
                                return
                        end
                        local now = os.clock()
                        accA = accA + dt
                        if accA >= 0.25 then
                                accA = 0
                                if now - lastTouch > 20 and current and current.kind == "card" and not v.dragging then
                                        dismissJob(current)
                                        return
                                end
                                local ok = false
                                for _, n in ipairs(avail()) do
                                        if n == pg then
                                                ok = true
                                        end
                                end
                                if not ok then
                                        v.Go("home")
                                        return
                                end
                                v.UpdateDots()
                        end
                        if pg == "home" then
                                accH = accH + dt
                                if accH >= 0.5 then
                                        accH = 0
                                        setTxt("clock", clock, os.date("%H:%M"))
                                        setTxt("date", dateL, os.date("%d/%m/%Y"))
                                        local fv = math.floor(fV + 0.5)
                                        setTxt("fps", fpsT, fv .. " FPS")
                                        fpsDot.BackgroundColor3 = fv >= 55 and C.Green or (fv >= 30 and C.StYellow or C.Red)
                                        pcall(function()
                                                pingV = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
                                        end)
                                        setTxt("ping", pingT, pingV .. " ms")
                                        pingDot.BackgroundColor3 = pingV < 100 and C.Green or (pingV < 200 and C.StYellow or C.Red)
                                        tiles[1].sub.Text = windowOpen and "Open" or "Closed"
                                        tWin.BackgroundColor3 = windowOpen and Color3.fromRGB(25, 135, 243) or Color3.fromRGB(60, 67, 77)
                                        local c = ctl()
                                        local ta, wa, ma = actOf("timer"), actOf("stopwatch"), actOf("media")
                                        tiles[2].sub.Text = ta and ta.text or string.format("%d:00", c and c.minutes or 5)
                                        tiles[3].sub.Text = wa and wa.text or "0:00"
                                        tiles[4].sub.Text = ma and ((md() and md().Playing) and "Playing" or "Paused") or "Stopped"
                                end
                        elseif pg == "music" then
                                accR = accR + dt
                                if accR >= 0.1 then
                                        accR = 0
                                        local fxr = _G.FARMX
                                        if not (fxr and fxr.Enable and fxr.Enable.IslandMusicRainbow == false) then
                                                applyRainbow(rainbowAt(now, 10, 2))
                                        end
                                end
                                local d = md()
                                local playing = d and d.Playing == true
                                for i = 1, 5 do
                                        eq[i].Size = UDim2.fromOffset(3, playing and (4 + math.abs(math.sin(now * 6 + i * 0.9)) * 10) or 3)
                                end
                                playSym.Visible = not playing
                                pauseSym.Visible = playing
                                accF = accF + dt
                                if accF >= 0.1 and d then
                                        accF = 0
                                        setTxt("title", mTitle, tostring(d.Title or "Not Playing"))
                                        setTxt("artist", mArtist, tostring(d.Artist or ""))
                                        local has = false
                                        if d.Cover ~= lastTxt.coverKey then
                                                lastTxt.coverKey = d.Cover
                                                has = applyIcon(cimg, d.Cover, Creator) == true
                                                cimg.Visible, note.Visible = has, not has
                                        end
                                        local pos, len = d.Position, d.Length
                                        if type(d.Progress) == "function" then
                                                local okP, p1, l1 = pcall(d.Progress)
                                                if okP then
                                                        pos, len = p1, l1
                                                end
                                        end
                                        if pos and len and len > 0 then
                                                local r = math.clamp(pos / len, 0, 1)
                                                mFill.Size = UDim2.fromScale(r, 1)
                                                knob.Position = U2(r, 0, 0.5, 0)
                                                setTxt("tl", tl, fmt(pos))
                                                setTxt("tr", tr, "-" .. fmt(len - pos))
                                        end
                                end
                        elseif pg == "timer" then
                                local a = actOf("timer")
                                if a then
                                        setTxt("tbig", tBig, a.text or "0:00")
                                        tFill.Size = UDim2.fromScale(math.clamp(a.ring or 0, 0, 1), 1)
                                        tStar.Position = U2(math.clamp(a.ring or 0, 0, 1), 0, 0.5, 0)
                                end
                        elseif pg == "watch" then
                                accW = accW + dt
                                if accW >= 0.05 then
                                        accW = 0
                                        local c = ctl()
                                        if c and c.WatchElapsed then
                                                local e = c.WatchElapsed()
                                                local cs = math.floor(e * 100) % 100
                                                setTxt("wbig", wBig, string.format("%02d:%02d.%02d", math.floor(e / 60), math.floor(e) % 60, cs))
                                                setTxt("pause", pauseB, (c.Watch.state == "run") and "Pause" or "Start")
                                                local laps = c.Watch.laps or {}
                                                if #laps ~= lastLaps then
                                                        lastLaps = #laps
                                                        lapL.Text = laps[1] and string.format("Lap %d  %s", #laps, fmt(laps[1])) or ""
                                                        lapL.Position, lapL.TextTransparency = UDim2.fromOffset(22, 76), 1
                                                        tw(lapL, 0.2, { Position = UDim2.fromOffset(22, 84), TextTransparency = 0 })
                                                end
                                        end
                                end
                        end
                end
                local PAGE_TINT = {
                        home = { Color3.fromRGB(60, 60, 64), 0.0 },
                        music = { Color3.fromRGB(10, 132, 255), 0.06 },
                        timer = { Color3.fromRGB(255, 159, 10), 0.06 },
                        watch = { Color3.fromRGB(191, 90, 242), 0.06 },
                }
                for name, pg in pairs(v.pages) do
                        local tint = frame({
                                Name = "Tint_" .. name, BackgroundColor3 = WHITE, BackgroundTransparency = 1,
                                Size = UDim2.fromScale(1, 1), ZIndex = 1, Parent = pg.frame,
                        })
                        corner(tint, SPEC.Card.R)
                        new("UIGradient", {
                                Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.4),
                                        NumberSequenceKeypoint.new(1, 1),
                                }), Rotation = 90, Parent = tint,
                        })
                        pg.tint = tint
                        navBar(pg.frame, SPEC.Card.W, pageH(name), true)
                end
                local function applyOverlay(name)
                        local f = _G.FARMX
                        if f and f.Enable and f.Enable.DimOverlay == false then return end
                        local pg = v.pages[name]
                        if not pg or not pg.tint then return end
                        local spec = PAGE_TINT[name]
                        if not spec then
                                tw(pg.tint, 0.35, { BackgroundTransparency = 1 })
                                return
                        end
                        pg.tint.BackgroundColor3 = spec[1]
                        tw(pg.tint, 0.35, { BackgroundTransparency = spec[2] })
                end
                v.ApplyOverlay = applyOverlay
                local swipeStartX, swipeStartY, swipeActive = nil, nil, false
                local function swipeBegin(i)
                        local f = _G.FARMX
                        if f and f.Enable and f.Enable.DimSwipe == false then return end
                        if currentView ~= v then return end
                        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
                                swipeStartX, swipeStartY, swipeActive = i.Position.X, i.Position.Y, true
                        end
                end
                local function swipeEnd(i)
                        if not swipeActive then return end
                        swipeActive = false
                        if currentView ~= v then return end
                        local dx = i.Position.X - (swipeStartX or 0)
                        local dy = i.Position.Y - (swipeStartY or 0)
                        if math.abs(dx) < 44 or math.abs(dx) < math.abs(dy) * 1.5 then return end
                        local a = avail()
                        local cur = v.page
                        local curIdx = idxOf(cur or "home")
                        local newIdx
                        if dx < 0 then
                                newIdx = math.min(curIdx + 1, #a)
                        else
                                newIdx = math.max(curIdx - 1, 1)
                        end
                        if newIdx ~= curIdx and a[newIdx] then
                                touch()
                                v.Go(a[newIdx])
                        end
                end
                hit.InputBegan:Connect(swipeBegin)
                hit.InputEnded:Connect(swipeEnd)
                hitPad.InputBegan:Connect(swipeBegin)
                hitPad.InputEnded:Connect(swipeEnd)
                local seekHit = new("TextButton", {
                        Name = "SeekHit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                        AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromOffset(153, 82.5), Size = UDim2.fromOffset(320, 28),
                        ZIndex = 8, Parent = music, Active = false, Visible = true,
                })
                local function seekGate()
                        local f = _G.FARMX
                        return not (f and f.Enable and f.Enable.DimSeek == false)
                end
                seekHit.Activated:Connect(function()
                        if not seekGate() then return end
                        local dd = md()
                        if not dd then return end
                        local len = dd.Length
                        if (not len or len <= 0) and type(dd.Progress) == "function" then
                                local ok, _, l = pcall(dd.Progress)
                                if ok then len = l end
                        end
                        if not len or len <= 0 then return end
                        local ap = seekHit.AbsolutePosition
                        local as = seekHit.AbsoluteSize
                        local mp = UserInputService:GetMouseLocation()
                        local alpha = math.clamp((mp.X - ap.X) / as.X, 0, 1)
                        if dd.OnSeek then
                                task.spawn(pcall, dd.OnSeek, alpha)
                        end
                        mFill.Size = UDim2.fromScale(alpha, 1)
                        knob.Position = U2(alpha, 0, 0.5, 0)
                        setTxt("tl", tl, fmt(alpha * len))
                        setTxt("tr", tr, "-" .. fmt(len - alpha * len))
                end)
                for name, pg in pairs(v.pages) do
                        local shine = frame({
                                Name = "Shine_" .. name, BackgroundColor3 = WHITE, BackgroundTransparency = 0.85,
                                Size = UDim2.fromScale(1, 1), ZIndex = 9, Visible = false, Parent = pg.frame,
                        })
                        corner(shine, SPEC.Card.R)
                        local shineGrad = new("UIGradient", {
                                Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(0.4, 1),
                                        NumberSequenceKeypoint.new(0.5, 0.5),
                                        NumberSequenceKeypoint.new(0.6, 1),
                                        NumberSequenceKeypoint.new(1, 1),
                                }),
                                Rotation = 20, Offset = V2(-1, 0), Parent = shine,
                        })
                        pg.shine = shine
                        pg.shineGrad = shineGrad
                end
                local shineOn = false
                local function startShine()
                        local f = _G.FARMX
                        if f and f.Enable and f.Enable.DimShine == false then return end
                        if shineOn then return end
                        shineOn = true
                        for _, pg in pairs(v.pages) do
                                if pg.shine then pg.shine.Visible = true end
                        end
                        task.spawn(function()
                                while shineOn and not destroyed do
                                        local phase = (os.clock() % 7) / 3.5
                                        local off = phase < 1 and (2 * phase - 1) or -1
                                        for _, pg in pairs(v.pages) do
                                                if pg.shineGrad then pg.shineGrad.Offset = V2(off, 0) end
                                        end
                                        task.wait(0.05)
                                end
                        end)
                end
                local function stopShine()
                        shineOn = false
                        for _, pg in pairs(v.pages) do
                                if pg.shine then pg.shine.Visible = false end
                        end
                end
                v.StartShine = startShine
                v.StopShine = stopShine
                local rawGo = v.Go
                v.Go = function(name, instant)
                        rawGo(name, instant)
                        applyOverlay(name)
                        if name == "music" then
                                startShine()
                        else
                                stopShine()
                        end
                end
                local rawOpen = v.Open
                v.Open = function(page)
                        rawOpen(page)
                        applyOverlay(page)
                        if page == "music" then startShine() else stopShine() end
                end
                return v
        end
        function goIdle()
                current = nil
                if destroyed then
                        return
                end
                if live then
                        showLive()
                        return
                end
                local v = getView("idle", buildIdle)
                present(v, SPEC.Idle.W, SPEC.Idle.H, SPEC.Idle.R, { compact = true })
        end
        function showLive()
                local v
                local W = SPEC.Idle.W
                if live.kind == "media" then
                        v = getView("live", buildLive)
                elseif live.kind == "timer" then
                        v, W = getView("timerpill", function() return buildActPill("timer") end), SPEC.TimerPill.W
                elseif live.kind == "stopwatch" then
                        v, W = getView("watchpill", function() return buildActPill("stopwatch") end), SPEC.TimerPill.W
                else
                        v = getView("track", buildTrack)
                end
                v.Set()
                present(v, W, SPEC.PillH, SPEC.Idle.R, { compact = true })
        end
        function runJob(job)
                if destroyed then
                        return
                end
                current = job
                job.token = (job.token or 0) + 1
                local tok = job.token
                job.start(job)
                touch()
                if job.dur then
                        task.delay(job.dur, function()
                                if not destroyed and current == job and job.token == tok then
                                        dismissJob(job)
                                end
                        end)
                end
        end
        function dismissJob(job)
                if current ~= job then
                        removeQueued(job)
                        return
                end
                current = nil
                if job.onEnd then
                        pcall(job.onEnd)
                end
                local nxt = table.remove(queue, 1)
                if nxt then
                        task.delay(0.12, function()
                                if destroyed then
                                        return
                                end
                                if current then
                                        table.insert(queue, 1, nxt)
                                else
                                        runJob(nxt)
                                end
                        end)
                else
                        goIdle()
                end
        end
        local function enqueue(job)
                if current then
                        if (job.urgent or job.isDot) and current.kind == "cross" and XC.pause and XC.pause(job) then
                                runJob(job)
                                return job
                        end
                        if job.urgent and (current.isLive or current.kind == "pill" or current.kind == "wide") then
                                current = nil
                                runJob(job)
                        elseif current.sticky and not current.hold and not job.sticky then
                                table.insert(queue, 1, current)
                                current = nil
                                runJob(job)
                        else
                                table.insert(queue, job)
                        end
                        return job
                end
                runJob(job)
                return job
        end
        local function pillJob(data, dur)
                local job = { kind = "pill", data = data, dur = dur }
                job.start = function(j)
                        local v = getView("pill", buildPill)
                        local W = v.Set(j.data)
                        j.view = v
                        local Hh = v.H or SPEC.PillH
                        present(v, W, Hh, Hh > SPEC.PillH and 22 or SPEC.Idle.R, { compact = W <= 300 })
                        if j.data and j.data.Dot ~= nil and v.Play then
                                v.Badge(#queue)
                                v.Play(j.dur)
                        end
                end
                return job
        end
        local function wideJob(data, dur)
                local job = { kind = "wide", data = data, dur = dur }
                job.start = function(j)
                        local v = getView("wide", buildWide)
                        v.Set(j.data)
                        present(v, SPEC.Wide.W, SPEC.Wide.H, SPEC.Wide.R, {})
                end
                return job
        end
        local function liveJob(lv, intro, dur)
                local job = {
                        kind = "live", isLive = true, live = lv, data = lv.data,
                        dur = intro and (dur or cfg.LiveIntro) or nil,
                        hold = not intro, sticky = not intro, autoCollapse = not intro,
                }
                job.start = function(j)
                        if DIM.On and DIM.Cards and (lv.kind == "media" or lv.kind == "timer" or lv.kind == "stopwatch") then
                                local cv = getView("card", buildCard)
                                j.view = cv
                                cv.Open(lv.kind == "media" and "music" or (lv.kind == "timer" and "timer" or "watch"))
                                return
                        end
                        local v, spec
                        if lv.kind == "track" then
                                v, spec = getView("wide", buildWide), SPEC.Wide
                        elseif lv.kind == "farm" then
                                v, spec = getView("task", buildTask), SPEC.Task
                        else
                                v, spec = getView("media", buildMedia), SPEC.Large
                        end
                        v.Set(lv.data)
                        if v.Restart then v.Restart() end
                        j.view = v
                        present(v, spec.W, spec.H, spec.R, {})
                end
                return job
        end
        local function expandLive(sec)
                if not live or current then
                        return
                end
                local job = liveJob(live, true, sec)
                if not sec then
                        job.dur, job.hold, job.sticky, job.autoCollapse = nil, true, true, true
                end
                enqueue(job)
        end
        local function refreshLive(lv)
                pickLive()
                if current and current.live == lv then
                        if current.view and current.view.Set then
                                current.view.Set(lv.data)
                        end
                elseif not current and live == lv then
                        showLive()
                end
        end
        local function removeLive(lv)
                if lives[lv.kind] == lv then
                        lives[lv.kind] = nil
                end
                pickLive()
                if current and current.live == lv then
                        dismissJob(current)
                elseif not current then
                        goIdle()
                end
        end
        local function openPanel()
                if current and current.kind == "panel" then
                        return
                end
                local job = { kind = "panel", sticky = true, hold = true }
                job.start = function()
                        local v = getView("panel", buildPanel)
                        present(v, SPEC.Panel.W, SPEC.Panel.H, SPEC.Panel.R, {})
                end
                if current then
                        table.insert(queue, 1, current)
                        current = nil
                end
                runJob(job)
                return job
        end
        local function cardJob(page)
                local job = { kind = "card", page = page, sticky = true, hold = true }
                job.start = function(j)
                        local cv = getView("card", buildCard)
                        j.view = cv
                        cv.Open(page)
                end
                return job
        end
        local function openOverview(page)
                page = page or "home"
                if current and current.kind == "card" then
                        if current.view then
                                current.view.Go(page)
                        end
                        return
                end
                local job = cardJob(page)
                if current then
                        table.insert(queue, 1, current)
                        current = nil
                end
                runJob(job)
        end
        do
                local function hook()
                        return Island.CrossHook
                end
                local function enabled()
                        local h = hook()
                        if not (h and h.Enabled) then
                                return false
                        end
                        local ok, r = pcall(h.Enabled)
                        return ok and r == true
                end
                local function accent()
                        local h = hook()
                        local ok, c = pcall(function()
                                return h and h.Accent and h.Accent()
                        end)
                        if ok and typeof(c) == "Color3" then
                                return c
                        end
                        return C.Blue
                end
                local function prefix(source, count)
                        local n = utf8.len(source)
                        if not n then
                                return string.sub(source, 1, count)
                        end
                        if count >= n then
                                return source
                        end
                        if count <= 0 then
                                return ""
                        end
                        return string.sub(source, 1, utf8.offset(source, count + 1) - 1)
                end
                XC.st = "S0"
                XC.touched = 0
                XC.loops = {}
                XC.typeTok = {}
                XC.log = {}
                function XC.mark()
                        local l = XC.log
                        l[#l + 1] = { os.clock(), XC.st }
                        if #l > 40 then
                                table.remove(l, 1)
                        end
                end
                XC.on = enabled
                XC.accent = accent
                function XC.glass(b)
                        local cvg = tonumber(((_G.FARMX and _G.FARMX.Cfg) or {}).IslandGlass)
                        if cvg == 0 or b:GetAttribute("WAIsGlass") then
                                return
                        end
                        b:SetAttribute("WAIsGlass", true)
                        local cr = b:FindFirstChildOfClass("UICorner")
                        if Creator and Creator.LGApply then
                                pcall(Creator.LGApply, b, { rad = cr and cr.CornerRadius.Offset or 12, corner = cr and cr.CornerRadius or nil, always = true })
                        end
                end
                function XC.comet(track, color)
                        local clip = frame({
                                Name = "WAStarClip", BackgroundTransparency = 1, ClipsDescendants = true,
                                AnchorPoint = track.AnchorPoint, Position = UDim2.new(track.Position.X.Scale, track.Position.X.Offset, track.Position.Y.Scale, track.Position.Y.Offset - (track.AnchorPoint.Y == 0 and 6 or 0)),
                                Size = UDim2.new(track.Size.X.Scale, track.Size.X.Offset, track.Size.Y.Scale, track.Size.Y.Offset + 12), ZIndex = 3, Parent = track.Parent,
                        })
                        clip.Active = false
                        local th = math.max(3, track.Size.Y.Offset)
                        local col = color or Color3.fromRGB(10, 132, 255)
                        local tail = frame({
                                Name = "WAStar", BackgroundColor3 = Color3.new(1, 1, 1), AnchorPoint = V2(1, 0.5), Position = UDim2.new(0, 0, 0.5, 0),
                                Size = UDim2.new(0, 34, 0, th), ZIndex = 4, Parent = clip,
                        })
                        corner(tail)
                        new("UIGradient", {
                                Name = "WAGlowG",
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.5), NumberSequenceKeypoint.new(1, 0) }),
                                Color = ColorSequence.new(col, col:Lerp(Color3.new(1, 1, 1), 0.78)), Parent = tail,
                        })
                        local bloom = frame({
                                Name = "Bloom", BackgroundColor3 = col, BackgroundTransparency = 0.6, AnchorPoint = V2(1, 0.5),
                                Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(1, 8, 0, th + 8), ZIndex = 3, Parent = tail,
                        })
                        bloom.Active = false
                        corner(bloom)
                        new("UIGradient", {
                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.15) }), Parent = bloom,
                        })
                        pcall(function()
                                TweenService:Create(bloom, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.88 }):Play()
                        end)
                        -- [QM-GL] P77 dom sang nho nhap nhay o khuc dang sang (kieu Color OS 17)
                        pcall(function()
                                local fxs = _G.FARMX
                                if fxs and fxs.Enable and fxs.Enable.BarSparks == false then
                                        return
                                end
                                for i = 1, 5 do
                                        local sz = (i % 2 == 0) and 2 or 3
                                        local yy = ((i % 3) - 1) * (th * 0.35)
                                        local sp = frame({
                                                Name = "WASpark", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5),
                                                Position = UDim2.new(0, 4 + (i - 1) * 7, 0.5, yy), Size = UDim2.fromOffset(sz, sz), ZIndex = 5, Parent = tail,
                                        })
                                        sp.Active = false
                                        corner(sp)
                                        TweenService:Create(sp, TweenInfo.new(0.55 + i * 0.13, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, i * 0.11), { BackgroundTransparency = 0.05, Position = UDim2.new(0, 7 + (i - 1) * 7, 0.5, yy - 2) }):Play()
                                end
                        end)
                        return tail
                end
                function XC.cometColor(tail, color)
                        if not tail or typeof(color) ~= "Color3" then
                                return
                        end
                        local g = tail:FindFirstChild("WAGlowG")
                        if g then
                                g.Color = ColorSequence.new(color, color:Lerp(Color3.new(1, 1, 1), 0.78))
                        end
                        local b = tail:FindFirstChild("Bloom")
                        if b then
                                b.BackgroundColor3 = color
                        end
                end
                function XC.glassBtn(b)
                        if not b or b:GetAttribute("WAGlassBtn") then
                                return
                        end
                        b:SetAttribute("WAGlassBtn", true)
                        pcall(XC.glass, b)
                        local sc = new("UIScale", { Scale = 1, Parent = b })
                        pressFx(b, sc, 0.94)
                end
                -- [QM-LX] P84 Longxgen (Cross boncuti) gan vao island
                -- [LX] P84 giao dien Longxgen trong island: mat lanh/chan doi + khung chat + shell + pill shell (bo cuc tu Cross cua boncuti)
                local function LXO()
                    local h = Island.CrossHook
                    return h and h.Longxgen or nil
                end
                local LXCOL = { cmd = "#9fc4ff", ok = "#7ee2a0", err = "#ff7a7a", dim = "#7d8190", out = "#e6e8f0", warn = "#0a84ff" }
                local function lxEsc(s)
                    s = string.gsub(tostring(s), "&", "&amp;")
                    s = string.gsub(s, "<", "&lt;")
                    return (string.gsub(s, ">", "&gt;"))
                end
                local MOODP = {
                    deadpan = { lid = 0.44, bl = -6, br = 6, mw = 13, mr = 0, my = 39, pdx = 0.0, pdy = 0.15 },
                    cold = { lid = 0.36, bl = -11, br = 11, mw = 12, mr = 0, my = 39, pdx = 0.0, pdy = 0.0 },
                    bored = { lid = 0.58, bl = 5, br = -5, mw = 9, mr = -5, my = 40, pdx = 0.0, pdy = 0.4 },
                    listen = { lid = 0.12, bl = -2, br = 2, mw = 8, mr = 0, my = 39, pdx = 0.0, pdy = 0.25 },
                    think = { lid = 0.28, bl = -3, br = 6, mw = 7, mr = 4, my = 40, pdx = -0.55, pdy = -0.55 },
                    annoyed = { lid = 0.52, bl = -16, br = 16, mw = 14, mr = 0, my = 40, pdx = 0.25, pdy = 0.0 },
                    eyeroll = { lid = 0.30, bl = -4, br = 4, mw = 10, mr = -3, my = 40, pdx = 0.0, pdy = 0.0 },
                }
                local function lxBuildFace(parent, px, pos)
                    local k = px / 52
                    local bgc = Color3.fromRGB(16, 17, 24)
                    local f = frame({ Name = "LXFace", BackgroundColor3 = bgc, Position = pos, Size = UDim2.fromOffset(px, px), Parent = parent })
                    f.Active = false
                    corner(f, math.floor(px * 0.34))
                    local stroke = new("UIStroke", { Thickness = 1.3, Color = Color3.fromRGB(170, 200, 255), Transparency = 0.4, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = f })
                    local function eye(x)
                        local e = frame({
                            BackgroundColor3 = Color3.fromRGB(236, 240, 250), Position = UDim2.fromOffset(x * k, 16 * k),
                            Size = UDim2.fromOffset(11 * k, 14 * k), ClipsDescendants = true, Parent = f,
                        })
                        e.Active = false
                        corner(e, 5 * k)
                        local pu = frame({
                            BackgroundColor3 = Color3.fromRGB(14, 14, 20), AnchorPoint = V2(0.5, 0.5), Position = U2(0.5, 0, 0.5, 0),
                            Size = UDim2.fromOffset(6 * k, 6 * k), Parent = e,
                        })
                        corner(pu)
                        local lid = frame({ BackgroundColor3 = bgc, Size = U2(1, 0, 0, 0), ZIndex = 3, Parent = e })
                        return { e = e, pu = pu, lid = lid, h = 14 * k }
                    end
                    local function brow(cx)
                        local b = frame({
                            BackgroundColor3 = Color3.fromRGB(210, 218, 236), AnchorPoint = V2(0.5, 0.5),
                            Position = UDim2.fromOffset(cx * k, 10.5 * k), Size = UDim2.fromOffset(13 * k, math.max(2, 2 * k)), Parent = f,
                        })
                        corner(b)
                        return b
                    end
                    local mouth = frame({
                        BackgroundColor3 = Color3.fromRGB(210, 218, 236), AnchorPoint = V2(0.5, 0.5),
                        Position = UDim2.fromOffset(26 * k, 39 * k), Size = UDim2.fromOffset(13 * k, math.max(2, 2 * k)), Parent = f,
                    })
                    corner(mouth)
                    local face = {
                        f = f, stroke = stroke, k = k, L = eye(12), R = eye(29), bL = brow(17.5), bR = brow(34.5), mouth = mouth,
                        cur = { lid = 0.44, bl = -6, br = 6, mw = 13, mr = 0, my = 39, pdx = 0, pdy = 0.15 },
                        nextBlink = os.clock() + 2.5, blinkT = -1, rollT = -1, nextRoll = os.clock() + 14,
                    }
                    return face
                end
                local function lxFaceUpdate(face, dt, moodName, speaking)
                    if not face or not face.f.Parent then
                        return
                    end
                    local now = os.clock()
                    local tg = MOODP[moodName] or MOODP.deadpan
                    local cur = face.cur
                    local a = math.min(1, dt * 9)
                    for key, val in pairs(tg) do
                        cur[key] = cur[key] + (val - cur[key]) * a
                    end
                    local lid = cur.lid
                    local pdx, pdy = cur.pdx, cur.pdy
                    -- chop cham (cham, lanh)
                    if face.blinkT < 0 and now >= face.nextBlink then
                        face.blinkT = now
                        face.nextBlink = now + 3.2 + math.random() * 3.4
                    end
                    if face.blinkT >= 0 then
                        local u = (now - face.blinkT) / 0.26
                        if u >= 1 then
                            face.blinkT = -1
                        else
                            lid = lid + (1 - lid) * math.sin(u * math.pi)
                        end
                    end
                    -- liec mat (thinh thoang, hoac khi mood eyeroll)
                    if face.rollT < 0 and (moodName == "eyeroll" or (moodName == "bored" and now >= face.nextRoll)) then
                        face.rollT = now
                        face.nextRoll = now + 12 + math.random() * 8
                    end
                    if face.rollT >= 0 then
                        local u = (now - face.rollT) / 1.0
                        if u >= 1 then
                            face.rollT = -1
                        else
                            local ang = u * math.pi * 2.2 + math.pi * 0.5
                            pdx = math.cos(ang) * 0.85
                            pdy = -math.sin(ang) * 0.9
                            lid = math.min(lid, 0.3)
                        end
                    end
                    local k = face.k
                    for _, e in ipairs({ face.L, face.R }) do
                        e.lid.Size = U2(1, 0, 0, math.floor(e.h * math.clamp(lid, 0, 1) * 2 + 0.5) / 2)
                        e.pu.Position = U2(0.5, pdx * 2.6 * k, 0.5, pdy * 3.4 * k)
                    end
                    face.bL.Rotation = cur.bl
                    face.bR.Rotation = cur.br
                    local mh = math.max(2, 2 * k)
                    local mw = cur.mw * k
                    if speaking then
                        mh = mh + (0.5 + 0.5 * math.sin(now * 17)) * 2.2 * k
                        mw = mw * (0.8 + 0.2 * math.sin(now * 11))
                    end
                    face.mouth.Size = UDim2.fromOffset(mw, mh)
                    face.mouth.Rotation = cur.mr
                    face.mouth.Position = UDim2.fromOffset(26 * k, cur.my * k)
                end
                local function lxMood(L)
                    if L.MoodUntil > 0 and os.clock() >= L.MoodUntil then
                        L.MoodUntil = 0
                        L.Mood = L.Face
                    end
                    return L.Mood or "deadpan"
                end
                -- bo ve shell: nhieu dong, dong moi nhat danh may (typing) + con tro
                local function lxShellRender(L, st, maxLines, dt)
                    local lines = L.Lines
                    local n = #lines
                    local last = lines[n]
                    if n ~= st.n or last ~= st.last then
                        st.n, st.last, st.typed = n, last, 0
                    end
                    if last and st.typed < #last.text then
                        st.typed = math.min(#last.text, st.typed + dt * 95)
                    end
                    local typed = math.floor(st.typed)
                    local cur = (os.clock() % 1) < 0.55
                    local sig = n * 1000 + typed + (cur and 0.5 or 0) + (L.Ver * 0.001)
                    if sig == st.sig then
                        return nil
                    end
                    st.sig = sig
                    local out = {}
                    for i = math.max(1, n - maxLines + 1), n do
                        local l = lines[i]
                        local t = l.text
                        if i == n and typed < #t then
                            t = string.sub(t, 1, typed)
                        end
                        local s = '<font color="' .. (LXCOL[l.kind] or "#e6e8f0") .. '">' .. lxEsc(t) .. "</font>"
                        if i == n and cur then
                            s = s .. '<font color="#9fc4ff">_</font>'
                        end
                        out[#out + 1] = s
                    end
                    if n == 0 then
                        out[1] = '<font color="#7d8190">longxgen ~ $ </font>' .. (cur and '<font color="#9fc4ff">_</font>' or "")
                    end
                    return table.concat(out, "\n")
                end
                local XCARDS = {}
                function XC.mountCard(page, grad)
                    local card = {
                        page = page, viewRoot = page.Parent, grad = grad, full = "", count = 0, chatVer = -1,
                        speakUntil = 0, st = {}, bubbleAcc = 0, panelOpen = false,
                        panelMode = nil, panelToken = 0, panelUntil = 0,
                        inputExpanded = false, thinking = false, starClock = 0,
                        panelBaseIslandTransparency = island.BackgroundTransparency,
                        panelBaseRimTransparency = rimStroke.Transparency,
                    }
                    local face = lxBuildFace(page, 48, UDim2.fromOffset(16, 16))
                    card.face = face

                    local chatFrame = frame({
                        Name = "LongxgenChatPill",
                        BackgroundColor3 = Color3.fromRGB(12, 15, 28),
                        BackgroundTransparency = 0.22,
                        Position = UDim2.fromOffset(74, 12),
                        Size = UDim2.fromOffset(252, 52),
                        ZIndex = 2,
                        Parent = page,
                    })
                    corner(chatFrame, 20)
                    local chatStroke = new("UIStroke", {
                        Thickness = 1.1, Color = Color3.fromRGB(133, 151, 224),
                        Transparency = 0.52, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Parent = chatFrame,
                    })
                    pcall(XC.glass, chatFrame)
                    card.chatFrame = chatFrame

                    local galaxy = frame({
                        Name = "ThinkingGalaxy",
                        BackgroundColor3 = Color3.fromRGB(8, 10, 30),
                        BackgroundTransparency = 0.03,
                        Size = UDim2.fromScale(1, 1),
                        Visible = false,
                        ZIndex = 2,
                        Parent = chatFrame,
                    })
                    corner(galaxy, 26)
                    local galaxyGradient = new("UIGradient", {
                        Rotation = 24,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 15, 48)),
                            ColorSequenceKeypoint.new(0.28, Color3.fromRGB(42, 24, 94)),
                            ColorSequenceKeypoint.new(0.58, Color3.fromRGB(18, 47, 100)),
                            ColorSequenceKeypoint.new(0.82, Color3.fromRGB(70, 30, 96)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 12, 34)),
                        }),
                        Parent = galaxy,
                    })
                    card.galaxyGradient = galaxyGradient

                    local nebula = {}
                    for i = 1, 3 do
                        local haze = frame({
                            Name = "Nebula" .. i,
                            BackgroundColor3 = ({ Color3.fromRGB(95, 74, 230), Color3.fromRGB(40, 128, 230), Color3.fromRGB(190, 70, 190) })[i],
                            BackgroundTransparency = 0.78,
                            AnchorPoint = V2(0.5, 0.5),
                            Position = UDim2.fromScale(({ 0.22, 0.62, 0.84 })[i], ({ 0.46, 0.30, 0.68 })[i]),
                            Size = UDim2.fromOffset(({ 82, 100, 68 })[i], ({ 26, 30, 22 })[i]),
                            ZIndex = 3,
                            Parent = galaxy,
                        })
                        corner(haze, 999)
                        new("UIGradient", {
                            Rotation = i * 57,
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0.18),
                                NumberSequenceKeypoint.new(0.5, 0.62),
                                NumberSequenceKeypoint.new(1, 0.18),
                            }),
                            Parent = haze,
                        })
                        nebula[i] = haze
                    end
                    card.nebula = nebula

                    local stars = {}
                    for i = 1, 13 do
                        local sz = (i % 4 == 0) and 3 or 2
                        local star = frame({
                            Name = "GalaxyStar" .. i,
                            BackgroundColor3 = Color3.fromRGB(230, 238, 255),
                            BackgroundTransparency = 0.15 + (i % 3) * 0.12,
                            Position = UDim2.fromScale(((i * 37) % 93 + 3) / 100, ((i * 19) % 78 + 8) / 100),
                            Size = UDim2.fromOffset(sz, sz),
                            ZIndex = 4,
                            Parent = galaxy,
                        })
                        corner(star, 999)
                        stars[i] = { Object = star, Phase = i * 0.83, Speed = 1.2 + (i % 5) * 0.28 }
                    end
                    card.stars = stars

                    local orbit = frame({
                        Name = "ThinkingOrbit",
                        BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(8, 8),
                        Size = UDim2.fromOffset(18, 18),
                        Visible = false,
                        ZIndex = 7,
                        Parent = chatFrame,
                    })
                    card.orbit = orbit
                    local orbitDots = {}
                    for i = 1, 4 do
                        local dot = frame({
                            Name = "OrbitDot" .. i,
                            BackgroundColor3 = (i == 1) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(167, 187, 255),
                            BackgroundTransparency = (i == 1) and 0.04 or 0.2 + i * 0.08,
                            AnchorPoint = V2(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromOffset(i == 1 and 5 or 4, i == 1 and 5 or 4),
                            ZIndex = 8,
                            Parent = orbit,
                        })
                        corner(dot, 999)
                        orbitDots[i] = dot
                    end
                    card.orbitDots = orbitDots

                    local thinkingText = label(chatFrame, {
                        Name = "ThinkingLabel",
                        Font = FONTB,
                        Text = "THINKING",
                        TextSize = 10,
                        TextColor3 = Color3.fromRGB(242, 245, 255),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        Position = UDim2.fromOffset(32, 0),
                        Size = UDim2.new(1, -38, 1, 0),
                        Visible = false,
                        ZIndex = 7,
                    })
                    card.thinkingText = thinkingText

                    local bubble = label(page, {
                        Name = "LongxgenReply",
                        Font = FONT,
                        TextSize = 12,
                        TextColor3 = Color3.fromRGB(226, 230, 244),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        TextWrapped = true,
                        Position = UDim2.fromOffset(84, 18),
                        Size = UDim2.fromOffset(232, 42),
                        Text = "",
                        ZIndex = 5,
                    })
                    card.bubble = bubble
                    card.replyHeight = 52
                    local shell = frame({
                        Name = "LongxgenShell",
                        BackgroundColor3 = Color3.fromRGB(8, 9, 14),
                        BackgroundTransparency = 0.12,
                        Position = UDim2.fromOffset(14, 68),
                        Size = UDim2.fromOffset(312, 54),
                        Parent = page,
                    })
                    shell.Active = false
                    corner(shell, 11)
                    new("UIStroke", {
                        Thickness = 1,
                        Color = Color3.fromRGB(170, 200, 255),
                        Transparency = 0.7,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Parent = shell,
                    })
                    pcall(XC.glass, shell)
                    card.shell = shell
                    card.shellText = label(shell, {
                        Font = Enum.Font.Code,
                        TextSize = 10,
                        RichText = true,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        Position = UDim2.fromOffset(8, 4),
                        Size = UDim2.fromOffset(296, 46),
                        Text = "",
                        TextWrapped = false,
                        ClipsDescendants = true,
                    })

                    local row = frame({
                        Name = "LongxgenInputPill",
                        BackgroundColor3 = Color3.fromRGB(20, 22, 32),
                        BackgroundTransparency = 0.16,
                        Position = UDim2.fromOffset(14, 126),
                        Size = UDim2.fromOffset(46, 24),
                        ClipsDescendants = true,
                        ZIndex = 6,
                        Parent = page,
                    })
                    corner(row, 13)
                    new("UIStroke", {
                        Thickness = 1,
                        Color = Color3.fromRGB(170, 200, 255),
                        Transparency = 0.68,
                        Parent = row,
                    })
                    pcall(XC.glass, row)
                    local input = new("TextBox", {
                        Name = "LongxgenInput",
                        BackgroundTransparency = 1,
                        ClearTextOnFocus = false,
                        Font = FONT,
                        TextSize = 11,
                        TextColor3 = C.White,
                        PlaceholderText = "⌕",
                        PlaceholderColor3 = Color3.fromRGB(154, 163, 190),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(9, 0),
                        Size = UDim2.new(1, -16, 1, 0),
                        Text = "",
                        ZIndex = 7,
                        Parent = row,
                    })
                    card.input = input

                    local send = new("TextButton", {
                        Name = "LongxgenSend",
                        BackgroundColor3 = Color3.fromRGB(110, 150, 230),
                        BackgroundTransparency = 0.22,
                        Text = "Gửi",
                        Font = FONTB,
                        TextSize = 11,
                        TextColor3 = C.White,
                        AutoButtonColor = false,
                        Position = UDim2.fromOffset(276, 126),
                        Size = UDim2.fromOffset(50, 24),
                        Visible = false,
                        ZIndex = 7,
                        Parent = page,
                    })
                    corner(send, 12)
                    pcall(XC.glassBtn, send)
                    card.row, card.send = row, send

                    local function fitReply(text, animate, force)
                        text = tostring(text or "")
                        local targetH = 52
                        if text ~= "" then
                            local ok, measured = pcall(function()
                                return TextService:GetTextSize(text, 12, FONT, V2(232, 120))
                            end)
                            if ok and measured then
                                targetH = math.clamp(math.ceil(measured.Y + 16), 52, 84)
                            end
                        end
                        if not force and math.abs(targetH - (card.replyHeight or 52)) < 5 then
                            return
                        end
                        card.replyHeight = targetH
                        local shellY = 12 + targetH + 6
                        local inputY = shellY + 58
                        local useTween = animate ~= false
                        local function apply(obj, duration, props)
                            if useTween then
                                tw(obj, duration, props, Enum.EasingStyle.Quint, EOUT)
                            else
                                for k, v in pairs(props) do obj[k] = v end
                            end
                        end
                        if not card.thinking then
                            apply(chatFrame, 0.18, { Size = UDim2.fromOffset(252, targetH) })
                            apply(bubble, 0.18, { Size = UDim2.fromOffset(232, math.max(34, targetH - 10)) })
                        end
                        apply(shell, 0.18, { Position = UDim2.fromOffset(14, shellY) })
                        apply(row, 0.18, { Position = UDim2.fromOffset(14, inputY) })
                        apply(send, 0.18, { Position = UDim2.fromOffset(276, inputY) })
                    end
                    card.fitReply = fitReply

                    local panel = new("CanvasGroup", {
                        Name = "LongxgenCommandPanel",
                        BackgroundColor3 = Color3.fromRGB(8, 12, 25),
                        BackgroundTransparency = 0.16,
                        GroupTransparency = 1,
                        Visible = false,
                        ClipsDescendants = true,
                        ZIndex = 20,
                        Parent = island,
                    })
                    corner(panel, 22)
                    new("UIStroke", {
                        Thickness = 1.1,
                        Color = Color3.fromRGB(147, 171, 242),
                        Transparency = 0.55,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Parent = panel,
                    })
                    pcall(XC.glass, panel)
                    card.panel = panel
                    local panelBridge = frame({
                        Name = "LongxgenShellBridge",
                        BackgroundColor3 = Color3.fromRGB(18, 22, 42),
                        BackgroundTransparency = 0.20,
                        Visible = false,
                        ZIndex = 18,
                        Parent = island,
                    })
                    corner(panelBridge, 12)
                    pcall(XC.glass, panelBridge)
                    card.panelBridge = panelBridge
                    local panelScale = new("UIScale", { Scale = 0.94, Parent = panel })
                    card.panelScale = panelScale

                    local panelHeader = label(panel, {
                        Name = "CommandHeader",
                        Font = FONTB,
                        Text = "LONGXGEN  ·  COMMAND SHELL",
                        TextSize = 9,
                        TextColor3 = Color3.fromRGB(198, 214, 255),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.fromOffset(11, 7),
                        Size = UDim2.new(1, -22, 0, 16),
                        ZIndex = 22,
                    })
                    card.panelHeader = panelHeader
                    local panelQuery = label(panel, {
                        Name = "CommandQuery",
                        Font = Enum.Font.Code,
                        Text = "Gợi ý lệnh · chọn một nút để thực hiện",
                        TextSize = 8,
                        TextColor3 = Color3.fromRGB(135, 151, 187),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Position = UDim2.fromOffset(11, 23),
                        Size = UDim2.new(1, -22, 0, 12),
                        ZIndex = 22,
                    })
                    card.panelQuery = panelQuery
                    local scroll = new("ScrollingFrame", {
                        Name = "CommandScroll",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2.fromOffset(7, 40),
                        Size = UDim2.new(1, -14, 1, -47),
                        CanvasSize = UDim2.new(0, 0, 0, 0),
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        ScrollBarThickness = 2,
                        ScrollBarImageColor3 = Color3.fromRGB(153, 177, 240),
                        ZIndex = 21,
                        Parent = panel,
                    })
                    card.scroll = scroll
                    new("UIPadding", {
                        PaddingTop = UDim.new(0, 2),
                        PaddingBottom = UDim.new(0, 5),
                        PaddingLeft = UDim.new(0, 1),
                        PaddingRight = UDim.new(0, 3),
                        Parent = scroll,
                    })
                    new("UIListLayout", {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 4),
                        Parent = scroll,
                    })
                    local rows = {}
                    for i = 1, 36 do
                        local btn = new("TextButton", {
                            Name = "CommandButton" .. i,
                            BackgroundColor3 = Color3.fromRGB(28, 35, 58),
                            BackgroundTransparency = 0.30,
                            Text = "",
                            AutoButtonColor = false,
                            Size = UDim2.new(1, -3, 0, 34),
                            LayoutOrder = i,
                            ZIndex = 22,
                            Parent = scroll,
                        })
                        corner(btn, 9)
                        new("UIStroke", {
                            Thickness = 0.7,
                            Color = Color3.fromRGB(154, 176, 238),
                            Transparency = 0.82,
                            Parent = btn,
                        })
                        pcall(XC.glassBtn, btn)
                        local title = label(btn, {
                            Name = "CommandTitle",
                            Font = FONTB,
                            Text = "",
                            TextSize = 9,
                            TextColor3 = Color3.fromRGB(237, 241, 255),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Position = UDim2.fromOffset(9, 3),
                            Size = UDim2.new(1, -65, 0, 14),
                            ZIndex = 24,
                        })
                        local detail = label(btn, {
                            Name = "CommandDetail",
                            Font = FONT,
                            Text = "",
                            TextSize = 8,
                            TextColor3 = Color3.fromRGB(152, 166, 205),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            Position = UDim2.fromOffset(9, 17),
                            Size = UDim2.new(1, -18, 0, 12),
                            ZIndex = 24,
                        })
                        local kind = label(btn, {
                            Name = "CommandType",
                            Font = Enum.Font.Code,
                            Text = "",
                            TextSize = 7,
                            TextColor3 = Color3.fromRGB(167, 190, 255),
                            TextXAlignment = Enum.TextXAlignment.Right,
                            Position = UDim2.new(1, -55, 0, 3),
                            Size = UDim2.fromOffset(46, 12),
                            ZIndex = 24,
                        })
                        local entry = { Button = btn, Title = title, Detail = detail, Kind = kind, Item = nil }
                        rows[i] = entry
                        btn.Activated:Connect(function()
                            local item = entry.Item
                            local L = LXO()
                            if not (item and L and L.Handle) then return end
                            local command = item.Command
                            card.suggestQuery = command
                            input.Text = ""
                            card.renderSuggestions(command)
                            if input:IsFocused() then input:ReleaseFocus() end
                            touch()
                            L.Handle(command)
                            card.panelUntil = os.clock() + 8
                        end)
                    end
                    card.rows = rows
                    local empty = label(panel, {
                        Name = "CommandEmpty",
                        Font = FONT,
                        Text = "Không tìm thấy lệnh phù hợp.",
                        TextSize = 9,
                        TextColor3 = Color3.fromRGB(148, 158, 183),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        Position = UDim2.new(0, 8, 0, 70),
                        Size = UDim2.new(1, -16, 0, 28),
                        Visible = false,
                        ZIndex = 23,
                    })
                    card.empty = empty

                    function card.renderSuggestions(query)
                        local L = LXO()
                        if not (L and L.Suggestions) then return end
                        local items = L.Suggestions(query or "")
                        local count = math.min(#items, #rows)
                        panelQuery.Text = (query and query ~= "") and ("SEARCH  ·  " .. tostring(query)) or "Gợi ý lệnh · chọn một nút để thực hiện"
                        empty.Visible = count == 0
                        for i, entry in ipairs(rows) do
                            local item = items[i]
                            entry.Item = item
                            entry.Button.Visible = item ~= nil and i <= count
                            if item then
                                entry.Title.Text = item.Title or "Command"
                                entry.Detail.Text = item.Detail or item.Command or ""
                                entry.Kind.Text = item.Category or "ACTION"
                            else
                                entry.Title.Text = ""
                                entry.Detail.Text = ""
                                entry.Kind.Text = ""
                            end
                        end
                        if scroll then scroll.CanvasPosition = Vector2.new(0, 0) end
                    end

                    local function setInputExpanded(on)
                        on = on == true
                        if card.inputExpanded == on then return end
                        card.inputExpanded = on
                        if on then
                            input.PlaceholderText = "Nhắn Longxgen hoặc tìm lệnh..."
                            tw(row, 0.32, { Size = UDim2.fromOffset(256, 24) }, Enum.EasingStyle.Quint, EOUT)
                            tw(input, 0.25, { TextTransparency = 0 }, Enum.EasingStyle.Quint, EOUT)
                            send.Visible = true
                            send.BackgroundTransparency = 1
                            tw(send, 0.24, { BackgroundTransparency = 0.22 }, Enum.EasingStyle.Quint, EOUT)
                        else
                            input.PlaceholderText = "⌕"
                            tw(row, 0.30, { Size = UDim2.fromOffset(46, 24) }, Enum.EasingStyle.Quint, EOUT)
                            tw(send, 0.16, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quint, EOUT)
                            task.delay(0.18, function()
                                if not card.inputExpanded then send.Visible = false end
                            end)
                        end
                    end
                    card.setInputExpanded = setInputExpanded

                    local function submit()
                        local L = LXO()
                        local text = input.Text
                        if not L or text == "" then return end
                        card.suggestQuery = text
                        input.Text = ""
                        card.renderSuggestions(text)
                        touch()
                        card.panelUntil = os.clock() + 8
                        L.Handle(text)
                        if input:IsFocused() then input:ReleaseFocus() end
                    end
                    send.Activated:Connect(submit)
                    input.FocusLost:Connect(function(enter)
                        if enter then submit() end
                        local L = LXO()
                        if L then L.SetMood(L.Face) end
                        if input.Text == "" then setInputExpanded(false) end
                    end)
                    input.Focused:Connect(function()
                        touch()
                        setInputExpanded(true)
                        local L = LXO()
                        if L then L.SetMood("listen", 0) end
                        card.renderSuggestions(input.Text)
                    end)
                    input:GetPropertyChangedSignal("Text"):Connect(function()
                        if input.Text ~= "" then
                            card.suggestQuery = input.Text
                            setInputExpanded(true)
                            card.panelUntil = os.clock() + 8
                            if not card.searchTriggered then
                                card.searchTriggered = true
                                card.setPanel(true)
                            end
                            card.renderSuggestions(input.Text)
                        else
                            card.searchTriggered = false
                            if not card.panelOpen then
                                card.renderSuggestions(card.suggestQuery or "")
                            end
                        end
                    end)

                    function card.setPanel(open)
                        open = open == true
                        if open == (card.panelOpen == true) then return end
                        card.panelToken = card.panelToken + 1
                        local token = card.panelToken

                        local CARD_W, CARD_H = SPEC.Card.W, SPEC.Card.H
                        local SHELL_GAP = 7

                        if not open then
                            if not card.panelOpen then return end
                            card.panelOpen = false
                            card.panelMode = nil
                            Island._lxShellOpen = false
                            Island._lxShellScale = 1

                            local closeX = CARD_W + SHELL_GAP - 18
                            tw(panel, 0.22, {
                                Position = UDim2.fromOffset(closeX, panel.Position.Y.Offset),
                                Size = UDim2.fromOffset(28, panel.Size.Y.Offset),
                                GroupTransparency = 1,
                                Rotation = 0.7,
                            }, Enum.EasingStyle.Quint, EIN)
                            if card.panelBridge then
                                tw(card.panelBridge, 0.16, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, EIN)
                            end
                            if card.panelScale then
                                tw(card.panelScale, 0.18, { Scale = 0.94 }, Enum.EasingStyle.Quad, EIN)
                            end
                            if card.viewRoot then
                                tw(card.viewRoot, 0.32, {
                                    Position = UDim2.fromOffset(CARD_W / 2, CARD_H / 2),
                                }, BACK, EOUT)
                            end
                            sp.Press:to(1, SPR.Press)
                            setSize(CARD_W, CARD_H, SPEC.Card.R)

                            task.delay(0.26, function()
                                if card.panelToken == token and not card.panelOpen then
                                    panel.Visible = false
                                    panel.Rotation = 0
                                    panel.Position = UDim2.fromOffset(CARD_W + SHELL_GAP, 8)
                                    panel.Size = UDim2.fromOffset(28, CARD_H - 16)
                                    if card.panelBridge then
                                        card.panelBridge.Visible = false
                                        card.panelBridge.BackgroundTransparency = 0.20
                                    end
                                    if card.viewRoot then
                                        card.viewRoot.Position = UDim2.fromOffset(CARD_W / 2, CARD_H / 2)
                                    end
                                    island.BackgroundTransparency = card.panelBaseIslandTransparency
                                    rimStroke.Transparency = card.panelBaseRimTransparency
                                    refreshBubble()
                                end
                            end)
                            return
                        end

                        local cam = workspace.CurrentCamera
                        local vp = cam and cam.ViewportSize or V2(800, 600)
                        local baseScale = math.max((Island._base74 or uiScale.Scale) * (Island._k74 or 1), 0.45)
                        local availableLogical = math.max(1, (vp.X - 28) / baseScale)
                        local panelW = math.floor(math.clamp(availableLogical - CARD_W - SHELL_GAP, 188, 282))
                        local totalW = CARD_W + SHELL_GAP + panelW
                        local fitScale = math.min(1, (vp.X - 24) / math.max(totalW * baseScale, 1))
                        local panelH = math.floor(math.clamp((vp.Y / math.max(baseScale, 0.45)) * 0.26, 174, CARD_H - 12))
                        local panelTop = math.floor((CARD_H - panelH) / 2)
                        local finalX = CARD_W + SHELL_GAP

                        card.panelOpen = true
                        card.panelMode = "right-attached"
                        card.panelWidth = panelW
                        card.panelHeight = panelH
                        Island._lxShellOpen = true
                        Island._lxShellScale = math.clamp(fitScale, 0.58, 1)

                        page.Position = UDim2.fromScale(0.5, 0.5)
                        if card.viewRoot then
                            -- Pin the Longxgen card to the left edge of the expanded island group.
                            card.viewRoot.Position = UDim2.fromOffset(CARD_W / 2, CARD_H / 2)
                        end

                        -- The Island's own black backing/rim is hidden. The original card and
                        -- the command shell remain separate Flux-glass surfaces in one group.
                        island.BackgroundTransparency = 1
                        rimStroke.Transparency = 1

                        panel.AnchorPoint = V2(0, 0)
                        panel.Position = UDim2.fromOffset(finalX - 18, panelTop)
                        panel.Size = UDim2.fromOffset(28, panelH)
                        panel.GroupTransparency = 1
                        panel.Rotation = 1.15
                        if card.panelScale then card.panelScale.Scale = 0.92 end
                        panel.Visible = true

                        if card.panelBridge then
                            card.panelBridge.Position = UDim2.fromOffset(CARD_W - 8, math.floor(CARD_H / 2 - 15))
                            card.panelBridge.Size = UDim2.fromOffset(22, 30)
                            card.panelBridge.BackgroundTransparency = 0.20
                            card.panelBridge.Visible = true
                        end

                        -- Expanding the Island itself pushes the shell to the right. The card
                        -- stays pinned on the left, while the new shell slides out from its edge.
                        setSize(totalW, CARD_H, 30)
                        refreshBubble()
                        sp.Press:to(1.012, SPR.Press)
                        tw(panel, 0.30, {
                            Position = UDim2.fromOffset(finalX + 3, panelTop),
                            Size = UDim2.fromOffset(panelW, panelH),
                            GroupTransparency = 0,
                            Rotation = 1.15,
                        }, BACK, EOUT)
                        if card.panelScale then
                            tw(card.panelScale, 0.38, { Scale = 1 }, BACK, EOUT)
                        end
                        if card.panelBridge then
                            tw(card.panelBridge, 0.24, { BackgroundTransparency = 0.08 }, Enum.EasingStyle.Quint, EOUT)
                        end
                        task.delay(0.12, function()
                            if card.panelToken == token and card.panelOpen then
                                tw(panel, 0.14, {
                                    Position = UDim2.fromOffset(finalX - 2, panelTop),
                                    Rotation = -0.72,
                                }, Enum.EasingStyle.Sine, EOUT)
                            end
                        end)
                        task.delay(0.25, function()
                            if card.panelToken == token and card.panelOpen then
                                tw(panel, 0.13, {
                                    Position = UDim2.fromOffset(finalX + 1, panelTop),
                                    Rotation = 0.34,
                                }, Enum.EasingStyle.Sine, EOUT)
                            end
                        end)
                        task.delay(0.39, function()
                            if card.panelToken == token and card.panelOpen then
                                tw(panel, 0.18, {
                                    Position = UDim2.fromOffset(finalX, panelTop),
                                    Rotation = 0,
                                }, Enum.EasingStyle.Sine, EOUT)
                                sp.Press:to(1, SPR.Press)
                            end
                        end)
                    end

                    local function setThinking(on)
                        on = on == true
                        if card.thinking == on then return end
                        card.thinking = on
                        if on then
                            galaxy.Visible = true
                            orbit.Visible = true
                            thinkingText.Visible = true
                            bubble.TextTransparency = 1
                            tw(chatFrame, 0.28, {
                                Position = UDim2.fromOffset(100, 20),
                                Size = UDim2.fromOffset(194, 36),
                                BackgroundTransparency = 0.05,
                            }, Enum.EasingStyle.Quint, EOUT)
                            tw(orbit, 0.24, { Position = UDim2.fromOffset(7, 9), Size = UDim2.fromOffset(18, 18) }, Enum.EasingStyle.Quint, EOUT)
                            tw(chatStroke, 0.28, { Transparency = 0.18 }, Enum.EasingStyle.Quint, EOUT)
                            card.panelUntil = os.clock() + 8
                            card.setPanel(true)
                        else
                            galaxy.Visible = false
                            orbit.Visible = false
                            thinkingText.Visible = false
                            bubble.TextTransparency = 0
                            tw(chatFrame, 0.34, {
                                Position = UDim2.fromOffset(74, 12),
                                Size = UDim2.fromOffset(252, card.replyHeight or 52),
                                BackgroundTransparency = 0.22,
                            }, Enum.EasingStyle.Quint, EOUT)
                            tw(orbit, 0.22, { Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(22, 22) }, Enum.EasingStyle.Quint, EOUT)
                            tw(chatStroke, 0.28, { Transparency = 0.52 }, Enum.EasingStyle.Quint, EOUT)
                            if card.fitReply then card.fitReply(card.full, true, true) end
                        end
                    end
                    card.setThinking = setThinking

                    function card.tick(dt)
                        local L = LXO()
                        if not L then return end
                        if input:IsFocused() then touch() end
                        local now = os.clock()

                        if L.ChatVer ~= card.chatVer then
                            card.chatVer = L.ChatVer
                            local m = L.Chat[#L.Chat]
                            if m and m.role == "ai" then
                                card.full, card.count, card.bubbleAcc = m.text, 0, 0
                                card.speakUntil = now + (utf8.len(m.text) or #m.text) / 48 + 0.4
                                if card.suppressNextChatPanel then
                                    card.suppressNextChatPanel = false
                                else
                                    card.panelUntil = now + 8
                                end
                            elseif m then
                                card.full, card.count, card.bubbleAcc = "...", 1, 0
                                card.panelUntil = now + 8
                            end
                            card.renderSuggestions(input.Text ~= "" and input.Text or (card.suggestQuery or ""))
                        end

                        setThinking(L.Thinking == true)
                        local total = utf8.len(card.full) or #card.full
                        if not L.Thinking then
                            if card.count < total then
                                card.bubbleAcc = card.bubbleAcc + dt * 48
                                local step = math.floor(card.bubbleAcc)
                                if step > 0 then
                                    card.bubbleAcc = card.bubbleAcc - step
                                    card.count = math.min(total, card.count + step)
                                    bubble.Text = prefix(card.full, card.count)
                                    if card.fitReply then card.fitReply(bubble.Text, true) end
                                end
                            elseif bubble.Text ~= card.full then
                                bubble.Text = card.full
                                if card.fitReply then card.fitReply(card.full, true) end
                            end
                        end

                        local spin = now * 4.8
                        for i, dot in ipairs(orbitDots) do
                            local angle = spin + (i - 1) * (math.pi * 2 / #orbitDots)
                            dot.Position = UDim2.fromOffset(9 + math.cos(angle) * 5.8, 9 + math.sin(angle) * 5.8)
                            dot.BackgroundTransparency = 0.12 + (i - 1) * 0.14
                        end
                        if L.Thinking then
                            galaxyGradient.Rotation = (now * 8) % 360
                            for _, star in ipairs(stars) do
                                star.Object.BackgroundTransparency = 0.10 + (0.52 * (0.5 + 0.5 * math.sin(now * star.Speed + star.Phase)))
                            end
                            for i, haze in ipairs(nebula) do
                                haze.Position = UDim2.fromScale(
                                    ({ 0.22, 0.62, 0.84 })[i] + math.sin(now * (0.22 + i * 0.05) + i) * 0.035,
                                    ({ 0.46, 0.30, 0.68 })[i] + math.cos(now * (0.18 + i * 0.04) + i) * 0.045
                                )
                            end
                        end

                        local wantsPanel = card.searchTriggered == true
                            or L.Thinking == true
                            or (tonumber(L.Busy) or 0) > 0
                            or now < card.panelUntil
                        if wantsPanel and not card.panelOpen then
                            card.setPanel(true)
                        elseif not wantsPanel and card.panelOpen then
                            card.setPanel(false)
                        end

                        local txt = lxShellRender(L, card.st, 4, dt)
                        if txt then card.shellText.Text = txt end
                        lxFaceUpdate(face, dt, lxMood(L), now < card.speakUntil)
                    end

                    card.renderSuggestions("")
                    XCARDS[#XCARDS + 1] = card
                    return card
                end
                function XC.cardShow(card, alive)
                    if not card or card.conn then
                        return
                    end
                    XC.shown = card
                    card.panelToken = (card.panelToken or 0) + 1
                    card.panelOpen = false
                    card.panelMode = nil
                    card.panelUntil = 0
                    card.searchTriggered = false
                    card.inputExpanded = false
                    card.suggestQuery = ""
                    if card.panel then
                        card.panel.Visible = false
                        card.panel.GroupTransparency = 1
                        card.panel.Rotation = 0
                    end
                    if card.panelBridge then
                        card.panelBridge.Visible = false
                        card.panelBridge.BackgroundTransparency = 0.20
                    end
                    if card.panelScale then card.panelScale.Scale = 0.94 end
                    if card.input then card.input.Text = "" end
                    if card.setInputExpanded then
                        card.inputExpanded = true
                        card.setInputExpanded(false)
                    end
                    if card.renderSuggestions then card.renderSuggestions("") end
                    card.thinking = false
                    card.page.Position = UDim2.fromScale(0.5, 0.5)
                    if card.viewRoot then card.viewRoot.Position = UDim2.fromScale(0.5, 0.5) end
                    island.BackgroundTransparency = card.panelBaseIslandTransparency
                    rimStroke.Transparency = card.panelBaseRimTransparency
                    setSize(SPEC.Card.W, SPEC.Card.H, SPEC.Card.R)
                    local L = LXO()
                    if L and #L.Chat == 0 then
                        card.suppressNextChatPanel = true
                        local greet = { "Ừ. Có việc gì thì nói.", "Gì đó. Bật tắt gì cứ bảo.", "Tôi đây. Nói nhanh lên." }
                        L.Say(greet[math.random(1, #greet)], L.Face, 2)
                    end
                    card.conn = RunService.Heartbeat:Connect(function(dt)
                        if destroyed or (alive and not alive()) then
                            XC.cardHide()
                            return
                        end
                        local ok, err = pcall(card.tick, math.min(dt, 0.1))
                        if not ok then
                            card.conn:Disconnect()
                            card.conn = nil
                            warn("[Longxgen] " .. tostring(err))
                        end
                    end)
                end
                function XC.cardHide()
                    local card = XC.shown
                    XC.shown = nil
                    if card and card.conn then
                        card.conn:Disconnect()
                        card.conn = nil
                    end
                    if card then
                        card.panelToken = card.panelToken + 1
                        card.panelOpen = false
                        card.panelMode = nil
                        card.panelUntil = 0
                        card.searchTriggered = false
                        card.inputExpanded = false
                        card.suggestQuery = ""
                        if card.panel then
                            card.panel.Visible = false
                            card.panel.GroupTransparency = 1
                            card.panel.Rotation = 0
                            card.panel.Position = UDim2.fromOffset(SPEC.Card.W + 7, 8)
                            card.panel.Size = UDim2.fromOffset(28, SPEC.Card.H - 16)
                        end
                        if card.panelBridge then
                            card.panelBridge.Visible = false
                            card.panelBridge.BackgroundTransparency = 0.20
                        end
                        if card.panelScale then card.panelScale.Scale = 0.94 end
                        if card.input and card.input:IsFocused() then
                            pcall(function() card.input:ReleaseFocus() end)
                        end
                        if card.input then card.input.Text = "" end
                        if card.setInputExpanded then
                            card.inputExpanded = true
                            card.setInputExpanded(false)
                        end
                        if card.thinking and card.setThinking then
                            card.setThinking(false)
                        end
                        card.thinking = false
                        card.page.Position = UDim2.fromScale(0.5, 0.5)
                        if card.viewRoot then card.viewRoot.Position = UDim2.fromScale(0.5, 0.5) end
                        island.BackgroundTransparency = card.panelBaseIslandTransparency
                        rimStroke.Transparency = card.panelBaseRimTransparency
                        setSize(SPEC.Card.W, SPEC.Card.H, SPEC.Card.R)
                    end
                end
                -- pill shell tren island: hien lenh dang chay (dong cuoi danh may) khi the Longxgen khong mo
                local function buildShellPill()
                    local v = makeView("XShell", 330, 76)
                    local f = v.frame
                    local bg = frame({ BackgroundColor3 = Color3.fromRGB(8, 9, 14), Size = UDim2.fromScale(1, 1), Parent = f })
                    corner(bg, 26)
                    new("UIStroke", { Thickness = 1.2, Color = Color3.fromRGB(170, 200, 255), Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = bg })
                    local sheen = frame({
                        BackgroundColor3 = C.White, BackgroundTransparency = 0.92, AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, 2),
                        Size = U2(1, -24, 0.4, 0), Parent = f,
                    })
                    sheen.Active = false
                    corner(sheen)
                    new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0, 1), Parent = sheen })
                    local face = lxBuildFace(f, 40, UDim2.fromOffset(14, 18))
                    local txt = label(f, {
                        Font = Enum.Font.Code, TextSize = 11, RichText = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
                        Position = UDim2.fromOffset(64, 8), Size = UDim2.fromOffset(254, 60), Text = "", TextWrapped = false, ClipsDescendants = true,
                    })
                    local st = {}
                    local speakUntil = 0
                    v.face = face
                    function v.Refresh()
                        st.sig = nil
                        speakUntil = os.clock() + 1.2
                    end
                    function v.Tick(dt)
                        local L = LXO()
                        if not L then
                            return
                        end
                        local s = lxShellRender(L, st, 4, dt)
                        if s then
                            txt.Text = s
                        end
                        lxFaceUpdate(face, dt, lxMood(L), os.clock() < speakUntil)
                    end
                    return v
                end
                function XC.shellKick()
                    local L = LXO()
                    if not L or destroyed then
                        return
                    end
                    if XC.shown then
                        return
                    end
                    local job = XC.shellJob
                    if job and current == job then
                        job.token = (job.token or 0) + 1
                        local tok = job.token
                        if job.view and job.view.Refresh then
                            job.view.Refresh()
                        end
                        task.delay(3.4, function()
                            if not destroyed and current == job and job.token == tok then
                                dismissJob(job)
                            end
                        end)
                        return
                    end
                    if current and (current.kind == "card" or current.kind == "panel") then
                        return
                    end
                    job = { kind = "cross", dur = 3.4, urgent = true }
                    job.start = function(j)
                        local sv = getView("xshell", buildShellPill)
                        j.view = sv
                        sv.Refresh()
                        present(sv, 330, 76, 26, {})
                    end
                    XC.shellJob = job
                    enqueue(job)
                end
                function XC.openCard()
                    touch()
                    openOverview("cross")
                end
                function Island:BindLongxgen(L)
                    L.OnLine = function()
                        XC.shellKick()
                    end
                    L.OnOpen = function()
                        XC.openCard()
                    end
                end
                function XC.pause()
                    return false
                end
                function XC.swipe()
                    return false
                end
                function XC.destroy()
                    XC.cardHide()
                    local L = LXO()
                    if L then
                        L.OnLine, L.OnOpen = nil, nil
                    end
                    Island.CrossHook = nil
                end
        end
        local function setWindowOpen(open)
                if windowOpen == open then
                        return
                end
                windowOpen = open
                refreshBubble()
                if Creator and Creator.BCG then
                        Creator.BCG.Pause = not open
                end
                if open and cfg.OpenPill then
                        Island:Notify({ Title = tostring(window.Title or "Menu"), Icon = window.Icon, Duration = 1.4, Style = "Pill" })
                end
        end
        local function pointerInside()
                if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
                        return false
                end
                local ok, pos = pcall(function()
                        return UserInputService:GetMouseLocation()
                end)
                if not ok then
                        return false
                end
                local p, s = island.AbsolutePosition, island.AbsoluteSize
                return pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
        end
        local pressed, held = false, false
        local activePressInput = nil
        local mainHoldToken = 0
        local mainPressMoved = false
        local holdInputConnections = {}
        local function samePressInput(a, b)
                if a == b then return true end
                if not a or not b or a.UserInputType ~= b.UserInputType then return false end
                if a.UserInputType == Enum.UserInputType.Touch then
                        return false
                end
                return a.UserInputType == Enum.UserInputType.MouseButton1
        end
        local function resetPressState()
                mainHoldToken = mainHoldToken + 1
                if not pressed and not held and not activePressInput then return end
                pressed, held, activePressInput = false, false, nil
                mainPressMoved = false
                XC.sw = nil
                sp.Press:to(1, SPR.Press)
        end
        local function hitBegan(i)
                if not isPress(i) or pressed then
                        return
                end
                touch()
                activePressInput = i
                pressed, held = true, false
                mainPressMoved = false
                mainHoldToken = mainHoldToken + 1
                local holdToken = mainHoldToken
                XC.sw = { x = i.Position.X, y = i.Position.Y, t = os.clock() }
                sp.Press:to(0.97, SPR.Press)
                task.delay(math.max(tonumber(cfg.HoldTime) or 0.38, 0.28), function()
                        if destroyed or not pressed or held or mainPressMoved or mainHoldToken ~= holdToken then
                                return
                        end
                        held = true
                        XC.sw = nil
                        touch()
                        sp.Press:to(1.025, SPR.Press)
                        task.delay(0.09, function()
                                if not destroyed and held and mainHoldToken == holdToken then
                                        sp.Press:to(1, SPR.Press)
                                end
                        end)
                        -- openOverview preserves a live job in the queue; DIM.Tick then
                        -- demotes that activity into the adjacent toggle bubble.
                        openOverview("home")
                end)
        end
        local function hitChanged(i)
                if not pressed or not i or not i.Position then return end
                local isActiveMove = samePressInput(i, activePressInput)
                        or (activePressInput and activePressInput.UserInputType == Enum.UserInputType.MouseButton1
                                and i.UserInputType == Enum.UserInputType.MouseMovement)
                if not isActiveMove then return end
                touch()
                local sw = XC.sw
                if sw and pressed and i and i.Position then
                        local dx, dy = i.Position.X - sw.x, i.Position.Y - sw.y
                        if (math.abs(dx) >= 10 or math.abs(dy) >= 10) and not mainPressMoved then
                                mainPressMoved = true
                                mainHoldToken = mainHoldToken + 1
                        end
                        if os.clock() - sw.t > 0.35 then
                                XC.sw = nil
                        elseif dy >= 22 and math.abs(dx) < 0.6 * dy then
                                XC.sw = nil
                                if XC.swipe and XC.swipe() then
                                        pressed, held, activePressInput = false, true, nil
                                        sp.Press:to(1, SPR.Press)
                                end
                        end
                end
        end
        local function hitEnded(i)
                if not isPress(i) or not pressed or not samePressInput(i, activePressInput) then
                        return
                end
                mainHoldToken = mainHoldToken + 1
                touch()
                pressed, activePressInput = false, nil
                mainPressMoved = false
                sp.Press:to(1, SPR.Press)
                if held then
                        held = false
                        return
                end
                if current and current.hold then
                        dismissJob(current)
                elseif current and current.isLive then
                        current.token = (current.token or 0) + 1
                        current.dur, current.hold, current.sticky, current.autoCollapse = nil, true, true, true
                elseif not current and live then
                        expandLive()
                elseif not current then
                        sp.Press:to(1.04, SPR.Press)
                        task.delay(0.12, function()
                                if not destroyed then
                                        sp.Press:to(1, SPR.Press)
                                end
                        end)
                        if DIM.On and DIM.Overview then
                                openOverview("home")
                        else
                                openPanel()
                        end
                end
        end
        for _, hb in ipairs({ hit, hitPad }) do
                hb.InputBegan:Connect(hitBegan)
                hb.InputChanged:Connect(hitChanged)
                hb.InputEnded:Connect(hitEnded)
        end
        holdInputConnections[#holdInputConnections + 1] = UserInputService.InputEnded:Connect(hitEnded)
        if UserInputService.WindowFocusReleased then
                holdInputConnections[#holdInputConnections + 1] = UserInputService.WindowFocusReleased:Connect(resetPressState)
        end
        -- [QM-BUB] P83 nhan 1 cai (khong con nhan giu): UI dang mo + co hoat dong -> chip hoat dong; con lai bong bong (icon 106345650859474) la duong duy nhat mo UI
        local function bubbleTap()
                if destroyed then
                        return
                end
                local sk = DIM.On and DIM.skin or nil
                if sk and window.Closed ~= true then
                        if sk.kind == "result" then
                                DIM.result = nil
                        elseif lives[sk.kind] then
                                DIM.PromoteLive(sk.kind)
                        elseif DIM.Promote then
                                pcall(DIM.Promote, sk)
                        end
                        return
                end
                if window.Open then
                        window.__BubbleOpen = true
                        pcall(window.Open, window)
                        window.__BubbleOpen = nil
                end
        end
        for _, bb in ipairs({ bubble, bubblePad }) do
                bb.InputBegan:Connect(function(i)
                        if isPress(i) then
                                sp.BPress:to(0.88, SPR.Press)
                                DIM.downAt = os.clock()
                        end
                end)
                bb.InputEnded:Connect(function(i)
                        if isPress(i) then
                                sp.BPress:to(1, SPR.Press)
                        end
                end)
                bb.Activated:Connect(bubbleTap)
        end
        local B = SPEC.Bubble
        local mism, wdAcc = 0, 0
        local driver
        local onFrame
        local function alwaysOn()
                local f = _G.FARMX
                return f ~= nil and f.Enable ~= nil and f.Enable.IslandTween == false
        end
        function Island.BCOn()
                local f = _G.FARMX
                return f ~= nil and f.Enable ~= nil and f.Enable.BCCore == true and f.Enable.BCIsland == true and Creator ~= nil and Creator.BCAddTask ~= nil
        end
        local function wake()
                if destroyed or driver then
                        return
                end
                if Island.BCOn() then
                        local rm
                        rm = Creator.BCAddTask(function(dt)
                                if destroyed or not Island.BCOn() then
                                        rm()
                                        if driver and driver.bc then
                                                driver = nil
                                                if not destroyed then
                                                        Island.Wake()
                                                end
                                        end
                                        return
                                end
                                onFrame(dt)
                        end)
                        driver = { bc = true, Disconnect = function() rm() end }
                        Creator.BCOffAdd(Island.BCOff)
                        return
                end
                driver = RunService.RenderStepped:Connect(function(dt)
                        onFrame(dt)
                end)
        end
        local function sleep()
                if driver then
                        driver:Disconnect()
                        driver = nil
                end
        end
        Island.Wake = wake
        function Island.BCOff()
                if driver and driver.bc then
                        driver.Disconnect()
                        driver = nil
                        if not destroyed then
                                wake()
                        end
                end
        end
        local function springsRest()
                for _, s in pairs(sp) do
                        local tol = 0.0005 * math.max(1, math.abs(s.t))
                        if math.abs(s.x - s.t) > tol or math.abs(s.v) > tol * 2 then
                                return false
                        end
                end
                return true
        end
        local function viewSmooth()
                local cv = currentView
                local f = cv and cv.Smooth
                if f then
                        local ok, r = pcall(f)
                        return ok and r == true
                end
                return false
        end
        local function serviceStep(dt, doTick)
                wdAcc = wdAcc + dt
                if wdAcc >= 0.1 then
                        local closed = window.Closed == true
                        if closed == windowOpen then
                                mism = mism + wdAcc
                                if mism > 0.4 then
                                        mism = 0
                                        setWindowOpen(not closed)
                                end
                        else
                                mism = 0
                        end
                        wdAcc = 0
                        pcall(DIM.Tick)
                end
                local cj = current
                if cj and cj.autoCollapse then
                        if pointerInside() then
                                touch()
                        end
                        if os.clock() - lastTouch >= cfg.CollapseAfter and not (cj.view and cj.view.dragging) then
                                dismissJob(cj)
                        end
                end
                if doTick and currentView then
                        local t = currentView.Tick
                        if t then
                                t(dt)
                        end
                end
        end
        onFrame = function(dt)
                if destroyed then
                        return
                end
                local legacy = alwaysOn()
                if legacy then
                        fpsAcc, fpsN = fpsAcc + dt, fpsN + 1
                        if fpsAcc >= 0.5 then
                                fpsVal = fpsN / fpsAcc
                                fpsAcc, fpsN = 0, 0
                        end
                end
                dt = math.min(dt, 1 / 20)
                if legacy then
                        serviceStep(dt, false)
                end
                for _, s in pairs(sp) do
                        s:step(dt)
                end
                local settle = false
                if not legacy and springsRest() and not viewSmooth() then
                        for _, s in pairs(sp) do
                                s.x, s.v = s.t, 0
                        end
                        settle = true
                end
                local W, H, R = math.max(sp.W.x, 1), math.max(sp.H.x, 1), math.max(sp.R.x, 0)
                local cv = 0
                local Wv = math.max(W - cv, 1)
                do
                        -- [QM-ISL] P76 IslandIOS thu island mo rong ~0.84 (giong 18 Pro Max)
                        local en74 = _G.FARMX and _G.FARMX.Enable
                        local kx = 1
                        if not (en74 and en74.IslandIOS == false) then
                                kx = 1 - 0.16 * math.clamp((W - 200) / 140, 0, 1)
                        end
                        if Island._base74 and math.abs((Island._k74 or 1) - kx) > 0.002 then
                                Island._k74 = kx
                        end
                        if Island._base74 then
                                local shellScale = Island._lxShellOpen and (Island._lxShellScale or 1) or 1
                                local targetScale = Island._base74 * kx * shellScale
                                if math.abs(uiScale.Scale - targetScale) > 0.002 then
                                        uiScale.Scale = targetScale
                                        root.Position = U2(0.5, 0, 0, cfg.Top * targetScale)
                                end
                        end
                end
                -- [QM-BUB] P83 island dich sang trai nua (bong bong + khe), giu ca cum o giua nhu boncuti
                local ox = -(SPEC.Bubble.D + SPEC.Bubble.Gap) / 2 * math.clamp(sp.Bubble.x, 0, 1)
                island.Size = UDim2.fromOffset(Wv, H)
                island.Position = UDim2.fromOffset(ox, 0)
                local cvw = currentView
                if cvw and compactNow and cvw.W and cvw.frame then
                        local nw = math.max(cvw.W - cv, 20)
                        if math.abs(cvw.frame.Size.X.Offset - nw) > 0.05 then
                                cvw.frame.Size = UDim2.fromOffset(nw, cvw.H or SPEC.PillH)
                        end
                end
                islandCorner.CornerRadius = UD(0, R)
                islandScale.Scale = sp.Press.x
                if GLOW.on then
                        for gi = 1, #GLOW.pads do
                                local pd = GLOW.pads[gi]
                                GLOW.frames[gi].Size = UDim2.fromOffset(Wv + pd * 2, H + pd * 2)
                                GLOW.frames[gi].Position = UDim2.fromOffset(ox, -pd)
                                GLOW.corners[gi].CornerRadius = UD(0, R + pd)
                        end
                end
                ringHolder.Size = UDim2.fromOffset(Wv, H)
                ringHolder.Position = UDim2.fromOffset(ox, 0)
                ringScale.Scale = sp.Press.x
                if ring.visible then
                        if ring.source then
                                local rv = math.clamp(ring.source(), 0, 1)
                                if math.abs(rv - ring.progress) > 0.0002 then
                                        ring.progress = rv
                                        ring.dirty = true
                                end
                        end
                        if ring.dirty then
                                ringUpdate()
                        end
                end
                local p = sp.Bubble.x
                local xr = Wv / 2 + ox
                local cy = SPEC.Idle.H / 2
                local D = B.D
                local pop = math.max(p, 0)
                -- [QM-BUB] P83 bong bong lon dan tu mep island + vot nhe (spring 240/14), khong con co cat/co gian
                local c = xr + (B.Gap + D / 2) * math.min(pop, 1.1)
                local visible = pop > 0.012 or math.abs(sp.Bubble.v) > 0.01
                bubble.Visible = visible
                bubble.Size = UDim2.fromOffset(D, D)
                bubble.Position = UDim2.fromOffset(c, cy)
                bubbleScale.Scale = math.max(sp.BPress.x * pop, 0.01)
                local vis = math.clamp((p - 0.45) / 0.45, 0, 1)
                local actOn = DIM.On and DIM.skin ~= nil
                bubbleIcon.ImageTransparency = actOn and 1 or (1 - vis)
                if bubbleFallback then
                        bubbleFallback.Visible = (not actOn) and vis > 0.2
                end
                bubbleAct.ImageTransparency = (actOn and bubbleAct.Visible) and (1 - vis) or 1
                bubbleActText.TextTransparency = (actOn and bubbleActText.Visible) and (1 - vis) or 1
                bubbleRing.Transparency = actOn and (1 - vis) or 1
                neck.Visible = false
                hitPad.Size = UDim2.fromOffset(Wv + HITPAD * 2, H + HITPAD * 2)
                hitPad.Position = UDim2.fromOffset(ox, -HITPAD)
                if currentView then
                        local t = currentView.Tick
                        if t then
                                t(dt)
                        end
                end
                if settle then
                        sleep()
                end
        end
        task.spawn(function()
                local last = os.clock()
                local fpsT = last
                while not destroyed do
                        task.wait(0.1)
                        if destroyed then
                                break
                        end
                        local now = os.clock()
                        local dt = now - last
                        last = now
                        if alwaysOn() then
                                wake()
                        else
                                serviceStep(dt, driver == nil)
                                if now - fpsT >= 0.5 then
                                        fpsT = now
                                        local d1 = RunService.RenderStepped:Wait()
                                        if d1 > 0 then
                                                fpsVal = fpsVal * 0.5 + (1 / d1) * 0.5
                                        end
                                end
                                if not driver and (not springsRest() or viewSmooth()) then
                                        wake()
                                end
                        end
                end
        end)
        wake()
        function Island:Notify(d)
                d = d or {}
                if Island.BCToastOn and Island.BCToastOn() then
                        return Island.BCToastPush("info", d, true)
                end
                local dur = d.Duration or cfg.DefaultDuration
                local hasContent = d.Content ~= nil and tostring(d.Content) ~= ""
                local hasValue = d.Value ~= nil and tostring(d.Value) ~= ""
                if d.Style == "Pill" or not (hasContent or hasValue) then
                        return enqueue(pillJob({ Icon = d.Icon, Text = d.Title or d.Content or "", Color = d.Color }, dur))
                end
                return enqueue(wideJob(d, dur))
        end
        function Island:Status(d)
                d = d or {}
                return enqueue(pillJob({
                        Icon = d.Icon, Text = d.Text or d.Title or "", Right = d.Right, Color = d.Color,
                }, d.Duration or cfg.DefaultDuration))
        end
        function Island:Progress(d)
                d = d or {}
                local data = { Text = d.Title or "Progress", Value = d.Value or 0, Right = d.Right, Color = d.Color, Icon = d.Icon }
                local job = pillJob(data, d.Duration)
                job.sticky = true
                local function refresh()
                        if current == job and job.view then
                                local W = job.view.Set(job.data)
                                compactNow = W <= 300
                                setSize(W, SPEC.PillH, SPEC.Idle.R)
                                refreshBubble()
                        end
                end
                enqueue(job)
                local h = {}
                function h:Set(value, text, color)
                        if value ~= nil then
                                data.Value = value
                        end
                        if text then
                                data.Text = text
                        end
                        if color then
                                data.Color = color
                        end
                        refresh()
                end
                function h:Done(text)
                        data.Value = 1
                        data.Text = text or data.Text
                        data.Color = C.Green
                        refresh()
                        task.delay(1.2, function()
                                dismissJob(job)
                        end)
                end
                function h:Close()
                        dismissJob(job)
                end
                return h
        end
        local function liveHandle(kind)
                local h = {}
                function h:Set(t)
                        local lv = lives[kind]
                        if not lv then
                                return
                        end
                        for k, v in pairs(t or {}) do
                                lv.data[k] = v
                        end
                        refreshLive(lv)
                end
                function h:Expand(sec)
                        local lv = lives[kind]
                        if not lv then
                                return
                        end
                        if current and current.live == lv then
                                touch()
                                return
                        end
                        enqueue(liveJob(lv, true, sec))
                end
                function h:Stop()
                        local lv = lives[kind]
                        if lv then
                                removeLive(lv)
                        end
                end
                function h:Active()
                        return lives[kind] ~= nil
                end
                return h
        end
        local function openLive(kind, d, intro)
                d = d or {}
                local lv = lives[kind]
                local fresh = lv == nil
                local newTarget = (not fresh) and (tostring(lv.data.Title) ~= tostring(d.Title))
                if fresh then
                        lv = { kind = kind, data = {} }
                        lives[kind] = lv
                end
                for k, v in pairs(d) do
                        lv.data[k] = v
                end
                pickLive()
                if intro ~= false and (fresh or newTarget) then
                        if current and current.isLive and current.live ~= lv then
                                current = nil
                        end
                        if current and current.live == lv then
                                refreshLive(lv)
                        else
                                enqueue(liveJob(lv, true))
                        end
                else
                        refreshLive(lv)
                        if not current then
                                goIdle()
                        end
                end
                return liveHandle(kind)
        end
        function Island:Detect(d)
                return openLive("track", d, d and d.Intro)
        end
        function Island:Farm(d)
                return openLive("farm", d, d and d.Intro)
        end
        function Island:Finish(d)
                d = d or {}
                local job = { kind = "result", data = d, urgent = true, dur = d.Duration or 2.6 }
                job.start = function(j)
                        local v = getView("result", buildResult)
                        v.Set(j.data)
                        j.view = v
                        present(v, SPEC.Result.W, SPEC.Result.H, SPEC.Result.R, {})
                end
                return enqueue(job)
        end
        function Island:FormatNumber(n)
                n = tonumber(n) or 0
                local a = math.abs(n)
                if a >= 1e9 then
                        return string.format("%.1fB", n / 1e9)
                elseif a >= 1e6 then
                        return string.format("%.1fM", n / 1e6)
                elseif a >= 1e3 then
                        return string.format("%.1fK", n / 1e3)
                end
                return tostring(math.floor(n + 0.5))
        end
        function Island:Media(d)
                d = d or {}
                local data = {
                        Title = d.Title, Artist = d.Artist, Cover = d.Cover, Playing = d.Playing == true,
                        Position = d.Position, Length = d.Length, Progress = d.Progress,
                        OnPlay = d.OnPlay, OnPrev = d.OnPrev, OnNext = d.OnNext,
                }
                local lv = { kind = "media", data = data }
                lives.media = lv
                pickLive()
                local mv = getView("media", buildMedia)
                if not mv.wired then
                        mv.wired = true
                        mv.Play.Activated:Connect(function()
                                touch()
                                local dd = mv.data
                                if not dd then
                                        return
                                end
                                dd.Playing = not dd.Playing
                                mv.Set(dd)
                                if dd.OnPlay then
                                        task.spawn(pcall, dd.OnPlay, dd.Playing)
                                end
                        end)
                        mv.Prev.Activated:Connect(function()
                                touch()
                                local dd = mv.data
                                if dd and dd.OnPrev then
                                        task.spawn(pcall, dd.OnPrev)
                                end
                        end)
                        mv.Next.Activated:Connect(function()
                                touch()
                                local dd = mv.data
                                if dd and dd.OnNext then
                                        task.spawn(pcall, dd.OnNext)
                                end
                        end)
                        mv.Collapse.Activated:Connect(function()
                                if current and current.live and current.live.kind == "media" then
                                        dismissJob(current)
                                end
                        end)
                end
                if current and current.isLive then
                        current = nil
                end
                enqueue(liveJob(lv, true, cfg.DefaultDuration))
                local h = {}
                function h:Set(t)
                        for k, v in pairs(t or {}) do
                                data[k] = v
                        end
                        if mv.data == data then
                                mv.Set(data)
                        end
                        if currentView == views.live and live == lv then
                                views.live.Set()
                        end
                end
                function h:Stop()
                        if lives.media == lv then
                                removeLive(lv)
                        end
                end
                return h
        end
        function Island:Verify(d)
                d = d or {}
                local job = { kind = "verify", data = d, sticky = true, dur = d.Duration }
                job.start = function()
                        local v = getView("verify", buildVerify)
                        v.Set("loading")
                        present(v, SPEC.Square.W, SPEC.Square.H, SPEC.Square.R, {})
                end
                enqueue(job)
                local h = {}
                local function finish(state)
                        local v = views.verify
                        if v and current == job then
                                v.Set(state)
                        end
                        task.delay(1.4, function()
                                dismissJob(job)
                        end)
                end
                function h:Success()
                        finish("success")
                end
                function h:Fail()
                        finish("error")
                end
                function h:Close()
                        dismissJob(job)
                end
                return h
        end
        function Island:Dismiss()
                if current then
                        dismissJob(current)
                end
        end
        function Island:SetScale(s)
                cfg.Scale = s
                fit()
        end
        function Island:Refit()
                fit()
        end
        function Island:GetBubbleCenter()
                local sc = uiScale.Scale
                local ap0 = root.AbsolutePosition
                local c = sp.W.t / 2 + SPEC.Bubble.Gap / 2
                return V2(ap0.X + c * sc, ap0.Y + (SPEC.Idle.H / 2) * sc)
        end
        function Island:SetTop(y)
                cfg.Top = y
                fit()
        end
        function Island:SetVisible(b)
                gui.Enabled = b ~= false
        end
        do
                local pv = getView("panel", buildPanel)
                pv.Toggle.Activated:Connect(function()
                        if window.Toggle then
                                window:Toggle()
                        end
                end)
                pv.Done.Activated:Connect(function()
                        if current and current.kind == "panel" then
                                dismissJob(current)
                        end
                end)
        end
        local STC = { red = C.StRed, yellow = C.StYellow, green = C.StGreen }
        function Island.BCToastOn()
                local f = _G.FARMX
                return f ~= nil and f.Enable ~= nil and f.Enable.BCToast == true and not destroyed and current ~= nil and sp.H.t >= 120
        end
        Island.BCToastQ = {}
        function Island.BCToastBuild()
                if Island.BCToastUI then
                        return Island.BCToastUI
                end
                local T = {}
                T.root = new("TextButton", {
                        Name = "WABCToast", AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.fromRGB(34, 34, 40),
                        AnchorPoint = V2(0.5, 0), Position = U2(0.5, 0, 0, -70), Size = U2(1, -20, 0, 46), Visible = false, ZIndex = 30, Parent = island,
                })
                corner(T.root, 16)
                new("UIStroke", { Thickness = 1, Color = C.White, Transparency = 0.82, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = T.root })
                T.disc = frame({ BackgroundColor3 = C.Blue, AnchorPoint = V2(0, 0.5), Position = U2(0, 10, 0.5, 0), Size = UDim2.fromOffset(28, 28), ZIndex = 31, Parent = T.root })
                corner(T.disc)
                T.ds = new("UIScale", { Scale = 1, Parent = T.disc })
                T.img = new("ImageLabel", {
                        BackgroundTransparency = 1, AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16),
                        ImageColor3 = Color3.fromRGB(12, 12, 16), ZIndex = 32, Parent = T.disc,
                })
                T.title = label(T.root, {
                        Font = FONTB, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 48, 0.5, 0), Size = U2(1, -60, 0, 18), ZIndex = 31, Text = "",
                })
                T.desc = label(T.root, {
                        Font = FONT, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = V2(0, 0.5), Position = U2(0, 48, 0.5, 9), Size = U2(1, -60, 0, 14), ZIndex = 31, Text = "", Visible = false,
                })
                T.bar = frame({ BackgroundColor3 = C.White, BackgroundTransparency = 0.2, AnchorPoint = V2(0.5, 1), Position = U2(0.5, 0, 1, -2), Size = U2(1, -32, 0, 2), ZIndex = 31, Parent = T.root })
                corner(T.bar)
                T.root.Activated:Connect(function()
                        Island.BCToastSkip = true
                end)
                Island.BCToastUI = T
                return T
        end
        function Island.BCToastRun()
                if Island.BCToastBusy then
                        return
                end
                Island.BCToastBusy = true
                task.spawn(function()
                        local T = Island.BCToastBuild()
                        while #Island.BCToastQ > 0 and Island.BCToastOn() do
                                local it = table.remove(Island.BCToastQ, 1)
                                local col = STC[it.level] or C.Blue
                                T.disc.BackgroundColor3, T.bar.BackgroundColor3 = col, col
                                local ic = ({ red = "x", yellow = "triangle-alert", green = "check" })[it.level] or "info"
                                local okI = false
                                pcall(function()
                                        okI = applyIcon(T.img, ic, Creator) and true or false
                                end)
                                T.img.Visible = okI
                                T.img.ImageColor3 = Color3.fromRGB(12, 12, 16)
                                local two = it.desc ~= nil and tostring(it.desc) ~= "" and tostring(it.desc) ~= it.title
                                T.title.Text = it.title
                                T.desc.Text = two and tostring(it.desc) or ""
                                T.desc.Visible = two
                                T.title.Position = U2(0, 48, 0.5, two and -8 or 0)
                                T.root.Position = U2(0.5, 0, 0, -70)
                                T.root.Visible = true
                                T.ds.Scale = 0.3
                                tw(T.root, 0.4, { Position = U2(0.5, 0, 0, 12) }, BACK, EOUT)
                                tw(T.ds, 0.5, { Scale = 1 }, BACK, EOUT)
                                local hold = math.clamp(tonumber(it.dur) or 2.6, 1.8, 4)
                                T.bar.Size = U2(1, -32, 0, 2)
                                tw(T.bar, hold, { Size = U2(0, 0, 0, 2) }, Enum.EasingStyle.Linear, EOUT)
                                Island.BCToastSkip = false
                                local t0 = os.clock()
                                while not destroyed and Island.BCToastOn() and not Island.BCToastSkip and os.clock() - t0 < hold do
                                        task.wait(0.05)
                                end
                                tw(T.root, 0.26, { Position = U2(0.5, 0, 0, -70) }, Enum.EasingStyle.Quint, EIN)
                                task.wait(0.28)
                                T.root.Visible = false
                        end
                        Island.BCToastBusy = false
                        if not destroyed and #Island.BCToastQ > 0 then
                                local rest = Island.BCToastQ
                                Island.BCToastQ = {}
                                for _, it in ipairs(rest) do
                                        pcall(function()
                                                if it.notify then
                                                        Island:Notify(it.d)
                                                else
                                                        Island:StatusPill(it.level, it.d)
                                                end
                                        end)
                                end
                        end
                end)
        end
        function Island.BCToastPush(level, d, isNotify)
                local q = Island.BCToastQ
                if #q >= 3 then
                        table.remove(q, 1)
                end
                q[#q + 1] = {
                        level = level, d = d, notify = isNotify, title = tostring(d.Text or d.Title or d.Content or ""),
                        desc = d.Description or ((isNotify and d.Title and d.Content) and d.Content or nil), dur = d.Duration,
                }
                Island.BCToastRun()
        end
        local SP = { tok = 0, shown = false, level = nil, text = nil, card = false, tweens = {}, title = nil, desc = nil, icon = nil, lastTouch = 0 }
        local stH = SPEC.PillH
        local stLm, stDot, stGap, stRm = stH * 0.4, stH * 0.31, stH * 0.33, stH * 0.5
        local stMinW = stH * 1.35
        local sPill = frame({
                Name = "StatusPill", BackgroundColor3 = C.Black, AnchorPoint = V2(0.5, 0), Position = UDim2.fromOffset(0, SPEC.Idle.H + 8),
                Size = UDim2.fromOffset(stMinW, stH), ClipsDescendants = true, Visible = false, ZIndex = 1, Parent = root,
        })
        local sCorner = corner(sPill, stH / 2)
        local sHalo = frame({
                Name = "Halo", BackgroundColor3 = C.StGreen, BackgroundTransparency = 0.65, AnchorPoint = V2(0.5, 0.5),
                Position = UDim2.fromOffset(stLm + stDot / 2, stH / 2), Size = UDim2.fromOffset(stH * 0.45, stH * 0.45), ZIndex = 1, Parent = sPill,
        })
        corner(sHalo)
        local sDot = frame({
                Name = "Dot", BackgroundColor3 = C.StGreen, AnchorPoint = V2(0.5, 0.5),
                Position = UDim2.fromOffset(stLm + stDot / 2, stH / 2), Size = UDim2.fromOffset(stDot, stDot), ZIndex = 2, Parent = sPill,
        })
        corner(sDot)
        local sText = label(sPill, {
                Name = "Text", Font = FONTB, TextSize = math.floor(stH * 0.40), TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(stLm + stDot + stGap, stH / 2), Size = UDim2.fromOffset(40, stH), Text = "", ZIndex = 2,
        })
        local sIcon = new("ImageLabel", {
                Name = "CardIcon", BackgroundTransparency = 1, AnchorPoint = V2(0, 0.5), Position = UDim2.fromOffset(stLm, stH * 1.7),
                Size = UDim2.fromOffset(stH * 1.2, stH * 1.2), ImageTransparency = 1, Visible = false, ZIndex = 2, Parent = sPill,
        })
        local sTitle = label(sPill, {
                Name = "CardTitle", Font = FONTB, TextSize = math.floor(stH * 0.45), TextColor3 = C.White, TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(stLm + stH * 1.2 + stGap, stH * 0.35),
                Size = UDim2.fromOffset(200, stH * 0.6), Text = "", TextTransparency = 1, Visible = false, ZIndex = 2,
        })
        local sDesc = label(sPill, {
                Name = "CardDesc", Font = FONT, TextSize = math.floor(stH * 0.30), TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, TextTruncate = Enum.TextTruncate.AtEnd,
                Position = UDim2.fromOffset(stLm + stH * 1.2 + stGap, stH * 0.95), Size = UDim2.fromOffset(200, stH * 0.30 * 3 * 1.25),
                Text = "", TextTransparency = 1, Visible = false, ZIndex = 2,
        })
        local sHit = new("TextButton", {
                Name = "StatusHit", BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = sPill,
        })
        local function spCancel()
                SP.tok = SP.tok + 1
                for _, t in ipairs(SP.tweens) do
                        pcall(function()
                                t:Cancel()
                        end)
                end
                SP.tweens = {}
                return SP.tok
        end
        local function spTw(o, t, props, style, dir)
                local tween = tw(o, t, props, style, dir)
                SP.tweens[#SP.tweens + 1] = tween
                return tween
        end
        local function spMaxW()
                local cam = workspace.CurrentCamera
                local vpx = cam and cam.ViewportSize.X or 1920
                return math.max(stMinW, math.min(330, (vpx * 0.9) / math.max(uiScale.Scale, 0.1)))
        end
        local function spPillW(text)
                return math.clamp(stLm + stDot + stGap + textW(text, sText.TextSize, FONTB) + stRm, stMinW, spMaxW())
        end
        local function spTextW(text)
                return math.min(textW(text, sText.TextSize, FONTB) + 4, spMaxW() - (stLm + stDot + stGap + stRm))
        end
        local function spPillContent(t, dur)
                spTw(sDot, dur, { BackgroundTransparency = t }, QUAD, EOUT)
                spTw(sHalo, dur, { BackgroundTransparency = t == 0 and 0.65 or 1 }, QUAD, EOUT)
                spTw(sText, dur, { TextTransparency = t }, QUAD, EOUT)
        end
        local function spCardContent(show, dur)
                sIcon.Visible, sTitle.Visible, sDesc.Visible = true, true, true
                local t = show and 0 or 1
                spTw(sIcon, dur, { ImageTransparency = t }, QUAD, EOUT)
                spTw(sTitle, dur, { TextTransparency = t }, QUAD, EOUT)
                spTw(sDesc, dur, { TextTransparency = t }, QUAD, EOUT)
        end
        local function spHideCard()
                sIcon.Visible, sTitle.Visible, sDesc.Visible = false, false, false
                sIcon.ImageTransparency, sTitle.TextTransparency, sDesc.TextTransparency = 1, 1, 1
        end
        local function spCollapseCard(tok)
                if not SP.card then
                        return
                end
                SP.card = false
                spCardContent(false, 0.15)
                task.wait(0.15)
                if SP.tok ~= tok or destroyed then
                        return
                end
                spTw(sPill, 0.2, { Size = UDim2.fromOffset(spPillW(SP.text or ""), stH) }, Enum.EasingStyle.Quint, EOUT)
                spTw(sCorner, 0.2, { CornerRadius = UD(0, stH / 2) }, Enum.EasingStyle.Quint, EOUT)
                task.wait(0.2)
                if SP.tok ~= tok or destroyed then
                        return
                end
                spHideCard()
                spPillContent(0, 0.25)
        end
        local function spExpandCard()
                if SP.card or not SP.shown or not (SP.title or SP.desc) then
                        return
                end
                local tok = spCancel()
                SP.card = true
                SP.lastTouch = os.clock()
                task.spawn(function()
                        spPillContent(1, 0.1)
                        task.wait(0.1)
                        if SP.tok ~= tok or destroyed then
                                return
                        end
                        local W = math.min(stH * 10.8, spMaxW() + 80)
                        sTitle.Text, sDesc.Text = tostring(SP.title or SP.text or ""), tostring(SP.desc or "")
                        sTitle.Size = UDim2.fromOffset(W - (stLm + stH * 1.2 + stGap) - stLm, stH * 0.6)
                        sDesc.Size = UDim2.fromOffset(W - (stLm + stH * 1.2 + stGap) - stLm, stH * 0.30 * 3 * 1.25)
                        sIcon.Visible = false
                        local okI = false
                        if SP.icon then
                                okI = applyIcon(sIcon, SP.icon, Creator) and true or false
                        end
                        sIcon.Visible = okI
                        spTw(sPill, 0.28, { Size = UDim2.fromOffset(W, stH * 3.4) }, Enum.EasingStyle.Quint, EOUT)
                        spTw(sCorner, 0.28, { CornerRadius = UD(0, stH * 0.75) }, Enum.EasingStyle.Quint, EOUT)
                        task.wait(0.28)
                        if SP.tok ~= tok or destroyed then
                                return
                        end
                        spCardContent(true, 0.2)
                        task.spawn(function()
                                while SP.tok == tok and SP.card and not destroyed do
                                        task.wait(0.25)
                                        if os.clock() - SP.lastTouch >= cfg.CollapseAfter then
                                                if SP.tok == tok and SP.card then
                                                        local t2 = spCancel()
                                                        spCollapseCard(t2)
                                                end
                                                break
                                        end
                                end
                        end)
                end)
        end
        local sPressed, sHeld, sPressTok = false, false, 0
        sHit.InputBegan:Connect(function(i)
                if not isPress(i) then
                        return
                end
                SP.lastTouch = os.clock()
                sPressed, sHeld = true, false
                sPressTok = sPressTok + 1
                local pt = sPressTok
                task.delay(cfg.HoldTime, function()
                        if sPressed and sPressTok == pt and not destroyed then
                                sHeld = true
                                spExpandCard()
                        end
                end)
        end)
        sHit.InputEnded:Connect(function(i)
                if not isPress(i) then
                        return
                end
                sPressed = false
                if sHeld then
                        sHeld = false
                        return
                end
                if SP.card then
                        local t2 = spCancel()
                        task.spawn(spCollapseCard, t2)
                else
                        spExpandCard()
                end
        end)
        SP.drain = function(minRank)
                local q = SP.queue
                if not q or #q == 0 or destroyed then
                        return
                end
                local bi
                for i = 1, #q do
                        if q[i].rank >= (minRank or 0) and (not bi or q[i].rank > q[bi].rank) then
                                bi = i
                        end
                end
                if not bi then
                        return
                end
                local nxt = table.remove(q, bi)
                task.defer(function()
                        if not destroyed then
                                Island:StatusPill(nxt.level, nxt.d)
                        end
                end)
        end
        function Island:StatusPill(level, d)
                if destroyed then
                        return
                end
                d = d or {}
                local rank = ({ red = 3, yellow = 2, green = 1 })[level] or 1
                local fxd = _G.FARMX
                if fxd and fxd.Enable.DotArbiter and d.Duration and not d.Keep and d.Duration > fxd.Cfg.DotHold then
                        local d2 = {}
                        for k, v in pairs(d) do
                                d2[k] = v
                        end
                        d2.Duration = fxd.Cfg.DotHold
                        d = d2
                end
                if fxd and fxd.Enable.DotArbiter and SP.shown and SP.rank and os.clock() < (SP.expire or 0) then
                        local nowA = os.clock()
                        local lower = rank < SP.rank
                        local tooSoon = rank == SP.rank and nowA < (SP.minUntil or 0)
                        if lower or tooSoon then
                                local qtext = tostring(d.Text or d.Title or "")
                                SP.queue = SP.queue or {}
                                for i = #SP.queue, 1, -1 do
                                        if SP.queue[i].level == level and SP.queue[i].text == qtext then
                                                table.remove(SP.queue, i)
                                        end
                                end
                                SP.queue[#SP.queue + 1] = { level = level, d = d, rank = rank, text = qtext }
                                if #SP.queue > 5 then
                                        table.remove(SP.queue, 1)
                                end
                                if tooSoon then
                                        SP.qtk = (SP.qtk or 0) + 1
                                        local qtk = SP.qtk
                                        task.delay(math.max((SP.minUntil or 0) - nowA, 0) + 0.02, function()
                                                if SP.qtk == qtk and SP.shown and not destroyed then
                                                        SP.drain(SP.rank)
                                                end
                                        end)
                                end
                                return
                        end
                end
                if fxd and fxd.Enable.DotNative then
                        local nowN = os.clock()
                        local jobN = pillJob({ Dot = STC[level] or STC.green, Kind = level, Text = tostring(d.Text or d.Title or ""), Sub = d.Description }, d.Duration)
                        jobN.urgent = rank >= 2
                        jobN.isDot = true
                        jobN.onEnd = function()
                                if SP.job == jobN then
                                        SP.job, SP.shown, SP.rank, SP.expire = nil, false, nil, 0
                                        if SP.drain then
                                                SP.drain(0)
                                        end
                                end
                        end
                        SP.job, SP.shown, SP.rank, SP.level = jobN, true, rank, level
                        SP.expire = d.Duration and (nowN + d.Duration) or math.huge
                        SP.minUntil = nowN + (fxd.Cfg.DotMinShow or 0.6)
                        enqueue(jobN)
                        return
                end
                local text = tostring(d.Text or d.Title or "")
                local col = STC[level] or STC.green
                local first = not SP.shown
                local wasCard = SP.card
                local tok = spCancel()
                SP.rank = rank
                SP.expire = d.Duration and (os.clock() + d.Duration) or math.huge
                SP.minUntil = os.clock() + ((fxd and fxd.Cfg.DotMinShow) or 0.6)
                if SP.shown and SP.level and STC[SP.level] then
                        sDot.BackgroundColor3, sHalo.BackgroundColor3 = STC[SP.level], STC[SP.level]
                end
                local t0 = os.clock()
                SP.title, SP.desc, SP.icon = d.Title ~= d.Text and d.Title or nil, d.Description, d.Icon
                task.spawn(function()
                        local function alive()
                                return SP.tok == tok and not destroyed
                        end
                        local dii = _G.FARMX and _G.FARMX.Enable.DotInIsland
                        sPill.Position = UDim2.fromOffset(0, dii and 0 or (SPEC.Idle.H + 8))
                        sPill.ZIndex = dii and 6 or 1
                        sPill.Visible = true
                        if wasCard then
                                SP.card = false
                                spHideCard()
                                sCorner.CornerRadius = UD(0, stH / 2)
                                spPillContent(0, 0.01)
                        end
                        if first then
                                sDot.BackgroundColor3, sHalo.BackgroundColor3 = col, col
                                sText.Text = text
                                sText.Size = UDim2.fromOffset(spTextW(text), stH)
                                sPill.Size = UDim2.fromOffset(stMinW, stH)
                                SP.level, SP.text, SP.shown = level, text, true
                                spPillContent(0, 0.01)
                                spTw(sPill, 0.4, { Size = UDim2.fromOffset(spPillW(text), stH) }, Enum.EasingStyle.Quint, EOUT)
                                task.wait(0.4)
                        else
                                if SP.level ~= level then
                                        SP.level = level
                                        spTw(sDot, 0.22, { BackgroundColor3 = col }, QUAD, EOUT)
                                        spTw(sHalo, 0.22, { BackgroundColor3 = col }, QUAD, EOUT)
                                        task.wait(0.22)
                                        if not alive() then
                                                return
                                        end
                                end
                                if SP.text ~= text then
                                        spTw(sPill, 0.32, { Size = UDim2.fromOffset(stMinW, stH) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                                        task.wait(0.32)
                                        if not alive() then
                                                return
                                        end
                                        SP.text = text
                                        sText.Text = text
                                        sText.Size = UDim2.fromOffset(spTextW(text), stH)
                                        task.wait(0.08)
                                        if not alive() then
                                                return
                                        end
                                        spTw(sPill, 0.4, { Size = UDim2.fromOffset(spPillW(text), stH) }, Enum.EasingStyle.Quint, EOUT)
                                        task.wait(0.4)
                                else
                                        spTw(sPill, 0.2, { Size = UDim2.fromOffset(spPillW(text), stH) }, Enum.EasingStyle.Quint, EOUT)
                                end
                        end
                        if alive() and d.Duration then
                                task.delay(math.max(d.Duration - (os.clock() - t0), 0.05), function()
                                        if SP.tok == tok and not destroyed then
                                                Island:StatusStop()
                                        end
                                end)
                        end
                end)
        end
        function Island:StatusStop()
                if not SP.shown then
                        return
                end
                if SP.job then
                        local jb = SP.job
                        SP.job, SP.shown, SP.rank, SP.expire = nil, false, nil, 0
                        if current == jb then
                                dismissJob(jb)
                        else
                                removeQueued(jb)
                        end
                        if SP.drain then
                                SP.drain(0)
                        end
                        return
                end
                local tok = spCancel()
                SP.shown, SP.card, SP.level, SP.text = false, false, nil, nil
                SP.rank, SP.expire = nil, nil
                spPillContent(1, 0.2)
                spTw(sPill, 0.25, { Size = UDim2.fromOffset(stMinW, stH) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                task.delay(0.27, function()
                        if SP.tok == tok and not destroyed then
                                sPill.Visible = false
                                spHideCard()
                                sCorner.CornerRadius = UD(0, stH / 2)
                        end
                end)
                if SP.drain then
                        SP.drain(0)
                end
        end
        local oOpen, oClose, oDestroy = window.Open, window.Close, window.Destroy
        local oNotify = WindUI and WindUI.Notify
        window.IsOpenButtonEnabled = false
        pcall(function()
                if window.OpenButtonMain then
                        window.OpenButtonMain:Visible(false)
                end
        end)
        local bootT = os.clock()
        window.Open = function(self, ...)
                if not destroyed then
                        local fxo = _G.FARMX
                        local only = not (fxo and fxo.Enable and fxo.Enable.OnlyBubbleOpens == false)
                        if only and window.Closed == true and not window.__BubbleOpen and os.clock() - bootT > 4 then
                                return
                        end
                        setWindowOpen(true)
                end
                local r1 = oOpen(self, ...)
                if not destroyed and Creator and Creator.WAStackSide then
                        task.delay(0.12, function() pcall(Creator.WAStackSide, window) end)
                end
                return r1
        end
        window.Close = function(self, ...)
                if not destroyed then
                        setWindowOpen(false)
                end
                return oClose(self, ...)
        end
        window.Destroy = function(self, ...)
                Island:Destroy()
                return oDestroy(self, ...)
        end
        if WindUI and oNotify and cfg.ReplaceNotify then
                WindUI.Notify = function(self, nc)
                        nc = nc or {}
                        if destroyed or nc.Buttons or nc.Callback then
                                return oNotify(self, nc)
                        end
                        local ok = pcall(function()
                                Island:Notify({
                                        Title = nc.Title, Content = nc.Content, Icon = nc.Icon, Duration = nc.Duration,
                                        Value = nc.Value, Unit = nc.Unit,
                                })
                        end)
                        if not ok then
                                return oNotify(self, nc)
                        end
                        return { Close = function() end, Destroy = function() end }
                end
        end
        if WindUI then
                WindUI.NotifyRed = function(_, d)
                        if not destroyed then
                                Island:StatusPill("red", d)
                        end
                end
                WindUI.NotifyYellow = function(_, d)
                        if not destroyed then
                                Island:StatusPill("yellow", d)
                        end
                end
                WindUI.NotifyGreen = function(_, d)
                        if not destroyed then
                                Island:StatusPill("green", d)
                        end
                end
                WindUI.NotifyRedDot, WindUI.NotifyYellowDot, WindUI.NotifyGreenDot = WindUI.NotifyRed, WindUI.NotifyYellow, WindUI.NotifyGreen
                WindUI.NotifyDot = function(_, color, content, duration)
                        if destroyed then return end
                        local lvN = ({ g = "green", green = "green", y = "yellow", yellow = "yellow", r = "red", red = "red" })[string.lower(tostring(color))] or "green"
                        Island:StatusPill(lvN, { Text = tostring(content or ""), Duration = tonumber(duration) or cfg.DefaultDuration, Keep = true })
                end
        end
        local DIM_COL = ACT_COL
        local function dimTrace(code, a)
                local f = _G.FARMX
                if f and f.TraceAdd then
                        pcall(f.TraceAdd, code, tostring(a))
                end
        end
        local function dimMainColor()
                if SP.shown then
                        return DIM_COL[SP.level]
                end
                if current then
                        if current.kind == "result" then
                                return DIM_COL.result
                        end
                        if current.isLive and current.live then
                                return DIM_COL[current.live.kind]
                        end
                        return nil
                end
                if live then
                        return DIM_COL[live.kind]
                end
                return nil
        end
        function DIM.SetGlow(color)
                local want = DIM.On and DIM.Glow and color ~= nil
                if want then
                        if not GLOW.on then
                                GLOW.on = true
                                for gi = 1, #GLOW.pads do
                                        GLOW.frames[gi].Visible = true
                                end
                                rimStroke.Transparency = 0.65
                                if not GLOW.rimTween then
                                        GLOW.rimTween = TweenService:Create(rimGrad, TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), { Rotation = 360 })
                                end
                                GLOW.rimTween:Play()
                        end
                        if color ~= GLOW.color then
                                GLOW.color = color
                                for gi = 1, #GLOW.pads do
                                        TweenService:Create(GLOW.frames[gi], TweenInfo.new(color == ACT_COL.media and 0.7 or 0.35), { BackgroundColor3 = color, BackgroundTransparency = GLOW.trans[gi] }):Play()
                                end
                        end
                elseif GLOW.on then
                        GLOW.on, GLOW.color = false, nil
                        for gi = 1, #GLOW.pads do
                                GLOW.frames[gi].BackgroundTransparency = 1
                                GLOW.frames[gi].Visible = false
                        end
                        rimStroke.Transparency = 1
                        if GLOW.rimTween then
                                GLOW.rimTween:Cancel()
                        end
                end
        end
        do
                local base = ACT_COL.media
                task.spawn(function()
                        while not destroyed do
                                task.wait(0.5)
                                if destroyed then
                                        return
                                end
                                local en = _G.FARMX and _G.FARMX.Enable
                                local d = lives.media and lives.media.data
                                if d and d.Playing == true and not (en and en.IslandMusicRainbow == false) then
                                        ACT_COL.media = rainbowAt(os.clock(), 10, 2)
                                elseif ACT_COL.media ~= base then
                                        ACT_COL.media = base
                                end
                        end
                end)
        end
        function DIM.PromoteLive(kind)
                local lvT = lives[kind]
                if not lvT or destroyed then
                        return
                end
                if current and current.kind == "card" and current.view then
                        current.view.Go(({ media = "music", timer = "timer", stopwatch = "watch" })[kind] or "home")
                        return
                end
                if current and current.live == lvT then
                        touch()
                        return
                end
                if current and current.isLive then
                        current = nil
                end
                dimTrace("DIM_PROMOTE", kind)
                enqueue(liveJob(lvT, true, cfg.LiveIntro))
        end
        function DIM.Flash()
                if not GLOW.on then
                        return
                end
                task.spawn(function()
                        for _ = 1, 3 do
                                if destroyed then
                                        return
                                end
                                for gi = 1, #GLOW.pads do
                                        tw(GLOW.frames[gi], 0.125, { BackgroundTransparency = math.max(0.35, GLOW.trans[gi] - 0.25) })
                                end
                                task.wait(0.125)
                                for gi = 1, #GLOW.pads do
                                        tw(GLOW.frames[gi], 0.125, { BackgroundTransparency = GLOW.trans[gi] })
                                end
                                task.wait(0.125)
                        end
                end)
        end
        function DIM.Tick()
                if not DIM.On or destroyed then
                        for _, k in ipairs({ "timer", "stopwatch" }) do
                                if lives[k] then
                                        removeLive(lives[k])
                                end
                        end
                        if DIM.skin then
                                DIM.skin = nil
                                DIM.SetBubbleSkin(nil)
                                refreshBubble()
                        end
                        DIM.SetGlow(nil)
                        return
                end
                local now = os.clock()
                local okA, acts = pcall(function() return DIM.Acts and DIM.Acts() or {} end)
                if not okA or type(acts) ~= "table" then
                        acts = {}
                end
                local byKind = {}
                for _, a in ipairs(acts) do
                        byKind[a.kind] = a
                end
                for _, k in ipairs({ "timer", "stopwatch" }) do
                        if byKind[k] and not lives[k] then
                                lives[k] = { kind = k, data = {} }
                                refreshLive(lives[k])
                        elseif not byKind[k] and lives[k] then
                                removeLive(lives[k])
                        end
                end
                local mainKey
                if SP.shown then
                        mainKey = nil
                elseif current then
                        if current.kind == "card" then
                                mainKey = current.view and current.view.activeKind and current.view.activeKind() or nil
                        elseif current.isLive and current.live then
                                mainKey = current.live.kind
                        end
                else
                        mainKey = live and live.kind or nil
                end
                local resultC
                if DIM.result and now < DIM.result then
                        resultC = { key = "result", kind = "result", icon = "check", color = DIM_COL.result }
                end
                local cands = {}
                for _, k in ipairs({ "timer", "stopwatch" }) do
                        local a = byKind[k]
                        if a and mainKey ~= k then
                                cands[#cands + 1] = { key = k, kind = k, icon = a.icon, text = a.text, ring = a.ring, color = DIM_COL[k] }
                        end
                end
                local aK = lives.farm and "farm" or (lives.track and "track" or nil)
                if aK and mainKey ~= aK then
                        cands[#cands + 1] = { key = aK, kind = aK, icon = (aK == "farm") and "target" or "map-pin", color = DIM_COL[aK] }
                end
                if byKind.media and mainKey ~= "media" then
                        cands[#cands + 1] = { key = "media", kind = "media", icon = "music", color = DIM_COL.media }
                end
                local pool = cands
                local pick
                if resultC then
                        pick = resultC
                        pool = { resultC }
                        for _, c in ipairs(cands) do
                                pool[#pool + 1] = c
                        end
                else
                        local cyc = tonumber(DIM.CycleSec) or 0
                        if #cands >= 2 and cyc > 0 then
                                pick = cands[(math.floor(now / cyc) % #cands) + 1]
                        else
                                pick = cands[1]
                        end
                end
                if pick and DIM.skin and pick.key ~= DIM.skin.key and (now - DIM.changedAt) < (tonumber(DIM.MinShow) or 0.35) then
                        for _, c in ipairs(pool) do
                                if c.key == DIM.skin.key then
                                        pick = c
                                        break
                                end
                        end
                end
                local prevKey = DIM.skin and DIM.skin.key
                if (pick and pick.key) ~= prevKey then
                        DIM.changedAt = now
                        if pick then
                                dimTrace((pick.kind == "result" or pick.kind == "farm" or pick.kind == "track") and "DIM_DEMOTE" or "DIM_BUBBLE", pick.key)
                        else
                                dimTrace("DIM_BUBBLE", "none")
                        end
                end
                DIM.skin = pick
                DIM.SetBubbleSkin(pick)
                refreshBubble()
                DIM.SetGlow(dimMainColor())
        end
        local origStatusPill = Island.StatusPill
        function Island:StatusPill(level, d)
                if Island.BCToastOn and Island.BCToastOn() then
                        return Island.BCToastPush(level, d or {}, false)
                end
                if DIM.On and current and current.kind == "result" and not destroyed then
                        DIM.result = os.clock() + 4
                        pcall(dismissJob, current)
                end
                return origStatusPill(self, level, d)
        end
        function Island:Destroy()
                if destroyed then
                        return
                end
                destroyed = true
                resetPressState()
                for _, connection in ipairs(holdInputConnections) do
                        pcall(function() connection:Disconnect() end)
                end
                table.clear(holdInputConnections)
                pcall(spCancel)
                pcall(function() XC.destroy() end)
                if WindUI then
                        WindUI.NotifyRed, WindUI.NotifyYellow, WindUI.NotifyGreen = nil, nil, nil
                        WindUI.NotifyRedDot, WindUI.NotifyYellowDot, WindUI.NotifyGreenDot = nil, nil, nil
                        WindUI.NotifyDot = nil
                end
                Island.Wake = nil
                pcall(function()
                        if driver then
                                driver:Disconnect()
                                driver = nil
                        end
                end)
                if camConn then
                        pcall(function()
                                camConn:Disconnect()
                        end)
                end
                window.Open, window.Close, window.Destroy = oOpen, oClose, oDestroy
                if WindUI and oNotify then
                        WindUI.Notify = oNotify
                end
                gui:Destroy()
        end
        goIdle()
        window.Island = Island
        if WindUI then
                WindUI.Island = Island
        end
        function Island:CountInstances()
            if not self.Gui then return 0 end
            local n = 0
            pcall(function() n = #self.Gui:GetDescendants() end)
            return n
        end
        DIM.CountInstances = function() return Island:CountInstances() end
        return Island
end
return IS
end
do function a.a()
local b
local d={
New=nil,
Init=nil,
Shapes={
Circle={
Image="rbxassetid://111665032676235",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleOutline={
Image="rbxassetid://108556680453287",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleGlass={
Image="rbxassetid://95600044758841",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
SquircleH={
Image="rbxassetid://125083578015333",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHOutline={
Image="rbxassetid://107043713170567",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHGlass={
Image="rbxassetid://84819521201001",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
["SquircleH-TL-TR"]={
Image="rbxassetid://90680657206619",
Rect=Rect.new(807,512,807,512),
Radius=325,
AutoChange=false,
},
["SquircleH-BL-BR"]={
Image="rbxassetid://99216342056719",
Rect=Rect.new(0,512,0,512),
Radius=325,
AutoChange=false,
},
SquircleV={
Image="rbxassetid://124965260437653",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVOutline={
Image="rbxassetid://88808835404198",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVGlass={
Image="rbxassetid://124982801466667",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
Squircle={
Image="rbxassetid://89641024074289",
Rect=Rect.new(460,460,460,460),
Radius=310,
},
SquircleOutline={
Image="rbxassetid://74029063732681",
Rect=Rect.new(512,512,512,512),
Radius=310,
},
SquircleGlass={
Image="rbxassetid://131126436897551",
Rect=Rect.new(512,512,512,512),
Radius=310,
},
["Squircle-TL-TR"]={
Image="rbxassetid://75712142040725",
Rect=Rect.new(512,512,512,512),
Radius=310,
AutoChange=false,
},
["Squircle-BL-BR"]={
Image="rbxassetid://83676684425544",
Rect=Rect.new(512,0,512,0),
Radius=310,
AutoChange=false,
},Square=
{
Image="rbxassetid://82909646051652",
Rect=Rect.new(512,512,512,512),
Radius=512,
AutoChange=false,
},
},
}
function d.Init(e,f)
b=f
return e.New
end
function d.New(e,f,g,h,i,j,l)
local m={
Radius=f or 0,
Type=g or"Circle",
GetRadius=nil,
GetType=nil,
SetRadius=nil,
SetType=nil,
}
local p={
["Glass-0.7"]="SquircleGlass",
["Glass-1"]="SquircleGlass",
["Glass-1.4"]="SquircleGlass",
["Squircle-Outline"]="SquircleOutline",
}
local function GetShape(r)
return d.Shapes[p[r]or r]or d.Shapes.Circle
end
local r=b.New(j and"ImageButton"or"ImageLabel",{
Image="",
ScaleType=l~=false and"Slice"or nil,
SliceCenter=m.Type~="Squircle"and Rect.new(512,512,512,512)or nil,
SliceScale=1,
ThemeTag=h and h.ThemeTag or nil,
BackgroundTransparency=1,
},i)
for u,v in next,h do
if not table.find({"ThemeTag"},u)then
r[u]=v
end
end
function m.SetRadius(u,v)
m.Radius=v
r.SliceScale=math.max(v/GetShape(m.Type).Radius,0.0001)
return m
end
function m.SetType(u,v)
m.Type=v
local x=GetShape(v)
r.Image=x.Image
r.SliceCenter=x.Rect
m:SetRadius(m.Radius)
return m
end
function m.GetRadius(u)
return m.Radius
end
function m.GetType(u)
return m.Type
end
m:SetRadius(f)
m:SetType(g)
b.AddSignal(r:GetPropertyChangedSignal"AbsoluteSize",function()
local u=GetShape(m.Type)
if u.AutoChange==false then
return
end
if string.find(m.Type,"Squircle")then
local v=string.find(m.Type,"Glass")and"Glass"or nil
local x=string.find(m.Type,"Outline")and"Outline"or nil
local z=math.round(r.AbsoluteSize.X/b.UIScale)
local A=math.round(r.AbsoluteSize.Y/b.UIScale)
local B=m.Radius~=0 and m.Radius or math.min(z,A)/2
local C=d.Shapes.Squircle.Radius/1024
local F=B/math.min(z,A)
local G
if z>A then
if F>=C then
G="SquircleH"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
elseif z<A then
if F>=C then
G="SquircleV"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
else
if F>=C then
G="Circle"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
end
if G~=m:GetType()then
m:SetType(G)
end
end
end)
return r,m
end
return d end function a.b()
local b=(cloneref or clonereference or function(b)return b end)
local d=b(game:GetService"ReplicatedStorage":WaitForChild("GetIcons",99999):InvokeServer())
local function parseIconString(e)
if type(e)=="string"then
local f=e:find":"
if f then
local g=e:sub(1,f-1)
local h=e:sub(f+1)
return g,h
end
end
return nil,e
end
function d.AddIcons(e,f)
if type(e)~="string"or type(f)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end
if not d.Icons[e]then
d.Icons[e]={
Icons={},
Spritesheets={}
}
end
for g,h in pairs(f)do
if type(h)=="number"or(type(h)=="string"and h:match"^rbxassetid://")then
local i=h
if type(h)=="number"then
i="rbxassetid://"..tostring(h)
end
d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil
}
d.Icons[e].Spritesheets[i]=i
elseif type(h)=="table"then
if h.Image and h.ImageRectSize and h.ImageRectPosition then
local i=h.Image
if type(i)=="number"then
i="rbxassetid://"..tostring(i)
end
d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=h.ImageRectSize,
ImageRectPosition=h.ImageRectPosition,
Parts=h.Parts
}
if not d.Icons[e].Spritesheets[i]then
d.Icons[e].Spritesheets[i]=i
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..g.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..g.."': "..type(h))
end
end
end
function d.SetIconsType(e)
d.IconsType=e
end
local e
function d.Init(f,g)
d.New=f
d.IconThemeTag=g
e=f
return d
end
function d.Icon(f,g,h)
h=h~=false
local i,j=parseIconString(f)
local l=i or g or d.IconsType
local m=j
local p=d.Icons[l]
if p and p.Icons and p.Icons[m]then
return{
p.Spritesheets[tostring(p.Icons[m].Image)],
p.Icons[m],
}
elseif p and p[m]and string.find(p[m],"rbxassetid://")then
return h and{
p[m],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)}
}or p[m]
end
return nil
end
function d.GetIcon(f,g)
return d.Icon(f,g,false)
end
function d.Icon2(f,g,h)
return d.Icon(f,g,true)
end
function d.Image(f)
local g={
Icon=f.Icon or nil,
Type=f.Type,
Colors=f.Colors or{(d.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Transparency=f.Transparency or{0,0},
Size=f.Size or UDim2.new(0,24,0,24),
IconFrame=nil,
}
local h={}
local i={}
for j,l in next,g.Colors do
h[j]={
ThemeTag=typeof(l)=="string"and l,
Color=typeof(l)=="Color3"and l,
}
end
for j,l in next,g.Transparency do
i[j]={
ThemeTag=typeof(l)=="string"and l,
Value=typeof(l)=="number"and l,
}
end
local j=d.Icon2(g.Icon,g.Type)
local l=typeof(j)=="string"and string.find(j,'rbxassetid://')
if d.New then
local m=e or d.New
local p=m("ImageLabel",{
Size=g.Size,
BackgroundTransparency=1,
ImageColor3=h[1].Color or nil,
ImageTransparency=i[1].Value or nil,
ThemeTag=h[1].ThemeTag and{
ImageColor3=h[1].ThemeTag,
ImageTransparency=i[1].ThemeTag,
},
Image=l and j or j[1],
ImageRectSize=l and nil or j[2].ImageRectSize,
ImageRectOffset=l and nil or j[2].ImageRectPosition,
})
if not l and j[2].Parts then
for r,u in next,j[2].Parts do
local v=d.Icon(u,g.Type)
m("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=h[1+r].Color or nil,
ImageTransparency=i[1+r].Value or nil,
ThemeTag=h[1+r].ThemeTag and{
ImageColor3=h[1+r].ThemeTag,
ImageTransparency=i[1+r].ThemeTag,
},
Image=v[1],
ImageRectSize=v[2].ImageRectSize,
ImageRectOffset=v[2].ImageRectPosition,
Parent=p,
})
end
end
g.IconFrame=p
else
local m=Instance.new"ImageLabel"
m.Size=g.Size
m.BackgroundTransparency=1
m.ImageColor3=h[1].Color
m.ImageTransparency=i[1].Value or nil
m.Image=l and j or j[1]
m.ImageRectSize=l and nil or j[2].ImageRectSize
m.ImageRectOffset=l and nil or j[2].ImageRectPosition
if not l and j[2].Parts then
for p,r in next,j[2].Parts do
local u=d.Icon(r,g.Type)
local v=Instance.New"ImageLabel"
v.Size=UDim2.new(1,0,1,0)
v.BackgroundTransparency=1
v.ImageColor3=h[1+p].Color
v.ImageTransparency=i[1+p].Value or nil
v.Image=u[1]
v.ImageRectSize=u[2].ImageRectSize
v.ImageRectOffset=u[2].ImageRectPosition
v.Parent=m
end
end
g.IconFrame=m
end
return g
end
return d end function a.c()
return function(b)
return{
Primary="Icon",
White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),
Dialog="Accent",
Background="Accent",
BackgroundTransparency=0,
Hover="Text",
PanelBackground="White",
PanelBackgroundTransparency=0.95,
WindowBackground="Background",
WindowShadow="Black",
WindowTopbarTitle="Text",
WindowTopbarAuthor="Text",
WindowTopbarIcon="Icon",
WindowTopbarButtonIcon="Icon",
WindowSearchBarBackground="Dialog",
TabBackground="Hover",
TabBackgroundHover="Hover",
TabBackgroundHoverTransparency=0.97,
TabBackgroundActive="Hover",
TabBackgroundActiveTransparency=0.93,
TabText="Text",
TabTextTransparency=0.3,
TabTextTransparencyActive=0,
TabTitle="Text",
TabIcon="Icon",
TabIconTransparency=0.4,
TabIconTransparencyActive=0.1,
TabBorderTransparency=1,
TabBorderTransparencyActive=0.35,
TabRimTransparency=0.78,
TabRimTransparencyActive=0.30,
TabBorder="White",
ElementBackground="Text",
ElementBackgroundTransparency=0.93,
ElementBackgroundHover=b:AddColor("ElementBackground","#ffffff",0.1),
ElementTitle="Text",
ElementDesc="Text",
ElementIcon="Icon",
PopupBackground="Background",
PopupBackgroundTransparency="BackgroundTransparency",
PopupTitle="Text",
PopupContent="Text",
PopupIcon="Icon",
DialogBackground="Dialog",
DialogBackgroundTransparency="BackgroundTransparency",
DialogTitle="Text",
DialogContent="Text",
DialogIcon="Icon",
Toggle="Button",
ToggleBar="White",
Checkbox="Primary",
CheckboxIcon="White",
CheckboxBorder="White",
CheckboxBorderTransparency=0.45,
SliderIcon="Icon",
Slider="Primary",
SliderThumb="White",
SliderIconFrom="SliderIcon",
SliderIconTo="SliderIcon",
ProgressBar="Primary",
ProgressBarTrack="Text",
ProgressBarTrackTransparency=0.9,
ProgressBarText="Text",
Tooltip=Color3.fromHex"4C4C4C",
TooltipText="White",
TooltipSecondary="Primary",
TooltipSecondaryText="White",
TabSectionIcon="Icon",
SectionIcon="Icon",
SectionExpandIcon="Icon",
SectionExpandIconTransparency=0.4,
SectionBox="Text",
SectionBoxTransparency=0.95,
SectionBoxBorder="White",
SectionBoxBorderTransparency=0.5,
SectionBoxBackground="Text",
SectionBoxBackgroundTransparency=0.97,
SearchBarBorder="White",
SearchBarBorderTransparency=0.4,
Notification="Background",
Notification2="White",
Notification2Transparency=0.92,
NotificationTitle="Text",
NotificationTitleTransparency=0,
NotificationContent="Text",
NotificationContentTransparency=0.4,
NotificationDuration="White",
NotificationDurationTransparency=0.95,
NotificationBorder="White",
NotificationBorderTransparency=0.4,
DropdownTabBorder="White",
DropdownTabBackground="ElementBackground",
DropdownBackground="Background",
LabelBackground="White",
LabelBackgroundTransparency=0.95,
ViewportBackground="ElementBackground",
ViewportBackgroundTransparency="ElementBackgroundTransparency",
}
end end function a.d()
local b=(cloneref or clonereference or function(b)
return b
end)
local d=b(game:GetService"RunService")
local e=b(game:GetService"UserInputService")
local f=b(game:GetService"TweenService")
local g=b(game:GetService"LocalizationService")
local h=b(game:GetService"HttpService")
local i=a.load'a'local j=
d.Heartbeat
local l="https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
local m
if d:IsStudio()or not writefile then
m=a.load'b'
else
local okI,resI=pcall(function()
return loadstring(game.HttpGet and game:HttpGet(l)or h:GetAsync(l))()
end)
if okI and type(resI)=="table"then m=resI else m=a.load'b' end
end
m.SetIconsType"lucide"
local p
local r
r={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=m,
Signals={},
Objects={},
LocalizationObjects={},
UIScale=1,
FontObjects={},
Language=string.match(g.SystemLocaleId,"^[a-z]+"),
Request=http_request or(syn and syn.request)or request,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
ThemeFallbacks=nil,
ThemeChangeCallbacks={},
}
function r.Init(u)
p=u
r.ThemeFallbacks=a.load'c'(r)
r.UIScale=u.UIScale
i:Init(r)
end
function r.AddSignal(u,v)
local x=u:Connect(v)
table.insert(r.Signals,x)
return x
end
function r.DisconnectAll()
for u,v in next,r.Signals do
local x=table.remove(r.Signals,u)
x:Disconnect()
end
end
function r.SafeCallback(u,...)
if not u then
return
end
local v,x=pcall(u,...)
if not v then
if p and p.Window and p.Window.Debug then local
z, A=x:find":%d+: "
warn("[ WindUI: DEBUG Mode ] "..x)
return p:Notify{
Title="DEBUG Mode: Error",
Content=not A and x or x:sub(A+1),
Duration=8,
}
end
end
end
function r.Gradient(u,v)
if p and p.Gradient then
return p:Gradient(u,v)
end
local x={}
local z={}
for A,B in next,u do
local C=tonumber(A)
if C then
C=math.clamp(C/100,0,1)
table.insert(x,ColorSequenceKeypoint.new(C,B.Color))
table.insert(z,NumberSequenceKeypoint.new(C,B.Transparency or 0))
end
end
table.sort(x,function(A,B)
return A.Time<B.Time
end)
table.sort(z,function(A,B)
return A.Time<B.Time
end)
if#x<2 then
error"ColorSequence requires at least 2 keypoints"
end
local A={
Color=ColorSequence.new(x),
Transparency=NumberSequence.new(z),
}
if v then
for B,C in pairs(v)do
A[B]=C
end
end
return A
end
function r.SetTheme(u)
local v=r.Theme
r.Theme=u
r.UpdateTheme(nil,false)
for x,z in next,r.ThemeChangeCallbacks do
r.SafeCallback(z,u,v)
end
end
function r.AddFontObject(u)
table.insert(r.FontObjects,u)
r.UpdateFont(r.Font)
end
function r.UpdateFont(u)
r.Font=u
for v,x in next,r.FontObjects do
x.FontFace=Font.new(u,x.FontFace.Weight,x.FontFace.Style)
end
end
function r.GetThemeProperty(u,v)
local function getValue(x,z)
local A=z[x]
if A==nil then
return nil
end
if typeof(A)=="string"and string.sub(A,1,1)=="#"then
return Color3.fromHex(A)
end
if typeof(A)=="Color3"then
return A
end
if typeof(A)=="number"then
return A
end
if typeof(A)=="table"and A.Color and A.Transparency then
return A
end
if typeof(A)=="function"then
return A(z)
end
return A
end
local x=getValue(u,v)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local z=r.GetThemeProperty(x,v)
if z~=nil then
return z
end
else
return x
end
end
local z=r.ThemeFallbacks[u]
if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,v)
else
return getValue(u,{[u]=z})
end
end
x=getValue(u,r.Themes.Dark)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local A=r.GetThemeProperty(x,r.Themes.Dark)
if A~=nil then
return A
end
else
return x
end
end
if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,r.Themes.Dark)
else
return getValue(u,{[u]=z})
end
end
return nil
end
function r.AddThemeObject(u,v,x)
if r.Objects[u]then
for z,A in pairs(v)do
r.Objects[u].Properties[z]=A
end
else
r.Objects[u]={Object=u,Properties=v}
end
if not x then
r.UpdateTheme(u,false)
end
return u
end
function r.AddLangObject(u)
local v=r.LocalizationObjects[u]
if not v then
return
end
local x=v.Object
r.SetLangForObject(u)
return x
end
function r.UpdateTheme(u,v,x,z,A,B)
local function ApplyTheme(C)
for F,G in pairs(C.Properties or{})do
local H=r.GetThemeProperty(G,r.Theme)
if H~=nil then
if typeof(H)=="Color3"then
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end
if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
elseif typeof(H)=="table"and H.Color and H.Transparency then
C.Object[F]=Color3.new(1,1,1)
local J=C.Object:FindFirstChild"LibraryGradient"
if not J then
J=Instance.new"UIGradient"
J.Name="LibraryGradient"
J.Parent=C.Object
end
J.Color=H.Color
J.Transparency=H.Transparency
for L,M in pairs(H)do
if L~="Color"and L~="Transparency"and J[L]~=nil then
J[L]=M
end
end
elseif typeof(H)=="number"then
if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
end
else
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end
end
end
end
if u then
local C=r.Objects[u]
if C then
ApplyTheme(C)
end
else
for C,F in pairs(r.Objects)do
ApplyTheme(F)
end
end
end
function r.SetThemeTag(u,v,x,z,A)
r.AddThemeObject(u,v)
r.UpdateTheme(u,false,true,x,z,A)
end
function r.SetLangForObject(u)
if r.Localization and r.Localization.Enabled then
local v=r.LocalizationObjects[u]
if not v then
return
end
local x=v.Object
local z=v.TranslationId
local A=r.Localization.Translations[r.Language]
if A and A[z]then
x.Text=A[z]
else
local B=r.Localization
and r.Localization.Translations
and r.Localization.Translations.en
or nil
if B and B[z]then
x.Text=B[z]
else
x.Text="["..z.."]"
end
end
end
end
function r.ChangeTranslationKey(u,v,x)
if r.Localization and r.Localization.Enabled then
local z=string.match(x,"^"..r.Localization.Prefix.."(.+)")
if z then
for A,B in ipairs(r.LocalizationObjects)do
if B.Object==v then
B.TranslationId=z
r.SetLangForObject(A)
return
end
end
table.insert(r.LocalizationObjects,{
TranslationId=z,
Object=v,
})
r.SetLangForObject(#r.LocalizationObjects)
end
end
end
function r.UpdateLang(u)
if u then
r.Language=u
end
for v=1,#r.LocalizationObjects do
local x=r.LocalizationObjects[v]
if x.Object and x.Object.Parent~=nil then
r.SetLangForObject(v)
else
r.LocalizationObjects[v]=nil
end
end
end
function r.SetLanguage(u)
r.Language=u
r.UpdateLang()
end
function r.Icon(u,v)
return m.Icon2(u,nil,v~=false)
end
function r.AddIcons(u,v)
return m.AddIcons(u,v)
end
function r.New(u,v,x)
local z=Instance.new(u)
for A,B in next,r.DefaultProperties[u]or{}do
z[A]=B
end
for A,B in next,v or{}do
if A~="ThemeTag"then
z[A]=B
end
if r.Localization and r.Localization.Enabled and A=="Text"then
local C=string.match(B,"^"..r.Localization.Prefix.."(.+)")
if C then
local F=#r.LocalizationObjects+1
r.LocalizationObjects[F]={TranslationId=C,Object=z}
r.SetLangForObject(F)
end
end
end
for A,B in next,x or{}do
B.Parent=z
end
if v and v.ThemeTag then
r.AddThemeObject(z,v.ThemeTag)
end
if v and v.FontFace then
r.AddFontObject(z)
end
return z
end
function r.Tween(u,v,x,...)
return f:Create(u,TweenInfo.new(v,...),x)
end
function r.WAOn(flag)
local fx=_G.FARMX
return fx~=nil and type(fx.Enable)=="table"and fx.Enable.WAMaster==true and fx.Enable[flag]==true
end
function r._WATweenOld(inst,props,time,style,dir)
if not inst then return nil end
local reg=r._WAReg
if not reg then reg=setmetatable({},{__mode="k"})r._WAReg=reg end
local per=reg[inst]
if not per then per={}reg[inst]=per end
local tw=f:Create(inst,TweenInfo.new(time,style or Enum.EasingStyle.Quint,dir or Enum.EasingDirection.Out),props)
for k in pairs(props)do
local old=per[k]
if old then pcall(function()old:Cancel()end)end
per[k]=tw
end
tw:Play()
return tw
end
function r.WATween(inst,props,time,style,dir)
if not inst then return nil end
local fx=_G.FARMX
if not(fx and fx.Enable and fx.Enable.BCSpringTween~=false)then return r._WATweenOld(inst,props,time,style,dir)end
local function vec(v)
local ty=typeof(v)
if ty=="number"then return {v}
elseif ty=="UDim2"then return {v.X.Scale,v.X.Offset,v.Y.Scale,v.Y.Offset}
elseif ty=="Vector2"then return {v.X,v.Y}
elseif ty=="Color3"then return {v.R,v.G,v.B}
elseif ty=="UDim"then return {v.Scale,v.Offset}
end
return nil
end
local function unvec(ty,c)
if ty=="number"then return c[1]
elseif ty=="UDim2"then return UDim2.new(c[1],c[2],c[3],c[4])
elseif ty=="Vector2"then return Vector2.new(c[1],c[2])
elseif ty=="Color3"then return Color3.new(math.clamp(c[1],0,1),math.clamp(c[2],0,1),math.clamp(c[3],0,1))
elseif ty=="UDim"then return UDim.new(c[1],c[2])
end
end
local ents={}
for k,v in pairs(props)do
local okc,cur=pcall(function()return inst[k]end)
local tv=typeof(v)
local a=okc and vec(cur)
local b=vec(v)
if not a or not b or typeof(cur)~=tv then return r._WATweenOld(inst,props,time,style,dir)end
ents[#ents+1]={inst=inst,k=k,ty=tv,cur=a,vel={},tgt=b}
for i=1,#a do ents[#ents].vel[i]=0 end
end
local reg=r._WAReg
if not reg then reg=setmetatable({},{__mode="k"})r._WAReg=reg end
local per=reg[inst]
if not per then per={}reg[inst]=per end
local t=math.max(tonumber(time)or 0.2,0.02)
local bouncy=(style==Enum.EasingStyle.Back and dir==Enum.EasingDirection.Out)
local zeta=bouncy and 0.55 or 0.9
local w=5.8/(zeta*t)
local S=r._BSP
if not S then S={list={},con=nil}r._BSP=S end
for _,e in ipairs(ents)do
local old=per[e.k]
if old then old.dead=true end
e.w=w e.z=zeta
e.clamp=(string.find(e.k,"Transparency")~=nil)
per[e.k]=e
S.list[#S.list+1]=e
end
if not S.con then
S.con=game:GetService("RunService").RenderStepped:Connect(function(dt)
dt=math.min(dt,1/20)
local n=math.max(1,math.ceil(dt/(1/120)))
local h=dt/n
local list=S.list
local i=1
while i<=#list do
local e=list[i]
local rm=e.dead or not e.inst.Parent and not e.inst:IsDescendantOf(game)
if not rm then
local maxd,maxv=0,0
for c=1,#e.cur do
local x,v=e.cur[c],e.vel[c]
local tg=e.tgt[c]
for _=1,n do
local a=-2*e.z*e.w*v-e.w*e.w*(x-tg)
v=v+a*h
x=x+v*h
end
e.cur[c],e.vel[c]=x,v
maxd=math.max(maxd,math.abs(x-tg))
maxv=math.max(maxv,math.abs(v))
end
local done=maxd<0.004 and maxv<0.05
if done then for c=1,#e.cur do e.cur[c]=e.tgt[c] end end
local cv=e.cur
if e.clamp then cv={math.clamp(cv[1],0,1)}end
pcall(function()e.inst[e.k]=unvec(e.ty,cv)end)
if done then rm=true end
end
if rm then
local p=r._WAReg and r._WAReg[e.inst]
if p and p[e.k]==e then p[e.k]=nil end
table.remove(list,i)
else
i=i+1
end
end
if #list==0 and S.con then S.con:Disconnect()S.con=nil end
end)
end
return {Cancel=function()for _,e in ipairs(ents)do e.dead=true end end,Play=function()end,Pause=function()end,Completed={Connect=function()return{Disconnect=function()end}end}}
end
function r.WAScale(inst)
local sc=inst:FindFirstChild("WAScale")
if sc and sc:IsA("UIScale")then return sc end
sc=Instance.new("UIScale")
sc.Name="WAScale"
sc.Parent=inst
return sc
end
function r.WAPress(trigger,target,flag,lockedFn)
if not trigger or not target then return end
local function isIn(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch
end
local function up()
local sc=target:FindFirstChild("WAScale")
if sc and sc.Scale~=1 then
r.WATween(sc,{Scale=1},0.24,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
end
end
r.AddSignal(trigger.InputBegan,function(i)
if not isIn(i)or not r.WAOn(flag)then return end
if lockedFn and lockedFn()then return end
r.WATween(r.WAScale(target),{Scale=0.965},0.09,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end)
r.AddSignal(trigger.InputEnded,function(i)
if isIn(i)then up()end
end)
r.AddSignal(trigger.MouseLeave,up)
end
function r.WAToggleBind(track,trigger,lockedFn)
if not track or not trigger then return end
local base
local token=0
local function isIn(i)
return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch
end
local function shifted(sv)
local ap=track.AnchorPoint
return UDim2.new(base.X.Scale,base.X.Offset+(ap.X-0.5)*track.Size.X.Offset*(sv-1),base.Y.Scale,base.Y.Offset+(ap.Y-0.5)*track.Size.Y.Offset*(sv-1))
end
r.AddSignal(trigger.InputBegan,function(i)
if not isIn(i)or not r.WAOn("WAToggle")then return end
if lockedFn and lockedFn()then return end
token=token+1
if not base then base=track.Position end
r.WATween(r.WAScale(track),{Scale=0.86},0.09,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
r.WATween(track,{Position=shifted(0.86)},0.09,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end)
local function release()
if not base then return end
local my=token
task.delay(0.06,function()
if my~=token or not track.Parent then return end
local sc=track:FindFirstChild("WAScale")
if sc then r.WATween(sc,{Scale=1},0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out)end
r.WATween(track,{Position=base},0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
end)
end
r.AddSignal(trigger.InputEnded,function(i)
if isIn(i)then release()end
end)
r.AddSignal(trigger.MouseLeave,release)
end
function r.WASliderDown(thumb)
if not thumb then return end
r.WATween(r.WAScale(thumb),{Scale=0.88},0.08,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end
function r.WASliderUp(thumb,size)
if not thumb then return end
if size then r.WATween(thumb,{Size=size},0.2,Enum.EasingStyle.Back,Enum.EasingDirection.Out)end
local sc=r.WAScale(thumb)
r.WATween(sc,{Scale=1.12},0.08,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
task.delay(0.08,function()
if sc.Parent then r.WATween(sc,{Scale=1},0.14,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
end)
end
r._WATok=setmetatable({},{__mode="k"})
function r.WATokBump(key,slot)
local t=r._WATok[key]
if not t then t={}r._WATok[key]=t end
t[slot]=(t[slot]or 0)+1
return t[slot]
end
function r.WATokOk(key,slot,tok)
local t=r._WATok[key]
return t~=nil and t[slot]==tok
end
function r.WACancel(inst,keys)
local reg=r._WAReg
local per=reg and reg[inst]
if not per then return end
for _,k in ipairs(keys)do
local old=per[k]
if old then
if type(old)=="table"then old.dead=true else pcall(function()old:Cancel()end)end
per[k]=nil
end
end
end
function r.WARowList(tabs)
local list={}
if type(tabs)~="table"then return list end
local nums,rest={},{}
for k in next,tabs do
if type(k)=="number"then nums[#nums+1]=k else rest[#rest+1]=k end
end
table.sort(nums)
for _,k in ipairs(nums)do list[#list+1]=tabs[k]end
for _,k in ipairs(rest)do list[#list+1]=tabs[k]end
return list
end
function r.WARowRestT(row,selT)
if row and row.Selected and not row.Locked then return r.WASelT(selT or 0.67)end
return r.WARowT(1)
end
function r.WALblRestT(row,d,ty)
local dd=(ty==nil)or ty=="Dropdown"
if d.Name=="Desc"then return dd and 0.6 or 0.35 end
if row and row.Locked then return 0.6 end
if row and row.Selected then return 0 end
return dd and 0.4 or 0.05
end
function r.WATitleOf(row)
local fr=row and row.UIElements and row.UIElements.TabItem
local f=fr and fr:FindFirstChild("Frame")
return f and f:FindFirstChild("Title")
end
function r.WALblSnap(tabs,ty)
for _,row in ipairs(r.WARowList(tabs))do
local tf=r.WATitleOf(row)
if tf then
for _,d in ipairs(tf:GetChildren())do
if d:IsA("TextLabel")then
r.WACancel(d,{"TextTransparency"})
d.TextTransparency=r.WALblRestT(row,d,ty)
end
end
end
end
end
function r.WARowSnap(tabs,selT)
for _,row in ipairs(r.WARowList(tabs))do
local it=row and row.UIElements and row.UIElements.TabItem
if it and it.Parent then
r.WACancel(it,{"ImageTransparency"})
it.ImageTransparency=r.WARowRestT(row,selT)
end
end
end
function r.WADropOpen(menu,tabs,ty)
if not menu then return end
local sc=r.WAScale(menu)
sc.Scale=0.84
r.WATween(sc,{Scale=1},0.26,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
if type(tabs)~="table"then return end
local tok=r.WATokBump(menu,"drop")
for idx,row in ipairs(r.WARowList(tabs))do
local tf=r.WATitleOf(row)
if tf then
local dl=math.min((idx-1)*0.03,0.24)+(r.WAStackHoldT and r.WAStackHoldT(idx)or 0)
for _,d in ipairs(tf:GetChildren())do
if d:IsA("TextLabel")then
r.WACancel(d,{"TextTransparency"})
d.TextTransparency=1
task.delay(dl,function()
if d.Parent and r.WATokOk(menu,"drop",tok)then
r.WATween(d,{TextTransparency=r.WALblRestT(row,d,ty)},0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end
end)
end
end
end
end
task.delay(1.2,function()
if r.WATokOk(menu,"drop",tok)then r.WALblSnap(tabs,ty)end
end)
end
function r.WADropClose(menu)
if not menu then return end
r.WATokBump(menu,"drop")
r.WATween(r.WAScale(menu),{Scale=0.88},0.14,Enum.EasingStyle.Quint,Enum.EasingDirection.In)
end
function r.WARowT(d)
if r.WAOn("WAStack")then
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
return tonumber(cfg.WACardT)or 0.6
end
return d
end
function r.WASelT(v)
if r.WAOn("WAStack")then return math.min(tonumber(v)or 1,0.3)end
return v
end
r._WAStackOrig=setmetatable({},{__mode="k"})
function r.WAStackItems(tabs)
local items={}
if type(tabs)=="table"then
for _,t in ipairs(tabs)do
local it=t and t.UIElements and t.UIElements.TabItem
if it and it.Parent and it.Visible then items[#items+1]=it end
end
end
return items
end
function r.WAStackPose(it,i,base,pad,peek,g)
local H,raw,top
if g then
H,raw,top=g.H,g.raw,g.y-base
else
H=it.AbsoluteSize.Y
raw=it.Size.Y.Offset
top=it.AbsolutePosition.Y-base
end
if H<=0 then H=36 end
local pk=peek*(H/(raw>0 and raw or 36))
if i>1 and top<=0 then top=(i-1)*(H+pad)end
local k=math.min(i,3)
local shift=top-(k-1)*pk
local sc=i==1 and 1 or(i==2 and 0.96 or 0.92)
return Vector2.new(-(1-sc)/(2*sc),shift/H),sc
end
function r.WAStackGeo(rows,reg)
local gs={}
for i,row in ipairs(rows)do
local it=row.UIElements.TabItem
local o=reg[it]
if o and o.g then
gs[i]=o.g
else
gs[i]={H=it.AbsoluteSize.Y,raw=it.Size.Y.Offset,y=it.AbsolutePosition.Y}
end
end
return gs
end
function r.WAStackRows(tabs)
local rows={}
for _,t in ipairs(r.WARowList(tabs))do
local it=t and t.UIElements and t.UIElements.TabItem
if it and it.Parent and it.Visible then rows[#rows+1]=t end
end
return rows
end
function r.WAOrigT(o)
if o and o.row then return r.WARowRestT(o.row,o.selT)end
return(o and o.t)or 1
end
function r.WAStackHoldT(idx)
if idx>1 and r.WAOn("WAStack")then
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
return tonumber(cfg.WAStackHold)or 0.3
end
return 0
end
function r.WAHiT(d)
if r.WAOn("WAStack")then return 0.8 end
return d
end
function r.WAStackLayout(menu)
local fr=menu and menu:FindFirstChild("Frame")
local sf=fr and fr:FindFirstChild("ScrollingFrame")
return sf and sf:FindFirstChildOfClass("UIListLayout")
end
function r.WAStackRestore(withTrans,menu)
local reg=r._WAStackOrig
local n=0
for it,o in pairs(reg)do
if not menu or o.m==menu then
if it.Parent then
r.WACancel(it,withTrans and{"AnchorPoint","Size","ImageTransparency"}or{"AnchorPoint","Size"})
it.AnchorPoint=o.a
it.Size=o.s
it.ZIndex=o.z
pcall(function()it.Interactable=o.i end)
if withTrans then it.ImageTransparency=r.WAOrigT(o)end
n=n+1
end
reg[it]=nil
end
end
return n>0
end
r.WA_FOOT=26
function r.WAFootOn()
local fx=_G.FARMX
return not(fx and fx.Enable and fx.Enable.StackChip==false)
end
function r.WAFootH(aq)
if not r.WAFootOn()then return 0 end
return r.WA_FOOT+((aq and aq.MenuPadding)or 4)
end
function r.WAChipText()
return r.WAOn("WAStack")and "Chuyển sang: Thường" or "Chuyển sang: Xếp chồng"
end
function r.WAStackFooter(ap,as,aq)
local menu=ap and ap.UIElements and ap.UIElements.Menu
if not menu or menu:FindFirstChild("zzWAFoot")then return end
local foot=Instance.new("Frame")
foot.Name="zzWAFoot"
foot.BackgroundTransparency=1
foot.BorderSizePixel=0
foot.LayoutOrder=1000
foot.Size=UDim2.new(1,0,0,r.WA_FOOT)
foot.Parent=menu
local chip=r.New("TextButton",{
Name="WAStackChip",
AutoButtonColor=false,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.fromScale(0.5,0.5),
Size=UDim2.new(1,-8,0,22),
BackgroundTransparency=0.9,
BorderSizePixel=0,
Text=r.WAChipText(),
TextSize=11,
FontFace=Font.new(r.Font,Enum.FontWeight.Medium),
TextTransparency=0.15,
ZIndex=40,
ThemeTag={BackgroundColor3="Text",TextColor3="Text"},
Parent=foot,
},{
r.New("UICorner",{CornerRadius=UDim.new(1,0)}),
r.New("UIStroke",{Thickness=1,Transparency=0.82,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,ThemeTag={Color="Text"}}),
})
chip.Activated:Connect(function()
local f=_G.FARMX
if not(f and f.Enable)then return end
local want=not r.WAOn("WAStack")
f.Enable.WAMaster=true
f.Enable.WAStack=want
f.Enable.WAStackPersist=want
f.Enable.WAStackFix=want
pcall(as.Close)
task.delay(0.34,function()pcall(as.Open)end)
end)
end
function r.WAStackChip(ap,as)
local menu=ap and ap.UIElements and ap.UIElements.Menu
local foot=menu and menu:FindFirstChild("zzWAFoot")
local chip=foot and foot:FindFirstChild("WAStackChip")
if chip then chip.Text=r.WAChipText()end
end
function r.WAStackOpen(menu,tabs,selT)
local lay=r.WAStackLayout(menu)
if _G.FARMX then _G.FARMX.WAStackDbg={t=os.clock(),lay=lay~=nil,rows=type(tabs)=="table"and #tabs or -1}end
if not lay then return end
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
local peek=tonumber(cfg.WAStackPeek)or 9
local dur=tonumber(cfg.WAStackTime)or 0.26
local hold=tonumber(cfg.WAStackHold)or 0.3
local tok=r.WATokBump(menu,"stack")
local msc=r.WAScale(menu)
msc.Scale=0.98
r.WATween(msc,{Scale=1},dur,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
local rows=r.WAStackRows(tabs)
local n=#rows
if n==0 then return end
local reg=r._WAStackOrig
local gs=r.WAStackGeo(rows,reg)
local base=gs[1].y
local pad=lay.Padding.Offset
for i,row in ipairs(rows)do
local it=row.UIElements.TabItem
local o=reg[it]
if not o then
o={a=it.AnchorPoint,s=it.Size,z=it.ZIndex,i=it.Interactable,t=it.ImageTransparency,m=menu,row=row,selT=selT,g=gs[i]}
reg[it]=o
end
if selT then o.selT=selT end
local an,sc=r.WAStackPose(it,i,base,pad,peek,gs[i])
r.WACancel(it,{"AnchorPoint","Size","ImageTransparency"})
it.AnchorPoint=an
it.Size=UDim2.new(sc*o.s.X.Scale,o.s.X.Offset,o.s.Y.Scale,o.s.Y.Offset)
it.ImageTransparency=0.12
it.ZIndex=o.z+(n-i)
pcall(function()it.Interactable=false end)
task.delay(hold+(i-1)*0.02,function()
if r.WATokOk(menu,"stack",tok)and it.Parent then
r.WATween(it,{AnchorPoint=o.a,Size=o.s,ImageTransparency=r.WAOrigT(o)},dur,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end
end)
end
task.delay(hold+0.12,function()
if r.WATokOk(menu,"stack",tok)then
for it,o in pairs(reg)do if o.m==menu and it.Parent then pcall(function()it.Interactable=o.i end)end end
end
end)
task.delay(hold+dur+0.2+n*0.02,function()if r.WATokOk(menu,"stack",tok)then r.WAStackRestore(true,menu)end end)
end
function r.WAStackClose(menu,tabs,selT)
local lay=r.WAStackLayout(menu)
if not lay then return end
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
local peek=tonumber(cfg.WAStackPeek)or 9
local tok=r.WATokBump(menu,"stack")
local rows=r.WAStackRows(tabs)
local n=#rows
if n==0 then return end
local reg=r._WAStackOrig
local gs=r.WAStackGeo(rows,reg)
local base=gs[1].y
local pad=lay.Padding.Offset
for i,row in ipairs(rows)do
local it=row.UIElements.TabItem
local o=reg[it]
if not o then
o={a=it.AnchorPoint,s=it.Size,z=it.ZIndex,i=it.Interactable,t=it.ImageTransparency,m=menu,row=row,selT=selT,g=gs[i]}
reg[it]=o
end
if selT then o.selT=selT end
local an,sc=r.WAStackPose(it,i,base,pad,peek,gs[i])
it.ZIndex=o.z+(n-i)
r.WATween(it,{AnchorPoint=an,Size=UDim2.new(sc*o.s.X.Scale,o.s.X.Offset,o.s.Y.Scale,o.s.Y.Offset),ImageTransparency=0.12},0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.In)
end
task.delay(0.5,function()if r.WATokOk(menu,"stack",tok)then r.WAStackRestore(true,menu)end end)
end
function r.WAKillGhosts(ap)
ap._WAGhostTok=(ap._WAGhostTok or 0)+1
local old=ap._WAGhosts
ap._WAGhosts=nil
if old then
for _,g in ipairs(old)do pcall(function()g:Destroy()end)end
return true
end
return false
end
function r.WAReset(ap,selT,ty)
local ui=ap and ap.UIElements
local menu=ui and ui.Menu
local dirty=false
if menu then
r.WATokBump(menu,"stack")
r.WATokBump(menu,"drop")
end
if ap.STK or ap.STKOn then
pcall(r.STKRestore,ap)
dirty=true
end
if r.WAStackRestore(true,menu)then dirty=true end
r.WAKillGhosts(ap)
r.WARowSnap(ap.Tabs,selT)
r.WALblSnap(ap.Tabs,ty)
local sc=menu and menu:FindFirstChild("WAScale")
if sc then
r.WACancel(sc,{"Scale"})
sc.Scale=1
end
return dirty
end
function r.WAFinish(ap,selT,ty)
local ui=ap and ap.UIElements
local menu=ui and ui.Menu
r.WAStackRestore(true,menu)
r.WAKillGhosts(ap)
r.WARowSnap(ap.Tabs,selT)
r.WALblSnap(ap.Tabs,ty)
end
function r.WAStackGhost(ap,on)
if on and r.WAOn("WAStackPersist")then return end
local ui=ap and ap.UIElements
local host=ui and ui.MenuCanvas and ui.MenuCanvas.Parent
local el=ui and ui.Dropdown
if not el and ap and ap.DropdownFrame and ap.DropdownFrame.UIElements then el=ap.DropdownFrame.UIElements.Main end
if not host or not el or not el.Parent then return end
local old=ap._WAGhosts
ap._WAGhostTok=(ap._WAGhostTok or 0)+1
local tok=ap._WAGhostTok
if old then
for _,g in ipairs(old)do
if on then pcall(function()g:Destroy()end)
else r.WATween(g,{BackgroundTransparency=1,Position=UDim2.fromOffset(el.AbsolutePosition.X,el.AbsolutePosition.Y),Size=UDim2.fromOffset(el.AbsoluteSize.X,el.AbsoluteSize.Y)},0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.In)
task.delay(0.22,function()if ap._WAGhostTok==tok then pcall(function()g:Destroy()end)end end)end
end
if not on then return end
end
if not on then return end
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
local gap=(tonumber(cfg.WAStackPeek)or 9)*0.8
local col=el:IsA("ImageLabel")and el.ImageColor3 or Color3.fromRGB(40,40,46)
local list={}
for k=1,2 do
local sc=k==1 and 0.96 or 0.92
local g=Instance.new("Frame")
g.Name="WAGhost"
g.Active=false
g.BackgroundColor3=col
g.BackgroundTransparency=1
g.BorderSizePixel=0
g.ZIndex=math.max((ui.MenuCanvas.ZIndex or 2)-k-1,0)
local cr=Instance.new("UICorner")
cr.CornerRadius=UDim.new(0,14)
cr.Parent=g
local st=Instance.new("UIStroke")
st.Color=Color3.new(1,1,1)
st.Transparency=0.85
st.Thickness=1
st.Parent=g
g.Position=UDim2.fromOffset(el.AbsolutePosition.X,el.AbsolutePosition.Y)
g.Size=UDim2.fromOffset(el.AbsoluteSize.X,el.AbsoluteSize.Y)
g.Parent=host
game:GetService("Debris"):AddItem(g,30)
list[#list+1]=g
local w=el.AbsoluteSize.X*sc
r.WATween(g,{BackgroundTransparency=k==1 and 0.55 or 0.72,Position=UDim2.fromOffset(el.AbsolutePosition.X+(el.AbsoluteSize.X-w)/2,el.AbsolutePosition.Y+gap*k+el.AbsoluteSize.Y*(1-1)),Size=UDim2.fromOffset(w,el.AbsoluteSize.Y)},0.26,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end
ap._WAGhosts=list
end
function r.WAInputFocus(root,focused)
if not root or not r.WAOn("WAInput")then return end
local host=root:FindFirstChild("Frame")or root
local bar=host:FindFirstChild("WAFocusBar")
if not bar then
bar=Instance.new("Frame")
bar.Name="WAFocusBar"
bar.AnchorPoint=Vector2.new(0.5,1)
bar.Position=UDim2.new(0.5,0,1,0)
bar.Size=UDim2.new(0,0,0,2)
bar.BackgroundTransparency=1
bar.BorderSizePixel=0
bar.ZIndex=20
local cr=Instance.new("UICorner")
cr.CornerRadius=UDim.new(1,0)
cr.Parent=bar
bar.Parent=host
pcall(r.SetThemeTag,bar,{BackgroundColor3="Text"})
end
if focused then
r.WATween(bar,{Size=UDim2.new(1,-24,0,2),BackgroundTransparency=0.2},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
else
r.WATween(bar,{Size=UDim2.new(0,0,0,2),BackgroundTransparency=1},0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end
end
function r.WASelectTab(container,tab)
if container then
r.WATween(container,{AnchorPoint=Vector2.new(0,0)},0.3,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end
local m=tab and tab.UIElements and tab.UIElements.Main
if not m then return end
local stk=r.WAOn("WAStack")
if stk and container then
local cs=r.WAScale(container)
cs.Scale=0.94
r.WATween(cs,{Scale=1},0.38,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
end
local peak=(not stk and m.AnchorPoint==Vector2.new(0.5,0.5))and 1.1 or 1.08
local prev=r._WAPrevTab
r._WAPrevTab=m
if stk and prev and prev~=m and prev.Parent then
local ps=r.WAScale(prev)
r.WATween(ps,{Scale=0.94},0.10,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
task.delay(0.10,function()if ps.Parent then r.WATween(ps,{Scale=0.96},0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end end)
end
if stk and m.Parent then
for _,c in ipairs(m.Parent:GetChildren())do
if c~=m and c:IsA("GuiObject")and c~=prev then
local fr=c:FindFirstChild("Frame")
if fr and fr:FindFirstChild("TextLabel")then
r.WATween(r.WAScale(c),{Scale=0.96},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
end
end
end
end
local sc=r.WAScale(m)
r.WATween(sc,{Scale=peak},0.06,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
task.delay(0.06,function()
if sc.Parent then r.WATween(sc,{Scale=1},0.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out)end
end)
end
r.STK={H=36,P=9,S=0.04,VIS=2.2}
function r.STK.layout(i,f,P)
local d=i-f
local ad=math.abs(d)
if ad>r.STK.VIS then return 0,0,0,0 end
local c=math.min(ad,3)
local sg=(d==0)and 0 or(d>0 and 1 or-1)
local y=sg*(P or r.STK.P)*c
local sc=1-r.STK.S*c
local al=(ad<=1)and 1 or math.max(0,1-(ad-1)*0.9)
return y,sc,al,math.floor(100-ad*10+0.5)
end
function r.STK.innerStack(P)
local H,S=r.STK.H,r.STK.S
return H+2*((P or r.STK.P)*2+H*(1-(1-S*2))/2)
end
function r.STKPlace(ap,aq,hPx)
local btn=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local mc=ap.UIElements.MenuCanvas
local cam=workspace.CurrentCamera
local vpY=cam and cam.ViewportSize.Y or 800
local pad=aq.MenuPadding
local bp,bs=btn.AbsolutePosition,btn.AbsoluteSize
local room=vpY-(bp.Y+bs.Y)-pad-54
local need=hPx+pad
local ax=-54
if room<need then ax=need-room-54 end
local y=bp.Y+bs.Y-ax+pad*2
if room<need then
local above=bp.Y+54-hPx-pad
if above>=8 then y=above end
end
y=math.max(8,math.min(y,vpY-hPx-8))
mc.Position=UDim2.new(0,bp.X+bs.X,0,y)
return y
end
function r.STKVel(d,trel)
local first,last,n
for i=#d.buf,1,-1 do
local s=d.buf[i]
if s.t<trel-0.08 then break end
first=s
last=last or s
n=(n or 0)+1
end
if not n or n<2 or last.t-first.t<0.03 then return 0 end
local v=(last.f-first.f)/(last.t-first.t)
if math.abs(v)<0.8 then return 0 end
return math.clamp(v,-12,12)
end
function r.STKRestore(ap)
local st=ap.STK
if not st then return end
ap.STK=nil
ap.STKOn=false
st.dead=true
for _,c in ipairs(st.conns)do pcall(function()c:Disconnect()end)end
st.conns={}
for _,row in ipairs(st.items)do
local ref=st.refs[row]
local it=ref and ref.it
local o=st.orig[row]
if it and it.Parent and o then
it.Size,it.AutomaticSize,it.Position,it.AnchorPoint=o.Size,o.Auto,o.Pos,o.Anc
it.ZIndex,it.Visible,it.ClipsDescendants=o.Z,true,o.Clip
if ref.sco then ref.sco:Destroy()end
if ref.hl and o.Hi then ref.hl.ImageTransparency=o.Hi end
it.ImageTransparency=row.Selected and st.selT or r.WARowT(1)
if ref.lb then ref.lb.TextTransparency=row.Selected and 0 or 0.4 end
if ref.ic then ref.ic.ImageTransparency=row.Selected and 0 or 0.2 end
end
end
local sf=st.sf
if sf and sf.Parent then
sf.AutomaticCanvasSize,sf.CanvasSize,sf.ScrollingEnabled=st.sfo.Auto,st.sfo.Canvas,st.sfo.Scroll
sf.CanvasPosition=Vector2.new(0,0)
if st.lay then st.lay.Parent=sf end
end
if st.mc and st.mc.Parent then st.mc.Size=st.mco end
for _,g in ipairs({st.rail,st.less})do if g and g.Parent then g:Destroy()end end
end
function r.STKClose(ap)
local st=ap.STK
if not st or st.closing then return end
st.closing=true
st.lock=true
st.drag=nil
local mc=st.mc
local function try(n)
if ap.STK~=st then return end
if mc and mc.Parent and mc.Visible and n<14 then
task.delay(0.05,function()try(n+1)end)
return
end
r.STKRestore(ap)
end
task.delay(0.3,function()try(0)end)
end
function r.STKDump()
local st=r._STKLast
if not st then print("[STK] chua mo dropdown stack nao")return end
local s=st.stats
local secs=math.max(os.clock()-s.t0,1e-3)
print(string.format("[STK] N=%d f=%.3f tgt=%d b=%.2f hPx=%.1f uiS=%.3f y=%.1f applies=%d (%.1f/s) avg=%.3f ms findfirstchild_in_apply=0 conns=%d",
st.N,st.f,st.tgt,st.b,st.hPx or -1,st.uiS or -1,st.lastY or -1,s.n,s.n/secs,s.n>0 and s.ms/s.n or 0,#st.conns))
end
function r.STKOpen(ap,ao,aq,as,selT)
if not(r.WAOn("WAStack")and r.WAOn("WAStackPersist")and r.WAOn("WAStackFix"))then return false end
if ap.SearchBarEnabled then return false end
if ap.STK then r.STKRestore(ap)end
local keys={}
for k in next,ap.Tabs do keys[#keys+1]=k end
table.sort(keys)
local items={}
for _,k in ipairs(keys)do
local row=ap.Tabs[k]
if row and row.UIElements and row.UIElements.TabItem then items[#items+1]=row end
end
local N=#items
if N<2 then return false end
local mc,menu=ap.UIElements.MenuCanvas,ap.UIElements.Menu
local clip=menu and menu:FindFirstChild("Frame")
local sf=clip and clip:FindFirstChild("ScrollingFrame")
local lay=ap.UIElements.UIListLayout
if not(mc and menu and clip and sf and lay)then return false end
local UIS=game:GetService("UserInputService")
local RS=game:GetService("RunService")
local fx=_G.FARMX
if fx then fx.STKDump=r.STKDump end
local cfg=(fx and fx.Cfg)or{}
local P=tonumber(cfg.WAStackPeek)or 9
local gap=tonumber(cfg.WAStackGap)or 10
local H=r.STK.H
local pad=aq.MenuPadding
local innerS=r.STK.innerStack(P)
local totalH=N*H+(N-1)*gap
local cam=workspace.CurrentCamera
local vpY=cam and cam.ViewportSize.Y or 800
local uiS=1
if mc.AbsoluteSize.X>0 and mc.Size.X.Offset>0 then uiS=mc.AbsoluteSize.X/mc.Size.X.Offset else uiS=ao.UIScale or 1 end
uiS=math.clamp(uiS,0.2,5)
local wfoot=menu and menu:FindFirstChild("zzWAFoot")
local footH=wfoot and(wfoot.Size.Y.Offset+pad)or 0
local maxInner=math.max(innerS,math.min(300,math.floor(0.5*vpY/uiS))-2*pad-footH)
local expInner=math.max(innerS,math.min(totalH,maxInner))
local f0=0
for i,row in ipairs(items)do if row.Selected then f0=i-1 break end end
local st={items=items,N=N,f=f0,v=0,tgt=f0,b=0,bv=0,bt=0,bprev=0,tTog=0,rb={},rbv={},acc=0,conns={},orig={},refs={},selT=selT or 0.67,sf=sf,lay=lay,mc=mc,mco=mc.Size,
sfo={Auto=sf.AutomaticCanvasSize,Canvas=sf.CanvasSize,Scroll=sf.ScrollingEnabled},inner=innerS,lastH=-1,dirty=true,uiS=uiS,noClickUntil=0,
stats={n=0,ms=0,t0=os.clock()}}
r._STKLast=st
ap.STK=st
ap.STKOn=true
lay.Parent=nil
sf.AutomaticCanvasSize=Enum.AutomaticSize.None
sf.ScrollingEnabled=false
sf.CanvasPosition=Vector2.new(0,0)
for _,row in ipairs(items)do
local it=row.UIElements.TabItem
local hl=it:FindFirstChild("Highlight")
st.orig[row]={Size=it.Size,Auto=it.AutomaticSize,Pos=it.Position,Anc=it.AnchorPoint,Z=it.ZIndex,Clip=it.ClipsDescendants,Hi=hl and hl.ImageTransparency}
it.AutomaticSize=Enum.AutomaticSize.None
it.Size=UDim2.new(1,0,0,H)
it.AnchorPoint=Vector2.new(0.5,0.5)
it.ClipsDescendants=true
local sco=Instance.new("UIScale")
sco.Name="WAStkS"
sco.Parent=it
local fr=it:FindFirstChild("Frame")
local ti=fr and fr:FindFirstChild("Title")
local ic=row.UIElements.TabIcon and row.UIElements.TabIcon:FindFirstChild("ImageLabel")
st.refs[row]={it=it,sco=sco,hl=hl,lb=ti and ti:FindFirstChild("TextLabel"),ic=ic,c={},vis=true}
end
local rowB=r.WAOn("WABounce")
local function apply()
local t0=os.clock()
local b=st.b
local inner=innerS+(expInner-innerS)*b
st.inner=inner
local canvasH=inner+2*pad+footH
if math.abs(canvasH-st.lastH)>0.05 then
st.lastH=canvasH
mc.Size=UDim2.new(st.mco.X.Scale,st.mco.X.Offset,0,canvasH)
st.hPx=canvasH*st.uiS
st.lastY=r.STKPlace(ap,aq,st.hPx)
end
local want=b>0.02
sf.CanvasSize=UDim2.new(0,0,0,want and totalH or 0)
sf.ScrollingEnabled=b>0.5
if not want and sf.CanvasPosition.Y~=0 then sf.CanvasPosition=Vector2.new(0,0)end
local cur=math.floor(st.f+0.5)
for k,row in ipairs(items)do
local ref=st.refs[row]
local bk=(rowB and st.rb[k])or b
local bkc=math.min(math.max(bk,0),1)
local it=ref.it
local i=k-1
local d=i-st.f
local ad=math.abs(d)
if it.Parent and(ad<=r.STK.VIS+0.5 or want or ref.vis)then
local c=ref.c
local ys,sc,al,z=r.STK.layout(i,st.f,P)
if al<=0 then
ys=(d>=0 and 1 or-1)*P*3
sc=1-r.STK.S*3
z=1
end
local ye=i*(H+gap)+H/2
local ya=inner/2+ys
local cy=math.floor((ya+(ye-ya)*bkc)*4+0.5)/4
if c.y~=cy then it.Position=UDim2.new(0.5,0,0,cy)c.y=cy end
local scl=sc+(1-sc)*bk
if ad<=1.5 or want then
if not c.sc or math.abs(c.sc-scl)>0.002 then ref.sco.Scale=scl c.sc=scl end
elseif c.sc~=sc then ref.sco.Scale=sc c.sc=sc end
local vis=(al>0.001)or want
if c.vis~=vis then it.Visible=vis c.vis=vis end
ref.vis=vis
local zz=b>0.5 and 50 or math.max(z,1)
if c.z~=zz then it.ZIndex=zz c.z=zz end
local cc=math.min(ad,3)
local alp=al+(1-al)*bkc
local bgS=0.04+0.06*cc
local bgL=row.Selected and st.selT or r.WARowT(1)
local bg=1-(1-(bgS+(bgL-bgS)*bkc))*alp
if not c.bg or math.abs(c.bg-bg)>0.01 then it.ImageTransparency=bg c.bg=bg end
local base=row.Selected and 0 or 0.4
local ta=math.clamp(1-ad*1.6,0,1)
ta=(ta+(1-ta)*bkc)*alp
local tt=1-(1-base)*ta
if ref.lb and(not c.tt or math.abs(c.tt-tt)>0.02)then ref.lb.TextTransparency=tt c.tt=tt end
if ref.ic then
local it2=1-(1-0.1)*ta
if not c.it or math.abs(c.it-it2)>0.02 then ref.ic.ImageTransparency=it2 c.it=it2 end
end
if ref.hl then
local o=st.orig[row]
local line=(k-1==cur)and(row.Selected and 0.05 or 0.3)or 0.92
local hv=line+((o and o.Hi or line)-line)*bkc
if not c.hl or math.abs(c.hl-hv)>0.01 then ref.hl.ImageTransparency=hv c.hl=hv end
end
end
end
if st.rail then
st.rail.Visible=b<0.5
local D=#st.dots
local idx=N>1 and math.floor(st.f/(N-1)*(D-1)+0.5)+1 or 1
idx=math.clamp(idx,1,D)
if st.idx~=idx then
st.idx=idx
for j,dot in ipairs(st.dots)do
local on=(j==idx)
dot.Size=UDim2.fromOffset(4,on and 10 or 4)
dot.BackgroundTransparency=on and 0.1 or 0.65
end
end
end
if st.less then st.less.Visible=b>0.5 end
local s=st.stats
s.n=s.n+1
s.ms=s.ms+(os.clock()-t0)*1000
end
local D=math.min(N,7)
local rail=r.New("TextButton",{Name="WAStkRail",BackgroundTransparency=1,Text="",AutoButtonColor=false,AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-3,0.5,0),Size=UDim2.new(0,16,1,0),ZIndex=150,Parent=clip})
st.rail=rail
st.dots={}
for j=1,D do
local dot=r.New("Frame",{BackgroundTransparency=0.65,BorderSizePixel=0,AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,(j-(D+1)/2)*10),Size=UDim2.fromOffset(4,4),ZIndex=151,ThemeTag={BackgroundColor3="Text"},Parent=rail})
r.New("UICorner",{CornerRadius=UDim.new(1,0),Parent=dot})
st.dots[j]=dot
end
local less=r.New("TextButton",{Name="WAStkLess",BackgroundTransparency=1,Text="Show less",Font=Enum.Font.GothamMedium,TextSize=11,
AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-6,1,-2),Size=UDim2.fromOffset(64,16),ZIndex=160,Visible=false,ThemeTag={TextColor3="Text"},Parent=clip})
st.less=less
local function toggle()
if st.lock then return end
st.bprev=st.bt
st.tTog=os.clock()
st.bt=(st.bt>0.5)and 0 or 1
if st.bt==0 then st.tgt=math.floor(st.f+0.5)end
st.dirty=true
end
st.conns[#st.conns+1]=rail.MouseButton1Click:Connect(toggle)
st.conns[#st.conns+1]=less.MouseButton1Click:Connect(toggle)
local function pickRow(row)
ap._STKPicking=true
pcall(row.Pick)
ap._STKPicking=false
st.dirty=true
if not ap.Multi then
task.delay(0.14,function()
if ap.STK==st and ap.Opened then pcall(function()as:Close()end)end
end)
end
end
local function isP(i)return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function release()
local d=st.drag
if not d then return end
st.drag=nil
if d.moved then
local rr=math.floor(st.f+0.5)
local v=r.STKVel(d,os.clock())
local dest=rr
if v~=0 then dest=math.clamp(math.floor(st.f+v*0.12+0.5),rr-2,rr+2)end
st.tgt=math.clamp(dest,0,N-1)
st.noClickUntil=os.clock()+0.25
st.v=0
end
end
for k,row in ipairs(items)do
local it=st.refs[row].it
st.conns[#st.conns+1]=it.InputBegan:Connect(function(inp)
if st.lock or st.drag or not isP(inp)or st.bt>0.5 then return end
st.drag={input=inp,touch=inp.UserInputType==Enum.UserInputType.Touch,mouse=inp.UserInputType==Enum.UserInputType.MouseButton1,
y0=inp.Position.Y,f0=st.f,buf={},moved=false,lastEv=os.clock()}
end)
st.conns[#st.conns+1]=it.MouseButton1Click:Connect(function()
if st.lock or st.bt>0.5 or os.clock()<st.noClickUntil then return end
local cur=math.floor(st.f+0.5)
if k-1==cur then
if math.abs(st.f-cur)<0.12 and math.abs(st.v)<0.5 and not row.Locked and not ap.Locked then
pickRow(row)
else
st.tgt=cur
end
else
st.tgt=k-1
end
end)
end
st.conns[#st.conns+1]=UIS.InputChanged:Connect(function(inp)
if st.lock then return end
local d=st.drag
if d then
local ok=false
if d.touch then ok=(inp==d.input)
elseif d.mouse then ok=(inp.UserInputType==Enum.UserInputType.MouseMovement and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1))end
if ok then
d.lastEv=os.clock()
local dy=inp.Position.Y-d.y0
if math.abs(dy)>6 then d.moved=true st.didDrag=true end
if d.moved then
local nf=d.f0-dy/(0.6*H*math.max(st.uiS,0.1))
if nf<0 then nf=nf*0.35 elseif nf>N-1 then nf=(N-1)+(nf-(N-1))*0.35 end
local now=os.clock()
local buf=d.buf
buf[#buf+1]={t=now,f=nf}
while #buf>12 or(#buf>0 and now-buf[1].t>0.2)do table.remove(buf,1)end
st.f,st.v,st.tgt=nf,0,nf
st.dirty=true
end
end
elseif inp.UserInputType==Enum.UserInputType.MouseWheel and st.hover and st.bt<0.5 then
st.tgt=math.clamp(math.floor(st.tgt+0.5)-inp.Position.Z,0,N-1)
end
end)
st.conns[#st.conns+1]=UIS.InputEnded:Connect(function(inp)
local d=st.drag
if not d then return end
if d.touch then
if inp==d.input then release()end
elseif d.mouse and inp.UserInputType==Enum.UserInputType.MouseButton1 then
release()
end
end)
st.conns[#st.conns+1]=mc.MouseEnter:Connect(function()st.hover=true end)
st.conns[#st.conns+1]=mc.MouseLeave:Connect(function()st.hover=false end)
local zb=0.92
local STEP,w,zt=1/120,2*math.pi/0.28,(tonumber(((_G.FARMX and _G.FARMX.Cfg)or{}).WAStackDamp)or 0.6)
st.conns[#st.conns+1]=RS.RenderStepped:Connect(function(dt)
local d=st.drag
if d then
local lost=false
if d.touch then
local s=d.input.UserInputState
lost=(s==Enum.UserInputState.End or s==Enum.UserInputState.Cancel)
elseif d.mouse then
lost=not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
end
if lost or os.clock()-d.lastEv>2 then release()end
end
local moved=false
if not st.drag then
st.acc=st.acc+math.min(dt,0.1)
while st.acc>=STEP do
st.acc=st.acc-STEP
local x,v,dest=st.f,st.v,st.tgt
if math.abs(dest-x)>0.002 or math.abs(v)>0.01 then
v=v+(w*w*(dest-x)-2*zt*w*v)*STEP
x=x+v*STEP
if math.abs(dest-x)<0.002 and math.abs(v)<0.01 then x,v=dest,0 end
st.f,st.v=x,v
moved=true
end
if rowB then
local nowc=os.clock()
local wR=2*math.pi/0.34
local zR=tonumber(cfg.WARowBounceZ)or 0.8
for k=1,N do
local xk=st.rb[k]or st.b
local vk=st.rbv[k]or 0
local tg=((nowc-st.tTog)>=math.min((k-1)*0.025,0.12))and st.bt or st.bprev
if math.abs(tg-xk)>0.002 or math.abs(vk)>0.01 then
vk=vk+(wR*wR*(tg-xk)-2*zR*wR*vk)*STEP
xk=xk+vk*STEP
if math.abs(tg-xk)<0.002 and math.abs(vk)<0.01 then xk,vk=tg,0 end
moved=true
end
st.rb[k],st.rbv[k]=xk,vk
end
end
local bx,bv=st.b,st.bv
if math.abs(st.bt-bx)>0.002 or math.abs(bv)>0.01 then
bv=bv+(w*w*(st.bt-bx)-2*zb*w*bv)*STEP
bx=bx+bv*STEP
if math.abs(st.bt-bx)<0.002 and math.abs(bv)<0.01 then bx,bv=st.bt,0 end
st.b,st.bv=bx,bv
moved=true
end
end
else
st.acc=0
end
if moved or st.dirty then
st.dirty=false
apply()
end
end)
apply()
return true
end
function r.WAStackIn(container)
if not container or not container.Parent then return end
if r._WALGOn then pcall(r.WAContainerPad,container)
for _,dl in ipairs({0.3,1.1,2.6})do
task.delay(dl,function()
if not container.Parent then return end
if r._WASrch and not r._WASrch.closed then return end
local n=0
for _,d in ipairs(container:GetDescendants())do
pcall(r.WALGHandle,d,r._WALGDrop)
n=n+1
if n%120==0 then task.wait()end
end
end)
end
end
r.WAProbe().stackInRuns=r.WAProbe().stackInRuns+1
local fx=_G.FARMX
local cfg=(fx and fx.Cfg)or{}
local dur=tonumber(cfg.WAInTime)or 0.46
local gap=tonumber(cfg.WAInStagger)or 0.035
local shift=tonumber(cfg.WAInShift)or 34
local base=0
local holder=container.Parent
if r._WAInSlab then pcall(function()r._WAInSlab:Destroy()end)r._WAInSlab=nil end
if not(fx and fx.Enable and fx.Enable.WAInSlab==false)and holder and not holder:FindFirstChildOfClass("UIListLayout")then
local col=Color3.fromRGB(11,14,26)
local p=holder
while p and p:IsA("GuiObject")do
if p:IsA("ImageLabel")and p.ImageTransparency<0.5 then col=p.ImageColor3 break
elseif p.BackgroundTransparency<0.5 then col=p.BackgroundColor3 break end
p=p.Parent
end
local slab=Instance.new("Frame")
slab.Name="WAInSlab"
slab.BorderSizePixel=0
slab.Active=false
slab.BackgroundColor3=col
slab.BackgroundTransparency=0.08
slab.Size=UDim2.fromScale(1,1)
slab.ZIndex=(container.ZIndex or 1)+30
local cr=Instance.new("UICorner")
cr.CornerRadius=UDim.new(0,12)
cr.Parent=slab
slab.Parent=holder
r._WAInSlab=slab
r.WAProbe().slabCreated=r.WAProbe().slabCreated+1
game:GetService("Debris"):AddItem(slab,1.2)
r.WATween(slab,{BackgroundTransparency=1},0.26,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
base=0.14
end
local lay=container:FindFirstChildWhichIsA("UIListLayout",true)
local hold=lay and lay.Parent or container
local kids={}
for _,c in ipairs(hold:GetChildren())do
if c:IsA("GuiObject")and c.Visible then kids[#kids+1]=c end
end
table.sort(kids,function(a,b)return a.AbsolutePosition.Y<b.AbsolutePosition.Y end)
local tok=(r._WAInTok or 0)+1
r._WAInTok=tok
local top=container.AbsolutePosition.Y
local bot=top+container.AbsoluteSize.Y
local live={}
for i,c in ipairs(kids)do
if i>10 or c.AbsolutePosition.Y>bot then break end
local ah=c.AbsoluteSize.Y
if ah<=0 then ah=40 end
local a0=c.AnchorPoint
local sc=r.WAScale(c)
c.AnchorPoint=Vector2.new(a0.X,a0.Y-math.clamp(shift/ah,0.2,1.6))
sc.Scale=0.93
live[#live+1]={c=c,a=a0,s=sc}
task.delay(base+(i-1)*gap,function()
if r._WAInTok==tok and c.Parent then
r.WATween(c,{AnchorPoint=a0},dur,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
r.WATween(sc,{Scale=1},dur,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
end
end)
end
task.delay(base+dur+#live*gap+0.2,function()
for _,e in ipairs(live)do
if e.c.Parent and r._WAInTok==tok then e.c.AnchorPoint=e.a e.s.Scale=1 end
end
end)
end
function r.WALGGlassImg()
if r._WALGImg then return r._WALGImg end
local ok,p=pcall(function()return r.NewRoundFrame(8,"Glass-1.4",{Size=UDim2.fromOffset(20,20)})end)
if ok and p then r._WALGImg=p.Image pcall(function()p:Destroy()end)end
return r._WALGImg
end
function r.WALGGrad(parent,rot)
local g=Instance.new("UIGradient")
g.Name="WALGGrad"
g.Rotation=rot or 45
g.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.18),NumberSequenceKeypoint.new(0.25,0.55),NumberSequenceKeypoint.new(0.5,0.92),NumberSequenceKeypoint.new(0.75,0.55),NumberSequenceKeypoint.new(1,0.3)})
g.Parent=parent
return g
end
function r.WABounce(sc,from0,peak0)
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
local from=from0 or tonumber(cfg.WABounceFrom)or 0.86
local peak=math.min(peak0 or tonumber(cfg.WABouncePeak)or 1.17,1.20)
r._WABTok=r._WABTok or setmetatable({},{__mode="k"})
local tok=(r._WABTok[sc]or 0)+1
r._WABTok[sc]=tok
local TS=game:GetService("TweenService")
sc.Scale=from
local t1=TS:Create(sc,TweenInfo.new(0.17,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Scale=peak})
t1.Completed:Connect(function()
if r._WABTok[sc]~=tok or not sc.Parent then return end
local t2=TS:Create(sc,TweenInfo.new(0.13,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Scale=0.985})
t2.Completed:Connect(function()
if r._WABTok[sc]~=tok or not sc.Parent then return end
TS:Create(sc,TweenInfo.new(0.12,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Scale=1}):Play()
end)
t2:Play()
end)
t1:Play()
end
function r.WAPickBounce(it)
local sc=r.WAScale(it)
local TS=game:GetService("TweenService")
local t1=TS:Create(sc,TweenInfo.new(0.08,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Scale=1.06})
t1.Completed:Connect(function()
if sc.Parent then TS:Create(sc,TweenInfo.new(0.2,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Scale=1}):Play()end
end)
t1:Play()
end
function r.WAContainerPad(container)
if not container or not container:IsA("ScrollingFrame")or container:GetAttribute("WALGPad")then return end
container:SetAttribute("WALGPad",true)
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
local need=math.ceil((tonumber(cfg.WALGOut)or 1.5)+1.5)
local pad=container:FindFirstChildOfClass("UIPadding")
if not pad then pad=Instance.new("UIPadding")pad.Parent=container end
for _,k in ipairs({"PaddingLeft","PaddingRight","PaddingTop","PaddingBottom"})do
local cur=pad[k]
if cur.Scale==0 and cur.Offset<need then pad[k]=UDim.new(0,need)end
end
end
function r.WAGlassFx(b,rad,opt)
if r.LGApply then r.LGApply(b,{rad=rad,tone=opt and opt.tone})end
end
function r.WADialogStyle(N)
local main=N and N.UIElements and N.UIElements.Main
if not main then return end
if r.WAOn("WABounce")then pcall(function()r.WABounce(r.WAScale(main),0.6,1.12)end)end
task.defer(function()
for _,d in ipairs(main:GetDescendants())do
if d:IsA("TextLabel")and(d.Text=="Yes"or d.Text=="No")then
local b=d:FindFirstAncestorWhichIsA("TextButton")
if b and b~=main and b:IsDescendantOf(main)then
local yes=d.Text=="Yes"
local bg=b:FindFirstChild("Squircle")
if bg and bg:IsA("ImageLabel")then
bg.ImageColor3=yes and Color3.fromRGB(226,62,68)or Color3.fromRGB(92,98,114)
bg.ImageTransparency=yes and 0.04 or 0.12
if not bg:FindFirstChild("WADlgGrad")then
local g=Instance.new("UIGradient")
g.Name="WADlgGrad"
g.Rotation=90
g.Transparency=NumberSequence.new(0,0.22)
g.Parent=bg
end
end
d.TextColor3=Color3.new(1,1,1)
pcall(r.WAGlassFx,b,12)
end
end
end
end)
end
r.BCSpring={}
r.BCSpring.__index=r.BCSpring
r.BCActive={}
r.BCHooks={Tasks={},Frame=nil}
r.BCOff={}
function r.BCOffAdd(fn)
for _,f in ipairs(r.BCOff) do
if f==fn then return end
end
r.BCOff[#r.BCOff+1]=fn
end
function r.BCOn()
local fx=_G.FARMX
return fx~=nil and type(fx.Enable)=="table" and fx.Enable.BCCore==true
end
function r.BCSpring.new(initial,stiffness,damping,callback,epsilon)
local self=setmetatable({Value=initial,Target=initial,Velocity=0,Stiffness=stiffness,Damping=damping,Callback=callback,Epsilon=epsilon or 0.01},r.BCSpring)
callback(initial)
return self
end
function r.BCSpring.Set(self,target)
self.Target=target
if not r.BCOn() then
r.BCActive[self]=nil
self.Value=target
self.Velocity=0
self.Callback(target)
return
end
r.BCActive[self]=true
r.BCWake()
end
function r.BCSpring.Snap(self,value)
self.Value=value
self.Target=value
self.Velocity=0
r.BCActive[self]=nil
self.Callback(value)
end
function r.BCStep(dt)
dt=math.min(dt,1/20)
local steps=math.max(1,math.ceil(dt/(1/120)))
local h=dt/steps
local list={}
for spring in pairs(r.BCActive) do list[#list+1]=spring end
for _,spring in ipairs(list) do
local value=spring.Value
local velocity=spring.Velocity
for _=1,steps do
local acceleration=spring.Stiffness*(spring.Target-value)-spring.Damping*velocity
velocity=velocity+acceleration*h
value=value+velocity*h
end
if math.abs(spring.Target-value)<spring.Epsilon and math.abs(velocity)<spring.Epsilon*8 then
value=spring.Target
velocity=0
r.BCActive[spring]=nil
end
spring.Value=value
spring.Velocity=velocity
pcall(spring.Callback,value)
end
end
function r.BCSettle()
for spring in pairs(r.BCActive) do
r.BCActive[spring]=nil
spring.Value=spring.Target
spring.Velocity=0
pcall(spring.Callback,spring.Target)
end
end
function r.BCAddTask(fn)
local tasks=r.BCHooks.Tasks
tasks[#tasks+1]=fn
r.BCWake()
return function()
for i=#tasks,1,-1 do
if tasks[i]==fn then table.remove(tasks,i) end
end
end
end
function r.BCWake()
if r.BCCon or not r.BCOn() then return end
r.BCCon=game:GetService("RunService").RenderStepped:Connect(function(dt)
if not r.BCOn() then
r.BCSettle()
if r.BCCon then r.BCCon:Disconnect() r.BCCon=nil end
local offs=r.BCOff
r.BCOff={}
for _,f in ipairs(offs) do pcall(f) end
return
end
r.BCStep(dt)
local hooks=r.BCHooks
if hooks.Frame then pcall(hooks.Frame,dt) end
for i=#hooks.Tasks,1,-1 do
local fn=hooks.Tasks[i]
if fn then
local okT,errT=pcall(fn,dt)
if not okT and not r.BCErr then
r.BCErr=true
warn("[BC] task error: "..tostring(errT))
end
end
end
if next(r.BCActive)==nil and #hooks.Tasks==0 and not hooks.Frame then
if r.BCCon then r.BCCon:Disconnect() r.BCCon=nil end
end
end)
end
function r.WASearchInit(btn)
if not btn or not r.WAOn("WASearchMorph")then return end
r._WASO=r._WASO or setmetatable({},{__mode="k"})
local o=btn.Size
r._WASO[btn]=o
local lab=btn:FindFirstChildWhichIsA("TextLabel",true)
if lab then lab.Visible=false end
btn.Size=UDim2.new(0,o.Y.Offset,0,o.Y.Offset)
btn:SetAttribute("WACollapsed",true)
end
function r.WASearchStretch(btn)
if not r.WAOn("WABounce")then return end
r._WASO=r._WASO or setmetatable({},{__mode="k"})
local o=r._WASO[btn]
if not o then o=btn.Size r._WASO[btn]=o end
local TS=game:GetService("TweenService")
if r.WAOn("WASearchMorph")and btn:GetAttribute("WACollapsed")then
btn:SetAttribute("WACollapsed",false)
local lab=btn:FindFirstChildWhichIsA("TextLabel",true)
TS:Create(btn,TweenInfo.new(0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=o}):Play()
if lab then task.delay(0.12,function()if btn.Parent then lab.Visible=true end end)end
return
end
TS:Create(btn,TweenInfo.new(0.14,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(o.X.Scale,o.X.Offset+30,o.Y.Scale,o.Y.Offset+4)}):Play()
task.delay(0.14,function()
if btn.Parent then TS:Create(btn,TweenInfo.new(0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=o}):Play()end
end)
end
function r.WASearchCollapse(btn)
if not r.WAOn("WASearchMorph")or not btn then return end
local o=r._WASO and r._WASO[btn]
if not o then return end
local TS=game:GetService("TweenService")
local lab=btn:FindFirstChildWhichIsA("TextLabel",true)
if lab then lab.Visible=false end
btn:SetAttribute("WACollapsed",true)
TS:Create(btn,TweenInfo.new(0.34,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0,o.Y.Offset,0,o.Y.Offset)}):Play()
end
function r.WASearchPillOn()
return r.WAOn("WASearchPill")and r.WAOn("WASearchMorph")
end
function r.WASearchClose(st)
if not st or st.closed then return end
st.closed=true
for _,c in ipairs(st.conns)do pcall(function()c:Disconnect()end)end
pcall(function()st.box:ReleaseFocus()end)
pcall(function()st.box.Text=""end)
pcall(function()if st.pop then st.pop:Close(true)end end)
pcall(function()st.box:Destroy()end)
pcall(function()if st.fl then st.fl:Destroy()end end)
pcall(function()if st.lab and st.lab.Parent then st.lab.Text=st.labText st.lab.TextTransparency=st.labTr end end)
pcall(function()st.x:Destroy()end)
if r._WASrch==st then r._WASrch=nil end
local fx=_G.FARMX
if fx and fx.TraceAdd then pcall(fx.TraceAdd,"SEARCH_CLOSE",st.why or "")end
if st.btn and st.btn.Parent then r.WASearchCollapse(st.btn)end
if st.onClosed then pcall(st.onClosed)end
end
function r.WASearchFind(tm,q)
local out={}
q=string.lower(tostring(q or""))
if q==""or not tm or type(tm.Tabs)~="table"then return out end
local function has(s)
if s==nil or s==""then return false end
return string.find(string.lower(tostring(s)),q,1,true)~=nil
end
local function keysOf(t)
local ks={}
for k in next,t do ks[#ks+1]=k end
table.sort(ks,function(a,b)
if type(a)=="number"and type(b)=="number"then return a<b end
return tostring(a)<tostring(b)
end)
return ks
end
for _,k in ipairs(keysOf(tm.Tabs))do
local t=tm.Tabs[k]
if type(t)=="table"and not t.Locked then
local els={}
if type(t.Elements)=="table"then
for _,ei in ipairs(keysOf(t.Elements))do
local e=t.Elements[ei]
if type(e)=="table"and e.__type~="Section"and(has(e.Title)or has(e.Desc))then
els[#els+1]={title=e.Title,desc=e.Desc,idx=ei}
end
end
end
if has(t.Title)or #els>0 then out[#out+1]={tab=t,key=k,title=t.Title,els=els}end
end
end
return out
end
function r.WASearchOpen(btn,win,Q,onClosed)
if r._WASrch then
if r._WASrch.btn and r._WASrch.btn.Parent and not r._WASrch.closed then return false end
r._WASrch=nil
end
local lab=btn:FindFirstChildWhichIsA("TextLabel",true)
local host=lab and lab.Parent
local main=win and win.UIElements and win.UIElements.Main
local tm=win and win.TabModule
if not(host and tm and main and main.AbsoluteSize.X>0 and main.AbsoluteSize.Y>0)then return false end
local TS=game:GetService("TweenService")
local fx=_G.FARMX
local st={btn=btn,conns={},onClosed=onClosed,lab=lab,labText=lab.Text,labTr=lab.TextTransparency,blink=true}
r._WASrch=st
local wrap=host.Parent or host
local ic=r.Icon("x")
local box=r.New("TextBox",{Name="WASearchBox",BackgroundTransparency=1,Text="",PlaceholderText="",ClearTextOnFocus=false,TextXAlignment="Left",TextSize=17,TextTransparency=1,FontFace=Font.new(r.Font,Enum.FontWeight.Regular),Visible=false,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,41,0.5,0),Size=UDim2.new(1,-79,0,24),ClipsDescendants=true,ZIndex=20,TextTruncate=Enum.TextTruncate.None,ThemeTag={TextColor3="Text"},Parent=wrap})
local xb=r.New("ImageLabel",{Name="WASearchX",BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-12,0.5,0),Size=UDim2.new(0,18,0,18),ZIndex=20,Visible=false,Image=ic[1],ImageRectSize=ic[2].ImageRectSize,ImageRectOffset=ic[2].ImageRectPosition,ThemeTag={ImageColor3="Icon"},Parent=wrap},{r.New("TextButton",{Size=UDim2.new(1,12,1,12),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),BackgroundTransparency=1,Active=true,Text=""})})
st.box,st.x=box,xb
local o=r._WASO and r._WASO[btn]or btn.Size
btn:SetAttribute("WACollapsed",false)
TS:Create(btn,TweenInfo.new(0.42,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=o}):Play()
local px=btn.AbsolutePosition.X-main.AbsolutePosition.X
local py=btn.AbsolutePosition.Y-main.AbsolutePosition.Y+(o.Y.Offset>0 and o.Y.Offset or 39)+6
local wdt=math.clamp(main.AbsoluteSize.X-px-12,220,290)
local ROWH,MAXV=38,6
local fl=Instance.new("Frame")
fl.Name="WASearchFly"
fl.BackgroundColor3=Color3.fromRGB(19,21,34)
fl.BackgroundTransparency=0.03
fl.BorderSizePixel=0
fl.ClipsDescendants=true
fl.Visible=false
fl.ZIndex=600
fl.Position=UDim2.new(px/main.AbsoluteSize.X,0,py/main.AbsoluteSize.Y,0)
fl.Size=UDim2.fromOffset(wdt,6)
local fc=Instance.new("UICorner")fc.CornerRadius=UDim.new(0,18)fc.Parent=fl
local fs=Instance.new("UIStroke")fs.Thickness=1 fs.Color=Color3.new(1,1,1)fs.Transparency=0.8 fs.ApplyStrokeMode=Enum.ApplyStrokeMode.Border fs.Parent=fl
local sheen=Instance.new("Frame")
sheen.BackgroundColor3=Color3.new(1,1,1)sheen.BackgroundTransparency=0.92 sheen.BorderSizePixel=0 sheen.Size=UDim2.new(1,0,0.35,0)sheen.ZIndex=601 sheen.Active=false sheen.Parent=fl
local sg=Instance.new("UIGradient")sg.Rotation=90 sg.Transparency=NumberSequence.new(0,1)sg.Parent=sheen
local sc=Instance.new("ScrollingFrame")
sc.BackgroundTransparency=1 sc.BorderSizePixel=0 sc.ScrollBarThickness=0 sc.ElasticBehavior=Enum.ElasticBehavior.Never
sc.AutomaticCanvasSize=Enum.AutomaticSize.Y sc.CanvasSize=UDim2.new(0,0,0,0)
sc.Size=UDim2.new(1,0,1,0)sc.ZIndex=602 sc.Parent=fl
local ul=Instance.new("UIListLayout")ul.Padding=UDim.new(0,2)ul.SortOrder=Enum.SortOrder.LayoutOrder ul.Parent=sc
local up=Instance.new("UIPadding")up.PaddingTop=UDim.new(0,7)up.PaddingBottom=UDim.new(0,7)up.PaddingLeft=UDim.new(0,6)up.PaddingRight=UDim.new(0,6)up.Parent=sc
fl.Parent=main
st.fl=fl
local function pick(e,el)
st.why="pick"
pcall(function()tm:SelectTab(e.key)end)
if el and e.tab and e.tab.ScrollToTheElement then
local idx=el.idx
pcall(function()e.tab:ScrollToTheElement(idx)end)
task.delay(0.45,function()pcall(function()e.tab:ScrollToTheElement(idx)end)end)
end
r.WASearchClose(st)
end
local function mkRow(title,desc,isTab,onClick)
local hasD=desc~=nil and tostring(desc)~=""
local b=Instance.new("TextButton")
b.AutoButtonColor=false b.Text=""b.BackgroundColor3=Color3.new(1,1,1)b.BackgroundTransparency=1
b.BorderSizePixel=0 b.Size=UDim2.new(1,0,0,ROWH)b.ZIndex=603 b.Parent=sc
local c=Instance.new("UICorner")c.CornerRadius=UDim.new(0,12)c.Parent=b
local t=Instance.new("TextLabel")
t.BackgroundTransparency=1 t.Text=tostring(title or"")
t.Font=isTab and Enum.Font.GothamBold or Enum.Font.GothamMedium
t.TextSize=isTab and 14 or 13
t.TextColor3=Color3.fromRGB(245,246,250)
t.TextXAlignment=Enum.TextXAlignment.Left
t.TextTruncate=Enum.TextTruncate.AtEnd
t.Position=UDim2.fromOffset(isTab and 10 or 22,hasD and 4 or 0)
t.Size=UDim2.new(1,isTab and-20 or-32,0,hasD and 18 or ROWH)
t.ZIndex=604 t.Parent=b
if hasD then
local d=Instance.new("TextLabel")
d.BackgroundTransparency=1 d.Text=tostring(desc)d.Font=Enum.Font.Gotham d.TextSize=11
d.TextColor3=Color3.fromRGB(160,166,184)d.TextXAlignment=Enum.TextXAlignment.Left d.TextTruncate=Enum.TextTruncate.AtEnd
d.Position=UDim2.fromOffset(isTab and 10 or 22,22)d.Size=UDim2.new(1,isTab and-20 or-32,0,13)d.ZIndex=604 d.Parent=b
end
if onClick then
b.MouseEnter:Connect(function()TS:Create(b,TweenInfo.new(0.1),{BackgroundTransparency=0.9}):Play()end)
b.MouseLeave:Connect(function()TS:Create(b,TweenInfo.new(0.12),{BackgroundTransparency=1}):Play()end)
b.Activated:Connect(onClick)
end
return b
end
local function refresh()
if st.closed then return end
for _,c in ipairs(sc:GetChildren())do
if c:IsA("TextButton")or c:IsA("TextLabel")then c:Destroy()end
end
local q=box.Text
if q==""then
fl.Visible=false
fl.Size=UDim2.fromOffset(wdt,6)
st.shown=false
return
end
local res=r.WASearchFind(tm,q)
local rows=0
if #res==0 then
mkRow("Khong co ket qua",nil,false,nil).Active=false
rows=1
else
for _,e in ipairs(res)do
if rows>=14 then break end
mkRow(e.title,nil,true,function()pick(e,nil)end)
rows=rows+1
for i,el in ipairs(e.els)do
if i>3 or rows>=14 then break end
mkRow(el.title,el.desc,false,function()pick(e,el)end)
rows=rows+1
end
end
end
if fx and fx.Probe then fx.Probe.searchResults=rows end
local h=math.min(rows,MAXV)*(ROWH+2)+14
if not st.shown then
fl.Size=UDim2.fromOffset(wdt,6)
fl.Visible=true
st.shown=true
end
sc.CanvasPosition=Vector2.new(0,0)
TS:Create(fl,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(wdt,h)}):Play()
end
local function tail(s)
local n=utf8.len(s)
if n and n>24 then return".."..string.sub(s,utf8.offset(s,n-21))end
return s
end
local function paint()
if st.closed or not lab.Parent then return end
local okF,isF=pcall(function()return box:IsFocused()end)
local car=(okF and isF and st.blink)and"|"or""
local t=box.Text
if t==""then
lab.Text=car.."Search..."
lab.TextTransparency=0.45
else
lab.Text=tail(t)..car
lab.TextTransparency=0
end
end
st.paint=paint
if fx and fx.Probe then fx.Probe.searchOpen=(fx.Probe.searchOpen or 0)+1 end
if fx and fx.TraceAdd then pcall(fx.TraceAdd,"SEARCH_OPEN","v3")end
table.insert(st.conns,xb.TextButton.MouseButton1Click:Connect(function()st.why="x" r.WASearchClose(st)end))
table.insert(st.conns,box:GetPropertyChangedSignal("Text"):Connect(function()
if fx and fx.Probe and box.Text~="" then fx.Probe.searchTyped=(fx.Probe.searchTyped or 0)+1 end
paint()
st.rtok=(st.rtok or 0)+1
local rtk=st.rtok
task.delay(0.12,function()if st.closed or st.rtok~=rtk then return end refresh()end)
end))
table.insert(st.conns,box.Focused:Connect(function()paint()end))
table.insert(st.conns,box.FocusLost:Connect(function()
if fx and fx.Probe then fx.Probe.searchFocusLost=(fx.Probe.searchFocusLost or 0)+1 end
paint()
task.delay(0.15,function()
if st.closed then return end
local okF,isF=pcall(function()return box:IsFocused()end)
if box.Text==""and not(okF and isF)then st.why="focuslost" r.WASearchClose(st)end
end)
end))
task.delay(0.12,function()
if st.closed then return end
box.Visible=true xb.Visible=true lab.Visible=true
paint()
end)
task.spawn(function()
while not st.closed do
st.blink=not st.blink
paint()
task.wait(0.5)
end
end)
task.delay(0.45,function()
if st.closed then return end
if fx and fx.Probe then fx.Probe.searchBoxW=math.floor(box.AbsoluteSize.X) fx.Probe.searchBoxVis=box.Visible end
pcall(function()box:CaptureFocus()end)
task.delay(0.15,function()
if st.closed then return end
local ok1,f1=pcall(function()return box:IsFocused()end)
if ok1 and f1 then
if fx and fx.Probe then fx.Probe.searchFocus=(fx.Probe.searchFocus or 0)+1 end
if fx and fx.TraceAdd then pcall(fx.TraceAdd,"SEARCH_FOCUS_OK","")end
return
end
pcall(function()box:CaptureFocus()end)
task.delay(0.15,function()
if st.closed then return end
local ok2,f2=pcall(function()return box:IsFocused()end)
if ok2 and f2 then
if fx and fx.Probe then fx.Probe.searchFocus=(fx.Probe.searchFocus or 0)+1 end
if fx and fx.TraceAdd then pcall(fx.TraceAdd,"SEARCH_FOCUS_OK","retry")end
elseif fx and fx.TraceAdd then pcall(fx.TraceAdd,"SEARCH_FOCUS_FAIL","")end
end)
end)
end)
return true
end
function r.WAReveal(menu)
menu.AnchorPoint=Vector2.new(1,0)
menu.Position=UDim2.new(1,0,0,0)
menu.Size=UDim2.new(0.5,0,0.16,0)
menu.ImageTransparency=0.15
local TS=game:GetService("TweenService")
TS:Create(menu,TweenInfo.new(0.34,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(1,0,1,0)}):Play()
TS:Create(menu,TweenInfo.new(0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{ImageTransparency=0}):Play()
end
function r.WARimsHide(h)
if r._WARimHidden==h then return end
r._WARimHidden=h
for rim in pairs(r._WALGRims or{})do
if rim.Parent then rim.Visible=not h end
end
end
function r.WAProbe()
local fx=_G.FARMX
local P=fx and fx.Probe or r._probeLocal
if not P then
P={glassCalled=0,glassSkipSize=0,glassSkipType=0,rimCreated=0,rimVisible=0,slabCreated=0,stackInRuns=0}
r._probeLocal=P
if fx then fx.Probe=P end
end
return P
end
function r.WALGHandle(inst,dropGui,kr)
local P=r.WAProbe()
P.glassCalled=P.glassCalled+1
if inst:IsA("Frame")then
task.defer(function()
if not inst.Parent or inst:FindFirstChild("WALGGrad")then return end
if dropGui and inst:IsDescendantOf(dropGui)then return end
local sz=inst.AbsoluteSize
if sz.Y>=1 and sz.Y<=2 and sz.X>=40 and inst.BackgroundTransparency<0.99 then
inst.BackgroundTransparency=math.min(inst.BackgroundTransparency,0.55)
local g=Instance.new("UIGradient")
g.Name="WALGGrad"
g.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0.15),NumberSequenceKeypoint.new(1,1)})
g.Parent=inst
end
end)
return
end
if not(inst:IsA("ImageLabel")or inst:IsA("ImageButton"))then return end
if inst.Name=="WALG"or inst:FindFirstChild("WALG")then return end
if inst:GetAttribute("WALGNative")then
if not inst:GetAttribute("WALGNativeSeen")then inst:SetAttribute("WALGNativeSeen",true)P.tabNative=(P.tabNative or 0)+1 end
return
end
if dropGui and inst:IsDescendantOf(dropGui)then return end
local gi=r.WALGGlassImg()
if gi and inst.Image==gi then
if not inst:FindFirstChild("WALGGrad")then r.WALGGrad(inst,45)end
return
end
if inst.ScaleType~=Enum.ScaleType.Slice then P.glassSkipType=P.glassSkipType+1 return end
task.defer(function()
if not inst.Parent or inst:FindFirstChild("WALG")then return end
if dropGui and inst:IsDescendantOf(dropGui)then return end
local sz=inst.AbsoluteSize
local u=r.UIScale or 1
local function walgSizeReady(size)
local scale=(r.UIScale or 1)
local ww,hh=size.X/scale,size.Y/scale
return size.X>0 and size.Y>0 and hh>=20 and hh<=170 and ww<=760 and (ww>=36 or (math.abs(ww-hh)<2 and ww>=22))
end
if not walgSizeReady(sz) and inst:GetAttribute("WALGRetry") then return end
local tooBig=(sz.X/(r.UIScale or 1))>760 or (sz.Y/(r.UIScale or 1))>170
if not walgSizeReady(sz) and not tooBig and not inst:GetAttribute("WALGRetry") and (r._WALGRetryN or 0)<3000 then
inst:SetAttribute("WALGRetry",true)
r._WALGRetryN=(r._WALGRetryN or 0)+1
P.glassRetry=(P.glassRetry or 0)+1
local done=false
local cn
local function finishRetry(retryNow)
if done then return end
done=true
r._WALGRetryN=math.max(0,(r._WALGRetryN or 1)-1)
if cn then cn:Disconnect() end
if not inst.Parent then pcall(function()inst:SetAttribute("WALGRetry",nil)end) return end
inst:SetAttribute("WALGRetry",nil)
if retryNow then task.defer(function() if inst.Parent then r.WALGHandle(inst,dropGui) end end) end
end
cn=inst:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if walgSizeReady(inst.AbsoluteSize) then finishRetry(true) end
end)
task.delay(3,function()
if done then return end
if inst.Parent and walgSizeReady(inst.AbsoluteSize) then
finishRetry(true)
else
finishRetry(false)
end
end)
return
end
local w,h=sz.X/u,sz.Y/u
if h<20 or h>170 or w>760 or(w<36 and not(math.abs(w-h)<2 and w>=22))then P.glassSkipSize=P.glassSkipSize+1 return end
for _,c in ipairs(inst:GetChildren())do
if c:IsA("ImageLabel")and gi and c.Image==gi then return end
if c:IsA("UIListLayout")or c:IsA("UIGridLayout")or c:IsA("UITableLayout")then return end
end
do
local anc=inst.Parent
while anc and anc:IsA("GuiObject")do
if anc:GetAttribute("WALGHas")and sz.X>0.6*anc.AbsoluteSize.X then P.glassSkipNested=(P.glassSkipNested or 0)+1 return end
anc=anc.Parent
end
end
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
local base=tonumber(cfg.WALGBase)or 0.30
local half=math.min(w,h)/2
local rad=kr
if not rad then rad=inst.SliceScale*(inst.Image=="rbxassetid://89641024074289"and 310 or 325)end
if rad>=half-1 or rad<=0 then rad=0 elseif rad<4 then rad=4 end
local ot=tonumber(cfg.WALGOut)or 1.5
local orad=rad>0 and rad+ot or 0
local bcg=r.BCGlassOn and r.BCGlassOn()
local pl,pt,pr,pb=0,0,0,0
if bcg then
local up=inst:FindFirstChildOfClass("UIPadding")
if up then pl,pt,pr,pb=up.PaddingLeft.Offset,up.PaddingTop.Offset,up.PaddingRight.Offset,up.PaddingBottom.Offset end
end
local rim=r.NewRoundFrame(orad,"Glass-1.4",{Size=UDim2.new(1,2*ot+pl+pr,1,2*ot+pt+pb),Position=UDim2.fromOffset(-ot-pl,-ot-pt),Name="WALG",ImageColor3=Color3.new(1,1,1),ImageTransparency=1,ZIndex=(inst.ZIndex or 1)+1})
if not rim then return end
local rimG=r.WALGGrad(rim,45)
rim.Parent=inst
if bcg then pcall(r.BCGlassReg,rim,rimG,inst,orad,h,{pl,pt,pr,pb,ot,fixed=true}) end
r._WALGRims=r._WALGRims or setmetatable({},{__mode="k"})
r._WALGRims[rim]=true
inst:SetAttribute("WALGHas",true)
for _,d in ipairs(inst:GetDescendants())do
if d~=rim and d:GetAttribute("WALGHas")and d.AbsoluteSize.X>0.6*sz.X then
d:SetAttribute("WALGHas",nil)
for _,c in ipairs(d:GetChildren())do
if c.Name=="WALG"or c.Name=="WALGSpec"or c.Name=="WALGShade"or c.Name=="WALGDrop"then c:Destroy()end
end
P.glassNestedRemoved=(P.glassNestedRemoved or 0)+1
end
end
P.rimCreated=P.rimCreated+1
task.delay(0.6,function()
if not rim.Parent then return end
local rp,rs=rim.AbsolutePosition,rim.AbsoluteSize
local a=rim.Parent
while a and a:IsA("GuiObject")do
if a.ClipsDescendants then
local p2,s2=a.AbsolutePosition,a.AbsoluteSize
if rp.X<p2.X-0.01 or rp.Y<p2.Y-0.01 or rp.X+rs.X>p2.X+s2.X+0.01 or rp.Y+rs.Y>p2.Y+s2.Y+0.01 then
P.rimClipped=(P.rimClipped or 0)+1
P.clipBy=P.clipBy or{}
P.clipBy[a.Name]=(P.clipBy[a.Name]or 0)+1
break
end
end
a=a.Parent
end
end)
local counted=false
local thr=0.995
local specT=tonumber(cfg.WALGSpec)or 0.86
local shadeT=tonumber(cfg.WALGShade)or 0.82
local chroma=tonumber(cfg.WALGChroma)or 0
local extra={}
if(h>=40 and w>=120)or(inst.Name=="Main"and h>=28 and w>=100)then
local sp=Instance.new("Frame")
sp.Name="WALGSpec"
sp.Active=false
sp.BorderSizePixel=0
sp.BackgroundColor3=Color3.new(1,1,1)
sp.BackgroundTransparency=1
sp.Size=UDim2.new(0.34,0,0.6,0)
sp.Position=UDim2.fromOffset(3,3)
sp.ZIndex=(inst.ZIndex or 1)+1
local spc=Instance.new("UICorner")
spc.CornerRadius=UDim.new(0,12)
spc.Parent=sp
local spg=Instance.new("UIGradient")
spg.Rotation=45
spg.Transparency=NumberSequence.new(0,1)
spg.Parent=sp
sp.Parent=inst
extra[#extra+1]={sp,specT}
local sh=Instance.new("Frame")
sh.Name="WALGShade"
sh.Active=false
sh.BorderSizePixel=0
sh.BackgroundColor3=Color3.new(0,0,0)
sh.BackgroundTransparency=1
sh.AnchorPoint=Vector2.new(0,1)
sh.Position=UDim2.new(0,3,1,-3)
sh.Size=UDim2.new(1,-6,0,12)
sh.ZIndex=(inst.ZIndex or 1)+1
local shc=Instance.new("UICorner")
shc.CornerRadius=UDim.new(0,10)
shc.Parent=sh
local shg=Instance.new("UIGradient")
shg.Rotation=90
shg.Transparency=NumberSequence.new(1,0)
shg.Parent=sh
sh.Parent=inst
extra[#extra+1]={sh,shadeT}
local dp=Instance.new("Frame")
dp.Name="WALGDrop"
dp.Active=false
dp.BorderSizePixel=0
dp.BackgroundColor3=Color3.new(0,0,0)
dp.BackgroundTransparency=1
dp.AnchorPoint=Vector2.new(0.5,0)
dp.Position=UDim2.new(0.5,0,1,ot-1)
dp.Size=UDim2.new(1,-16,0,10)
dp.ZIndex=(inst.ZIndex or 1)
local dpg=Instance.new("UIGradient")
dpg.Rotation=90
dpg.Transparency=NumberSequence.new(0,1)
dpg.Parent=dp
dp.Parent=inst
extra[#extra+1]={dp,tonumber(cfg.WALGDrop)or 0.8}
end
if chroma>0 then
for k,col in ipairs({Color3.fromRGB(255,120,80),Color3.fromRGB(80,160,255)})do
local cr2=r.NewRoundFrame(orad,"Glass-1.4",{Size=UDim2.new(1,2*ot,1,2*ot),Name="WALG",ImageColor3=col,ImageTransparency=1,ZIndex=(inst.ZIndex or 1)+1,Position=UDim2.fromOffset(-ot+(k==1 and 0.6 or -0.6),-ot)})
if cr2 then r.WALGGrad(cr2,45)cr2.Parent=inst extra[#extra+1]={cr2,chroma}end
end
end
for _,e in ipairs(extra)do r._WALGRims[e[1]]=true end
local function upd()
if not rim.Parent then return end
local vis=inst.ImageTransparency<thr
local bt=base
if inst.Name=="Main"then
vis=true
bt=(inst.ImageTransparency<0.99)and 0.30 or 0.78
if not inst:GetAttribute("WALGTab")then inst:SetAttribute("WALGTab",true)P.tabRims=(P.tabRims or 0)+1 end
end
rim.ImageTransparency=vis and bt or 1
if vis and not counted then counted=true P.rimVisible=P.rimVisible+1 end
for _,e in ipairs(extra)do
if e[1].Parent then
if e[1]:IsA("GuiObject")and e[1].ClassName=="Frame"then e[1].BackgroundTransparency=vis and e[2]or 1
else e[1].ImageTransparency=vis and e[2]or 1 end
end
end
end
upd()
inst:GetPropertyChangedSignal("ImageTransparency"):Connect(upd)
end)
end
r.BCG={Reg={},N=0,Pause=false}
function r.BCGlassOn()
local fx=_G.FARMX
return fx~=nil and type(fx.Enable)=="table" and fx.Enable.BCCore==true and fx.Enable.BCGlass==true
end
function r.BCGlassTouch(rim,inst,orad)
if rim:FindFirstChild("WABCTouch") then return end
local glow=Instance.new("Frame")
glow.Name="WABCTouch"
glow.Active=false
glow.BorderSizePixel=0
glow.Size=UDim2.fromScale(1,1)
glow.BackgroundColor3=Color3.new(1,1,1)
glow.BackgroundTransparency=1
glow.ZIndex=rim.ZIndex+1
local c=Instance.new("UICorner")
c.CornerRadius=UDim.new(0,math.max(orad or 12,0))
c.Parent=glow
local g=Instance.new("UIGradient")
g.Rotation=55
g.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.6),NumberSequenceKeypoint.new(0.5,0.86),NumberSequenceKeypoint.new(1,0.7)})
g.Parent=glow
glow.Parent=rim
local TS=game:GetService("TweenService")
local function lit(on)
TS:Create(glow,TweenInfo.new(on and 0.09 or 0.5),{BackgroundTransparency=on and 0 or 1}):Play()
end
inst.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then lit(true) end
end)
inst.InputEnded:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then lit(false) end
end)
inst.MouseLeave:Connect(function() lit(false) end)
end
function r.BCGlassReg(rim,g,inst,orad,h,pads)
local G=r.BCG
G.N=G.N+1
G.Reg[rim]={g=g,ph=(G.N*53)%360,vis=true,pads=pads}
rim:SetAttribute("BCRad",orad or 12)
if h and h<=110 and inst.Name~="Main" and inst:IsA("GuiObject") then
pcall(r.BCGlassTouch,rim,inst,orad)
end
r.BCGlassStart()
end
function r.BCGlassStart()
local G=r.BCG
if G.Rm then return end
r.BCOffAdd(r.BCGlassOff)
local last,visT=0,0
G.Rm=r.BCAddTask(function()
if not r.BCGlassOn() then
r.BCGlassOff()
return
end
if G.Pause then return end
local now=os.clock()
if now-visT>1 then
visT=now
for rim,e in pairs(G.Reg) do
if not rim.Parent then
G.Reg[rim]=nil
else
local v=true
local a=rim
while a and a:IsA("GuiObject") do
if not a.Visible then v=false break end
a=a.Parent
end
e.vis=v
end
end
end
if now-last<0.05 then return end
last=now
local base=now*45
local cam=workspace.CurrentCamera
local vs=cam and cam.ViewportSize or Vector2.new(1920,1080)
for rim,e in pairs(G.Reg) do
if e.vis and rim.Parent then
local p=rim.AbsolutePosition
if p.X>-300 and p.Y>-300 and p.X<vs.X and p.Y<vs.Y then
e.g.Rotation=(base+e.ph)%360
end
end
end
end)
end
function r.BCGlassOff()
local G=r.BCG
if G.Rm then
G.Rm()
G.Rm=nil
end
for rim,e in pairs(G.Reg) do
if rim.Parent then
if e.g then e.g.Rotation=45 end
local tf=rim:FindFirstChild("WABCTouch")
if tf then tf:Destroy() end
local p=e.pads
if p and p.fixed then
local ot=p[5] or 0
rim.Size=UDim2.new(1,2*ot,1,2*ot)
rim.Position=UDim2.fromOffset(-ot,-ot)
end
end
end
G.Reg={}
end
function r.BCGlassScan()
if not r._WALGRims then return end
local cfg=(_G.FARMX and _G.FARMX.Cfg)or{}
local ot=tonumber(cfg.WALGOut)or 1.5
local n=0
for rim in pairs(r._WALGRims) do
if rim.Parent and rim.Name=="WALG" and not r.BCG.Reg[rim] then
local g=rim:FindFirstChild("WALGGrad")
local inst=rim.Parent
if g and inst:IsA("GuiObject") then
local pl,pt,pr,pb=0,0,0,0
local up=inst:FindFirstChildOfClass("UIPadding")
if up then pl,pt,pr,pb=up.PaddingLeft.Offset,up.PaddingTop.Offset,up.PaddingRight.Offset,up.PaddingBottom.Offset end
rim.Size=UDim2.new(1,2*ot+pl+pr,1,2*ot+pt+pb)
rim.Position=UDim2.fromOffset(-ot-pl,-ot-pt)
r.BCGlassReg(rim,g,inst,tonumber(rim:GetAttribute("BCRad")) or 12,inst.AbsoluteSize.Y/(r.UIScale or 1),{pl,pt,pr,pb,ot,fixed=true})
end
n=n+1
if n%120==0 then task.wait() end
end
end
end
-- [LG] P83 ===== liquid glass flux moi (Boncuti Glass.Pane/Edge) gan thang vao api tao phan tu; khong quet, khong dung vao icon =====
r.LG={Reg=setmetatable({},{__mode="k"}),N=0,Conn=nil}
function r.LGEdge(parent)
local K=NumberSequenceKeypoint.new
local g=Instance.new("UIGradient")
g.Name="LGEdge"
g.Transparency=NumberSequence.new({K(0,0.12),K(0.15,0.42),K(0.34,0.8),K(0.5,0.92),K(0.66,0.8),K(0.85,0.42),K(1,0.12)})
g.Rotation=45
g.Parent=parent
return g
end
function r.LGStart()
local G=r.LG
if G.Conn then return end
local acc,visT=0,0
G.Conn=game:GetService("RunService").Heartbeat:Connect(function(dt)
acc=acc+dt
if acc<0.05 then return end
acc=0
local bcg=r.BCG
local paused=bcg and bcg.Pause
local now=os.clock()
local chk=now-visT>0.3
if chk then visT=now end
local base=now*45
local cam=workspace.CurrentCamera
local vs=cam and cam.ViewportSize or Vector2.new(1920,1080)
for rim,e in pairs(G.Reg)do
if not rim.Parent then
G.Reg[rim]=nil
else
if chk then
local v=true
local a=rim
while a and a:IsA("GuiObject")do
if not a.Visible then v=false break end
if a:IsA("ScrollingFrame")and a~=rim then
local p0,s0=a.AbsolutePosition,a.AbsoluteSize
local p1=rim.AbsolutePosition
if p1.Y>p0.Y+s0.Y+8 or p1.Y+rim.AbsoluteSize.Y<p0.Y-8 then v=false break end
end
a=a.Parent
end
local p=rim.AbsolutePosition
if p.X<-300 or p.Y<-300 or p.X>vs.X or p.Y>vs.Y then v=false end
e.vis=v
end
if e.vis and(e.always or not paused)then e.g.Rotation=(base+e.ph)%360 end
end
end
end)
end
function r.LGApply(inst,opt)
if typeof(inst)~="Instance"or not inst:IsA("GuiObject")or inst:GetAttribute("LGDone")then return end
local fx=_G.FARMX
if fx and fx.Enable and fx.Enable.LGlass==false then return end
inst:SetAttribute("LGDone",true)
opt=opt or{}
local rad=tonumber(opt.rad)or 12
local pd=opt.pads or{}
local pl,pt,pr,pb=pd[1]or 0,pd[2]or 0,pd[3]or 0,pd[4]or 0
local z=inst.ZIndex
local tab=opt.tone=="tab"
local K=NumberSequenceKeypoint.new
local corners={}
local ins=inst.ClipsDescendants and 1 or 0
local function layer(name,zi,inset)
local f=Instance.new("Frame")
f.Name=name
f.Active=false
f.BorderSizePixel=0
local o=inset and ins or 0
f.Position=UDim2.fromOffset(-pl+o,-pt+o)
f.Size=UDim2.new(1,pl+pr-2*o,1,pt+pb-2*o)
f.ZIndex=zi
local c=Instance.new("UICorner")
c.CornerRadius=opt.corner or UDim.new(0,math.max(rad-o,0))
c.Parent=f
corners[#corners+1]=c
return f
end
if opt.sheen~=false then
local sheen=layer("LGSheen",math.max(z-1,0))
sheen.BackgroundColor3=Color3.new(1,1,1)
sheen.BackgroundTransparency=tab and 1 or 0
local sg=Instance.new("UIGradient")
sg.Rotation=90
sg.Transparency=NumberSequence.new({K(0,0.84),K(0.45,0.94),K(1,0.975)})
sg.Parent=sheen
sheen.Parent=inst
end
local rim=layer("LGRim",z+1,true)
rim.BackgroundTransparency=1
local st=Instance.new("UIStroke")
st.Color=Color3.new(1,1,1)
st.Thickness=1
st.Transparency=tab and 0.72 or 0.2
st.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
st.Parent=rim
local eg=r.LGEdge(st)
rim.Parent=inst
if opt.touch~=false then
local glow=layer("LGTouch",z+2)
glow.BackgroundColor3=Color3.new(1,1,1)
glow.BackgroundTransparency=1
local gg=Instance.new("UIGradient")
gg.Rotation=55
gg.Transparency=NumberSequence.new({K(0,0.6),K(0.5,0.86),K(1,0.7)})
gg.Parent=glow
glow.Parent=inst
local TS=game:GetService("TweenService")
local function lit(on)
TS:Create(glow,TweenInfo.new(on and 0.09 or 0.5),{BackgroundTransparency=on and(tab and 0.12 or 0.55)or 1}):Play()
end
inst.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then lit(true) end
end)
inst.InputEnded:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then lit(false) end
end)
inst.MouseLeave:Connect(function()lit(false)end)
end
local G=r.LG
G.N=G.N+1
G.Reg[rim]={g=eg,ph=(G.N*53)%360,vis=true,always=opt.always==true}
r.LGStart()
if opt.link then
local src=opt.link
local function sync()
for _,c in ipairs(corners)do c.CornerRadius=src.CornerRadius end
end
src:GetPropertyChangedSignal("CornerRadius"):Connect(sync)
sync()
end
end
function r.LGSel(inst,on)
local rim=inst and inst:FindFirstChild("LGRim")
if not rim then return end
local st=rim:FindFirstChildOfClass("UIStroke")
local sh=inst:FindFirstChild("LGSheen")
local TS=game:GetService("TweenService")
local ti=TweenInfo.new(0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
if st then TS:Create(st,ti,{Transparency=on and 0.02 or 0.72}):Play()end
if sh then TS:Create(sh,ti,{BackgroundTransparency=on and 0 or 1}):Play()end
end
function r.LGHov(inst,on)
local rim=inst and inst:FindFirstChild("LGRim")
if not rim then return end
local st=rim:FindFirstChildOfClass("UIStroke")
local sh=inst:FindFirstChild("LGSheen")
local TS=game:GetService("TweenService")
local ti=TweenInfo.new(0.12,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
if st then TS:Create(st,ti,{Transparency=on and 0.36 or 0.72}):Play()end
if sh then TS:Create(sh,ti,{BackgroundTransparency=on and 0.5 or 1}):Play()end
end
-- [LG] P83 ===== xep chong danh sach tab o sidebar: dung lai logic dropdown Maru (WAStackPose/Hold/WATween) =====
r._WASide={Tok=0,Busy=false,Orig=setmetatable({},{__mode="k"}),Base=setmetatable({},{__mode="k"})}
function r.WAStackSideItems(win)
local tm=win and win.TabModule
local arr={}
if tm and type(tm.Tabs)=="table"then
for _,t in next,tm.Tabs do
local m=t and t.UIElements and t.UIElements.Main
if m and m.Parent and m.Visible then arr[#arr+1]={it=m,tab=t}end
end
end
return arr
end
function r.WAStackSideRestore(final)
local S=r._WASide
for it,o in pairs(S.Orig)do
if it.Parent then
it.AnchorPoint=o.a
it.Size=o.s
it.ZIndex=o.z
pcall(function()it.Interactable=o.i end)
if o.lb and o.lb.Parent then o.lb.TextTransparency=o.lt end
if final then
local sel=o.tab and o.tab.Selected==true
pcall(r.SetThemeTag,it,sel and{ImageColor3="TabBackgroundActive",ImageTransparency="TabBackgroundActiveTransparency"}or{ImageTransparency="TabBorderTransparency"},0.12)
pcall(r.LGSel,it,sel)
end
end
S.Orig[it]=nil
end
end
function r.WAStackSide(win)
local fx=_G.FARMX
if fx and fx.Enable and fx.Enable.TabStack==false then return end
local sb=win and win.UIElements and win.UIElements.SideBar
if not sb or not sb.Parent then return end
local S=r._WASide
S.Tok=S.Tok+1
local tok=S.Tok
task.spawn(function()
r.WAStackSideRestore(true)
S.Busy=false
game:GetService("RunService").Heartbeat:Wait()
if S.Tok~=tok then return end
local cfg=(fx and fx.Cfg)or{}
local peek=tonumber(cfg.WAStackPeek)or 9
local dur=tonumber(cfg.WAStackTime)or 0.26
local hold=tonumber(cfg.WAStackHold)or 0.3
local top,bot=sb.AbsolutePosition.Y,sb.AbsolutePosition.Y+sb.AbsoluteSize.Y
local list={}
for _,e in ipairs(r.WAStackSideItems(win))do
local y=e.it.AbsolutePosition.Y
if y+e.it.AbsoluteSize.Y>top and y<bot then list[#list+1]=e end
end
table.sort(list,function(a,b)return a.it.AbsolutePosition.Y<b.it.AbsolutePosition.Y end)
local n=#list
if n<2 then return end
S.Busy=true
local lay=sb:FindFirstChild("Frame")
lay=lay and lay:FindFirstChildOfClass("UIListLayout")
local pad=lay and lay.Padding.Offset or 1
local base=list[1].it.AbsolutePosition.Y
local poses={}
for i,e in ipairs(list)do
local an,sc=r.WAStackPose(e.it,i,base,pad,peek)
poses[i]={an,sc}
end
for i,e in ipairs(list)do
local it=e.it
local lbF=it:FindFirstChild("Frame")
local lb=lbF and lbF:FindFirstChild("TextLabel")
local o={a=it.AnchorPoint,s=it.Size,t=it.ImageTransparency,z=it.ZIndex,i=it.Interactable,tab=e.tab,lb=lb,lt=lb and lb.TextTransparency or 0}
S.Orig[it]=o
local p=poses[i]
it.AnchorPoint=p[1]
it.Size=UDim2.new(p[2]*o.s.X.Scale,o.s.X.Offset,o.s.Y.Scale,o.s.Y.Offset)
it.ImageTransparency=0.12
it.ZIndex=o.z+(n-i)
pcall(function()it.Interactable=false end)
pcall(r.LGHov,it,true)
if lb and i>1 then lb.TextTransparency=1 end
task.delay(hold+(i-1)*0.02,function()
if S.Tok~=tok or not it.Parent then return end
r.WATween(it,{AnchorPoint=o.a,Size=o.s,ImageTransparency=o.t},dur,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
if lb and lb.Parent and i>1 then r.WATween(lb,{TextTransparency=o.lt},dur*0.8,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
end)
end
task.delay(hold+dur+0.25,function()
if S.Tok==tok then
r.WAStackSideRestore(true)
S.Busy=false
r.WAStackSideEdge(win)
end
end)
end)
end
function r.WAStackSideEdge(win)
local S=r._WASide
if S.Busy then return end
local fx=_G.FARMX
if fx and fx.Enable and fx.Enable.TabStack==false then return end
local sb=win and win.UIElements and win.UIElements.SideBar
if not sb or not sb.Parent then return end
local cy=sb.CanvasPosition.Y
local maxY=math.max(sb.AbsoluteCanvasSize.Y-sb.AbsoluteWindowSize.Y,0)
local topK=math.clamp(cy/16,0,1)
local botK=math.clamp((maxY-cy)/16,0,1)
local sbTop=sb.AbsolutePosition.Y
local sbBot=sbTop+sb.AbsoluteSize.Y
for _,e in ipairs(r.WAStackSideItems(win))do
local it=e.it
local b=S.Base[it]
if not b then b={s=it.Size,z=it.ZIndex}S.Base[it]=b end
local H=it.AbsoluteSize.Y
if H>0 then
local c=it.AbsolutePosition.Y+it.AnchorPoint.Y*H+H*0.5
local eT=topK*math.clamp(1-(c-sbTop)/(H*1.2),0,1)
local eB=botK*math.clamp(1-(sbBot-c)/(H*1.2),0,1)
local k=math.max(eT,eB)
local sc=1-0.17*k
it.AnchorPoint=Vector2.new(-(1-sc)/(2*sc),(eT>=eB and 1 or-1)*k*8/H)
it.Size=UDim2.new(sc*b.s.X.Scale,b.s.X.Offset,b.s.Y.Scale,b.s.Y.Offset)
local zz=b.z-math.floor(k*2+0.5)
if it.ZIndex~=zz then it.ZIndex=zz end
end
end
end
function r.WALGStart(roots,dropGui)
r._WALGOn=true
r._WALGDrop=dropGui
for _,root in ipairs(roots)do
if root then
root.DescendantAdded:Connect(function(d)
if r._WALGOn then r.WALGHandle(d,dropGui)end
end)
task.spawn(function()
local n=0
for _,d in ipairs(root:GetDescendants())do
r.WALGHandle(d,dropGui)
n=n+1
if n%150==0 then task.wait()end
end
end)
end
end
end
function r.NewRoundFrame(u,v,x,z,A,B)
local a,b=i:New(u,v,x,z,A,nil)
if r._WALGOn and v=="Squircle"and a and typeof(a)=="Instance"and r.WALGHandle then
pcall(r.WALGHandle,a,r._WALGDrop,tonumber(u)or 0)
end
return a,b
end
local u=r.New local v=
r.Tween
function r.SetDraggable(x)
r.CanDraggable=x
end
function r.Drag(x,z,A)
local B=p.GenerateGUID()
local C
local F=false
local G,H
local J
local L={
CanDraggable=true,
}
if not z or typeof(z)~="table"then
z={x}
end
local function update(M)
if not F or not L.CanDraggable then
return
end
local N=M.Position-G
r.Tween(x,0.02,{
Position=UDim2.new(
H.X.Scale,
H.X.Offset+N.X,
H.Y.Scale,
H.Y.Offset+N.Y
),
}):Play()
end
for M,N in pairs(z)do
N.InputBegan:Connect(function(O)
if not L.CanDraggable or F then
return
end
if
O.UserInputType==Enum.UserInputType.MouseButton1
or O.UserInputType==Enum.UserInputType.Touch
then
if p and p.CurrentInput and p.CurrentInput~=B then
return
end
p.CurrentInput=B
F=true
J=O
C=N
G=O.Position
H=x.Position
if A and typeof(A)=="function"then
A(true,C)
end
end
end)
end
e.InputChanged:Connect(function(M)
if not F then
return
end
if p.CurrentInput and p.CurrentInput~=B then
return
end
if J.UserInputType==Enum.UserInputType.MouseButton1 then
if M.UserInputType==Enum.UserInputType.MouseMovement then
update(M)
end
elseif J.UserInputType==Enum.UserInputType.Touch then
if M==J then
update(M)
end
end
end)
e.InputEnded:Connect(function(M)
if not F or p.CurrentInput~=B then
return
end
if
M==J
or(
J.UserInputType==Enum.UserInputType.MouseButton1
and M.UserInputType==Enum.UserInputType.MouseButton1
)
then
p.CurrentInput=nil
F=false
J=nil
C=nil
if A and typeof(A)=="function"then
A(false,nil)
end
end
end)
function L.Set(M,N)
L.CanDraggable=N
end
return L
end
m.Init(u,"Icon")
function r.SanitizeFilename(x)
local z=x:match"([^/]+)$"or x
z=z:gsub("%.[^%.]+$","")
z=z:gsub("[^%w%-_]","_")
if#z>50 then
z=z:sub(1,50)
end
return z
end
function r.Image(x,z,A,B,C,F,G,H)
B=B or"Temp"
z=r.SanitizeFilename(z)
local J=u("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
u("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(r.Icon(x)or G)and{
ImageColor3=F and(H or"Icon")or nil,
}or nil,
},{
u("UICorner",{
CornerRadius=UDim.new(0,A),
}),
}),
})
if r.Icon(x)then
J.ImageLabel:Destroy()
local L=m.Image{
Icon=x,
Size=UDim2.new(1,0,1,0),
Colors={
(F and(H or"Icon")or false),
"Button",
},
}.IconFrame
L.Parent=J
elseif string.find(x,"http")and not string.find(x,"roblox.com")then
local L="WindUI/"..B.."/assets/."..C.."-"..z..".png"
local M,N=pcall(function()
task.spawn(function()
local M=r.Request
and r.Request{
Url=x,
Method="GET",
}.Body
or{}
if not d:IsStudio()and writefile then
writefile(L,M)
end
local N,O=pcall(getcustomasset,L)
if N then
J.ImageLabel.Image=O
else
warn(
string.format(
"[ WindUI.Creator ] Failed to load custom asset '%s': %s",
L,
tostring(O)
)
)
J:Destroy()
return
end
end)
end)
if not M then
warn(
"[ WindUI.Creator ]  '"..identifyexecutor()
or"Studio".."' doesnt support the URL Images. Error: "..N
)
J:Destroy()
end
elseif x==""then
J.Visible=false
else
J.ImageLabel.Image=x
end
return J
end
function r.Color3ToHSB(x)
local z,A,B=x.R,x.G,x.B
local C=math.max(z,A,B)
local F=math.min(z,A,B)
local G=C-F
local H=0
if G~=0 then
if C==z then
H=(A-B)/G%6
elseif C==A then
H=(B-z)/G+2
else
H=(z-A)/G+4
end
H=H*60
else
H=0
end
local J=(C==0)and 0 or(G/C)
local L=C
return{
h=math.floor(H+0.5),
s=J,
b=L,
}
end
function r.GetPerceivedBrightness(x)
local z=x.R
local A=x.G
local B=x.B
return 0.299*z+0.587*A+0.114*B
end
function r.GetTextColorForHSB(x,z)
local A=r.Color3ToHSB(x)local
B, C, F=A.h, A.s, A.b
if r.GetPerceivedBrightness(x)>(z or 0.5)then
return Color3.fromHSV(B/360,0,0.05)
else
return Color3.fromHSV(B/360,0,0.98)
end
end
function r.GetAverageColor(x)
local z,A,B=0,0,0
local C=x.Color.Keypoints
for F,G in ipairs(C)do
z=z+G.Value.R
A=A+G.Value.G
B=B+G.Value.B
end
local F=#C
return Color3.new(z/F,A/F,B/F)
end
function r.GenerateUniqueID(x)
return h:GenerateGUID(false)
end
function r.OnThemeChange(x,z)
if typeof(z)~="function"then
return
end
local A=h:GenerateGUID(false)
r.ThemeChangeCallbacks[A]=z
return{
Disconnect=function()
r.ThemeChangeCallbacks[A]=nil
end,
}
end
function r.AddColor(x,z,A,B)
B=math.clamp(B or 1,0,1)
if typeof(A)=="string"then
A=Color3.fromHex(A)
end
return function(C)
local F
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
F=r.GetThemeProperty(z,C)
elseif typeof(z)=="string"then
F=Color3.fromHex(z)
else
F=z
end
if not F or typeof(F)~="Color3"then
return nil
end
return Color3.new(
math.clamp(F.R+A.R*B,0,1),
math.clamp(F.G+A.G*B,0,1),
math.clamp(F.B+A.B*B,0,1)
)
end
end
function r.GetElementPosition(x,z,A,B)
if type(A)~="number"or A~=math.floor(A)then
return nil,1
end
local C=#z
if C==0 or A<1 or A>C then
return nil,2
end
local function isDelimiter(F)
if F==nil then
return true
end
local G=F.__type
return G=="Divider"or G=="Space"or G=="Section"
end
if isDelimiter(z[A])then
return nil,3
end
local function calculate(F,G)
if G==1 then
return"Squircle"
end
if F==1 then
return B and"SquircleH-TL-TR"or"Squircle-TL-TR"
end
if F==G then
return B and"SquircleH-BL-BR"or"Squircle-BL-BR"
end
return"Square"
end
local F=1
local G=0
for H=1,C do
local J=z[H]
if isDelimiter(J)then
if A>=F and A<=H-1 then
local L=A-F+1
return calculate(L,G)
end
F=H+1
G=0
else
G=G+1
end
end
if A>=F and A<=C then
local H=A-F+1
return calculate(H,G)
end
return nil,4
end
return r end function a.e()
local b={}
function b.New(d,e,f)
local g={
Enabled=e.Enabled or false,
Translations=e.Translations or{},
Prefix=e.Prefix or"loc:",
DefaultLanguage=e.DefaultLanguage or"en"
}
f.Localization=g
return g
end
return b end function a.f()
local b=a.load'd'
local d=b.New
local e=b.Tween
local f={
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=18,
UIPadding=14,
Holder=nil,
NotificationIndex=0,
Notifications={},
}
function f.Init(g)
local h={
Lower=false,
}
function h.SetLower(i)
h.Lower=i
h.Frame.Size=i and f.SizeLower or f.Size
end
h.Frame=d("Frame",{
Position=UDim2.new(1,-29,0,56),
AnchorPoint=Vector2.new(1,0),
Size=f.Size,
Parent=g,
BackgroundTransparency=1,
},{
d("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment="Bottom",
Padding=UDim.new(0,8),
}),
d("UIPadding",{
PaddingBottom=UDim.new(0,29),
}),
})
return h
end
function f.New(g)
local h={
Title=g.Title or"Notification",
Content=g.Content or nil,
Icon=g.Icon or nil,
IconThemed=g.IconThemed,
Background=g.Background,
BackgroundImageTransparency=g.BackgroundImageTransparency,
Duration=g.Duration or 5,
Buttons=g.Buttons or{},
CanClose=g.CanClose~=false,
UIElements={},
Closed=false,
}
f.NotificationIndex=f.NotificationIndex+1
f.Notifications[f.NotificationIndex]=h
local i
if h.Icon then
i=b.Image(
h.Icon,
h.Title..":"..h.Icon,
0,
g.Window,
"Notification",
h.IconThemed
)
i.Size=UDim2.new(0,26,0,26)
i.Position=UDim2.new(0,f.UIPadding,0,f.UIPadding)
end
local l
if h.CanClose then
l=d("ImageButton",{
Image=b.Icon"x"[1],
ImageRectSize=b.Icon"x"[2].ImageRectSize,
ImageRectOffset=b.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-f.UIPadding,0,f.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.4,
},{
d("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
end
local m=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(0,0,1,0),
ThemeTag={
ImageTransparency="NotificationDurationTransparency",
ImageColor3="NotificationDuration",
},
})
local p=d("Frame",{
Size=UDim2.new(1,h.Icon and-28-f.UIPadding or 0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
d("UIPadding",{
PaddingTop=UDim.new(0,f.UIPadding),
PaddingLeft=UDim.new(0,f.UIPadding),
PaddingRight=UDim.new(0,f.UIPadding),
PaddingBottom=UDim.new(0,f.UIPadding),
}),
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-f.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=18,
ThemeTag={
TextColor3="NotificationTitle",
TextTransparency="NotificationTitleTransparency",
},
Text=h.Title,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold),
}),
d("UIListLayout",{
Padding=UDim.new(0,f.UIPadding/3),
}),
})
if h.Content then
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=15,
ThemeTag={
TextColor3="NotificationContent",
TextTransparency="NotificationContentTransparency",
},
Text=h.Content,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Parent=p,
})
end
local r=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(2,0,1,0),
AnchorPoint=Vector2.new(0,1),
AutomaticSize="Y",
ImageTransparency=0.05,
ThemeTag={
ImageColor3="Notification",
},
},{
b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Notification2",
ImageTransparency="Notification2Transparency",
},
}),
d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="DurationFrame",
},{
d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true,
},{
m,
}),
}),
d("ImageLabel",{
Name="Background",
Image=h.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=h.BackgroundImageTransparency,
},{
d("UICorner",{
CornerRadius=UDim.new(0,f.UICorner),
}),
}),
p,
i,
l,
})
local u=d("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=g.Holder,
},{
r,
})
function h.Close(v)
if not h.Closed then
h.Closed=true
e(
u,
0.45,
{Size=UDim2.new(1,0,0,-8)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.55,{Position=UDim2.new(2,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.45)
u:Destroy()
end
end
task.spawn(function()
task.wait()
e(
u,
0.45,
{Size=UDim2.new(1,0,0,r.AbsoluteSize.Y)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.45,{Position=UDim2.new(0,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if h.Duration then
m.Size=UDim2.new(0,r.DurationFrame.AbsoluteSize.X,1,0)
e(
r.DurationFrame.Frame,
h.Duration,
{Size=UDim2.new(0,0,1,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut
):Play()
task.wait(h.Duration)
h:Close()
end
end)
if l then
b.AddSignal(l.TextButton.MouseButton1Click,function()
h:Close()
end)
end
return h
end
return f end function a.g()
local b=4294967296;local d=b-1;local function c(e,f)local g,h=0,1;while e~=0 or f~=0 do local i,l=e%2,f%2;local m=(i+l)%2;g=g+m*h;e=math.floor(e/2)f=math.floor(f/2)h=h*2 end;return g%b end;local function k(e,f,g,...)local h;if f then e=e%b;f=f%b;h=c(e,f)if g then h=k(h,g,...)end;return h elseif e then return e%b else return 0 end end;local function n(e,f,g,...)local h;if f then e=e%b;f=f%b;h=(e+f-c(e,f))/2;if g then h=n(h,g,...)end;return h elseif e then return e%b else return d end end;local function o(e)return d-e end;local function q(e,f)if f<0 then return lshift(e,-f)end;return math.floor(e%4294967296/2^f)end;local function s(e,f)if f>31 or f<-31 then return 0 end;return q(e%b,f)end;local function lshift(e,f)if f<0 then return s(e,-f)end;return e*2^f%4294967296 end;local function t(e,f)e=e%b;f=f%32;local g=n(e,2^f-1)return s(e,f)+lshift(g,32-f)end;local e={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(f)return string.gsub(f,".",function(g)return string.format("%02x",string.byte(g))end)end;local function y(f,g)local h=""for i=1,g do local l=f%256;h=string.char(l)..h;f=(f-l)/256 end;return h end;local function D(f,g)local h=0;for i=g,g+3 do h=h*256+string.byte(f,i)end;return h end;local function E(f,g)local h=64-(g+9)%64;g=y(8*g,8)f=f.."\128"..string.rep("\0",h)..g;assert(#f%64==0)return f end;local function I(f)f[1]=0x6a09e667;f[2]=0xbb67ae85;f[3]=0x3c6ef372;f[4]=0xa54ff53a;f[5]=0x510e527f;f[6]=0x9b05688c;f[7]=0x1f83d9ab;f[8]=0x5be0cd19;return f end;local function K(f,g,h)local i={}for l=1,16 do i[l]=D(f,g+(l-1)*4)end;for l=17,64 do local m=i[l-15]local p=k(t(m,7),t(m,18),s(m,3))m=i[l-2]i[l]=(i[l-16]+p+i[l-7]+k(t(m,17),t(m,19),s(m,10)))%b end;local l,m,p,r,u,v,x,z=h[1],h[2],h[3],h[4],h[5],h[6],h[7],h[8]for A=1,64 do local B=k(t(l,2),t(l,13),t(l,22))local C=k(n(l,m),n(l,p),n(m,p))local F=(B+C)%b;local G=k(t(u,6),t(u,11),t(u,25))local H=k(n(u,v),n(o(u),x))local J=(z+G+H+e[A]+i[A])%b;z=x;x=v;v=u;u=(r+J)%b;r=p;p=m;m=l;l=(J+F)%b end;h[1]=(h[1]+l)%b;h[2]=(h[2]+m)%b;h[3]=(h[3]+p)%b;h[4]=(h[4]+r)%b;h[5]=(h[5]+u)%b;h[6]=(h[6]+v)%b;h[7]=(h[7]+x)%b;h[8]=(h[8]+z)%b end;local function Z(f)f=E(f,#f)local g=I{}for h=1,#f,64 do K(f,h,g)end;return w(y(g[1],4)..y(g[2],4)..y(g[3],4)..y(g[4],4)..y(g[5],4)..y(g[6],4)..y(g[7],4)..y(g[8],4))end;local f;local g={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local h={["/"]="/"}for i,l in pairs(g)do h[l]=i end;local i=function(i)return"\\"..(g[i]or string.format("u%04x",i:byte()))end;local l=function(l)return"null"end;local m=function(m,p)local r={}p=p or{}if p[m]then error"circular reference"end;p[m]=true;if rawget(m,1)~=nil or next(m)==nil then local u=0;for v in pairs(m)do if type(v)~="number"then error"invalid table: mixed or invalid key types"end;u=u+1 end;if u~=#m then error"invalid table: sparse array"end;for v,x in ipairs(m)do table.insert(r,f(x,p))end;p[m]=nil;return"["..table.concat(r,",").."]"else for u,v in pairs(m)do if type(u)~="string"then error"invalid table: mixed or invalid key types"end;table.insert(r,f(u,p)..":"..f(v,p))end;p[m]=nil;return"{"..table.concat(r,",").."}"end end;local p=function(p)return'"'..p:gsub('[%z\1-\31\\"]',i)..'"'end;local r=function(r)if r~=r or r<=-math.huge or r>=math.huge then error("unexpected number value '"..tostring(r).."'")end;return string.format("%.14g",r)end;local u={["nil"]=l,table=m,string=p,number=r,boolean=tostring}f=function(v,x)local z=type(v)local A=u[z]if A then return A(v,x)end;error("unexpected type '"..z.."'")end;local v=function(v)return f(v)end;local x;local z=function(...)local z={}for A=1,select("#",...)do z[select(A,...)]=true end;return z end;local A=z(" ","\t","\r","\n")local B=z(" ","\t","\r","\n","]","}",",")local C=z("\\","/",'"',"b","f","n","r","t","u")local F=z("true","false","null")local G={["true"]=true,["false"]=false,null=nil}local H=function(H,J,L,M)for N=J,#H do if L[H:sub(N,N)]~=M then return N end end;return#H+1 end;local J=function(J,L,M)local N=1;local O=1;for P=1,L-1 do O=O+1;if J:sub(P,P)=="\n"then N=N+1;O=1 end end;error(string.format("%s at line %d col %d",M,N,O))end;local L=function(L)local M=math.floor;if L<=0x7f then return string.char(L)elseif L<=0x7ff then return string.char(M(L/64)+192,L%64+128)elseif L<=0xffff then return string.char(M(L/4096)+224,M(L%4096/64)+128,L%64+128)elseif L<=0x10ffff then return string.char(M(L/262144)+240,M(L%262144/4096)+128,M(L%4096/64)+128,L%64+128)end;error(string.format("invalid unicode codepoint '%x'",L))end;local M=function(M)local N=tonumber(M:sub(1,4),16)local O=tonumber(M:sub(7,10),16)if O then return L((N-0xd800)*0x400+O-0xdc00+0x10000)else return L(N)end end;local N=function(N,O)local P=""local Q=O+1;local R=Q;while Q<=#N do local S=N:byte(Q)if S<32 then J(N,Q,"control character in string")elseif S==92 then P=P..N:sub(R,Q-1)Q=Q+1;local T=N:sub(Q,Q)if T=="u"then local U=N:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",Q+1)or N:match("^%x%x%x%x",Q+1)or J(N,Q-1,"invalid unicode escape in string")P=P..M(U)Q=Q+#U else if not C[T]then J(N,Q-1,"invalid escape char '"..T.."' in string")end;P=P..h[T]end;R=Q+1 elseif S==34 then P=P..N:sub(R,Q-1)return P,Q+1 end;Q=Q+1 end;J(N,O,"expected closing quote for string")end;local O=function(O,P)local Q=H(O,P,B)local R=O:sub(P,Q-1)local S=tonumber(R)if not S then J(O,P,"invalid number '"..R.."'")end;return S,Q end;local P=function(P,Q)local R=H(P,Q,B)local S=P:sub(Q,R-1)if not F[S]then J(P,Q,"invalid literal '"..S.."'")end;return G[S],R end;local Q=function(Q,R)local S={}local T=1;R=R+1;while 1 do local U;R=H(Q,R,A,true)if Q:sub(R,R)=="]"then R=R+1;break end;U,R=x(Q,R)S[T]=U;T=T+1;R=H(Q,R,A,true)local V=Q:sub(R,R)R=R+1;if V=="]"then break end;if V~=","then J(Q,R,"expected ']' or ','")end end;return S,R end;local R=function(R,S)local T={}S=S+1;while 1 do local U,V;S=H(R,S,A,true)if R:sub(S,S)=="}"then S=S+1;break end;if R:sub(S,S)~='"'then J(R,S,"expected string for key")end;U,S=x(R,S)S=H(R,S,A,true)if R:sub(S,S)~=":"then J(R,S,"expected ':' after key")end;S=H(R,S+1,A,true)V,S=x(R,S)T[U]=V;S=H(R,S,A,true)local W=R:sub(S,S)S=S+1;if W=="}"then break end;if W~=","then J(R,S,"expected '}' or ','")end end;return T,S end;local S={['"']=N,["0"]=O,["1"]=O,["2"]=O,["3"]=O,["4"]=O,["5"]=O,["6"]=O,["7"]=O,["8"]=O,["9"]=O,["-"]=O,t=P,f=P,n=P,["["]=Q,["{"]=R}x=function(T,U)local V=T:sub(U,U)local W=S[V]if W then return W(T,U)end;J(T,U,"unexpected character '"..V.."'")end;local T=function(T)if type(T)~="string"then error("expected argument of type string, got "..type(T))end;local U,V=x(T,H(T,1,A,true))V=H(T,V,A,true)if V<=#T then J(T,V,"trailing garbage")end;return U end;
local U,V,W=v,T,Z;
local X={}
local Y=(cloneref or clonereference or function(Y)return Y end)
function X.New(_,aa)
local ab=_;
local ac=aa;
local ad=true;
local ae=function(ae)end;
repeat task.wait(1)until game:IsLoaded();
local af=false;
local ag,ah,ai,aj,ak,al,am,an,ao=setclipboard or toclipboard,request or http_request or syn_request,string.char,tostring,string.sub,os.time,math.random,math.floor,gethwid or function()return Y(game:GetService"Players").LocalPlayer.UserId end
local ap,aq="",0;
local ar="https://api.platoboost.app";
local as=ah{
Url=ar.."/public/connectivity",
Method="GET"
};
if as.StatusCode~=200 and as.StatusCode~=429 then
ar="https://api.platoboost.net";
end
function cacheLink()
if aq+(600)<al()then
local at=ah{
Url=ar.."/public/start",
Method="POST",
Body=U{
service=ab,
identifier=W(ao())
},
Headers={
["Content-Type"]="application/json",
["User-Agent"]="Roblox/Exploit"
}
};
if at.StatusCode==200 then
local au=V(at.Body);
if au.success==true then
ap=au.data.url;
aq=al();
return true,ap
else
ae(au.message);
return false,au.message
end
elseif at.StatusCode==429 then
local au="you are being rate limited, please wait 20 seconds and try again.";
ae(au);
return false,au
end
local au="Failed to cache link.";
ae(au);
return false,au
else
return true,ap
end
end
cacheLink();
local at=function()
local at=""
for au=1,16 do
at=at..ai(an(am()*(26))+97)
end
return at
end
for au=1,5 do
local av=at();
task.wait(0.2)
if at()==av then
local aw="platoboost nonce error.";
ae(aw);
error(aw);
end
end
local au=function()
local au,av=cacheLink();
if au then
ag(av);
end
end
local av=function(av)
local aw=at();
local ax=ar.."/public/redeem/"..aj(ab);
local ay={
identifier=W(ao()),
key=av
}
if ad then
ay.nonce=aw;
end
local az=ah{
Url=ax,
Method="POST",
Body=U(ay),
Headers={
["Content-Type"]="application/json"
}
};
if az.StatusCode==200 then
local aA=V(az.Body);
if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..aw.."-"..ac)then
return true
else
ae"failed to verify integrity.";
return false
end
else
return true
end
else
ae"key is invalid.";
return false
end
else
if ak(aA.message,1,27)=="unique constraint violation"then
ae"you already have an active key, please wait for it to expire before redeeming it.";
return false
else
ae(aA.message);
return false
end
end
elseif az.StatusCode==429 then
ae"you are being rate limited, please wait 20 seconds and try again.";
return false
else
ae"server returned an invalid status code, please try again later.";
return false
end
end
local aw=function(aw)
if af==true then
return false,("A request is already being sent, please slow down.")
else
af=true;
end
local ax=at();
local ay=ar.."/public/whitelist/"..aj(ab).."?identifier="..W(ao()).."&key="..aw;
if ad then
ay=ay.."&nonce="..ax;
end
local az=ah{
Url=ay,
Method="GET",
};
af=false;
if az.StatusCode==200 then
local aA=V(az.Body);
if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..ax.."-"..ac)then
return true,""
else
return false,("failed to verify integrity.")
end
else
return true
end
else
if ak(aw,1,4)=="KEY_"then
return true,av(aw)
else
return false,("Key is invalid.")
end
end
else
return false,(aA.message)
end
elseif az.StatusCode==429 then
return false,("You are being rate limited, please wait 20 seconds and try again.")
else
return false,("Server returned an invalid status code, please try again later.")
end
end
local ax=function(ax)
local ay=at();
local az=ar.."/public/flag/"..aj(ab).."?name="..ax;
if ad then
az=az.."&nonce="..ay;
end
local aA=ah{
Url=az,
Method="GET",
};
if aA.StatusCode==200 then
local aB=V(aA.Body);
if aB.success==true then
if ad then
if aB.data.hash==W(aj(aB.data.value).."-"..ay.."-"..ac)then
return aB.data.value
else
ae"failed to verify integrity.";
return nil
end
else
return aB.data.value
end
else
ae(aB.message);
return nil
end
else
return nil
end
end
return{
Verify=aw,
GetFlag=ax,
Copy=au,
}
end
return X end function a.h()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
local ab=aa(game:GetService"HttpService")
local ac={}
function ac.New(ad)
local ae=gethwid or function()
return aa(game:GetService"Players").LocalPlayer.UserId
end
local af,ag=request or http_request or syn_request,setclipboard or toclipboard
function ValidateKey(ah)
local ai="https://api.pandauth.com/api/v1/keys/validate"
local aj={
ServiceID=ad,
HWID=tostring(ae()),
Key=tostring(ah),
}
local ak=ab:JSONEncode(aj)
local al,am=pcall(function()
return af{
Url=ai,
Method="POST",
Headers={
["User-Agent"]="Roblox/Exploit",
["Content-Type"]="application/json",
},
Body=ak,
}
end)
if al and am then
if am.Success then
local an,ao=pcall(function()
return ab:JSONDecode(am.Body)
end)
if an and ao then
if ao.Authenticated_Status and ao.Authenticated_Status=="Success"then
return true,"Authenticated"
else
local ap=ao.Note or"Unknown reason"
return false,"Authentication failed: "..ap
end
else
return false,"JSON decode error"
end
else
warn(
" HTTP request was not successful. Code: "
..tostring(am.StatusCode)
.." Message: "
..am.StatusMessage
)
return false,"HTTP request failed: "..am.StatusMessage
end
else
return false,"Request pcall error"
end
end
function GetKeyLink()
return"https://new.pandadevelopment.net/getkey/"..tostring(ad).."?hwid="..tostring(ae())
end
function CopyLink()
return ag(GetKeyLink())
end
return{
Verify=ValidateKey,
Copy=CopyLink,
}
end
return ac end function a.i()
local aa={}
function aa.New(ab,ac)
local ad="https://sdkapi-public.luarmor.net/library.lua"
local ae=loadstring(game.HttpGet and game:HttpGet(ad)or HttpService:GetAsync(ad))()
local af=setclipboard or toclipboard
ae.script_id=ab
function ValidateKey(ag)
local ah=ae.check_key(ag)
if ah.code=="KEY_VALID"then
return true,"Whitelisted!"
elseif ah.code=="KEY_HWID_LOCKED"then
return false,"Key linked to a different HWID. Please reset it using our bot"
elseif ah.code=="KEY_INCORRECT"then
return false,"Key is wrong or deleted!"
else
return false,"Key check failed:"..ah.message.." Code: "..ah.code
end
end
function CopyLink()
af(tostring(ac))
end
return{
Verify=ValidateKey,
Copy=CopyLink,
}
end
return aa end function a.j()
local aa={}
function aa.New(ab,ac,ad)
JunkieProtected.API_KEY=ac
JunkieProtected.PROVIDER=ad
JunkieProtected.SERVICE_ID=ab
local function ValidateKey(ae)
if not ae or ae==""then
print"No key provided!"
return false,"No key provided. Please get a key."
end
local af=JunkieProtected.IsKeylessMode()
if af and af.keyless_mode then
print"Keyless mode enabled. Starting script..."
return true,"Keyless mode enabled. Starting script..."
end
local ag=JunkieProtected.ValidateKey{Key=ae}
if ag=="valid"then
print"Key is valid! Starting script..."
load()
if _G.JD_IsPremium then
print"Premium user detected!"
else
print"Standard user"
end
return true,"Key is valid!"
else
local ah=JunkieProtected.GetKeyLink()
print"Invalid key!"
return false,"Invalid key. Get one from:"..ah
end
end
local function copyLink()
local ae=JunkieProtected.GetKeyLink()
if setclipboard then
setclipboard(ae)
end
end
return{
Verify=ValidateKey,
Copy=copyLink
}
end
return aa end function a.k()
return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},
New=a.load'g'.New
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},
New=a.load'h'.New
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},
New=a.load'i'.New
},
junkiedevelopment={
Name="Junkie Development",
Icon="rbxassetid://106310347705078",
Args={"ServiceId","ApiKey","Provider"},
New=a.load'j'.New
},
}end function a.l()
return[[
{
    "name": "windui",
    "version": "1.6.65",
    "main": "./dist/main.lua",
    "repository": "https://github.com/Footagesus/WindUI",
    "discord": "https://discord.gg/ftgs-development-hub-1300692552005189632",
    "author": "Footagesus",
    "description": "Roblox UI Library for scripts",
    "license": "MIT",
    "scripts": {
        "dev": "bash build/build.sh dev $INPUT_FILE",
        "build": "bash build/build.sh build $INPUT_FILE",
        "live": "python3 -m http.server 8642",
        "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
        "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
        "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
        "updater": "python3 updater/main.py"
    },
    "keywords": [
        "ui-library",
        "ui-design",
        "script",
        "script-hub",
        "exploiting"
    ],
    "devDependencies": {
        "chokidar-cli": "^3.0.0",
        "concurrently": "^9.2.0"
    }
}
]]end function a.m()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween
function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Primary"
local am=al or(not ak and 10 or 999)
local an
if af and af~=""then
an=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end
local ao=ac("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=ai,
BackgroundTransparency=1,
},{
ab.NewRoundFrame(am,"Squircle",{
ThemeTag={
ImageColor3=ah~="White"and"Button"or nil,
},
ImageColor3=ah=="White"and Color3.new(1,1,1)or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=ah=="Primary"and 0 or ah=="White"and 0 or 0.9,
}),
ab.NewRoundFrame(am,"Squircle",{
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=ah=="Secondary"and 0.95 or 1,
}),
ab.NewRoundFrame(am,"Shadow-sm",{
ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",
ImageTransparency=1,
Visible=not ak,
}),
ab.NewRoundFrame(am,"SquircleGlass",{
ThemeTag={
ImageColor3="White",
},
Size=UDim2.new(1,1,1,1),
ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Outline",
},{
}),
ab.NewRoundFrame(am,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=ah~="White"and"Text"or nil,
},
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
an,
ac("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ae or"Button",
ThemeTag={
TextColor3=(ah~="Primary"and ah~="White")and"Text",
},
TextColor3=ah=="Primary"and Color3.new(1,1,1)
or ah=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})
ab.AddSignal(ao.MouseEnter,function()
ad(ao.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(ao.MouseLeave,function()
ad(ao.Frame,0.047,{ImageTransparency=1}):Play()
end)
ab.AddSignal(ao.MouseButton1Click,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)
return ao
end
return aa end function a.n()
local aa={}
local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween
function aa.New(ae,af,ag,ah,ai,aj,ak,al,am)
ah=ah or"Input"
local an=ak or 10
local ao
if af and af~=""then
ao=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end
local ap=ah=="Textarea"
local aq=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,ao and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=ap,
MultiLine=ap,
TextXAlignment="Left",
TextYAlignment=ah~="Textarea"and"Center"or"Top",
ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})
local ar=ac("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(an,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not am and ab.NewRoundFrame(an-1,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=0.8,
})or nil,
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,ah~="Textarea"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,ah~="Textarea"and 0 or 12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=ah~="Textarea"and"Center"or"Top",
HorizontalAlignment="Left",
}),
ao,
aq,
}),
}),
})
if aj then
ab.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
else
ab.AddSignal(aq.FocusLost,function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
end
pcall(function()
ab.AddSignal(aq.Focused,function()if ab.WAInputFocus then pcall(ab.WAInputFocus,ar,true)end end)
ab.AddSignal(aq.FocusLost,function()if ab.WAInputFocus then pcall(ab.WAInputFocus,ar,false)end end)
end)
return ar
end
return aa end function a.o()
local aa=a.load'd'
local ab=aa.New
local ac=aa.Tween
local ad={
Holder=nil,
Parent=nil,
}
function ad.Create(ae,af,ag,ah,ai)
local aj={
UICorner=28,
UIPadding=12,
Window=ag,
WindUI=ah,
UIElements={},
}
if ae then
aj.UIPadding=0
end
if ae then
aj.UICorner=26
end
af=af or"Dialog"
if not ae then
aj.UIElements.FullScreen=ab("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=false,
Visible=false,
Parent=ad.Parent
or(ag and ag.UIElements and ag.UIElements.Main and ag.UIElements.Main.Main),
},{
ab("UICorner",{
CornerRadius=UDim.new(0,ag.UICorner),
}),
})
end
ab("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",
},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})
aj.UIElements.Main=ab("Frame",{
Size=UDim2.new(0,280,0,0),
ThemeTag={
BackgroundColor3=af.."Background",
},
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
ZIndex=99999,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,aj.UIPadding),
PaddingLeft=UDim.new(0,aj.UIPadding),
PaddingRight=UDim.new(0,aj.UIPadding),
PaddingBottom=UDim.new(0,aj.UIPadding),
}),
})
aj.UIElements.MainContainer=aa.NewRoundFrame(aj.UICorner,"Squircle",{
Visible=false,
ImageTransparency=ae and 0.15 or 0,
Parent=ai or aj.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3=af.."Background",
ImageTransparency=af.."BackgroundTransparency",
},
ZIndex=9999,
},{
aj.UIElements.Main,
})
function aj.Open(ak)
if not ae then
aj.UIElements.FullScreen.Visible=true
aj.UIElements.FullScreen.Active=true
end
task.spawn(function()
aj.UIElements.MainContainer.Visible=true
if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=0.65}):Play()
end
ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=0}):Play()
task.spawn(function()
task.wait(0.05)
aj.UIElements.Main.Visible=true
end)
end)
end
function aj.Close(ak)
if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=1}):Play()
aj.UIElements.FullScreen.Active=false
task.spawn(function()
task.wait(0.1)
aj.UIElements.FullScreen.Visible=false
end)
end
aj.UIElements.Main.Visible=false
ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=1}):Play()
task.spawn(function()
task.wait(0.1)
if not ae then
aj.UIElements.FullScreen:Destroy()
else
aj.UIElements.MainContainer:Destroy()
end
end)
return function()end
end
return aj
end
return ad end function a.p()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween
local ae=a.load'm'.New
local af=a.load'n'.New
function aa.new(ag,ah,ai,aj)
local ak=a.load'o'
local al=ak.Create(true,"Popup",ag.Window,ag.WindUI,ag.WindUI.ScreenGui.KeySystem)
local am={}
local an
local ao=(ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width)or 200
local ap=430
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
ap=430+(ao/2)
end
al.UIElements.Main.AutomaticSize="Y"
al.UIElements.Main.Size=UDim2.new(0,ap,0,0)
local aq
if ag.Icon then
aq=
ab.Image(ag.Icon,ag.Title..":"..ag.Icon,0,"Temp","KeySystem",ag.IconThemed)
aq.Size=UDim2.new(0,24,0,24)
aq.LayoutOrder=-1
end
local ar=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text=ag.KeySystem.Title or ag.Title,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
TextSize=20,
})
local as=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text="Key System",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
TextTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
TextSize=16,
})
local at=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aq,
ar,
})
local au=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{
at,
as,
})
local av=af("Enter Key","key",nil,"Input",function(av)
an=av
end)
local aw
if ag.KeySystem.Note and ag.KeySystem.Note~=""then
aw=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.KeySystem.Note,
TextSize=18,
TextTransparency=0.4,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end
local ax=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
}),
}),
})
local ay
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
local az
if ag.KeySystem.Thumbnail.Title then
az=ac("TextLabel",{
Text=ag.KeySystem.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ay=ac("ImageLabel",{
Image=ag.KeySystem.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,ao,1,-12),
Position=UDim2.new(0,6,0,6),
Parent=al.UIElements.Main,
ScaleType="Crop",
},{
az,
ac("UICorner",{
CornerRadius=UDim.new(0,20),
}),
})
end
ac("Frame",{
Size=UDim2.new(1,ay and-ao or 0,1,0),
Position=UDim2.new(0,ay and ao or 0,0,0),
BackgroundTransparency=1,
Parent=al.UIElements.Main,
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
au,
aw,
av,
ax,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})
local az=ae("Exit","log-out",function()
al:Close()()
end,"Tertiary",ax.Frame)
if ay then
az.Parent=ay
az.Size=UDim2.new(0,0,0,42)
az.Position=UDim2.new(0,10,1,-10)
az.AnchorPoint=Vector2.new(0,1)
end
if ag.KeySystem.URL then
ae("Get key","key",function()
setclipboard(ag.KeySystem.URL)
end,"Secondary",ax.Frame)
end
if ag.KeySystem.API then
local aA=240
local aB=false
local b=ae("Get key","key",nil,"Secondary",ax.Frame)
local d=ab.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,1,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
})
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=b.Frame,
},{
d,
ac("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
}),
})
local f=ab.Image("chevron-down","chevron-down",0,"Temp","KeySystem",true)
f.Size=UDim2.new(1,0,1,0)
ac("Frame",{
Size=UDim2.new(0,21,0,21),
Parent=b.Frame,
BackgroundTransparency=1,
},{
f,
})
local g=ab.NewRoundFrame(15,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Background",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
}),
})
local h=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,aA,0,0),
ClipsDescendants=true,
AnchorPoint=Vector2.new(1,0),
Parent=b,
Position=UDim2.new(1,0,1,15),
},{
g,
})
ac("TextLabel",{
Text="Select Service",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Parent=g,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
})
for i,l in next,ag.KeySystem.API do
local m=ag.WindUI.Services[l.Type]
if m then
local p={}
for r,u in next,m.Args do
table.insert(p,l[u])
end
local r=m.New(table.unpack(p))
r.Type=l.Type
table.insert(am,r)
local u=ab.Image(
l.Icon or m.Icon or Icons[l.Type]or"user",
l.Icon or m.Icon or Icons[l.Type]or"user",
0,
"Temp",
"KeySystem",
true
)
u.Size=UDim2.new(0,24,0,24)
local v=ab.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
Parent=g,
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,10),
VerticalAlignment="Center",
}),
u,
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,-34,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
HorizontalAlignment="Center",
}),
ac("TextLabel",{
Text=l.Title or m.Name,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.05,
TextSize=18,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
}),
ac("TextLabel",{
Text=l.Desc or"",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
Visible=l.Desc and true or false,
TextXAlignment="Left",
}),
}),
},true)
ab.AddSignal(v.MouseEnter,function()
ad(v,0.08,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(v.InputEnded,function()
ad(v,0.08,{ImageTransparency=1}):Play()
end)
ab.AddSignal(v.MouseButton1Click,function()
r.Copy()
ag.WindUI:Notify{
Title="Key System",
Content="Key link copied to clipboard.",
Image="key",
}
end)
end
end
ab.AddSignal(b.MouseButton1Click,function()
if not aB then
ad(
h,
0.3,
{Size=UDim2.new(0,aA,0,g.AbsoluteSize.Y+1)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.3,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
ad(
h,
0.25,
{Size=UDim2.new(0,aA,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.25,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
aB=not aB
end)
end
local function handleSuccess(aA)
al:Close()()
writefile((ag.Folder or"Temp").."/"..ah..".key",tostring(aA))
task.wait(0.4)
ai(true)
end
local aA=ae("Submit","arrow-right",function()
local aA=tostring(an or"empty")local aB=
ag.Folder or ag.Title
if ag.KeySystem.KeyValidator then
local b=ag.KeySystem.KeyValidator(aA)
if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
else
ag.WindUI:Notify{
Title="Key System. Error",
Content="Invalid key.",
Icon="triangle-alert",
}
end
elseif not ag.KeySystem.API then
local b=type(ag.KeySystem.Key)=="table"and table.find(ag.KeySystem.Key,aA)
or ag.KeySystem.Key==aA
if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
end
else
local b,d
for f,g in next,am do
local h,i=g.Verify(aA)
if h then
b,d=true,i
break
end
d=i
end
if b then
handleSuccess(aA)
else
ag.WindUI:Notify{
Title="Key System. Error",
Content=d,
Icon="triangle-alert",
}
end
end
end,"Primary",ax)
aA.AnchorPoint=Vector2.new(1,0.5)
aA.Position=UDim2.new(1,0,0.5,0)
al:Open()
end
return aa end function a.q()
local aa=(cloneref or clonereference or function(aa)return aa end)
local function map(ab,ac,ad,ae,af)
return(ab-ac)*(af-ae)/(ad-ac)+ae
end
local function viewportPointToWorld(ab,ac)
local ad=aa(game:GetService"Workspace").CurrentCamera:ScreenPointToRay(ab.X,ab.Y)
return ad.Origin+ad.Direction*ac
end
local function getOffset()
local ab=aa(game:GetService"Workspace").CurrentCamera.ViewportSize.Y
return map(ab,0,2560,8,56)
end
return{viewportPointToWorld,getOffset}end function a.r()
local aa=(cloneref or clonereference or function(aa)return aa end)
local ab=a.load'd'
local ac=ab.New
local ad,ae=unpack(a.load'q')
local af=Instance.new("Folder",aa(game:GetService"Workspace").CurrentCamera)
local function createAcrylic()
local ag=ac("Part",{
Name="Body",
Color=Color3.new(0,0,0),
Material=Enum.Material.Glass,
Size=Vector3.new(1,1,0),
Anchored=true,
CanCollide=false,
Locked=true,
CastShadow=false,
Transparency=0.98,
},{
ac("SpecialMesh",{
MeshType=Enum.MeshType.Brick,
Offset=Vector3.new(0,0,-1E-6),
}),
})
return ag
end
local function createAcrylicBlur(ag)
local ah={}
ag=ag or 0.001
local ai={
topLeft=Vector2.new(),
topRight=Vector2.new(),
bottomRight=Vector2.new(),
}
local aj=createAcrylic()
aj.Parent=af
local function updatePositions(ak,al)
ai.topLeft=al
ai.topRight=al+Vector2.new(ak.X,0)
ai.bottomRight=al+ak
end
local function render()
local ak=aa(game:GetService"Workspace").CurrentCamera
if ak then
ak=ak.CFrame
end
local al=ak
if not al then
al=CFrame.new()
end
local am=al
local an=ai.topLeft
local ao=ai.topRight
local ap=ai.bottomRight
local aq=ad(an,ag)
local ar=ad(ao,ag)
local as=ad(ap,ag)
local at=(ar-aq).Magnitude
local au=(ar-as).Magnitude
aj.CFrame=
CFrame.fromMatrix((aq+as)/2,am.XVector,am.YVector,am.ZVector)
aj.Mesh.Scale=Vector3.new(at,au,0)
end
local function onChange(ak)
local al=ae()
local am=ak.AbsoluteSize-Vector2.new(al,al)
local an=ak.AbsolutePosition+Vector2.new(al/2,al/2)
updatePositions(am,an)
task.spawn(render)
end
local function renderOnChange()
local ak=aa(game:GetService"Workspace").CurrentCamera
if not ak then
return
end
table.insert(ah,ak:GetPropertyChangedSignal"CFrame":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"ViewportSize":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"FieldOfView":Connect(render))
task.spawn(render)
end
aj.Destroying:Connect(function()
for ak,al in ah do
pcall(function()
al:Disconnect()
end)
end
end)
renderOnChange()
return onChange,aj
end
return function(ag)
local ah={}
local ai,aj=createAcrylicBlur(ag)
local ak=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
})
ab.AddSignal(ak:GetPropertyChangedSignal"AbsolutePosition",function()
ai(ak)
end)
ab.AddSignal(ak:GetPropertyChangedSignal"AbsoluteSize",function()
ai(ak)
end)
ah.AddParent=function(al)
ab.AddSignal(al:GetPropertyChangedSignal"Visible",function()
end)
end
ah.SetVisibility=function(al)
aj.Transparency=al and 0.98 or 1
end
ah.Frame=ak
ah.Model=aj
return ah
end end function a.s()
local aa=a.load'd'
local ab=a.load'r'
local ac=aa.New
return function(ad)
local ae={}
ae.Frame=ac("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),
ac("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
}),
ac("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),
ac("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{
}),
})
local af
task.wait()
if ad.UseAcrylic then
af=ab()
af.Frame.Parent=ae.Frame
ae.Model=af.Model
ae.AddParent=af.AddParent
ae.SetVisibility=af.SetVisibility
end
return ae,af
end end function a.t()
local aa=(cloneref or clonereference or function(aa)return aa end)
local ab={
AcrylicBlur=a.load'r',
AcrylicPaint=a.load's',
}
function ab.init()
local ac=Instance.new"DepthOfFieldEffect"
ac.FarIntensity=0
ac.InFocusRadius=0.1
ac.NearIntensity=1
local ad={}
function ab.Enable()
for ae,af in pairs(ad)do
af.Enabled=false
end
ac.Parent=aa(game:GetService"Lighting")
end
function ab.Disable()
for ae,af in pairs(ad)do
af.Enabled=af.enabled
end
ac.Parent=nil
end
local function registerDefaults()
local function register(ae)
if ae:IsA"DepthOfFieldEffect"then
ad[ae]={enabled=ae.Enabled}
end
end
for ae,af in pairs(aa(game:GetService"Lighting"):GetChildren())do
register(af)
end
if aa(game:GetService"Workspace").CurrentCamera then
for ae,af in pairs(aa(game:GetService"Workspace").CurrentCamera:GetChildren())do
register(af)
end
end
end
registerDefaults()
ab.Enable()
end
return ab end function a.u()
local aa={}
local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween
function aa.new(ae,af)
local ag={
Title=ae.Title or"Dialog",
Content=ae.Content,
Icon=ae.Icon,
IconThemed=ae.IconThemed,
Thumbnail=ae.Thumbnail,
Buttons=ae.Buttons,
IconSize=22,
}
local ah=a.load'o'
local ai=ah.Create(true,"Popup",ae.WindUI.Window,ae.WindUI,af)
local aj=200
local ak=430
if ag.Thumbnail and ag.Thumbnail.Image then
ak=430+(aj/2)
end
ai.UIElements.Main.AutomaticSize="Y"
ai.UIElements.Main.Size=UDim2.new(0,ak,0,0)
local al
if ag.Icon then
al=ab.Image(
ag.Icon,
ag.Title..":"..ag.Icon,
0,
ae.WindUI.Window,
"Popup",
true,
ae.IconThemed,
"PopupIcon"
)
al.Size=UDim2.new(0,ag.IconSize,0,ag.IconSize)
al.LayoutOrder=-1
end
local am=ac("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=ag.Title,
TextXAlignment="Left",
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="PopupTitle",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,al and-ag.IconSize-14 or 0,0,0)
})
local an=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
al,am
})
local ao=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{
an,
})
local ap
if ag.Content and ag.Content~=""then
ap=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.Content,
TextSize=18,
TextTransparency=.2,
ThemeTag={
TextColor3="PopupContent",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end
local aq=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
HorizontalAlignment="Right"
})
})
local ar
if ag.Thumbnail and ag.Thumbnail.Image then
local as
if ag.Thumbnail.Title then
as=ac("TextLabel",{
Text=ag.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ar=ac("ImageLabel",{
Image=ag.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,aj,1,0),
Parent=ai.UIElements.Main,
ScaleType="Crop"
},{
as,
ac("UICorner",{
CornerRadius=UDim.new(0,0),
})
})
end
ac("Frame",{
Size=UDim2.new(1,ar and-aj or 0,1,0),
Position=UDim2.new(0,ar and aj or 0,0,0),
BackgroundTransparency=1,
Parent=ai.UIElements.Main
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
ao,
ap,
aq,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
})
}),
})
local as=a.load'm'.New
for at,au in next,ag.Buttons do
as(au.Title,au.Icon,au.Callback,au.Variant,aq,ai)
end
ai:Open()
return ag
end
return aa end function a.v()
return function(aa,ab)
return{
Dark={
Name="Dark",
Accent=Color3.fromHex"#18181b",
Dialog=Color3.fromHex"#1a1a1a",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#9aa3b8",
Background=Color3.fromHex"#0B0E1A",
Button=Color3.fromHex"#52525b",
Icon=Color3.fromHex"#a1a1aa",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",
PanelBackground=Color3.fromHex"#10142A",
PanelBackgroundTransparency=0,
SliderIcon=Color3.fromHex"#908F95",
Primary=Color3.fromHex"#0091FF",
LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.4,
ElementBackground=Color3.fromHex"#1E2234",
ElementBackgroundTransparency=0,
},
Light={
Name="Light",
Accent=Color3.fromHex"#efefef",
Dialog=Color3.fromHex"#f4f4f5",
Outline=Color3.fromHex"#ffffff",
Text=Color3.fromHex"#000000",
Placeholder=Color3.fromHex"#555555",
Background=Color3.fromHex"#FFFFFF",
Button=Color3.fromHex"#18181b",
Icon=Color3.fromHex"#52525b",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",
DropdownTabBackground=Color3.fromHex"#bebebe",
DropdownBackground=Color3.fromHex"#ffffff",
TabBackground=Color3.fromHex"#ffffff",
TabBackgroundHover=Color3.fromHex"#f3f3f3",
TabBackgroundHoverTransparency=0,
TabBackgroundActive=Color3.fromHex"#efefef",
TabBackgroundActiveTransparency=0,
PanelBackground=Color3.fromHex"#efefef",
PanelBackgroundTransparency=0,
LabelBackground=Color3.fromHex"#efefef",
LabelBackgroundTransparency=0,
ElementBackground=Color3.fromHex"#ffffff",
ElementBackgroundTransparency=0,
},
Rose={
Name="Rose",
Accent=Color3.fromHex"#be185d",
Dialog=Color3.fromHex"#4c0519",
Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#d67aa6",
Background=Color3.fromHex"#1f0308",
Button=Color3.fromHex"#e95f74",
Icon=Color3.fromHex"#fb7185",
ElementBackground=Color3.fromHex"#381E23",
ElementBackgroundTransparency=0,
},
Plant={
Name="Plant",
Accent=Color3.fromHex"#166534",
Dialog=Color3.fromHex"#052e16",
Text=Color3.fromHex"#f0fdf4",
Placeholder=Color3.fromHex"#4fbf7a",
Background=Color3.fromHex"#0a1b0f",
Button=Color3.fromHex"#16a34a",
Icon=Color3.fromHex"#4ade80",
ElementBackground=Color3.fromHex"#28342A",
ElementBackgroundTransparency=0,
},
Red={
Name="Red",
Accent=Color3.fromHex"#991b1b",
Dialog=Color3.fromHex"#450a0a",
Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#d95353",
Background=Color3.fromHex"#1c0606",
Button=Color3.fromHex"#dc2626",
Icon=Color3.fromHex"#ef4444",
ElementBackground=Color3.fromHex"#322221",
ElementBackgroundTransparency=0,
},
Indigo={
Name="Indigo",
Accent=Color3.fromHex"#3730a3",
Dialog=Color3.fromHex"#1e1b4b",
Text=Color3.fromHex"#f1f5f9",
Placeholder=Color3.fromHex"#7078d9",
Background=Color3.fromHex"#0f0a2e",
Button=Color3.fromHex"#4f46e5",
Icon=Color3.fromHex"#6366f1",
ElementBackground=Color3.fromHex"#282543",
ElementBackgroundTransparency=0,
},
Sky={
Name="Sky",
Accent=Color3.fromHex"#00d4ff",
Dialog=Color3.fromHex"#0a4d66",
Text=Color3.fromHex"#e6f7ff",
Placeholder=Color3.fromHex"#66b3cc",
Background=Color3.fromHex"#051a26",
Button=Color3.fromHex"#00a8cc",
Icon=Color3.fromHex"#2db8d9",
Toggle=Color3.fromHex"#00d9d9",
Slider=Color3.fromHex"#00d4ff",
Checkbox=Color3.fromHex"#00d4ff",
PanelBackground=Color3.fromHex"#0d3a47",
PanelBackgroundTransparency=0.8,
ElementBackground=Color3.fromHex"#172E3B",
ElementBackgroundTransparency=0,
},
Violet={
Name="Violet",
Accent=Color3.fromHex"#6d28d9",
Dialog=Color3.fromHex"#3c1361",
Text=Color3.fromHex"#faf5ff",
Placeholder=Color3.fromHex"#8f7ee0",
Background=Color3.fromHex"#1e0a3e",
Button=Color3.fromHex"#7c3aed",
Icon=Color3.fromHex"#8b5cf6",
ElementBackground=Color3.fromHex"#342650",
ElementBackgroundTransparency=0,
},
Amber={
Name="Amber",
Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#b45309",Transparency=0},
["100"]={Color=Color3.fromHex"#d97706",Transparency=0},
},{Rotation=45}),
Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#451a03",Transparency=0},
["100"]={Color=Color3.fromHex"#6b2e05",Transparency=0},
},{Rotation=90}),
Text=aa:Gradient({
["0"]={Color=Color3.fromHex"#fffbeb",Transparency=0},
["100"]={Color=Color3.fromHex"#fff7ed",Transparency=0},
},{Rotation=45}),
Placeholder=aa:Gradient({
["0"]={Color=Color3.fromHex"#d1a326",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),
Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#1c1003",Transparency=0},
["100"]={Color=Color3.fromHex"#3f210d",Transparency=0},
},{Rotation=90}),
Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),
Icon=Color3.fromHex"#f59e0b",
Toggle=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),
Slider=Color3.fromHex"#d97706",
Checkbox=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),
PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,
ElementBackground=Color3.fromHex"#3A2E22",
ElementBackgroundTransparency=0,
},
Emerald={
Name="Emerald",
Accent=Color3.fromHex"#047857",
Dialog=Color3.fromHex"#022c22",
Text=Color3.fromHex"#ecfdf5",
Placeholder=Color3.fromHex"#3fbf8f",
Background=Color3.fromHex"#011411",
Button=Color3.fromHex"#059669",
Icon=Color3.fromHex"#10b981",
ElementBackground=Color3.fromHex"#202E2A",
ElementBackgroundTransparency=0,
},
Midnight={
Name="Midnight",
Accent=Color3.fromHex"#1e3a8a",
Dialog=Color3.fromHex"#0c1e42",
Text=Color3.fromHex"#dbeafe",
Placeholder=Color3.fromHex"#2f74d1",
Background=Color3.fromHex"#0a0f1e",
Button=Color3.fromHex"#2563eb",
Primary=Color3.fromHex"#2563eb",
Icon=Color3.fromHex"#5591f4",
ElementBackground=Color3.fromHex"#242836",
ElementBackgroundTransparency=0,
},
Crimson={
Name="Crimson",
Accent=Color3.fromHex"#b91c1c",
Dialog=Color3.fromHex"#450a0a",
Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#6f757b",
Background=Color3.fromHex"#0c0404",
Button=Color3.fromHex"#991b1b",
Icon=Color3.fromHex"#dc2626",
ElementBackground=Color3.fromHex"#251F1F",
ElementBackgroundTransparency=0,
},
MonokaiPro={
Name="Monokai Pro",
Accent=Color3.fromHex"#fc9867",
Dialog=Color3.fromHex"#1e1e1e",
Text=Color3.fromHex"#fcfcfa",
Placeholder=Color3.fromHex"#afafaf",
Background=Color3.fromHex"#191622",
Button=Color3.fromHex"#ab9df2",
Icon=Color3.fromHex"#a9dc76",
ElementBackground=Color3.fromHex"#323039",
ElementBackgroundTransparency=0,
Metadata={
PullRequest=23,
},
},
CottonCandy={
Name="Cotton Candy",
Accent=Color3.fromHex"#ec4899",
Dialog=Color3.fromHex"#2d1b3d",
Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#8a5fd3",
Background=Color3.fromHex"#1a0b2e",
Button=Color3.fromHex"#d946ef",
Slider=Color3.fromHex"#d946ef",
Icon=Color3.fromHex"#06b6d4",
ElementBackground=Color3.fromHex"#312643",
ElementBackgroundTransparency=0,
},
Mellowsi={
Name="Mellowsi",
Accent=Color3.fromHex"#342A1E",
Dialog=Color3.fromHex"#291C13",
Text=Color3.fromHex"#F5EBDD",
Placeholder=Color3.fromHex"#9C8A73",
Background=Color3.fromHex"#1C1002",
Button=Color3.fromHex"#342A1E",
Icon=Color3.fromHex"#C9B79C",
Toggle=Color3.fromHex"#a9873f",
Slider=Color3.fromHex"#C9A24D",
Checkbox=Color3.fromHex"#C9A24D",
ElementBackground=Color3.fromHex"#33291E",
ElementBackgroundTransparency=0,
Metadata={
PullRequest=52,
},
},
Rainbow={
Name="Rainbow",
Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#00ff41",Transparency=0},
["33"]={Color=Color3.fromHex"#00ffff",Transparency=0},
["66"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["100"]={Color=Color3.fromHex"#8000ff",Transparency=0},
},{Rotation=45}),
Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#8000ff",Transparency=0},
["50"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["75"]={Color=Color3.fromHex"#00ff80",Transparency=0},
["100"]={Color=Color3.fromHex"#ff8000",Transparency=0},
},{Rotation=135}),
Text=Color3.fromHex"#ffffff",
Placeholder=Color3.fromHex"#00ff80",
Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0040",Transparency=0},
["20"]={Color=Color3.fromHex"#ff4000",Transparency=0},
["40"]={Color=Color3.fromHex"#0a84ff",Transparency=0},
["60"]={Color=Color3.fromHex"#00ff40",Transparency=0},
["80"]={Color=Color3.fromHex"#0040ff",Transparency=0},
["100"]={Color=Color3.fromHex"#4000ff",Transparency=0},
},{Rotation=90}),
Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#ff8000",Transparency=0},
["50"]={Color=Color3.fromHex"#0a84ff",Transparency=0},
["75"]={Color=Color3.fromHex"#80ff00",Transparency=0},
["100"]={Color=Color3.fromHex"#00ffff",Transparency=0},
},{Rotation=60}),
Icon=Color3.fromHex"#ffffff",
},
}
end end function a.w()
local aa={}
local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween
function aa.New(ae,af,ag,ah,ai,aj)
local ak=ai or 10
local al
if af and af~=""then
al=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end
local am=ac("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,al and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=ah and"Placeholder"or"Text",
},
Text=ae,
})
local an=ac("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
Text="",
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(ak,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not aj and ab.NewRoundFrame(ak,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})or nil,
ab.NewRoundFrame(ak,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
al,
am,
}),
}),
})
return an
end
return aa end function a.x()
local aa={}
local ab=cloneref or clonereference or function(ab)
return ab
end
local ac=ab(game:GetService"UserInputService")
local ad=a.load'd'
local ae=ad.New
function aa.New(af,ag,ah,ai,aj)
local ak=ae("Frame",{
Size=UDim2.new(0,ai,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=ag,
ZIndex=999,
Active=true,
})
local al=ad.NewRoundFrame(ai/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=ak,
})
local am=ae("Frame",{
Size=UDim2.new(1,12,1,12),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
ZIndex=999,
Parent=al,
})
local an=ad:GenerateUniqueID()
local ao=false
local ap,aq
local function UpdateVisuals()
local ar=af.AbsoluteCanvasSize.Y
local as=af.AbsoluteWindowSize.Y
if ar<=as then
al.Visible=false
return
end
al.Visible=true
local at=math.clamp(as/ar,0.05,1)
al.Size=UDim2.new(1,0,at,0)
local au=ar-as
local av=1-at
if au>0 then
local aw=af.CanvasPosition.Y/au
al.Position=UDim2.new(0,0,math.clamp(aw*av,0,av),0)
else
al.Position=UDim2.new(0,0,0,0)
end
end
local function StopDrag()
if aj.CurrentInput==an then
aj.CurrentInput=nil
end
ao=false
af.ScrollingEnabled=true
if ap then
ap:Disconnect()
end
if aq then
aq:Disconnect()
end
end
ad.AddSignal(am.InputBegan,function(ar)
if
ar.UserInputType~=Enum.UserInputType.MouseButton1
and ar.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ao then
return
end
if aj.CurrentInput and aj.CurrentInput~=an then
return
end
aj.CurrentInput=an
ao=true
af.ScrollingEnabled=false
local as=ar.Position.Y
local at=af.CanvasPosition.Y
ap=ac.InputChanged:Connect(function(au)
if
au.UserInputType==Enum.UserInputType.MouseMovement
or au.UserInputType==Enum.UserInputType.Touch
then
local av=au.Position.Y-as
local aw=af.AbsoluteCanvasSize.Y
local ax=af.AbsoluteWindowSize.Y
local ay=math.max(aw-ax,0)
local az=ak.AbsoluteSize.Y
local aA=al.AbsoluteSize.Y
local aB=math.max(az-aA,1)
local b=av*(ay/aB)
af.CanvasPosition=
Vector2.new(af.CanvasPosition.X,math.clamp(at+b,0,ay))
end
end)
aq=ac.InputEnded:Connect(function(au)
if au.UserInputType==ar.UserInputType then
if aj.CurrentInput and aj.CurrentInput~=an then
return
end
aj.CurrentInput=nil
StopDrag()
end
end)
end)
ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteWindowSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteCanvasSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"CanvasPosition",UpdateVisuals)
UpdateVisuals()
return ak
end
return aa end function a.y()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween
function aa.New(ae,af,ag)
local ah={
Title=af.Title or"Tag",
Icon=af.Icon,
Color=af.Color or Color3.fromHex"#315dff",
Radius=af.Radius or 999,
Border=af.Border or false,
TagFrame=nil,
Height=26,
Padding=10,
TextSize=14,
IconSize=16,
}
local ai
if ah.Icon then
ai=ab.Image(ah.Icon,ah.Icon,0,af.Window,"Tag",false)
ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.ImageLabel.ImageColor3=typeof(ah.Color)=="Color3"
and ab.GetTextColorForHSB(ah.Color)
or typeof(ah.Color)=="string"
and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme)))
end
local aj=ac("TextLabel",{
BackgroundTransparency=1,
AutomaticSize="XY",
TextSize=ah.TextSize,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ah.Title,
TextColor3=typeof(ah.Color)=="Color3"and ab.GetTextColorForHSB(ah.Color)or typeof(
ah.Color
)=="string"and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))),
})
local ak
if typeof(ah.Color)=="table"then
ak=ac"UIGradient"
for al,am in next,ah.Color do
ak[al]=am
end
aj.TextColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
if ai then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
end
local al=ab.NewRoundFrame(ah.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,ah.Height),
Parent=ag,
ImageColor3=typeof(ah.Color)=="Color3"and ah.Color
or typeof(ah.Color)=="table"and Color3.new(1,1,1)
or nil,
ThemeTag=typeof(ah.Color)=="string"and{
ImageColor3=ah.Color,
},
},{
ak,
ab.NewRoundFrame(ah.Radius+1,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.75,
}),
ac("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Name="Content",
BackgroundTransparency=1,
},{
ai,
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,ah.Padding),
PaddingRight=UDim.new(0,ah.Padding),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,ah.Padding/1.5),
}),
}),
})
function ah.SetTitle(am,an)
ah.Title=an
aj.Text=an
return ah
end
function ah.SetColor(am,an)
ah.Color=an
if typeof(an)=="table"then
local ao=ab.GetAverageColor(an)
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(ao)}):Play()
local ap=al:FindFirstChildOfClass"UIGradient"or ac("UIGradient",{Parent=al})
for aq,ar in next,an do
ap[aq]=ar
end
ad(al,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if ak then
ak:Destroy()
end
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(an)}):Play()
if ai then
ad(ai.ImageLabel,0.06,{ImageColor3=ab.GetTextColorForHSB(an)}):Play()
end
ad(al,0.06,{ImageColor3=an}):Play()
end
return ah
end
function ah.SetIcon(am,an)
ah.Icon=an
if an then
ai=ab.Image(an,an,0,af.Window,"Tag",false)
ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.Parent=al
if typeof(ah.Color)=="Color3"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ah.Color)
elseif typeof(ah.Color)=="table"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
else
if ai then
ai:Destroy()
ai=nil
end
end
return ah
end
function ah.Destroy(am)
al:Destroy()
return ah
end
ab:OnThemeChange(function(am,an)
aj.TextColor3=ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
ai.ImageLabel.ImageColor3=
ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
end)
return ah
end
return aa end function a.z()
local aa=(cloneref or clonereference or function(aa)return aa end)
local ab=aa(game:GetService"RunService")
local ac=aa(game:GetService"HttpService")
local ad
local ae
ae={
Folder=nil,
Path=nil,
Configs={},
Parser={
Colorpicker={
Save=function(af)
return{
__type=af.__type,
value=af.Default:ToHex(),
transparency=af.Transparency or nil,
}
end,
Load=function(af,ag)
if af and af.Update then
af:Update(Color3.fromHex(ag.value),ag.transparency or nil)
end
end
},
Dropdown={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Select then
af:Select(ag.value)
end
end
},
Input={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Keybind={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Slider={
Save=function(af)
return{
__type=af.__type,
value=af.Value.Default,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(tonumber(ag.value))
end
end
},
Toggle={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
}
}
function ae.Init(af,ag)
if not ag.Folder then
warn"[ WindUI.ConfigManager ] Window.Folder is not specified."
return false
end
if ab:IsStudio()or not writefile then
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return false
end
ad=ag
ae.Folder=ad.Folder
ae.Path="WindUI/"..tostring(ae.Folder).."/config/"
if not isfolder(ae.Path)then
makefolder(ae.Path)
end
local ah=ae:AllConfigs()
for ai,aj in next,ah do
if isfile and readfile and isfile(aj..".json")then
ae.Configs[aj]=readfile(aj..".json")
end
end
return ae
end
function ae.SetPath(af,ag)
if not ag then
warn"[ WindUI.ConfigManager ] Custom path is not specified."
return false
end
ae.Path=ag
if not ag:match"/$"then
ae.Path=ag.."/"
end
if not isfolder(ae.Path)then
makefolder(ae.Path)
end
return true
end
function ae.CreateConfig(af,ag,ah)
local ai={
Path=ae.Path..ag..".json",
Elements={},
CustomData={},
AutoLoad=ah or false,
Version=1.2,
}
if not ag then
return false,"No config file is selected"
end
function ai.SetAsCurrent(aj)
ad:SetCurrentConfig(ai)
end
function ai.Register(aj,ak,al)
ai.Elements[ak]=al
end
function ai.Set(aj,ak,al)
ai.CustomData[ak]=al
end
function ai.Get(aj,ak)
return ai.CustomData[ak]
end
function ai.SetAutoLoad(aj,ak)
ai.AutoLoad=ak
end
function ai.Save(aj)
if ad.PendingFlags then
for ak,al in next,ad.PendingFlags do
ai:Register(ak,al)
end
end
local ak={
__version=ai.Version,
__elements={},
__autoload=ai.AutoLoad,
__custom=ai.CustomData
}
for al,am in next,ai.Elements do
if ae.Parser[am.__type]then
ak.__elements[tostring(al)]=ae.Parser[am.__type].Save(am)
end
end
local al=ac:JSONEncode(ak)
if writefile then
writefile(ai.Path,al)
end
return ak
end
function ai.Load(aj)
if isfile and not isfile(ai.Path)then
return false,"Config file does not exist"
end
local ak,al=pcall(function()
local ak=readfile or function()
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return nil
end
return ac:JSONDecode(ak(ai.Path))
end)
if not ak then
return false,"Failed to parse config file"
end
if not al.__version then
local am={
__version=ai.Version,
__elements=al,
__custom={}
}
al=am
end
if ad.PendingFlags then
for am,an in next,ad.PendingFlags do
ai:Register(am,an)
end
end
for am,an in next,(al.__elements or{})do
if ai.Elements[am]and ae.Parser[an.__type]then
task.spawn(function()
ae.Parser[an.__type].Load(ai.Elements[am],an)
end)
end
end
ai.CustomData=al.__custom or{}
return ai.CustomData
end
function ai.Delete(aj)
if not delfile then
return false,"delfile function is not available"
end
if not isfile(ai.Path)then
return false,"Config file does not exist"
end
local ak,al=pcall(function()
delfile(ai.Path)
end)
if not ak then
return false,"Failed to delete config file: "..tostring(al)
end
ae.Configs[ag]=nil
if ad.CurrentConfig==ai then
ad.CurrentConfig=nil
end
return true,"Config deleted successfully"
end
function ai.GetData(aj)
return{
elements=ai.Elements,
custom=ai.CustomData,
autoload=ai.AutoLoad
}
end
if isfile(ai.Path)then
local aj,ak=pcall(function()
return ac:JSONDecode(readfile(ai.Path))
end)
if aj and ak and ak.__autoload then
ai.AutoLoad=true
task.spawn(function()
task.wait(0.5)
local al,am=pcall(function()
return ai:Load()
end)
if al then
if ad.Debug then print("[ WindUI.ConfigManager ] AutoLoaded config: "..ag)end
else
warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: "..ag.." - "..tostring(am))
end
end)
end
end
ai:SetAsCurrent()
ae.Configs[ag]=ai
return ai
end
function ae.Config(af,ag,ah)
return ae:CreateConfig(ag,ah)
end
function ae.GetAutoLoadConfigs(af)
local ag={}
for ah,ai in pairs(ae.Configs)do
if ai.AutoLoad then
table.insert(ag,ah)
end
end
return ag
end
function ae.DeleteConfig(af,ag)
if not delfile then
return false,"delfile function is not available"
end
local ah=ae.Path..ag..".json"
if not isfile(ah)then
return false,"Config file does not exist"
end
local ai,aj=pcall(function()
delfile(ah)
end)
if not ai then
return false,"Failed to delete config file: "..tostring(aj)
end
ae.Configs[ag]=nil
if ad.CurrentConfig and ad.CurrentConfig.Path==ah then
ad.CurrentConfig=nil
end
return true,"Config deleted successfully"
end
function ae.AllConfigs(af)
if not listfiles then return{}end
local ag={}
if not isfolder(ae.Path)then
makefolder(ae.Path)
return ag
end
for ah,ai in next,listfiles(ae.Path)do
local aj=ai:match"([^\\/]+)%.json$"
if aj then
table.insert(ag,aj)
end
end
return ag
end
function ae.GetConfig(af,ag)
return ae.Configs[ag]
end
return ae end function a.A()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween
local ae=(cloneref or clonereference or function(ae)return ae end)
ae(game:GetService"UserInputService")
function aa.New(af)
local ag={
Button=nil
}
local ah
local ai=ac("TextLabel",{
Text=af.Title,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
})
local aj=ac("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
ac("ImageLabel",{
Image=ab.Icon"move"[1],
ImageRectOffset=ab.Icon"move"[2].ImageRectPosition,
ImageRectSize=ab.Icon"move"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.3,
})
})
local ak=ac("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=.9,
})
local al=ac("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=af.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})
local am=ac("UIScale",{
Scale=1,
})
local an=ac("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=al,
Active=false,
BackgroundTransparency=.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
am,
ac("UICorner",{
CornerRadius=UDim.new(1,0)
}),
ac("UIStroke",{
Thickness=1,
ApplyStrokeMode="Border",
Color=Color3.new(1,1,1),
Transparency=0,
},{
ac("UIGradient",{
Color=ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff")
})
}),
aj,
ak,
ac("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ac("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),
BackgroundColor3=Color3.new(1,1,1),
},{
ac("UICorner",{
CornerRadius=UDim.new(1,-4)
}),
ah,
ac("UIListLayout",{
Padding=UDim.new(0,af.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ac("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
})
})
ag.Button=an
function ag.SetIcon(ao,ap)
if ah then
ah:Destroy()
end
if ap then
ah=ab.Image(
ap,
af.Title,
0,
af.Folder,
"OpenButton",
true,
af.IconThemed
)
ah.Size=UDim2.new(0,22,0,22)
ah.LayoutOrder=-1
ah.Parent=ag.Button.TextButton
end
end
if af.Icon then
ag:SetIcon(af.Icon)
end
ab.AddSignal(an:GetPropertyChangedSignal"AbsoluteSize",function()
al.Size=UDim2.new(
0,an.AbsoluteSize.X,
0,an.AbsoluteSize.Y
)
end)
ab.AddSignal(an.TextButton.MouseEnter,function()
ad(an.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
ab.AddSignal(an.TextButton.MouseLeave,function()
ad(an.TextButton,.1,{BackgroundTransparency=1}):Play()
end)
local ao=ab.Drag(al)
function ag.Visible(ap,aq)
al.Visible=aq
end
function ag.SetScale(ap,aq)
am.Scale=aq
end
function ag.Edit(ap,aq)
local ar={
Title=aq.Title,
Icon=aq.Icon,
Enabled=aq.Enabled,
Position=aq.Position,
OnlyIcon=aq.OnlyIcon or false,
Draggable=aq.Draggable or nil,
OnlyMobile=aq.OnlyMobile,
CornerRadius=aq.CornerRadius or UDim.new(1,0),
StrokeThickness=aq.StrokeThickness or 2,
Scale=aq.Scale or 1,
Color=aq.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}
if ar.Enabled==false then
af.IsOpenButtonEnabled=false
end
if ar.OnlyMobile~=false then
ar.OnlyMobile=true
else
af.IsPC=false
end
if ar.Draggable==false and aj and ak then
aj.Visible=ar.Draggable
ak.Visible=ar.Draggable
if ao then
ao:Set(ar.Draggable)
end
end
if ar.Position and al then
al.Position=ar.Position
end
if ar.OnlyIcon==true and ai then
ai.Visible=false
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
elseif ar.OnlyIcon==false then
ai.Visible=true
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end
if ai then
if ar.Title then
ai.Text=ar.Title
ab:ChangeTranslationKey(ai,ar.Title)
elseif ar.Title==nil then
end
end
if ar.Icon then
ag:SetIcon(ar.Icon)
end
an.UIStroke.UIGradient.Color=ar.Color
if Glow then
Glow.UIGradient.Color=ar.Color
end
an.UICorner.CornerRadius=ar.CornerRadius
an.TextButton.UICorner.CornerRadius=UDim.new(ar.CornerRadius.Scale,ar.CornerRadius.Offset-4)
an.UIStroke.Thickness=ar.StrokeThickness
ag:SetScale(ar.Scale)
end
return ag
end
return aa end function a.B()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween
function aa.New(ae,af,ag,ah,ai,aj)
local ak={
Container=nil,
TooltipSize=16,
TooltipArrowSizeX=ai=="Small"and 16 or 24,
TooltipArrowSizeY=ai=="Small"and 6 or 9,
PaddingX=ai=="Small"and 12 or 14,
PaddingY=ai=="Small"and 7 or 9,
Radius=999,
TitleFrame=nil,
}
ah=ah or""
aj=aj~=false
local al=ac("TextLabel",{
AutomaticSize="XY",
TextWrapped=aj,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ae,
TextSize=ai=="Small"and 15 or 17,
TextTransparency=1,
ThemeTag={
TextColor3="Tooltip"..ah.."Text",
}
})
ak.TitleFrame=al
local am=ac("UIScale",{
Scale=.9
})
local an=ac("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=af,
Visible=false
},{
ac("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge)
}),
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=ag,
Name="Arrow",
},{
ac("ImageLabel",{
Size=UDim2.new(0,ak.TooltipArrowSizeX,0,ak.TooltipArrowSizeY),
BackgroundTransparency=1,
Image="rbxassetid://105854070513330",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
},{
}),
}),
ab.NewRoundFrame(ak.Radius,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
ImageTransparency=1,
Name="Background",
},{
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ac("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
al,
ac("UIPadding",{
PaddingTop=UDim.new(0,ak.PaddingY),
PaddingLeft=UDim.new(0,ak.PaddingX),
PaddingRight=UDim.new(0,ak.PaddingX),
PaddingBottom=UDim.new(0,ak.PaddingY),
}),
})
}),
am,
ac("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
ak.Container=an
function ak.Open(ao)
an.Visible=true
ad(an.Background,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
function ak.Close(ao,ap)
ad(an.Background,.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.35,{Scale=.9},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
ap=ap~=false
if ap then
task.wait(.35)
an.Visible=false
an:Destroy()
end
end
return ak
end
return aa end function a.C()
game:GetService"ReplicatedStorage"
local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween
local ae=(cloneref or clonereference or function(ae)
return ae
end)
ae(game:GetService"UserInputService")
local af=a.load'y'
local function Color3ToHSB(ag)
local ah,ai,aj=ag.R,ag.G,ag.B
local ak=math.max(ah,ai,aj)
local al=math.min(ah,ai,aj)
local am=ak-al
local an=0
if am~=0 then
if ak==ah then
an=(ai-aj)/am%6
elseif ak==ai then
an=(aj-ah)/am+2
else
an=(ah-ai)/am+4
end
an=an*60
else
an=0
end
local ao=(ak==0)and 0 or(am/ak)
local ap=ak
return{
h=math.floor(an+0.5),
s=ao,
b=ap,
}
end
local function GetPerceivedBrightness(ag)
local ah=ag.R
local ai=ag.G
local aj=ag.B
return 0.299*ah+0.587*ai+0.114*aj
end
local function GetTextColorForHSB(ag)
local ah=Color3ToHSB(ag)local
ai, aj, ak=ah.h, ah.s, ah.b
if GetPerceivedBrightness(ag)>0.5 then
return Color3.fromHSV(ai/360,0,0.05)
else
return Color3.fromHSV(ai/360,0,0.98)
end
end
return function(ag)
local ah={
Title=ag.Title,
Desc=ag.Desc or nil,
Hover=ag.Hover,
Thumbnail=ag.Thumbnail,
ThumbnailSize=ag.ThumbnailSize or 80,
Image=ag.Image,
IconThemed=ag.IconThemed or false,
ImageSize=ag.ImageSize or 30,
Color=ag.Color,
Scalable=ag.Scalable,
Parent=ag.Parent,
Justify=ag.Justify or"Between",
UIPadding=ag.Window.ElementConfig.UIPadding,
UICorner=ag.Window.ElementConfig.UICorner,
Size=ag.Size or"Default",
Tags=ag.Tags or{},
UIElements={},
Index=ag.Index,
}
local ai=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0
local aj=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0
local ak=ah.ImageSize
local al=ah.ThumbnailSize
local am=true
local an=0
local ao
local ap
if ah.Thumbnail then
ao=aa.Image(
ah.Thumbnail,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
ao.Size=UDim2.new(1,0,0,al)
end
if ah.Image then
ap=aa.Image(
ah.Image,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Image",
ah.IconThemed,
not ah.Color and true or false,
"ElementIcon"
)
if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end
ap.Size=UDim2.new(0,ak,0,ak)
an=ak
end
local function CreateText(aq,ar)
local as=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)
return ab("TextLabel",{
BackgroundTransparency=1,
Text=aq or"",
TextSize=ar=="Desc"and 15 or 17,
TextXAlignment="Left",
ThemeTag={
TextColor3=not ah.Color and("Element"..ar)or nil,
},
TextColor3=ah.Color and as or nil,
TextTransparency=ar=="Desc"and 0.3 or 0,
TextWrapped=true,
Size=UDim2.new(ah.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(aa.Font,ar=="Desc"and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
})
end
local aq=CreateText(ah.Title,"Title")
local ar=CreateText(ah.Desc,"Desc")
if not ah.Title or ah.Title==""then
ar.Visible=false
end
if not ah.Desc or ah.Desc==""then
ar.Visible=false
end
ah.UIElements.Title=aq
ah.UIElements.Desc=ar
ah.UIElements.Container=ab("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment=ah.Justify=="Between"and"Left"or"Center",
}),
ao,
ab("Frame",{
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and-ag.TextOffset or 0,
0,
0
),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=ag.Window.NewElements and(ah.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=ah.Justify~="Between"and ah.Justify or"Center",
}),
ap,
ab("Frame",{
BackgroundTransparency=1,
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and(ap and-an-ah.UIPadding or-an)
or 0,
1,
0
),
Name="TitleFrame",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj),
PaddingLeft=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai),
PaddingRight=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai
),
PaddingBottom=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj
),
}),
ab("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ab("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=-99,
BackgroundTransparency=1,
ScrollingDirection="X",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
Visible=false,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,ag.Window.UIPadding/2),
}),
}),
ab("Frame",{
Name="Space",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Visible=false,
}),
aq,
ar,
}),
}),
})
for as,at in next,ag.Tags or{}do
if not ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible then
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible=true
ah.UIElements.Container.TitleFrame.TitleFrame.Space.Visible=true
end
af:New(at,ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame)
end
aa.AddSignal(
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout:GetPropertyChangedSignal
"AbsoluteContentSize"
,
function()
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Size=UDim2.new(
1,
0,
0,
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
/ag.ParentConfig.UIScale
)
end
)
local as=aa.Image("lock","lock",0,ag.Window.Folder,"Lock",false)
as.Size=UDim2.new(0,20,0,20)
as.ImageLabel.ImageColor3=Color3.new(1,1,1)
as.ImageLabel.ImageTransparency=0.4
local at=ab("TextLabel",{
Text="Locked",
TextSize=18,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
AutomaticSize="XY",
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.05,
})
local au=ab("Frame",{
Size=UDim2.new(1,ah.UIPadding*2,1,ah.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})
local av,aw=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
as,
at,
},nil,true)local
ax=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)
local ay,az=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)local
aA=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Visible=false,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
},nil,true)
local aB,b=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)
local d,f=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=ah.Color and 0.05 or(not ag.Window.NewElements and 0.93 or nil),
Parent=ag.Parent,
ThemeTag={
ImageColor3=not ah.Color and(ag.Window.NewElements and"ElementBackground"or"Text")or nil,
ImageTransparency=not ah.Color
and(ag.Window.NewElements and"ElementBackgroundTransparency"or nil)
or nil,
},
ImageColor3=ah.Color and(typeof(ah.Color)=="string"and Color3.fromHex(
aa.Colors[ah.Color]
)or typeof(ah.Color)=="Color3"and ah.Color)or nil,
},{
ah.UIElements.Container,
au,
ab("UIPadding",{
PaddingTop=UDim.new(0,ah.UIPadding),
PaddingLeft=UDim.new(0,ah.UIPadding),
PaddingRight=UDim.new(0,ah.UIPadding),
PaddingBottom=UDim.new(0,ah.UIPadding),
}),
},true,true)
ah.UIElements.Main=d
ah.UIElements.Locked=av
if aa.LGApply then pcall(aa.LGApply,d,{rad=ah.UICorner,pads={ah.UIPadding,ah.UIPadding,ah.UIPadding,ah.UIPadding}})end
if ah.Hover then
aa.AddSignal(d.MouseEnter,function()
if am then
ad(aB,0.12,{ImageTransparency=0.9}):Play()
ad(aA,0.12,{ImageTransparency=0.8}):Play()
aa.AddSignal(d.MouseMoved,function(g,h)
aB.HoverGradient.Offset=
Vector2.new(((g-d.AbsolutePosition.X)/d.AbsoluteSize.X)-0.5,0)
aA.HoverGradient.Offset=
Vector2.new(((g-d.AbsolutePosition.X)/d.AbsoluteSize.X)-0.5,0)
end)
end
end)
aa.AddSignal(d.InputEnded,function()
if am then
ad(aB,0.12,{ImageTransparency=1}):Play()
ad(aA,0.12,{ImageTransparency=1}):Play()
end
end)
if aa.WAPress then pcall(aa.WAPress,d,d,"WAButton",function()return not am end)end
end
function ah.SetTitle(g,h)
ah.Title=h
aq.Text=h
end
function ah.SetDesc(g,h)
ah.Desc=h
ar.Text=h or""
if not h then
ar.Visible=false
elseif not ar.Visible then
ar.Visible=true
end
end
function ah.Colorize(g,h,i)
if ah.Color then
h[i]=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)
or nil
end
end
if ag.ElementTable then
aa.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ah.Title~=aq.Text then
ah:SetTitle(aq.Text)
ag.ElementTable.Title=aq.Text
end
end)
aa.AddSignal(ar:GetPropertyChangedSignal"Text",function()
if ah.Desc~=ar.Text then
ah:SetDesc(ar.Text)
ag.ElementTable.Desc=ar.Text
end
end)
end
function ah.SetThumbnail(g,h,i)
ah.Thumbnail=h
if i then
ah.ThumbnailSize=i
al=i
end
if ao then
if h then
ao:Destroy()
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
else
ao.Visible=false
end
else
if h then
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
end
end
end
function ah.SetImage(g,h,i)
ah.Image=h
if i then
ah.ImageSize=i
ak=i
end
if h then
local l=ap and ap.Parent or ah.UIElements.Container.TitleFrame
if ap then
ap:Destroy()
end
ap=aa.Image(
h,
h,
ah.UICorner-3,
ag.Window.Folder,
"Image",
not ah.Color and true or false
)
if ap then
if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=
GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end
ap.Visible=true
ap.Parent=l
ap.LayoutOrder=-99
ap.Size=UDim2.new(0,ak,0,ak)
an=ah.ImageSize+ah.UIPadding
end
else
if ap then
ap.Visible=true
end
an=0
end
ah.UIElements.Container.TitleFrame.TitleFrame.Size=UDim2.new(1,-an,1,0)
end
function ah.Destroy(g)
d:Destroy()
end
function ah.Lock(g,h)
am=false
av.Active=true
av.Visible=true
at.Text=h or"Locked"
end
function ah.Unlock(g)
am=true
av.Active=false
av.Visible=false
end
function ah.Highlight(g)
local h=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.1,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.9,0.9),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ax,
})
local i=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ay,
})
ax.ImageTransparency=0.65
ay.ImageTransparency=0.88
ad(h,0.75,{
Offset=Vector2.new(1,0),
}):Play()
ad(i,0.75,{
Offset=Vector2.new(1,0),
}):Play()
task.spawn(function()
task.wait(0.75)
ax.ImageTransparency=1
ay.ImageTransparency=1
h:Destroy()
i:Destroy()
end)
end
function ah.UpdateShape(g)
if ag.Window.NewElements then
local h=aa:GetElementPosition(
g.Elements,
ah.Index,
ag.ParentConfig.ParentTable.__type=="HStack"or ag.ParentConfig.ParentTable.__type=="Group"
)
if h and d then
f:SetType(h)
aw:SetType(h)
az:SetType(h)
b:SetType(h)
end
end
end
return ah
end end function a.D()
local aa=a.load'd'
local ab=aa.New
local ac={}
local ad=a.load'm'.New
function ac.New(ae,af)
af.Hover=false
af.TextOffset=0
af.ParentConfig=af
af.IsButtons=af.Buttons and#af.Buttons>0 and true or false
local ag={
__type="Paragraph",
Title=af.Title or"Paragraph",
Desc=af.Desc or nil,
Locked=af.Locked or false,
}
local ah=a.load'C'(af)
ag.ParagraphFrame=ah
if af.Buttons and#af.Buttons>0 then
local ai=ab("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ah.UIElements.Container,
},{
ab("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
}),
})
for aj,ak in next,af.Buttons do
local al=ad(
ak.Title,
ak.Icon,
ak.Callback,
ak.Variant or"White",
ai,
nil,
nil,
af.Window.NewElements and 999 or 10
)
al.Size=UDim2.new(1,0,0,38)
end
end
return ag.__type,ag
end
return ac end function a.E()
local aa=a.load'd'local ab=
aa.New
local ac={}
function ac.New(ad,ae)
local af={
__type="Button",
Title=ae.Title or"Button",
Desc=ae.Desc or nil,
Icon=ae.Icon or"mouse-pointer-click",
IconThemed=ae.IconThemed or false,
IconColor=ae.IconColor or nil,
Color=ae.Color,
Justify=ae.Justify or"Between",
IconAlign=ae.IconAlign or"Right",
Locked=ae.Locked or false,
LockedTitle=ae.LockedTitle,
Callback=ae.Callback or function()end,
UIElements={},
}
local ag=true
af.ButtonFrame=a.load'C'{
Title=af.Title,
Desc=af.Desc,
Parent=ae.Parent,
Window=ae.Window,
Color=af.Color,
Justify=af.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=ae.Tab,
Index=ae.Index,
ElementTable=af,
ParentConfig=ae,
Size=ae.Size,
Tags=ae.Tags,
}
af.UIElements.ButtonIcon=aa.Image(
af.Icon,
af.Icon,
0,
ae.Window.Folder,
"Button",
not(af.Color or af.IconColor)and true or nil,
af.IconThemed
)
if af.IconColor then
af.UIElements.ButtonIcon.ImageLabel.ImageColor3=af.IconColor
end
af.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
af.UIElements.ButtonIcon.Parent=af.Justify=="Between"and af.ButtonFrame.UIElements.Main
or af.ButtonFrame.UIElements.Container.TitleFrame
af.UIElements.ButtonIcon.LayoutOrder=af.IconAlign=="Left"and-99999 or 99999
af.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
af.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)
af.ButtonFrame:Colorize(af.UIElements.ButtonIcon.ImageLabel,"ImageColor3")
function af.Lock(ah)
af.Locked=true
ag=false
return af.ButtonFrame:Lock(af.LockedTitle)
end
function af.Unlock(ah)
af.Locked=false
ag=true
return af.ButtonFrame:Unlock()
end
if af.Locked then
af:Lock()
end
aa.AddSignal(af.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if ag then
task.spawn(function()
aa.SafeCallback(af.Callback)
end)
end
end)
return af.__type,af
end
return ac end function a.F()
local aa={}
local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween
local ae=game:GetService"UserInputService"
function aa.New(af,ag,ah,ai,aj,ak,al)
local am={
GlassSpritesheet={
Id="rbxassetid://77297718671545",
MirroredId="rbxassetid://92258969882244",
Size=Vector2.new(102,128),
Total=80,
Cols=10,
},
}
function am.GetGlassFrame(an,ao:number):(string,Vector2,Vector2)
local ap=am.GlassSpritesheet
local aq:number
if ao<=0.4 then
aq=math.floor((ao/0.4)*(ap.Total-1))
elseif ao<0.6 then
aq=ap.Total-1
else
aq=math.floor(((ao-0.6)/0.4)*(ap.Total-1))
end
aq=math.clamp(aq,0,ap.Total-1)
local ar=ao>=0.6
if ar then
aq=(ap.Total-1)-aq
end
local as=ar and ap.MirroredId or ap.Id
return as,ap.Size,Vector2.new((aq%ap.Cols)*ap.Size.X,math.floor(aq/ap.Cols)*ap.Size.Y)
end
local an=12
local ao
if ag and ag~=""then
ao=ac("ImageLabel",{
Size=UDim2.new(0,13,0,13),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ab.Icon(ag)[1],
ImageRectOffset=ab.Icon(ag)[2].ImageRectPosition,
ImageRectSize=ab.Icon(ag)[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end
local ap=ac("Frame",{
Size=UDim2.new(0,2,0,26),
BackgroundTransparency=1,
Parent=ai,
})
local aq=ab.NewRoundFrame(an,"Squircle",{
ImageTransparency=0.85,
ThemeTag={
ImageColor3="Text",
},
Parent=ap,
Size=UDim2.new(0,ak and(52)or(40.8),0,24),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(0,0,0.5,0),
Name="ToggleFrame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Toggle",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(an,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
},{
ac("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
}),
}),
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(0,ak and 30 or 20,0,20),
Position=UDim2.new(0,2,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
ImageTransparency=1,
Name="Frame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Bar",
},{
ab.New("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundColor3=Color3.new(1,1,1),
Name="Highlight",
BackgroundTransparency=1,
},{
ab.NewRoundFrame(9999,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
ImageColor3=Color3.new(1,1,1),
Name="SquircleGlass",
ImageTransparency=0.5,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
}),
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="GlassBackground",
ImageTransparency=0,
ThemeTag={
ImageColor3="ElementBackground",
},
ZIndex=-1,
}),
ac("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Glass",
ImageTransparency=0,
},{
ac("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="BarOverlay",
ThemeTag={
ImageColor3="ToggleBar",
},
ZIndex=999,
}),
}),
ao,
ac("UIScale",{
Scale=1,
}),
}),
}),
ac("TextButton",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Name="Hitbox",
Text="",
}),
})
local ar
local as
local at=ak and 30 or 20
local au=aq.Size.X.Offset
function am.Set(av,aw,ax,ay)
if not ay then
if aw then
ad(aq.Frame,0.35,{
Position=UDim2.new(0,au-at-2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.15)
ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
else
ad(aq.Frame,0.35,{
Position=UDim2.new(0,2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.15)
ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
else
if aw then
aq.Frame.Position=UDim2.new(0,au-at-2,0.5,0)
else
aq.Frame.Position=UDim2.new(0,2,0.5,0)
end
end
if aw then
ad(aq.Layer,0.1,{
ImageTransparency=0,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
if ao then
ad(ao,0.1,{
ImageTransparency=0,
}):Play()
end
local az,aA,aB=am:GetGlassFrame(1)
aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
else
ad(aq.Layer,0.1,{
ImageTransparency=1,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
if ao then
ad(ao,0.1,{
ImageTransparency=1,
}):Play()
end
local az,aA,aB=am:GetGlassFrame(0)
aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
end
ax=ax~=false
task.spawn(function()
if aj and ax then
ab.SafeCallback(aj,aw)
end
end)
end
function am.Animate(av,aw,ax)
if not al.Window.IsToggleDragging then
al.Window.IsToggleDragging=true
local ay=aw.Position.X
local az=aw.Position.Y
local aA=aq.Frame.Position.X.Offset
local aB=false
local b=false
ad(
aq.Frame.Bar.UIScale,
0.28,
{Scale=1.5},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.28,
{ImageTransparency=0.86},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
if ar then
ar:Disconnect()
end
ar=ae.InputChanged:Connect(function(d)
if not al.Window.IsToggleDragging then
return
end
if
d.UserInputType~=Enum.UserInputType.MouseMovement
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end
if aB then
return
end
local f=math.abs(d.Position.X-ay)
math.abs(d.Position.Y-az)
if not b and f>8 then
b=true
end
local g=d.Position.X-ay
local h=math.max(2,math.min(aA+g,au-at-2))
local i=math.clamp((h-2)/(au-at-4),0,1)
local l,m,p=am:GetGlassFrame(i)
aq.Frame.Bar.Highlight.Glass.Image=l
aq.Frame.Bar.Highlight.Glass.ImageRectSize=m
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=p
ad(aq.Frame,0.12,{
Position=UDim2.new(0,h,0.5,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
if as then
as:Disconnect()
end
as=ae.InputEnded:Connect(function(d)
if not al.Window.IsToggleDragging then
return
end
if
d.UserInputType~=Enum.UserInputType.MouseButton1
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end
al.Window.IsToggleDragging=false
if ar then
ar:Disconnect()
ar=nil
end
if as then
as:Disconnect()
as=nil
end
al.WindUI.CurrentInput=nil
if aB then
return
end
if not b then
ax:Set(not ax.Value,true,false)
else
local f=aq.Frame.Position.X.Offset
local g=f+at/2
local h=g>au/2
ax:Set(h,true,false)
end
ad(
aq.Frame.Bar.UIScale,
0.23,
{Scale=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.23,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end)
end
end
return ap,am
end
return aa end function a.G()
local aa={}
local ab=a.load'd'local ac=
ab.New
local ad=ab.Tween
function aa.New(ae,af,ag,ah,ai,aj)
local ak={}
af=af or"sfsymbols:checkmark"
local al=9
local am=ab.Image(
af,
af,
0,
(aj and aj.Window.Folder or"Temp"),
"Checkbox",
true,
false,
"CheckboxIcon"
)
am.Size=UDim2.new(1,-26+ag,1,-26+ag)
am.AnchorPoint=Vector2.new(0.5,0.5)
am.Position=UDim2.new(0.5,0,0.5,0)
local an=ab.NewRoundFrame(al,"Squircle",{
ImageTransparency=.85,
ThemeTag={
ImageColor3="Text"
},
Parent=ah,
Size=UDim2.new(0,26,0,26),
},{
ab.NewRoundFrame(al,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Checkbox",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(al,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ThemeTag={
ImageColor3="CheckboxBorder",
ImageTransparency="CheckboxBorderTransparency",
},
},{
}),
am,
},true)
function ak.Set(ao,ap)
if ap then
ad(an.Layer,0.06,{
ImageTransparency=0,
}):Play()
ad(am.ImageLabel,0.06,{
ImageTransparency=0,
}):Play()
else
ad(an.Layer,0.05,{
ImageTransparency=1,
}):Play()
ad(am.ImageLabel,0.06,{
ImageTransparency=1,
}):Play()
end
task.spawn(function()
if ai then
ab.SafeCallback(ai,ap)
end
end)
end
return an,ak
end
return aa end function a.H()
local aa=a.load'd'local ab=
aa.New local ac=
aa.Tween
local ad=a.load'F'.New
local ae=a.load'G'.New
local af={}
function af.New(ag,ah)
local ai={
__type="Toggle",
Title=ah.Title or"Toggle",
Desc=ah.Desc or nil,
Locked=ah.Locked or false,
LockedTitle=ah.LockedTitle,
Value=ah.Value,
Icon=ah.Icon or nil,
IconSize=ah.IconSize or 23,
Type=ah.Type or"Toggle",
Callback=ah.Callback or function()end,
UIElements={},
}
ai.ToggleFrame=a.load'C'{
Title=ai.Title,
Desc=ai.Desc,
Window=ah.Window,
Parent=ah.Parent,
TextOffset=(52),
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
ElementTable=ai,
ParentConfig=ah,
Tags=ah.Tags,
}
local aj=true
if ai.Value==nil then
ai.Value=false
end
function ai.Lock(ak)
ai.Locked=true
aj=false
return ai.ToggleFrame:Lock(ai.LockedTitle)
end
function ai.Unlock(ak)
ai.Locked=false
aj=true
return ai.ToggleFrame:Unlock()
end
if ai.Locked then
ai:Lock()
end
local ak=ai.Value
local al,am
if ai.Type=="Toggle"then
al,am=ad(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah.Window.NewElements,
ah
)
elseif ai.Type=="Checkbox"then
al,am=ae(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah
)
else
error("Unknown Toggle Type: "..tostring(ai.Type))
end
al.AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5)
al.Position=UDim2.new(1,0,ah.Window.NewElements and 0 or 0.5,0)
if ai.Type=="Toggle"and al.ToggleFrame and al.ToggleFrame.Hitbox and aa.WAToggleBind then pcall(aa.WAToggleBind,al.ToggleFrame,al.ToggleFrame.Hitbox,function()return ai.Locked end)end
function ai.Set(an,ao,ap,aq)
if aj then
am:Set(ao,ap,aq or false)
ak=ao
ai.Value=ao
end
end
ai:Set(ak,false,ah.Window.NewElements)
local an=ah.WindUI.GenerateGUID()
if ah.Window.NewElements and am.Animate then
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.InputBegan,function(ao)
if
not ah.Window.IsToggleDragging
and(
ao.UserInputType==Enum.UserInputType.MouseButton1
or ao.UserInputType==Enum.UserInputType.Touch
)
then
if ah.WindUI.CurrentInput and ah.WindUI.CurrentInput~=an then
return
end
ah.WindUI.CurrentInput=an
am:Animate(ao,ai)
end
end)
end
else
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
elseif ai.Type=="Checkbox"then
aa.AddSignal(al.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
end
end
return ai.__type,ai
end
return af end function a.I()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
local ac=aa(game:GetService"UserInputService")
local ad=aa(game:GetService"RunService")
local ae=a.load'd'
local af=ae.New
local ag=ae.Tween
local ah={}
local ai=false
function ah.New(aj,ak)
local al={
__type="Slider",
Title=ak.Title or nil,
Desc=ak.Desc or nil,
Locked=ak.Locked or nil,
LockedTitle=ak.LockedTitle,
Value=ak.Value or{},
Icons=ak.Icons or nil,
IsTooltip=ak.IsTooltip or false,
IsTextbox=ak.IsTextbox,
Step=ak.Step or 1,
Callback=ak.Callback or function()end,
UIElements={},
IsFocusing=false,
Width=ak.Width or 130,
TextBoxWidth=ak.Window.NewElements and 40 or 30,
ThumbSize=13,
IconSize=26,
}
if al.Icons=={}then
al.Icons={
From="sfsymbols:sunMinFill",
To="sfsymbols:sunMaxFill",
}
end
if al.IsTextbox==nil and al.Title==nil then
al.IsTextbox=false
else
al.IsTextbox=al.IsTextbox~=false
end
local am
local an
local ao
local ap=al.Value.Default or al.Value.Min or 0
local aq=ap
local ar=(ap-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0))
local as=true
local at=al.Step%1~=0
local function FormatValue(au)
if at then
return tonumber(string.format("%.2f",au))
end
return math.floor(au+0.5)
end
local function CalculateValue(au)
if at then
return math.floor(au/al.Step+0.5)*al.Step
else
return math.floor(au/al.Step+0.5)*al.Step
end
end
local au,av
local aw=32
if al.Icons then
if al.Icons.From then
au=ae.Image(
al.Icons.From,
al.Icons.From,
0,
ak.Window.Folder,
"SliderIconFrom",
true,
true,
"SliderIconFrom"
)
au.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
if al.Icons.To then
av=ae.Image(
al.Icons.To,
al.Icons.To,
0,
ak.Window.Folder,
"SliderIconTo",
true,
true,
"SliderIconTo"
)
av.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
end
al.SliderFrame=a.load'C'{
Title=al.Title,
Desc=al.Desc,
Parent=ak.Parent,
TextOffset=al.Width,
Hover=false,
Tab=ak.Tab,
Index=ak.Index,
Window=ak.Window,
ElementTable=al,
ParentConfig=ak,
Tags=ak.Tags,
}
al.UIElements.SliderIcon=ae.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.95,
Size=UDim2.new(1,not al.IsTextbox and-aw or(-al.TextBoxWidth-8),0,4),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new(ar,0,1,0),
ImageTransparency=0.1,
ThemeTag={
ImageColor3="Slider",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="SliderThumb",
},
Name="Thumb",
},{
ae.NewRoundFrame(999,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=0.5,
}),
}),
}),
})
al.UIElements.SliderContainer=af("Frame",{
Size=UDim2.new(al.Title==nil and 1 or 0,al.Title==nil and 0 or al.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,al.IsTextbox and(ak.Window.NewElements and-16 or 0)or 0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=al.SliderFrame.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,al.Title~=nil and 8 or 12),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=al.Icons
and(al.Icons.From and(al.Icons.To and"Center"or"Left")or al.Icons.To and"Right")
or"Center",
}),
au,
al.UIElements.SliderIcon,
av,
af("TextBox",{
Size=UDim2.new(0,al.TextBoxWidth,0,0),
TextXAlignment="Left",
Text=FormatValue(ap),
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.4,
AutomaticSize="Y",
TextSize=15,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
LayoutOrder=-1,
Visible=al.IsTextbox,
}),
})
local ax
if al.IsTooltip then
ax=a.load'B'.New(
ap,
al.UIElements.SliderIcon.Frame.Thumb,
true,
"Secondary",
"Small",
false
)
ax.Container.AnchorPoint=Vector2.new(0.5,1)
ax.Container.Position=UDim2.new(0.5,0,0,-8)
end
function al.Lock(ay)
al.Locked=true
as=false
return al.SliderFrame:Lock(al.LockedTitle)
end
function al.Unlock(ay)
al.Locked=false
as=true
return al.SliderFrame:Unlock()
end
if al.Locked then
al:Lock()
end
local ay=ak.Tab.UIElements.ContainerFrame
function al.Set(az,aA,aB)
if as then
if
not al.IsFocusing
and not ai
and(
not aB
or(
aB.UserInputType==Enum.UserInputType.MouseButton1
or aB.UserInputType==Enum.UserInputType.Touch
)
)
then
if aB then
am=(aB.UserInputType==Enum.UserInputType.Touch)
ay.ScrollingEnabled=false
ai=true
local b=am and aB.Position.X or ac:GetMouseLocation().X
local d=math.clamp(
(b-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
aA=CalculateValue(al.Value.Min+d*(al.Value.Max-al.Value.Min))
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)
if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(d,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
an=ad.RenderStepped:Connect(function()
local f=am and aB.Position.X or ac:GetMouseLocation().X
local g=math.clamp(
(f-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
aA=CalculateValue(al.Value.Min+g*(al.Value.Max-al.Value.Min))
if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(g,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end)
ao=ac.InputEnded:Connect(function(f)
if
(
f.UserInputType==Enum.UserInputType.MouseButton1
or f.UserInputType==Enum.UserInputType.Touch
)and aB==f
then
an:Disconnect()
ao:Disconnect()
ai=false
ay.ScrollingEnabled=true
ak.WindUI.CurrentInput=nil
if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.2,{
ImageTransparency=0,
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
if ae.WAOn and ae.WAOn("WASlider")then pcall(ae.WASliderUp,al.UIElements.SliderIcon.Frame.Thumb,UDim2.new(0,al.ThumbSize*2,0,al.ThumbSize+4))end
end
if ax then
ax:Close(false)
end
end
end)
else
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)
local b=math.clamp(
(aA-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0)),
0,
1
)
aA=CalculateValue(al.Value.Min+b*(al.Value.Max-al.Value.Min))
if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(b,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end
end
end
end
function al.SetMax(az,aA)
al.Value.Max=aA
local aB=tonumber(al.Value.Default)or aq
if aB>aA then
al:Set(aA)
else
local b=
math.clamp((aB-(al.Value.Min or 0))/(aA-(al.Value.Min or 0)),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end
function al.SetMin(az,aA)
al.Value.Min=aA
local aB=tonumber(al.Value.Default)or aq
if aB<aA then
al:Set(aA)
else
local b=math.clamp((aB-aA)/((al.Value.Max or 100)-aA),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end
ae.AddSignal(al.UIElements.SliderContainer.TextBox.FocusLost,function(az)
local aA=tonumber(al.UIElements.SliderContainer.TextBox.Text)
if aA then
al:Set(aA)
else
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aq)
if ax then
ax.TitleFrame.Text=FormatValue(aq)
end
end
end)
local az=ak.WindUI.GenerateGUID()
ae.AddSignal(al.UIElements.SliderContainer.InputBegan,function(aA)
if al.Locked or ai then
return
end
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
if ak.WindUI.CurrentInput and ak.WindUI.CurrentInput~=az then
return
end
ak.WindUI.CurrentInput=az
al:Set(ap,aA)
if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.24,{
ImageTransparency=0.85,
Size=UDim2.new(
0,
(ak.Window.NewElements and(al.ThumbSize*2)or al.ThumbSize)+8,
0,
al.ThumbSize+8
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if ae.WAOn and ae.WAOn("WASlider")then pcall(ae.WASliderDown,al.UIElements.SliderIcon.Frame.Thumb)end
end
if ax then
ax:Open()
end
end
end)
return al.__type,al
end
return ah end function a.J()
local aa=a.load'd'
local ac=aa.New
local ad=aa.Tween
local ae={}
local function ToFiniteNumber(af)
local ag=tonumber(af)
if ag==nil or ag~=ag or math.abs(ag)==math.huge then
return nil
end
return ag
end
local function FormatNumber(af)
if af%1==0 then
return tostring(af)
end
return tostring(tonumber(string.format("%.2f",af)))
end
function ae.New(af,ag)
local ah=typeof(ag.Value)=="table"and ag.Value or{}
local ai=ToFiniteNumber(ah.Min)or ToFiniteNumber(ag.Min)or 0
local aj=ToFiniteNumber(ah.Max)or ToFiniteNumber(ag.Max)or 100
if ai>aj then
ai,aj=aj,ai
end
local ak=typeof(ag.Value)=="number"and ag.Value
or ToFiniteNumber(ah.Default)
or ToFiniteNumber(ag.Default)
or ai
ak=ToFiniteNumber(ak)or ai
local al=ag.Indeterminate==true
local am=ag.ShowValue
if am==nil then
am=not al
end
local an=math.max(ToFiniteNumber(ag.ValueWidth)or 44,0)
local ao={
__type="ProgressBar",
Title=ag.Title or"Progress",
Desc=ag.Desc or nil,
Value={
Min=ai,
Max=aj,
Default=math.clamp(ak,ai,aj),
},
ShowValue=am,
DisplayMode=ag.DisplayMode or"Percent",
Format=ag.Format,
Animate=ag.Animate~=false,
AnimationDuration=math.max(ToFiniteNumber(ag.AnimationDuration)or 0.15,0),
Indeterminate=al,
IndeterminateText=ag.IndeterminateText or"",
Speed=math.max(ToFiniteNumber(ag.Speed)or 1,0.01),
ControlGap=math.max(ToFiniteNumber(ag.ControlGap)or 16,0),
UIElements={},
Width=math.max(ToFiniteNumber(ag.Width)or 160,0),
ValueWidth=an,
}
local function GetRatio(ap)
if ao.Value.Max==ao.Value.Min then
return ap>=ao.Value.Max and 1 or 0
end
return math.clamp((ap-ao.Value.Min)/(ao.Value.Max-ao.Value.Min),0,1)
end
local function GetValueText(ap,aq)
if ao.Indeterminate then
return tostring(ao.IndeterminateText)
end
local ar=aq*100
if typeof(ao.Format)=="function"then
local as,at=
pcall(ao.Format,ap,ar,ao.Value.Min,ao.Value.Max)
if as and at~=nil then
return tostring(at)
end
end
if ao.DisplayMode=="Value"then
return FormatNumber(ap)
elseif ao.DisplayMode=="Fraction"then
return FormatNumber(ap).."/"..FormatNumber(ao.Value.Max)
end
return tostring(math.floor(ar+0.5)).."%"
end
ao.ProgressBarFrame=a.load'C'{
Title=ao.Title,
Desc=ao.Desc,
Parent=ag.Parent,
TextOffset=ao.Width+ao.ControlGap,
Hover=false,
Tab=ag.Tab,
Index=ag.Index,
Window=ag.Window,
ElementTable=ao,
ParentConfig=ag,
Tags=ag.Tags,
}
ao.UIElements.Fill=aa.NewRoundFrame(99,"Squircle",{
Name="Fill",
Size=ao.Indeterminate and UDim2.new(0.3,0,1,0)
or UDim2.new(GetRatio(ao.Value.Default),0,1,0),
Position=ao.Indeterminate and UDim2.new(-0.3,0,0,0)or UDim2.new(0,0,0,0),
ThemeTag={
ImageColor3="ProgressBar",
},
})
ao.UIElements.Bar=aa.NewRoundFrame(99,"Squircle",{
Name="Bar",
Size=UDim2.new(1,ao.ShowValue and-(ao.ValueWidth+8)or 0,0,6),
ClipsDescendants=true,
ImageTransparency=0.9,
ThemeTag={
ImageColor3="ProgressBarTrack",
ImageTransparency="ProgressBarTrackTransparency",
},
},{
ao.UIElements.Fill,
})
ao.UIElements.Value=ac("TextLabel",{
Name="Value",
Size=UDim2.new(0,ao.ValueWidth,0,20),
BackgroundTransparency=1,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
Text=GetValueText(ao.Value.Default,GetRatio(ao.Value.Default)),
TextSize=14,
TextTransparency=0.25,
TextTruncate="AtEnd",
TextXAlignment="Right",
Visible=ao.ShowValue,
ThemeTag={
TextColor3="ProgressBarText",
},
})
ao.UIElements.Container=ac("Frame",{
Name="ProgressBarContainer",
Size=UDim2.new(0,ao.Width,0,36),
Position=UDim2.new(1,0,ag.Window.NewElements and 0 or 0.5,0),
AnchorPoint=Vector2.new(1,ag.Window.NewElements and 0 or 0.5),
BackgroundTransparency=1,
Parent=ao.ProgressBarFrame.UIElements.Main,
},{
ac("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
HorizontalAlignment="Right",
VerticalAlignment="Center",
}),
ao.UIElements.Bar,
ao.UIElements.Value,
})
if ao.Indeterminate then
local ap=ad(
ao.UIElements.Fill,
1/ao.Speed,
{Position=UDim2.new(1,0,0,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut,-1
)
aa.AddSignal(ao.UIElements.Bar.Destroying,function()
ap:Cancel()
end)
ap:Play()
end
local function Update(ap,aq)
local ar=ToFiniteNumber(ap)
if ar==nil then
return ao.Value.Default
end
ar=math.clamp(ar,ao.Value.Min,ao.Value.Max)
ao.Value.Default=ar
local as=GetRatio(ar)
local at=UDim2.new(as,0,1,0)
if ao.UIElements.Fill and not ao.Indeterminate then
if aq or not ao.Animate or ao.AnimationDuration<=0 then
ao.UIElements.Fill.Size=at
else
ad(
ao.UIElements.Fill,
ao.AnimationDuration,
{Size=at},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
ao.UIElements.Value.Text=GetValueText(ar,as)
return ar
end
function ao.Set(ap,aq)
return Update(aq,false)
end
function ao.Get(ap)
return ao.Value.Default
end
function ao.GetPercentage(ap)
return GetRatio(ao.Value.Default)*100
end
function ao.SetRange(ap,aq,ar)
aq=ToFiniteNumber(aq)
ar=ToFiniteNumber(ar)
if aq==nil or ar==nil then
return ao.Value.Min,ao.Value.Max
end
if aq>ar then
aq,ar=ar,aq
end
ao.Value.Min=aq
ao.Value.Max=ar
Update(ao.Value.Default,false)
return aq,ar
end
function ao.SetMin(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Min
end
ao:SetRange(aq,math.max(aq,ao.Value.Max))
return ao.Value.Min
end
function ao.SetMax(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Max
end
ao:SetRange(math.min(ao.Value.Min,aq),aq)
return ao.Value.Max
end
Update(ao.Value.Default,true)
return ao.__type,ao
end
return ae end function a.K()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
local ac=aa(game:GetService"UserInputService")
local ad=a.load'd'
local ae=ad.New local af=
ad.Tween
local ag={
UICorner=6,
UIPadding=8,
}
local ah=a.load'w'.New
function ag.New(ai,aj)
local function NormalizeKeyCode(ak)
if typeof(ak)=="EnumItem"then
return ak.Name
elseif type(ak)=="string"then
return ak
else
return"F"
end
end
local ak={
__type="Keybind",
Title=aj.Title or"Keybind",
Desc=aj.Desc or nil,
Locked=aj.Locked or false,
LockedTitle=aj.LockedTitle,
Value=NormalizeKeyCode(aj.Value)or"F",
Callback=aj.Callback or function()end,
CanChange=aj.CanChange~=false,
Blacklist=aj.Blacklist or{},
Picking=false,
UIElements={},
}
local al={}
for am,an in next,ak.Blacklist do
table.insert(al,Enum.KeyCode[NormalizeKeyCode(an)])
end
table.insert(al,Enum.KeyCode[NormalizeKeyCode"Escape"])
local am=true
ak.KeybindFrame=a.load'C'{
Title=ak.Title,
Desc=ak.Desc,
Parent=aj.Parent,
TextOffset=85,
Hover=ak.CanChange,
Tab=aj.Tab,
Index=aj.Index,
Window=aj.Window,
ElementTable=ak,
ParentConfig=aj,
Tags=aj.Tags,
}
ak.UIElements.Keybind=ah(
ak.Value,
nil,
ak.KeybindFrame.UIElements.Main,
nil,
aj.Window.NewElements and 12 or 10
)
ak.UIElements.Keybind.Size=
UDim2.new(0,24+ak.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
ak.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
ak.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)
ak.UIElements.Keybind.Interactable=false
ae("UIScale",{
Parent=ak.UIElements.Keybind,
Scale=0.85,
})
ad.AddSignal(
ak.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal"TextBounds",
function()
ak.UIElements.Keybind.Size=
UDim2.new(0,24+ak.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
end
)
function ak.Lock(an)
ak.Locked=true
am=false
return ak.KeybindFrame:Lock(ak.LockedTitle)
end
function ak.Unlock(an)
ak.Locked=false
am=true
return ak.KeybindFrame:Unlock()
end
function ak.Set(an,ao)
local ap=NormalizeKeyCode(ao)
ak.Value=ap
ak.UIElements.Keybind.Frame.Frame.TextLabel.Text=ap
end
if ak.Locked then
ak:Lock()
end
local an
ad.AddSignal(ak.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if am then
if ak.CanChange then
ak.Picking=true
ak.UIElements.Keybind.Frame.Frame.TextLabel.Text="..."
local ao
ao=ac.InputBegan:Connect(function(ap)
local aq
if ap.UserInputType==Enum.UserInputType.Keyboard then
if table.find(al,ap.KeyCode)then
aq=nil
return
else
aq=ap.KeyCode.Name
end
elseif
ap.UserInputType==Enum.UserInputType.MouseButton1
and not table.find(al,"MouseLeftButton")
then
aq="MouseLeftButton"
elseif
ap.UserInputType==Enum.UserInputType.MouseButton2
and not table.find(al,"MouseRightButton")
then
aq="MouseRightButton"
end
if an then
an:Disconnect()
end
an=ac.InputEnded:Connect(function(ar)
if
aq
and(
ar.KeyCode.Name==aq
or aq=="MouseLeft"and ar.UserInputType==Enum.UserInputType.MouseButton1
or aq=="MouseRight"and ar.UserInputType==Enum.UserInputType.MouseButton2
)
then
ak.Picking=false
ak.UIElements.Keybind.Frame.Frame.TextLabel.Text=aq
ak.Value=aq
ao:Disconnect()
an:Disconnect()
end
end)
end)
end
end
end)
ad.AddSignal(ac.InputBegan,function(ao,ap)
if ac:GetFocusedTextBox()then
return
end
if not am then
return
end
if ak.Picking then
return
end
if ao.UserInputType==Enum.UserInputType.Keyboard then
if ao.KeyCode.Name==ak.Value then
ad.SafeCallback(ak.Callback,ao.KeyCode.Name)
end
elseif ao.UserInputType==Enum.UserInputType.MouseButton1 and ak.Value=="MouseLeft"then
ad.SafeCallback(ak.Callback,"MouseLeft")
elseif ao.UserInputType==Enum.UserInputType.MouseButton2 and ak.Value=="MouseRight"then
ad.SafeCallback(ak.Callback,"MouseRight")
end
end)
return ak.__type,ak
end
return ag end function a.L()
local aa=a.load'd'local ac=
aa.New local ad=
aa.Tween
local ae={
UICorner=8,
UIPadding=8,
}local af=a.load'm'
.New
local ag=a.load'n'.New
function ae.New(ah,ai)
local aj={
__type="Input",
Title=ai.Title or"Input",
Desc=ai.Desc or nil,
Type=ai.Type or"Input",
Locked=ai.Locked or false,
LockedTitle=ai.LockedTitle,
InputIcon=ai.InputIcon or false,
Placeholder=ai.Placeholder or"Enter Text...",
Value=ai.Value or"",
Callback=ai.Callback or function()end,
ClearTextOnFocus=ai.ClearTextOnFocus or false,
UIElements={},
Width=150,
}
local ak=true
aj.InputFrame=a.load'C'{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=aj.Width,
Hover=false,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
ParentConfig=ai,
Tags=ai.Tags,
}
local al=ag(
aj.Placeholder,
aj.InputIcon,
aj.Type=="Textarea"and aj.InputFrame.UIElements.Container or aj.InputFrame.UIElements.Main,
aj.Type,
function(al)
aj:Set(al,true)
end,
nil,
ai.Window.NewElements and 12 or 10,
aj.ClearTextOnFocus
)
if aj.Type~="Textarea"then
al.Size=UDim2.new(0,aj.Width,0,36)
al.Position=UDim2.new(1,0,ai.Window.NewElements and 0 or 0.5,0)
al.AnchorPoint=Vector2.new(1,ai.Window.NewElements and 0 or 0.5)
else
al.Size=UDim2.new(1,0,0,148)
end
function aj.Lock(am)
aj.Locked=true
ak=false
return aj.InputFrame:Lock(aj.LockedTitle)
end
function aj.Unlock(am)
aj.Locked=false
ak=true
return aj.InputFrame:Unlock()
end
function aj.Set(am,an,ao)
if ak then
aj.Value=an
aa.SafeCallback(aj.Callback,an)
if not ao then
al.Frame.Frame.TextBox.Text=an
end
end
end
function aj.SetPlaceholder(am,an)
al.Frame.Frame.TextBox.PlaceholderText=an
aj.Placeholder=an
end
aj:Set(aj.Value)
if aj.Locked then
aj:Lock()
end
return aj.__type,aj
end
return ae end function a.M()
local aa=a.load'd'
local ae=aa.New
local af={}
function af.New(ag,ah)
local ai=ae("Frame",{
Size=ah.ParentType~="Group"and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=.9,
ThemeTag={
BackgroundColor3="Text"
}
})
local aj=ae("Frame",{
Parent=ah.Parent,
Size=ah.ParentType~="Group"and UDim2.new(1,-7,0,7)or UDim2.new(0,7,1,-7),
BackgroundTransparency=1,
},{
ai
})
return"Divider",{__type="Divider",ElementFrame=aj}
end
return af end function a.N()
local aa={}
local ae=(cloneref or clonereference or function(ae)
return ae
end)
local af=ae(game:GetService"UserInputService")
local ag=ae(game:GetService"Players").LocalPlayer:GetMouse()
local ah=ae(game:GetService"Workspace").CurrentCamera local ai=
workspace.CurrentCamera
local aj=a.load'n'.New
local ak=a.load'd'
local al=ak.New
local am=ak.Tween
local an=0.67
function aa.New(ao,ap,aq,ar)
local as={}
if not ap.Callback then
ar="Menu"
end
ap.UIElements.UIListLayout=al("UIListLayout",{
Padding=UDim.new(0,aq.MenuPadding/1.5),
FillDirection="Vertical",
HorizontalAlignment="Center",
})
local WAF=(ak.WAFootH and ak.WAFootH(aq))or 0
ap.UIElements.Menu=ak.NewRoundFrame(aq.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="DropdownBackground",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
al("UIPadding",{
PaddingTop=UDim.new(0,aq.MenuPadding),
PaddingLeft=UDim.new(0,aq.MenuPadding),
PaddingRight=UDim.new(0,aq.MenuPadding),
PaddingBottom=UDim.new(0,aq.MenuPadding),
}),
al("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.MenuPadding),
}),
al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,(ap.SearchBarEnabled and(-aq.MenuPadding-aq.SearchBarHeight)or 0)-WAF),
ClipsDescendants=true,
LayoutOrder=999,
Name="Frame",
},{
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
al("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
},{
ap.UIElements.UIListLayout,
}),
}),
})
if WAF>0 and ak.WAStackFooter then pcall(ak.WAStackFooter,ap,as,aq)end
ap.UIElements.MenuCanvas=al("Frame",{
Size=UDim2.new(0,ap.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,
Parent=ao.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
ap.UIElements.Menu,
al("UISizeConstraint",{
MinSize=Vector2.new(170,0),
MaxSize=Vector2.new(300,400),
}),
})
local function RecalculateCanvasSize()
ap.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,ap.UIElements.UIListLayout.AbsoluteContentSize.Y)
end
local function RecalculateListSize()
if ap.STKOn then return end
local at=ao.WindUI.DropdownGui.AbsoluteSize.Y
local au=ap.UIElements.UIListLayout.AbsoluteContentSize.Y/ao.UIScale
local av=(ap.SearchBarEnabled and(aq.SearchBarHeight+(aq.MenuPadding*3))
or(aq.MenuPadding*2))+WAF
local aw=au+av
if aw>at then
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,at)
else
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,aw)
end
end
function UpdatePosition()
if ap.STKOn and ak.STKPlace then return ak.STKPlace(ap,aq,(ap.STK and ap.STK.hPx)or 0)end
local at=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local au=ap.UIElements.MenuCanvas
local av=ah.ViewportSize.Y
-(at.AbsolutePosition.Y+at.AbsoluteSize.Y)
-aq.MenuPadding
-54
local aw=au.AbsoluteSize.Y+aq.MenuPadding
local ax=-54
if av<aw then
ax=aw-av-54
end
au.Position=UDim2.new(
0,
at.AbsolutePosition.X+at.AbsoluteSize.X,
0,
at.AbsolutePosition.Y+at.AbsoluteSize.Y-ax+(aq.MenuPadding*2)
)
end
ap.UpdatePos=UpdatePosition
local at
function as.Display(au)
local av=ap.Values
local aw=""
if ap.Multi then
local ax={}
if typeof(ap.Value)=="table"then
for ay,az in ipairs(ap.Value)do
local aA=typeof(az)=="table"and az.Title or az
ax[aA]=true
end
end
for ay,az in ipairs(av)do
local aA=typeof(az)=="table"and az.Title or az
if ax[aA]then
aw=aw..aA..", "
end
end
if#aw>0 then
aw=aw:sub(1,#aw-2)
end
else
aw=typeof(ap.Value)=="table"and(ap.Value.Title or ap.Value[1])
or ap.Value
or""
end
if ap.UIElements.Dropdown then
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Text=(aw==""and"--"or aw)
end
end
local function Callback(au)
as:Display()
if ap.Locked then
return
end
if ap.Callback then
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(ap.Callback,ap.Value)
end)
else
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(au)
end)
end
end
function as.LockValues(au,av)
if not av then
return
end
for aw,ax in next,ap.Tabs do
if ax and ax.UIElements and ax.UIElements.TabItem then
local ay=ax.Name
local az=false
for aA,aB in next,av do
if ay==aB then
az=true
break
end
end
if az then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=ak.WARowT(1)}):Play()
am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.6}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.6}):Play()
end
ax.UIElements.TabItem.Active=false
ax.Locked=true
else
if ax.Selected then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=ak.WASelT(an)}):Play()
am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
else
am(ax.UIElements.TabItem,0.1,{ImageTransparency=ak.WARowT(1)}):Play()
am(
ax.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=ar=="Dropdown"and 0.4 or 0.05}
):Play()
if ax.UIElements.TabIcon then
am(
ax.UIElements.TabIcon.ImageLabel,
0.1,
{ImageTransparency=ar=="Dropdown"and 0.2 or 0}
):Play()
end
end
ax.UIElements.TabItem.Active=true
ax.Locked=false
end
end
end
end
function as.Refresh(au,av)
if ap.STKOn and ak.STKRestore then pcall(ak.STKRestore,ap)end
if ao.Window.Destroyed then
return
end
for aw,ax in next,ap.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not ax:IsA"UIListLayout"then
ax:Destroy()
end
end
ap.Tabs={}
if ap.SearchBarEnabled then
if not at then
at=aj("Search...","search",ap.UIElements.Menu,nil,function(aw)
for ax,ay in next,ap.Tabs do
if string.find(string.lower(ay.Name),string.lower(aw),1,true)then
ay.UIElements.TabItem.Visible=true
else
ay.UIElements.TabItem.Visible=false
end
RecalculateListSize()
RecalculateCanvasSize()
end
end,true)
at.Size=UDim2.new(1,0,0,aq.SearchBarHeight)
at.Position=UDim2.new(0,0,0,0)
at.Name="SearchBar"
end
end
for aw,ax in next,av do
if ax.Type~="Divider"then
local ay={
Name=typeof(ax)=="table"and ax.Title or ax,
Desc=typeof(ax)=="table"and ax.Desc or nil,
Icon=typeof(ax)=="table"and ax.Icon or nil,
IconSize=typeof(ax)=="table"and ax.IconSize or nil,
Original=ax,
Selected=false,
Locked=typeof(ax)=="table"and ax.Locked or false,
UIElements={},
}
local az
if ay.Icon then
az=ak.Image(ay.Icon,ay.Icon,0,ao.Window.Folder,"Dropdown",true)
az.Size=
UDim2.new(0,ay.IconSize or aq.TabIcon,0,ay.IconSize or aq.TabIcon)
az.ImageLabel.ImageTransparency=ar=="Dropdown"and 0.2 or 0
ay.UIElements.TabIcon=az
end
ay.UIElements.TabItem=ak.NewRoundFrame(
aq.MenuCorner-aq.MenuPadding,
"Squircle",
{
Size=UDim2.new(1,0,0,36),
AutomaticSize=ay.Desc and"Y",
ImageTransparency=ak.WARowT(1),
Parent=ap.UIElements.Menu.Frame.ScrollingFrame,
ThemeTag={
ImageColor3="DropdownTabBackground",
},
Active=not ay.Locked,
},
{
ak.NewRoundFrame(aq.MenuCorner-aq.MenuPadding,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="DropdownTabBorder",
},
ImageTransparency=ak.WAHiT(1),
Name="Highlight",
},{
}),
al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,aq.TabPadding),
PaddingLeft=UDim.new(0,aq.TabPadding),
PaddingRight=UDim.new(0,aq.TabPadding),
PaddingBottom=UDim.new(0,aq.TabPadding),
}),
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
az,
al("Frame",{
Size=UDim2.new(1,az and-aq.TabPadding-aq.TabIcon or 0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Name="Title",
},{
al("TextLabel",{
Text=ay.Name,
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.4 or 0.05,
LayoutOrder=999,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
}),
al("TextLabel",{
Text=ay.Desc or"",
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.6 or 0.35,
LayoutOrder=999,
AutomaticSize="Y",
TextWrapped=true,
Size=UDim2.new(1,0,0,0),
Visible=ay.Desc and true or false,
Name="Desc",
}),
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding/3),
FillDirection="Vertical",
}),
}),
}),
},
true
)
if ay.Locked then
ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.6
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0.6
end
end
if ap.Multi and typeof(ap.Value)=="string"then
for aA,aB in next,ap.Values do
if typeof(aB)=="table"then
if aB.Title==ap.Value then
ap.Value={aB}
end
else
if aB==ap.Value then
ap.Value={ap.Value}
end
end
end
end
if ap.Multi then
local aA=false
if typeof(ap.Value)=="table"then
for aB,b in ipairs(ap.Value)do
local d=typeof(b)=="table"and b.Title or b
if d==ay.Name then
aA=true
break
end
end
end
ay.Selected=aA
else
local aA=typeof(ap.Value)=="table"and ap.Value.Title or ap.Value
ay.Selected=aA==ay.Name
end
if ay.Selected and not ay.Locked then
ay.UIElements.TabItem.ImageTransparency=an
ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
end
ap.Tabs[aw]=ay
as:Display()
if ar=="Dropdown"then
local function WAPick()
if ap.STKOn and ap.STK and ap.STK.bt<0.5 and not ap._STKPicking then return end
if ap.Locked or ay.Locked then
return
end
if ap.Multi then
if not ay.Selected then
ay.Selected=true
am(
ay.UIElements.TabItem,
0.1,
{ImageTransparency=an}
):Play()
am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(ap.Value,ay.Original)
else
if not ap.AllowNone and#ap.Value==1 then
return
end
ay.Selected=false
am(ay.UIElements.TabItem,0.1,{ImageTransparency=ak.WARowT(1)}):Play()
am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.4}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
for aA,aB in next,ap.Value do
if typeof(aB)=="table"and(aB.Title==ay.Name)or(aB==ay.Name)then
table.remove(ap.Value,aA)
break
end
end
end
else
for aA,aB in next,ap.Tabs do
am(aB.UIElements.TabItem,0.1,{ImageTransparency=ak.WARowT(1)}):Play()
am(
aB.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=0.4}
):Play()
if aB.UIElements.TabIcon then
am(aB.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
aB.Selected=false
end
ay.Selected=true
am(ay.UIElements.TabItem,0.1,{ImageTransparency=ak.WASelT(an)}):Play()
am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
ap.Value=ay.Original
end
Callback()
end
ay.Pick=WAPick
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,WAPick)
elseif ar=="Menu"then
if not ay.Locked then
ak.AddSignal(ay.UIElements.TabItem.MouseEnter,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=ak.WASelT(an)}):Play()
end)
ak.AddSignal(ay.UIElements.TabItem.InputEnded,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=ak.WARowT(1)}):Play()
end)
end
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or ay.Locked then
return
end
Callback(ax.Callback or function()end)
end)
end
RecalculateCanvasSize()
RecalculateListSize()
else a.load'M'
:New{Parent=ap.UIElements.Menu.Frame.ScrollingFrame}
end
end
ap.UIElements.MenuCanvas.Size=UDim2.new(
0,
ap.MenuWidth+6+6+5+5+18+6+6,
ap.UIElements.MenuCanvas.Size.Y.Scale,
ap.UIElements.MenuCanvas.Size.Y.Offset
)
Callback()
ap.Values=av
end
as:Refresh(ap.Values)
function as.Select(au,av)
if av then
ap.Value=av
else
if ap.Multi then
ap.Value={}
else
ap.Value=nil
end
end
as:Refresh(ap.Values)
end
RecalculateListSize()
RecalculateCanvasSize()
function as.Open(au)
if not ap.Locked then
if ap._WAState=="open"and ap.UIElements.Menu.Visible and ap.UIElements.MenuCanvas.Visible then
if ap.UpdatePos then ap.UpdatePos()else UpdatePosition()end
return
end
ap._WAOT=(ap._WAOT or 0)+1
local WAOT=ap._WAOT
ap._WAState="open"
if ak.WAReset then
local WAok,WAdirty=pcall(ak.WAReset,ap,an,ar)
if WAok and WAdirty then
game:GetService("RunService").Heartbeat:Wait()
if ap._WAOT~=WAOT or ap.Locked then return end
end
end
ap.UIElements.Menu.Visible=true
ap.UIElements.MenuCanvas.Visible=true
ap.UIElements.MenuCanvas.Active=true
local WAstk=false
if ak.WAOn and ak.WAOn("WAStackPersist")and ak.STKOpen then WAstk=select(2,pcall(ak.STKOpen,ap,ao,aq,as,an))==true end
if not WAstk and ap.STKOn and ak.STKRestore then pcall(ak.STKRestore,ap)end
if WAstk then
if ak.WAOn and ak.WAOn("WAReveal")and ak.WAReveal then pcall(ak.WAReveal,ap.UIElements.Menu)else
ap.UIElements.Menu.Size=UDim2.new(1,0,1,0)
am(ap.UIElements.Menu,0.16,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
pcall(function()local sc=ak.WAScale(ap.UIElements.Menu)if ak.WAOn and ak.WAOn("WABounce")then ak.WABounce(sc,ak.WAOn("WAReveal")and 0.94 or nil,ak.WAOn("WAReveal")and 1.07 or nil)else sc.Scale=0.94 ak.WATween(sc,{Scale=1},0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end end)
if ak.WAOn and ak.WAOn("WABounce")then pcall(function()for _,row in next,ap.Tabs do local ti=row.UIElements and row.UIElements.TabItem if ti and not ti:GetAttribute("WABc")then ti:SetAttribute("WABc",true)ti.MouseButton1Click:Connect(function()ak.WAPickBounce(ti)end)end end end)end
else
ap.UIElements.Menu.Size=UDim2.new(1,0,0,0)
am(ap.UIElements.Menu,0.1,{Size=UDim2.new(1,0,1,0),ImageTransparency=0},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()
end
if not WAstk and ak.WAOn and ak.WAOn("WADropdown")then pcall(ak.WADropOpen,ap.UIElements.Menu,ap.Tabs,ar)end
if not WAstk and ak.WAOn and ak.WAOn("WAStack")then pcall(ak.WAStackOpen,ap.UIElements.Menu,ap.Tabs,an)end
if not WAstk and ak.WAOn and ak.WAOn("WAGhost")then pcall(ak.WAStackGhost,ap,true)end
task.spawn(function()
task.wait(0.1)
if ap.Locked or ap._WAOT~=WAOT then
return
end
ap.Opened=true
end)
if ap.UpdatePos then ap.UpdatePos()else UpdatePosition()end
if ak.WAStackChip then pcall(ak.WAStackChip,ap,as)end
task.delay(0.5,function()
if ap.Opened and ap.UIElements.Menu.Parent and ap.UIElements.Menu.Visible then
ap.UIElements.Menu.ImageTransparency=0
end
end)
end
end
function as.Close(au)
if ap._WAState=="closed"then return end
ap.Opened=false
ap._WAState="closed"
local WAOT=(ap._WAOT or 0)+1
ap._WAOT=WAOT
local WAwas=ap.STKOn
if ap.STKOn and ak.STKClose then pcall(ak.STKClose,ap)end
am(ap.UIElements.Menu,0.25,{
Size=UDim2.new(1,0,0,0),
ImageTransparency=1,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()
if ak.WAOn and ak.WAOn("WADropdown")then pcall(ak.WADropClose,ap.UIElements.Menu)end
if not WAwas and ak.WAOn and ak.WAOn("WAStack")then pcall(ak.WAStackClose,ap.UIElements.Menu,ap.Tabs,an)end
if not WAwas and ak.WAOn and ak.WAOn("WAGhost")then pcall(ak.WAStackGhost,ap,false)end
task.spawn(function()
task.wait(0.1)
if ap._WAOT==WAOT then ap.UIElements.Menu.Visible=false end
end)
task.spawn(function()
task.wait(0.25)
if ap._WAOT==WAOT then
ap.UIElements.MenuCanvas.Visible=false
ap.UIElements.MenuCanvas.Active=false
end
end)
task.delay(0.65,function()
if ap._WAOT==WAOT and ak.WAFinish then pcall(ak.WAFinish,ap,an,ar)end
end)
end
ak.AddSignal(
(
ap.UIElements.Dropdown and ap.UIElements.Dropdown.MouseButton1Click
or ap.DropdownFrame.UIElements.Main.MouseButton1Click
),
function()
as:Open()
end
)
ak.AddSignal(af.InputBegan,function(au)
if
au.UserInputType==Enum.UserInputType.MouseButton1
or au.UserInputType==Enum.UserInputType.Touch
then
local av=ap.UIElements.MenuCanvas
local aw,ax=av.AbsolutePosition,av.AbsoluteSize
local ay=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local az=ay.AbsolutePosition
local aA=ay.AbsoluteSize
local aB=ag.X>=az.X
and ag.X<=az.X+aA.X
and ag.Y>=az.Y
and ag.Y<=az.Y+aA.Y
local b=ag.X>=aw.X
and ag.X<=aw.X+ax.X
and ag.Y>=aw.Y
and ag.Y<=aw.Y+ax.Y
if ao.Window.CanDropdown and ap.Opened and not aB and not b then
as:Close()
end
end
end)
ak.AddSignal(
ap.UIElements.Dropdown and ap.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition"
or ap.DropdownFrame.UIElements.Main:GetPropertyChangedSignal"AbsolutePosition",
UpdatePosition
)
return as
end
return aa end function a.O()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
aa(game:GetService"UserInputService")
aa(game:GetService"Players").LocalPlayer:GetMouse()local ae=
aa(game:GetService"Workspace").CurrentCamera
local af=a.load'd'
local ag=af.New local ah=
af.Tween
local ai=a.load'w'.New local aj=a.load'n'
.New
local ak=a.load'N'.New local al=
workspace.CurrentCamera
local am={
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}
function am.New(an,ao)
local ap={
__type="Dropdown",
Title=ao.Title or"Dropdown",
Desc=ao.Desc or nil,
Locked=ao.Locked or false,
LockedTitle=ao.LockedTitle,
Values=ao.Values or{},
MenuWidth=ao.MenuWidth or 180,
Value=ao.Value,
AllowNone=ao.AllowNone,
SearchBarEnabled=ao.SearchBarEnabled or false,
Multi=ao.Multi,
Callback=ao.Callback or nil,
UIElements={},
Opened=false,
Tabs={},
Width=150,
}
if ap.Multi and not ap.Value then
ap.Value={}
end
if ap.Values and typeof(ap.Value)=="number"then
ap.Value=ap.Values[ap.Value]
end
ap.DropdownFrame=a.load'C'{
Title=ap.Title,
Desc=ap.Desc,
Parent=ao.Parent,
TextOffset=ap.Callback and ap.Width or 20,
Hover=not ap.Callback and true or false,
Tab=ao.Tab,
Index=ao.Index,
Window=ao.Window,
ElementTable=ap,
ParentConfig=ao,
Tags=ao.Tags,
}
if ap.Callback then
ap.UIElements.Dropdown=
ai("",nil,ap.DropdownFrame.UIElements.Main,nil,ao.Window.NewElements and 12 or 10)
ap.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)
ap.UIElements.Dropdown.Size=UDim2.new(0,ap.Width,0,36)
ap.UIElements.Dropdown.Position=UDim2.new(1,0,ao.Window.NewElements and 0 or 0.5,0)
ap.UIElements.Dropdown.AnchorPoint=Vector2.new(1,ao.Window.NewElements and 0 or 0.5)
end
ap.DropdownMenu=ak(ao,ap,am,"Dropdown")
ap.Display=ap.DropdownMenu.Display
ap.Refresh=ap.DropdownMenu.Refresh
ap.Select=ap.DropdownMenu.Select
ap.Open=ap.DropdownMenu.Open
ap.Close=ap.DropdownMenu.Close
ag("ImageLabel",{
Image=af.Icon"chevrons-up-down"[1],
ImageRectOffset=af.Icon"chevrons-up-down"[2].ImageRectPosition,
ImageRectSize=af.Icon"chevrons-up-down"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,ap.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=ap.UIElements.Dropdown and ap.UIElements.Dropdown.Frame
or ap.DropdownFrame.UIElements.Main,
})
function ap.Lock(aq)
ap.Locked=true
if ap.Opened or ap.UIElements.MenuCanvas.Visible then
ap:Close()
end
return ap.DropdownFrame:Lock(ap.LockedTitle)
end
function ap.Unlock(aq)
ap.Locked=false
return ap.DropdownFrame:Unlock()
end
if ap.Locked then
ap:Lock()
end
return ap.__type,ap
end
return am end function a.P()
local aa={}
local af={
lua={
"and",
"break",
"or",
"else",
"elseif",
"if",
"then",
"until",
"repeat",
"while",
"do",
"for",
"in",
"end",
"local",
"return",
"function",
"export",
},
rbx={
"game",
"workspace",
"script",
"math",
"string",
"table",
"task",
"wait",
"select",
"next",
"Enum",
"tick",
"assert",
"shared",
"loadstring",
"tonumber",
"tostring",
"type",
"typeof",
"unpack",
"Instance",
"CFrame",
"Vector3",
"Vector2",
"Color3",
"UDim",
"UDim2",
"Ray",
"BrickColor",
"OverlapParams",
"RaycastParams",
"Axes",
"Random",
"Region3",
"Rect",
"TweenInfo",
"collectgarbage",
"not",
"utf8",
"pcall",
"xpcall",
"_G",
"setmetatable",
"getmetatable",
"os",
"pairs",
"ipairs",
},
operators={
"#",
"+",
"-",
"*",
"%",
"/",
"^",
"=",
"~",
"=",
"<",
">",
},
}
local ag={
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}
local function createKeywordSet(ai)
local ak={}
for al,am in ipairs(ai)do
ak[am]=true
end
return ak
end
local ai=createKeywordSet(af.lua)
local ak=createKeywordSet(af.rbx)
local al=createKeywordSet(af.operators)
local function getHighlight(am,an)
local ao=am[an]
if ag[ao.."_color"]then
return ag[ao.."_color"]
end
if tonumber(ao)then
return ag.numbers
elseif ao=="nil"then
return ag.null
elseif ao:sub(1,2)=="--"then
return ag.comment
elseif al[ao]then
return ag.operator
elseif ai[ao]then
return ag.lua
elseif ak[ao]then
return ag.rbx
elseif ao:sub(1,1)=='"'or ao:sub(1,1)=="'"then
return ag.str
elseif ao=="true"or ao=="false"then
return ag.boolean
end
if am[an+1]=="("then
if am[an-1]==":"then
return ag.self_call
end
return ag.call
end
if am[an-1]=="."then
if am[an-2]=="Enum"then
return ag.rbx
end
return ag.local_property
end
end
function aa.run(am,an)
if an~=nil then
for ao,ap in next,an do
ag[ao]=ap
end
end
local ao={}
local ap=""
local aq=false
local ar=false
local as=false
for at=1,#am do
local au=am:sub(at,at)
if ar then
if au=="\n"and not as then
table.insert(ao,ap)
table.insert(ao,au)
ap=""
ar=false
elseif am:sub(at-1,at)=="]]"and as then
ap=ap.."]"
table.insert(ao,ap)
ap=""
ar=false
as=false
else
ap=ap..au
end
elseif aq then
if au==aq and am:sub(at-1,at-1)~="\\"or au=="\n"then
ap=ap..au
aq=false
else
ap=ap..au
end
else
if am:sub(at,at+1)=="--"then
table.insert(ao,ap)
ap="-"
ar=true
as=am:sub(at+2,at+3)=="[["
elseif au=='"'or au=="'"then
table.insert(ao,ap)
ap=au
aq=au
elseif al[au]then
table.insert(ao,ap)
table.insert(ao,au)
ap=""
elseif au:match"[%w_]"then
ap=ap..au
else
table.insert(ao,ap)
table.insert(ao,au)
ap=""
end
end
end
table.insert(ao,ap)
local at={}
for au,av in ipairs(ao)do
local aw=getHighlight(ao,au)
if aw then
local ax=string.format(
'<font color = "#%s">%s</font>',
aw:ToHex(),
av:gsub("<","&lt;"):gsub(">","&gt;")
)
table.insert(at,ax)
else
table.insert(at,av)
end
end
return table.concat(at)
end
return aa end function a.Q()
local aa={}
local af=a.load'd'
local ag=af.New
local ai=af.Tween
local ak=a.load'P'
function aa.New(al,am,an,ao,ap)
local aq={
Radius=am.ElementConfig.UICorner,
Padding=am.NewElements and am.ElementConfig.UIPadding+4 or am.ElementConfig.UIPadding,
CodeFrame=nil,
}
local ar=ag("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=al.CodeSize,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ag("UIPadding",{
PaddingTop=UDim.new(0,aq.Padding+3),
PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
PaddingBottom=UDim.new(0,aq.Padding+3),
}),
})
ar.Font="Code"
local as=ag("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticCanvasSize=al.Height~=nil and"XY"or"X",
ScrollingDirection=al.Height~=nil and"XY"or"X",
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
},{
ar,
})
local at=al.CanCopied
and ag("TextButton",{
BackgroundTransparency=1,
Size=UDim2.new(0,35,0,35),
Position=UDim2.new(1,-aq.Padding/2,0,aq.Padding/2),
AnchorPoint=Vector2.new(1,0),
Visible=ao and true or false,
},{
af.NewRoundFrame(aq.Radius-4,"Squircle",{
ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Button",
},{
ag("UIScale",{
Scale=1,
}),
ag("ImageLabel",{
Image=af.Icon"copy"[1],
ImageRectSize=af.Icon"copy"[2].ImageRectSize,
ImageRectOffset=af.Icon"copy"[2].ImageRectPosition,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),
ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.1,
}),
}),
})
or nil
local au,av=af.NewRoundFrame(aq.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
Visible=false,
})
local aw,ax=af.NewRoundFrame(aq.Radius,"Squircle-TL-TR",{
ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.96,
Size=UDim2.new(1,0,0,20+(aq.Padding*2)),
Visible=al.Title and true or false,
},{
ag("TextLabel",{
Text=al.Title,
TextColor3=Color3.fromHex"#ffffff",
TextTransparency=0.2,
TextSize=18,
AutomaticSize="Y",
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,at and-20-(aq.Padding*2),0,0),
}),
ag("UIPadding",{
PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
}),
ag("UIListLayout",{
Padding=UDim.new(0,aq.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})
local ay,az=af.NewRoundFrame(aq.Radius,"Squircle",{
ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=al.Height~=nil
and UDim2.new(1,0,al.Height.Scale,al.Height.Offset==0 and-40 or al.Height.Offset)
or UDim2.new(1,0,0,20+(aq.Padding*2)),
AutomaticSize=al.Height~=nil and"None"or"Y",
Parent=an,
},{
au,
ag("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,al.Height~=nil and 1 or 0,0),
AutomaticSize=al.Height~=nil and"None"or"Y",
},{
aw,
as,
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
at,
},nil,true)
aq.CodeFrame=ay
aq.CodeFrameModule=az
aq.OutlineFrame=au
aq.OutlineFrameModule=av
aq.TopbarFrame=aw
aq.TopbarFrameModule=ax
af.AddSignal(ar:GetPropertyChangedSignal"TextBounds",function()
if al.Height~=nil then
as.Size=UDim2.new(1,0,1,al.Title~=nil and-(20+(aq.Padding*2))or nil)
else
as.Size=
UDim2.new(1,0,0,(ar.TextBounds.Y/(ap or 1))+((aq.Padding+3)*2))
end
end)
function aq.Set(aA)
ar.Text=ak.run(aA,al.CodeTheme)
end
function aq.Destroy()
ay:Destroy()
aq=nil
end
aq.Set(al.Code)
if at then
af.AddSignal(at.InputBegan,function(aA:InputObject)
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
ai(at.Button,0.05,{ImageTransparency=0.95}):Play()
ai(at.Button.UIScale,0.05,{Scale=0.9}):Play()
end
end)
af.AddSignal(at.InputEnded,function()
ai(at.Button,0.08,{ImageTransparency=1}):Play()
ai(at.Button.UIScale,0.08,{Scale=1}):Play()
end)
af.AddSignal(at.MouseButton1Click,function()
if ao then
ao()
local aA=af.Icon"check"
at.Button.ImageLabel.Image=aA[1]
at.Button.ImageLabel.ImageRectSize=aA[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aA[2].ImageRectPosition
task.delay(1,function()
local aB=af.Icon"copy"
at.Button.ImageLabel.Image=aB[1]
at.Button.ImageLabel.ImageRectSize=aB[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aB[2].ImageRectPosition
end)
end
end)
end
return aq
end
return aa end function a.R()
local aa=a.load'd'local af=
aa.New
local ag=a.load'Q'
local ai={}
function ai.New(ak,al)
local am={
__type="Code",
Title=al.Title,
Code=al.Code,
CodeSize=al.CodeSize or 18,
Height=al.Height,
CodeTheme=al.CodeTheme,
Locked=false,
CanCopied=al.CanCopied~=false,
OnCopy=al.OnCopy,
Index=al.Index,
}
local an=not am.Locked
local ao=ag.New(am,al.Window,al.Parent,function()
if an then
local ao=am.Title or"code"
local ap,aq=pcall(function()
if toclipboard then
toclipboard(am.Code)
end
if setclipboard then
setclipboard(am.Code)
end
if am.OnCopy then
am.OnCopy()
end
end)
if not ap then
al.WindUI:Notify{
Title="Error",
Content="The "..ao.." is not copied. Error: "..aq,
Icon="x",
Duration=5,
}
end
end
end,al.WindUI.UIScale)
function am.SetCode(ap,aq)
ao.Set(aq)
am.Code=aq
end
function am.Set(ap,aq)
return am.SetCode(aq)
end
function am.Destroy(ap)
ao.Destroy()
am=nil
end
function am.UpdateShape(ap)
if al.Window.NewElements then
local aq=aa:GetElementPosition(
ap.Elements,
am.Index,
al.ParentType=="HStack"or al.ParentType=="Group"
)
if aq and ao.CodeFrameModule then
ao.CodeFrameModule:SetType(aq)
print(aq)
ao.TopbarFrameModule:SetType(
table.find({"Squircle-BL-BR","SquircleH-BL-BR"},aq)~=nil and"Square"or aq
)
end
end
end
am.UIElements={Main=ao.CodeFrame}
am.ElementFrame=ao.CodeFrame
return am.__type,am
end
return ai end function a.S()
local aa=a.load'd'
local af=aa.New local ag=
aa.Tween
local ai=(cloneref or clonereference or function(ai)
return ai
end)
local ak=ai(game:GetService"UserInputService")
ai(game:GetService"TouchInputService")
local al=ai(game:GetService"RunService")
local am=ai(game:GetService"Players")local an=
al.RenderStepped
local ao=am.LocalPlayer
local ap=ao:GetMouse()
local aq=a.load'm'.New
local ar=a.load'n'.New
local as={
UICorner=9,
}
local at
function as.Colorpicker(au,av,aw,ax,ay)
local az={
__type="Colorpicker",
Title=av.Title,
Desc=av.Desc,
Default=av.Value or av.Default,
Callback=av.Callback,
Transparency=av.Transparency,
UIElements=av.UIElements,
TextPadding=10,
}
local aA={}
local aB=az.Transparency~=nil
function az.SetHSVFromRGB(b,d)
local f,g,h=Color3.toHSV(d)
az.Hue=f
az.Sat=g
az.Vib=h
end
az:SetHSVFromRGB(az.Default)
local b=a.load'o'
local d=b.Create(nil,"Dialog",aw,ax,aw.UIElements.Main.Main)
az.ColorpickerFrame=d
d.UIElements.Main.Size=UDim2.new(1,0,0,0)
local f,g,h=az.Hue,az.Sat,az.Vib
az.UIElements.Title=af("TextLabel",{
Text=az.Title,
TextSize=20,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=d.UIElements.Main,
},{
af("UIPadding",{
PaddingTop=UDim.new(0,az.TextPadding/2),
PaddingLeft=UDim.new(0,az.TextPadding/2),
PaddingRight=UDim.new(0,az.TextPadding/2),
PaddingBottom=UDim.new(0,az.TextPadding/2),
}),
})
local i=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
})
local l=af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=i,
BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})
az.UIElements.SatVibMap=af("ImageLabel",{
Size=UDim2.fromOffset(160,158),
Position=UDim2.fromOffset(0,40+az.TextPadding),
Image="rbxassetid://4155801252",
BackgroundColor3=Color3.fromHSV(f,1,1),
BackgroundTransparency=0,
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
l,
})
az.UIElements.Inputs=af("Frame",{
AutomaticSize="XY",
Size=UDim2.new(0,0,0,0),
Position=UDim2.fromOffset(
aB and 240 or 210,
40+az.TextPadding
),
BackgroundTransparency=1,
Parent=d.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Vertical",
}),
})
local m=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=az.Transparency,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})
af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(85,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
m,
})
local p=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,
ZIndex=9,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})
af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
p,
})
local r={}
for u=0,1,0.1 do
table.insert(r,ColorSequenceKeypoint.new(u,Color3.fromHSV(u,1,1)))
end
local u=af("UIGradient",{
Color=ColorSequence.new(r),
Rotation=90,
})
local v=af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=i,
BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})
local x=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(180,40+az.TextPadding),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
u,
i,
})
local function CreateNewInput(z,A)
local B=ar(z,nil,az.UIElements.Inputs,nil,nil,nil,nil,nil,true)
af("TextLabel",{
BackgroundTransparency=1,
TextTransparency=0.4,
TextSize=17,
FontFace=Font.new(aa.Font,Enum.FontWeight.Regular),
AutomaticSize="XY",
ThemeTag={
TextColor3="Placeholder",
},
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Parent=B.Frame,
Text=z,
})
af("UIScale",{
Parent=B,
Scale=0.85,
})
B.Frame.Frame.TextBox.Text=A
B.Size=UDim2.new(0,150,0,42)
return B
end
local function ToRGB(z)
return{
R=math.floor(z.R*255),
G=math.floor(z.G*255),
B=math.floor(z.B*255),
}
end
local z=CreateNewInput("Hex","#"..az.Default:ToHex())
local A=CreateNewInput("Red",ToRGB(az.Default).R)
local B=CreateNewInput("Green",ToRGB(az.Default).G)
local C=CreateNewInput("Blue",ToRGB(az.Default).B)
local F
if aB then
F=CreateNewInput("Alpha",((1-az.Transparency)*100).."%")
end
local G=af("Frame",{
Size=UDim2.new(0,0,0,40),
AutomaticSize="Y",
Position=UDim2.new(0,0,0,254+az.TextPadding),
BackgroundTransparency=1,
Parent=d.UIElements.Main,
LayoutOrder=4,
},{
af("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),
})
aa.AddSignal(d.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize",function()
az.UIElements.Title.Size=UDim2.new(
0,
d.UIElements.Main.AbsoluteSize.X/av.UIScale-(d.UIPadding*2),
0,
0
)
G.Size=UDim2.new(
0,
d.UIElements.Main.AbsoluteSize.X/av.UIScale-d.UIPadding*2,
0,
40
)
end)
local H={
{
Title="Cancel",
Variant="Secondary",
Callback=function()
av.IsShowed=false
for H,J in next,aA do
J:Disconnect()
end
aA={}
end,
},
{
Title="Apply",
Variant="Primary",
Callback=function()
av.IsShowed=false
for H,J in next,aA do
J:Disconnect()
end
aA={}
ay(Color3.fromHSV(az.Hue,az.Sat,az.Vib),az.Transparency)
end,
},
}
for J,L in next,H do
local M=aq(
L.Title,
L.Icon,
L.Callback,
L.Variant,
G,
d,
true
)
M.Size=UDim2.new(0.5,-3,0,40)
M.AutomaticSize="None"
end
local J,L,M
if aB then
local N=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
})
L=af("ImageLabel",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=N,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})
M=af("Frame",{
Size=UDim2.fromScale(1,1),
},{
af("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
Rotation=270,
}),
af("UICorner",{
CornerRadius=UDim.new(0,6),
}),
})
J=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(210,40+az.TextPadding),
Parent=d.UIElements.Main,
BackgroundTransparency=1,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
af("ImageLabel",{
Image="rbxassetid://14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
M,
N,
})
end
function az.Round(N,O,P)
if P==0 then
return math.floor(O)
end
O=tostring(O)
return O:find"%."and tonumber(O:sub(1,O:find"%."+P))or O
end
function az.Update(N,O,P)
if O then
f,g,h=Color3.toHSV(O)
else
f,g,h=az.Hue,az.Sat,az.Vib
end
az.UIElements.SatVibMap.BackgroundColor3=Color3.fromHSV(f,1,1)
l.Position=UDim2.new(g,0,1-h,0)
l.BackgroundColor3=Color3.fromHSV(f,g,h)
p.BackgroundColor3=Color3.fromHSV(f,g,h)
v.BackgroundColor3=Color3.fromHSV(f,1,1)
v.Position=UDim2.new(0.5,0,f,0)
z.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(f,g,h):ToHex()
A.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).R
B.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).G
C.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).B
if P or aB then
p.BackgroundTransparency=az.Transparency or P
M.BackgroundColor3=Color3.fromHSV(f,g,h)
L.BackgroundColor3=Color3.fromHSV(f,g,h)
L.BackgroundTransparency=az.Transparency or P
L.Position=UDim2.new(0.5,0,1-az.Transparency or P,0)
F.Frame.Frame.TextBox.Text=az:Round(
(1-az.Transparency or P)*100,
0
).."%"
end
end
az:Update(az.Default,az.Transparency)
local function GetRGB()
local N=Color3.fromHSV(az.Hue,az.Sat,az.Vib)
return{R=math.floor(N.r*255),G=math.floor(N.g*255),B=math.floor(N.b*255)}
end
local function clamp(N,O,P)
return math.clamp(tonumber(N)or 0,O,P)
end
table.insert(
aA,
aa.AddSignal(z.Frame.Frame.TextBox.FocusLost,function(N)
if N then
local O=z.Frame.Frame.TextBox.Text:gsub("#","")
local P,Q=pcall(Color3.fromHex,O)
if P and typeof(Q)=="Color3"then
az.Hue,az.Sat,az.Vib=Color3.toHSV(Q)
az:Update()
az.Default=Q
end
end
end)
)
local function updateColorFromInput(N,O)
aa.AddSignal(N.Frame.Frame.TextBox.FocusLost,function(P)
if P then
local Q=N.Frame.Frame.TextBox
local R=GetRGB()
local S=clamp(Q.Text,0,255)
Q.Text=tostring(S)
R[O]=S
local T=Color3.fromRGB(R.R,R.G,R.B)
az.Hue,az.Sat,az.Vib=Color3.toHSV(T)
az:Update()
end
end)
end
updateColorFromInput(A,"R")
updateColorFromInput(B,"G")
updateColorFromInput(C,"B")
if aB then
aa.AddSignal(F.Frame.Frame.TextBox.FocusLost,function(N)
if N then
local O=F.Frame.Frame.TextBox
local P=clamp(O.Text,0,100)
O.Text=tostring(P)
az.Transparency=1-P*0.01
az:Update(nil,az.Transparency)
end
end)
end
local function UpdateSatVib(N,O)
local P=N.AbsolutePosition.X
local Q=P+N.AbsoluteSize.X
local R=N.AbsolutePosition.Y
local S=R+N.AbsoluteSize.Y
local T=math.clamp(ap.X,P,Q)
local U=math.clamp(ap.Y,R,S)
O.Sat=(T-P)/(Q-P)
O.Vib=1-((U-R)/(S-R))
O:Update()
end
local function UpdateHue(N,O)
local P=N.AbsolutePosition.Y
local Q=P+N.AbsoluteSize.Y
local R=math.clamp(ap.Y,P,Q)
O.Hue=(R-P)/(Q-P)
O:Update()
end
local function UpdateTransparency(N,O)
local P=N.AbsolutePosition.Y
local Q=P+N.AbsoluteSize.Y
local R=math.clamp(ap.Y,P,Q)
O.Transparency=1-((R-P)/(Q-P))
O:Update()
end
local N=ax.GenerateGUID()
table.insert(
aA,
ak.InputChanged:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseMovement
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end
if at=="SatVib"then
UpdateSatVib(az.UIElements.SatVibMap,az)
elseif at=="Hue"then
UpdateHue(x,az)
elseif at=="Transparency"then
UpdateTransparency(J,az)
end
end)
)
table.insert(
aA,
az.UIElements.SatVibMap.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N
if at and at~="SatVib"then
return
end
at="SatVib"
UpdateSatVib(az.UIElements.SatVibMap,az)
end)
)
table.insert(
aA,
x.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N
if at and at~="Hue"then
return
end
at="Hue"
UpdateHue(x,az)
end)
)
if J then
table.insert(
aA,
J.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N
if at and at~="Transparency"then
return
end
at="Transparency"
UpdateTransparency(J,az)
end)
)
end
table.insert(
aA,
ak.InputEnded:Connect(function(O)
at=nil
if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=nil
end)
)
return az
end
function as.New(au,av)
local aw={
__type="Colorpicker",
Title=av.Title or"Colorpicker",
Desc=av.Desc or nil,
Locked=av.Locked or false,
LockedTitle=av.LockedTitle,
Default=av.Default or Color3.new(1,1,1),
Callback=av.Callback or function()end,
UIScale=av.UIScale,
Transparency=av.Transparency,
UIElements={},
IsShowed=false,
}
local ax=true
aw.ColorpickerFrame=a.load'C'{
Title=aw.Title,
Desc=aw.Desc,
Parent=av.Parent,
TextOffset=40,
Hover=false,
Tab=av.Tab,
Index=av.Index,
Window=av.Window,
ElementTable=aw,
ParentConfig=av,
Tags=av.Tags,
}
aw.UIElements.Colorpicker=aa.NewRoundFrame(as.UICorner,"Squircle",{
ImageTransparency=0,
Active=true,
ImageColor3=aw.Default,
Parent=aw.ColorpickerFrame.UIElements.Main,
Size=UDim2.new(0,26,0,26),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
ZIndex=2,
},{
aa.NewRoundFrame(as.UICorner,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=0.55,
}),
},true)
function aw.Lock(ay)
aw.Locked=true
ax=false
return aw.ColorpickerFrame:Lock(aw.LockedTitle)
end
function aw.Unlock(ay)
aw.Locked=false
ax=true
return aw.ColorpickerFrame:Unlock()
end
if aw.Locked then
aw:Lock()
end
function aw.Update(ay,az,aA)
aw.UIElements.Colorpicker.ImageTransparency=aA or 0
aw.UIElements.Colorpicker.ImageColor3=az
aw.Default=az
if aA then
aw.Transparency=aA
end
end
function aw.Set(ay,az,aA)
return aw:Update(az,aA)
end
aa.AddSignal(aw.UIElements.Colorpicker.MouseButton1Click,function()
if ax and not aw.IsShowed then
aw.IsShowed=true
as:Colorpicker(aw,av.Window,av.WindUI,function(ay,az)
aw:Update(ay,az)
aw.Default=ay
aw.Transparency=az
aa.SafeCallback(aw.Callback,ay,az)
end).ColorpickerFrame
:Open()
end
end)
return aw.__type,aw
end
return as end function a.T()
local aa=a.load'd'
local af=aa.New
local ai=aa.Tween
local ak={}
function ak.New(al,am)
local an={
__type="Section",
Title=am.Title or"Section",
Desc=am.Desc,
Icon=am.Icon,
IconThemed=am.IconThemed,
TextXAlignment=am.TextXAlignment or"Left",
TextSize=am.TextSize or 19,
DescTextSize=am.DescTextSize or 16,
Box=am.Box or false,
BoxBorder=am.BoxBorder or false,
FontWeight=am.FontWeight or Enum.FontWeight.SemiBold,
DescFontWeight=am.DescFontWeight or Enum.FontWeight.Medium,
TextTransparency=am.TextTransparency or 0.05,
DescTextTransparency=am.DescTextTransparency or 0.4,
Opened=am.Opened or false,
UIElements={},
HeaderSize=48,
IconSize=20,
Padding=10,
Elements={},
Expandable=false,
}
local ao
function an.SetIcon(ap,aq)
an.Icon=aq or nil
if ao then
ao:Destroy()
end
if aq then
ao=aa.Image(
aq,
aq..":"..an.Title,
0,
am.Window.Folder,
an.__type,
true,
an.IconThemed,
"SectionIcon"
)
ao.Size=UDim2.new(0,an.IconSize,0,an.IconSize)
end
end
local ap=af("Frame",{
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
af("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=aa.Icon"chevron-down"[1],
ImageRectSize=aa.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=aa.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
}),
})
if an.Icon then
an:SetIcon(an.Icon)
end
local aq=af("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment=an.TextXAlignment,
VerticalAlignment="Center",
Padding=UDim.new(0,4),
}),
})
local ar,as
local function createTitle(at,au)
return af("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=an.TextXAlignment,
AutomaticSize="Y",
TextSize=au=="Title"and an.TextSize or an.DescTextSize,
TextTransparency=au=="Title"and an.TextTransparency or an.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,au=="Title"and an.FontWeight or an.DescFontWeight),
Text=at,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
Parent=aq,
})
end
ar=createTitle(an.Title,"Title")
if an.Desc then
as=createTitle(an.Desc,"Desc")
end
local function UpdateTitleSize()
local at=0
if ao then
at=at-(an.IconSize+8)
end
if ap.Visible then
at=at-(an.IconSize+8)
end
aq.Size=UDim2.new(1,at,0,0)
end
local at=aa.NewRoundFrame(am.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=am.Parent,
AutomaticSize="Y",
ThemeTag={
ImageTransparency=an.Box and"SectionBoxBackgroundTransparency"or nil,
ImageColor3="SectionBoxBackground",
},
ImageTransparency=not an.Box and 1 or nil,
},{
aa.NewRoundFrame(am.Window.ElementConfig.UICorner-1,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="SectionBoxBorder",
},
ImageTransparency=an.Box and an.BoxBorder and 0.92 or 1,
Name="Outline",
ClipsDescendants=true,
},{
af("TextButton",{
Size=UDim2.new(1,0,0,an.Expandable and 0 or(not as and an.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not an.Expandable or as)and"Y"or nil,
Text="",
Name="Top",
},{
an.Box and af("UIPadding",{
PaddingTop=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingLeft=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingRight=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingBottom=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
})or nil,
ao,
aq,
af("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ap,
}),
af("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,an.HeaderSize+10),
},{
an.Box and af("UIPadding",{
PaddingLeft=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingRight=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingBottom=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
})or nil,
af("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,am.Tab.Gap),
VerticalAlignment="Top",
}),
}),
}),
})
an.ElementFrame=at
at.Outline.Top:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
at.Outline.Content.Position=UDim2.new(0,0,0,(at.Outline.Top.AbsoluteSize.Y/am.UIScale)+10)
if an.Opened then
an:Open(true)
else
an.Close(true)
end
end)
local au=am.ElementsModule
au.Load(an,at.Outline.Content,au.Elements,am.Window,am.WindUI,function()
if not an.Expandable then
an.Expandable=true
ap.Visible=true
UpdateTitleSize()
end
end,au,am.UIScale,am.Tab)
UpdateTitleSize()
function an.SetTitle(av,aw)
an.Title=aw
ar.Text=aw
end
function an.SetDesc(av,aw)
an.Desc=aw
if not as then
as=createTitle(aw,"Desc")
end
as.Text=aw
end
function an.Destroy(av)
for aw,ax in next,an.Elements do
ax:Destroy()
end
at:Destroy()
end
function an.Open(av,aw)
if an.Expandable then
an.Opened=true
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
)
ap.ImageLabel.Rotation=180
else
ai(at,0.33,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ai(
ap.ImageLabel,
0.2,
{Rotation=180},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
function an.Close(av,aw)
if an.Expandable then
an.Opened=false
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
)
ap.ImageLabel.Rotation=0
else
ai(at,0.26,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ai(
ap.ImageLabel,
0.2,
{Rotation=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
aa.AddSignal(at.Outline.Top.MouseButton1Click,function()
if an.Expandable then
if an.Opened then
an:Close()
else
an:Open()
end
end
end)
aa.AddSignal(at.Outline.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if an.Opened then
an:Open(true)
else
an:Close(true)
end
end)
task.defer(function()
if an.Expandable then
at.Size=
UDim2.new(at.Size.X.Scale,at.Size.X.Offset,0,at.Outline.Top.AbsoluteSize.Y/am.UIScale)
at.AutomaticSize="None"
at.Outline.Top.Size=UDim2.new(1,0,0,(not as and an.HeaderSize or 0))
at.Outline.Top.AutomaticSize=(not an.Expandable or as)and"Y"or"None"
at.Outline.Content.Visible=true
end
if an.Opened then
an:Open()
else
an:Close(true)
end
end)
return an.__type,an
end
return ak end function a.U()
local aa=a.load'd'
local af=aa.New
local ai={}
function ai.New(ak,al)
local am=af("Frame",{
Parent=al.Parent,
Size=not table.find({"Group","HStack"},al.ParentType)and UDim2.new(1,-7,0,7*(al.Columns or 1))or UDim2.new(0,7*(al.Columns or 1),0,0),
BackgroundTransparency=1,
})
return"Space",{__type="Space",ElementFrame=am}
end
return ai end function a.V()
local aa=a.load'd'
local af=aa.New
local ai={}
local function ParseAspectRatio(ak)
if type(ak)=="string"then
local al,am=ak:match"(%d+):(%d+)"
if al and am then
return tonumber(al)/tonumber(am)
end
elseif type(ak)=="number"then
return ak
end
return nil
end
function ai.New(ak,al)
local am={
__type="Image",
Image=al.Image or"",
AspectRatio=al.AspectRatio or"16:9",
Radius=al.Radius or al.Window.ElementConfig.UICorner,
}
local an=aa.Image(
am.Image,
am.Image,
am.Radius,
al.Window.Folder,
"Image",
false
)
if an and an.Parent then
an.Parent=al.Parent
an.Size=UDim2.new(1,0,0,0)
an.BackgroundTransparency=1
local ao=ParseAspectRatio(am.AspectRatio)
local ap
if ao then
ap=af("UIAspectRatioConstraint",{
Parent=an,
AspectRatio=ao,
AspectType="ScaleWithParentSize",
DominantAxis="Width"
})
end
function am.Destroy(aq)
an:Destroy()
end
end
return am.__type,am
end
return ai end function a.W()
local aa=a.load'd'
local af=aa.New
local ai={}
function ai.New(ak,al)
local am={
__type="Group",
Elements={},
ElementFrame=nil,
}
local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",
Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})
am.ElementFrame=an
local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)
local as={}
local at=0
for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end
local au=#as
if au==0 then return end
local av=1/au
local aw=ar*(au-1)
local ax=-(aw+at)
local ay=math.floor(ax/au)
local az=ax-(ay*au)
for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end
if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)
return am.__type,am
end
return ai end function a.X()
local aa=a.load'd'
local af=aa.New
local ai={}
function ai.New(ak,al)
local am={
__type="HStack",
AutoSpace=al.AutoSpace or false,
Elements={},
ElementFrame=nil,
}
local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",
Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)),
}),
})
am.ElementFrame=an
local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)
local as={}
local at=0
for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end
local au=#as
if au==0 then
return
end
local av=1/au
local aw=ar*(au-1)
local ax=-(aw+at)
local ay=math.floor(ax/au)
local az=ax-(ay*au)
for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end
if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)
if am.AutoSpace then
for ap in next,ao.Elements do
if ap~="Space"and ap~="Divider"then
local aq=am[ap]
am[ap]=function(ar,as)
if#am.Elements>0 then
am:Space()
end
return aq(ar,as)
end
end
end
end
return am.__type,am
end
return ai end function a.Y()
local aa=a.load'd'
local af=aa.New
local ai={}
function ai.New(ak,al)
local am={
__type="VStack",
Elements={},
ElementFrame=nil,
}
local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment="Center",
Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})
am.ElementFrame=an
local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
nil,
ao,
al.UIScale,
al.Tab
)
return am.__type,am
end
return ai end function a.Z()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
local af=aa(game:GetService"UserInputService")
local ai=a.load'd'
local ak=ai.New
local al={}
function al.New(am,an:ConfigType__DARKLUA_TYPE_a)
local ao={
__type="Viewport",
Object=an.Object,
Camera=an.Camera or Instance.new"Camera",
Interactive=an.Interactive or false,
Height=an.Height or 200,
Focused=an.Focused~=false,
}
local ap=false
local aq=false
local ar,as=0
local at=ai.NewRoundFrame(an.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,ao.Height),
Parent=an.Parent,
ThemeTag={
ImageColor3="ViewportBackground",
ImageTransparency="ViewportBackgroundTransparency",
},
},{
ak("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("UICorner",{
CornerRadius=UDim.new(0,an.Window.ElementConfig.UICorner),
}),
ak("ViewportFrame",{
Name="Viewport",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
CurrentCamera=ao.Camera,
Active=ao.Interactive,
},{
ao.Object,
}),
}),
})
local function IsTouchInsideViewport(au)
local av=at.CanvasGroup.Viewport.AbsolutePosition
local aw=at.CanvasGroup.Viewport.AbsoluteSize
return au.X>=av.X
and au.X<=av.X+aw.X
and au.Y>=av.Y
and au.Y<=av.Y+aw.Y
end
local au=an.WindUI.GenerateGUID()
ai.AddSignal(at.CanvasGroup.Viewport.MouseEnter,function()
if ao.Interactive then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=false
end
end)
ai.AddSignal(at.CanvasGroup.Viewport.InputEnded,function(av)
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=true
end
end)
ai.AddSignal(at.CanvasGroup.Viewport.InputBegan,function(av)
if ao.Interactive then
if
(av.UserInputType==Enum.UserInputType.MouseButton1)
or(av.UserInputType==Enum.UserInputType.Touch and not aq)
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end
an.WindUI.CurrentInput=au
ap=true
as=av.Position
end
end
end)
ai.AddSignal(af.InputEnded,function(av)
if ao.Interactive then
if
av.UserInputType==Enum.UserInputType.MouseButton1
or av.UserInputType==Enum.UserInputType.Touch
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end
an.WindUI.CurrentInput=nil
ap=false
end
end
end)
ai.AddSignal(af.InputChanged,function(av)
if ao.Interactive and ap and not aq then
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
local aw=av.Position-as
as=av.Position
local ax=ao.Object:GetPivot().Position
local ay=ao.Camera
local az=CFrame.fromAxisAngle(Vector3.new(0,1,0),-aw.X*0.02)
ay.CFrame=CFrame.new(ax)*az*CFrame.new(-ax)*ay.CFrame
local aA=CFrame.fromAxisAngle(ay.CFrame.RightVector,-aw.Y*0.02)
local aB=CFrame.new(ax)*aA*CFrame.new(-ax)*ay.CFrame
if aB.UpVector.Y>0.1 then
ay.CFrame=aB
end
end
end
end)
ai.AddSignal(at.CanvasGroup.Viewport.InputChanged,function(av)
if ao.Interactive then
if av.UserInputType==Enum.UserInputType.MouseWheel then
local aw=av.Position.Z*2
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aw
end
end
end)
ai.AddSignal(af.TouchPinch,function(av,aw,ax,ay)
if not IsTouchInsideViewport(av[1])or not IsTouchInsideViewport(av[2])then
return
end
if ao.Interactive then
if ay==Enum.UserInputState.Begin then
aq=true
ap=false
ar=(av[1]-av[2]).Magnitude
elseif ay==Enum.UserInputState.Change then
if aq then
local az=(av[1]-av[2]).Magnitude
local aA=(az-ar)*0.03
ar=az
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aA
end
elseif ay==Enum.UserInputState.End or ay==Enum.UserInputState.Cancel then
aq=false
end
end
end)
local function FocusCamera()
local av=ao.Object:IsA"BasePart"and ao.Object.Size
or select(2,ao.Object:GetBoundingBox(0))
local aw=math.max(av.X,av.Y,av.Z)
local ax=aw*2
local ay=ao.Object:GetPivot().Position
ao.Camera.CFrame=
CFrame.new(ay+Vector3.new(0,aw/2,ax),ay)
end
if ao.Focused then
FocusCamera()
end
function ao.SetObject(av,aw,ax)
if ax then
aw=aw:Clone()
end
if ao.Object then
ao.Object:Destroy()
end
ao.Object=aw
ao.Object.Parent=at.CanvasGroup.Viewport
end
function ao.SetHeight(av,aw)
at.Size=UDim2.new(1,0,0,aw)
end
function ao.Focus(av)
if ao.Object then
FocusCamera()
end
end
function ao.SetCamera(av,aw)
ao.Camera=aw
at.CanvasGroup.Viewport.CurrentCamera=aw
end
function ao.SetInteractive(av,aw)
ao.Interactive=aw
at.CanvasGroup.Viewport.Active=aw
end
ao.Main=at
return ao.__type,ao
end
return al end function a._()
return{
Elements={
Paragraph=a.load'D',
Button=a.load'E',
Toggle=a.load'H',
Slider=a.load'I',
ProgressBar=a.load'J',
Keybind=a.load'K',
Input=a.load'L',
Dropdown=a.load'O',
Code=a.load'R',
Colorpicker=a.load'S',
Section=a.load'T',
Divider=a.load'M',
Space=a.load'U',
Image=a.load'V',
Group=a.load'W',
HStack=a.load'X',
VStack=a.load'Y',
Viewport=a.load'Z',
},
Load=function(aa,af,ai,ak,al,am,an,ao,ap)
for aq,ar in next,ai do
aa[aq]=function(as,at)
at=at or{}
at.Tab=ap or aa
at.ParentType=aa.__type
at.ParentTable=aa
at.Index=#aa.Elements+1
at.GlobalIndex=#ak.AllElements+1
at.Parent=af
at.Window=ak
at.WindUI=al
at.UIScale=ao
at.ElementsModule=an local
au, av=ar:New(at)
if at.Flag and typeof(at.Flag)=="string"then
if ak.CurrentConfig then
ak.CurrentConfig:Register(at.Flag,av)
if ak.PendingConfigData and ak.PendingConfigData[at.Flag]then
local aw=ak.PendingConfigData[at.Flag]
local ax=ak.ConfigManager
if ax.Parser[aw.__type]then
task.defer(function()
local ay,az=pcall(function()
ax.Parser[aw.__type].Load(av,aw)
end)
if ay then
ak.PendingConfigData[at.Flag]=nil
else
warn(
"[ WindUI ] Failed to apply pending config for '"
..at.Flag
.."': "
..tostring(az)
)
end
end)
end
end
else
ak.PendingFlags=ak.PendingFlags or{}
ak.PendingFlags[at.Flag]=av
end
end
local aw
for ax,ay in next,av do
if typeof(ay)=="table"and ax~="ElementFrame"and ax:match"Frame$"then
aw=ay
break
end
end
if aw then
av.ElementFrame=aw.UIElements.Main
function av.SetTitle(ax,ay)
return aw.SetTitle and aw:SetTitle(ay)
end
function av.SetDesc(ax,ay)
return aw.SetDesc and aw:SetDesc(ay)
end
function av.SetImage(ax,ay,az)
return aw.SetImage and aw:SetImage(ay,az)
end
function av.SetThumbnail(ax,ay,az)
return aw.SetThumbnail and aw:SetThumbnail(ay,az)
end
function av.Highlight(ax)
aw:Highlight()
end
function av.Destroy(ax)
aw:Destroy()
table.remove(ak.AllElements,at.GlobalIndex)
table.remove(aa.Elements,at.Index)
table.remove(ap.Elements,at.Index)
aa:UpdateAllElementShapes(aa)
end
end
ak.AllElements[at.Index]=av
aa.Elements[at.Index]=av
if ap then
ap.Elements[at.Index]=av
end
if ak.NewElements then
aa:UpdateAllElementShapes(aa)
end
if am then
am(av,aa.Elements)
end
return av
end
end
function aa.UpdateAllElementShapes(aq,ar)
for as,at in next,ar.Elements do
local au
for av,aw in pairs(at)do
if typeof(aw)=="table"and av:match"Frame$"then
au=aw
break
end
end
if not au and at.UpdateShape then
au=at
end
if au then
au.Index=as
if au.UpdateShape then
au.UpdateShape(ar)
end
end
end
end
end,
}end function a.aa()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
local af=game:GetService"Players"
aa(game:GetService"UserInputService")
local ai=af.LocalPlayer:GetMouse()
local ak=a.load'd'
local al=ak.New
local am=a.load'B'.New
local an=a.load'x'.New
local ao={
Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,
OnChangeFunc=function(ao)end,
}
function ao.Init(ap,aq,ar,as)
Window=ap
WindUI=aq
ao.ToolTipParent=ar
ao.TabHighlight=as
return ao
end
function ao.New(ap,aq)
local ar={
__type="Tab",
Title=ap.Title or"Tab",
Desc=ap.Desc,
Icon=ap.Icon,
IconColor=ap.IconColor,
IconShape=ap.IconShape,
IconThemed=ap.IconThemed,
Locked=ap.Locked,
ShowTabTitle=ap.ShowTabTitle,
TabTitleAlign=ap.TabTitleAlign or"Left",
CustomEmptyPage=(ap.CustomEmptyPage and next(ap.CustomEmptyPage)~=nil)and ap.CustomEmptyPage
or{Icon="lucide:frown",IconSize=48,Title="This tab is Empty",Desc=nil},
Border=ap.Border,
Glass=(ap.Glass~=false),
Selected=false,
Index=nil,
Parent=ap.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),
Gap=Window.NewElements and 1 or 6,
TabPaddingX=4+(Window.UIPadding/2),
TabPaddingY=3+(Window.UIPadding/2),
TitlePaddingY=0,
}
if ar.IconShape then
ar.TabPaddingX=2+(Window.UIPadding/4)
ar.TabPaddingY=2+(Window.UIPadding/4)
ar.TitlePaddingY=2+(Window.UIPadding/4)
end
ao.TabCount=ao.TabCount+1
local as=ao.TabCount
ar.Index=as
ar.UIElements.Main=ak.NewRoundFrame(ar.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=ap.Parent,
ThemeTag={
ImageColor3="TabBackground",
},
ImageTransparency=1,
},{
ak.NewRoundFrame(ar.Glass and(ar.UICorner+0.5)or(ar.UICorner-1),"Glass-1.4",{
Size=ar.Glass and UDim2.new(1,3,1,3)or UDim2.new(1,1,1,1),
ThemeTag={
ImageColor3="TabBorder",
ImageTransparency=nil,
},
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=1,
Name="Outline",
},{
}),
ak.NewRoundFrame(ar.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,2+(Window.UIPadding/2)),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="TabTitle",
},
TextTransparency=not ar.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
},{
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TitlePaddingY),
PaddingBottom=UDim.new(0,ar.TitlePaddingY),
}),
}),
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TabPaddingY),
PaddingLeft=UDim.new(0,ar.TabPaddingX),
PaddingRight=UDim.new(0,ar.TabPaddingX),
PaddingBottom=UDim.new(0,ar.TabPaddingY),
}),
}),
},true)
local at=0
local au
local av
if ar.Icon then
au=ak.Image(
ar.Icon,
ar.Icon..":"..ar.Title,
0,
Window.Folder,
ar.__type,
ar.IconColor and false or true,
ar.IconThemed,
"TabIcon"
)
au.Size=UDim2.new(0,16,0,16)
if ar.IconColor then
au.ImageLabel.ImageColor3=ar.IconColor
end
if not ar.IconShape then
au.Parent=ar.UIElements.Main.Frame
ar.UIElements.Icon=au
au.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-18-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
elseif ar.IconColor then
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Squircle",
{
Size=UDim2.new(0,26,0,26),
ImageColor3=ar.IconColor,
Parent=ar.UIElements.Main.Frame,
},
{
au,
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Glass-1.4",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0,
Name="Outline",
},
{
}
),
}
)
au.AnchorPoint=Vector2.new(0.5,0.5)
au.Position=UDim2.new(0.5,0,0.5,0)
au.ImageLabel.ImageTransparency=0
au.ImageLabel.ImageColor3=ak.GetTextColorForHSB(ar.IconColor,0.68)
at=-28-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
end
av=
ak.Image(ar.Icon,ar.Icon..":"..ar.Title,0,Window.Folder,ar.__type,true,ar.IconThemed)
av.Size=UDim2.new(0,16,0,16)
av.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-30
end
if ar.Glass then
ar.UIElements.Main:SetAttribute("WALGNative",true)
if ak.LGApply then pcall(ak.LGApply,ar.UIElements.Main,{rad=ar.UICorner,tone="tab"})end
task.defer(function()pcall(function()ao.WARim(ar,ar.Selected==true)end)end)
end
ar.UIElements.ContainerFrame=al("ScrollingFrame",{
Size=UDim2.new(1,0,1,ar.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
},{
al("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,ar.Gap),
HorizontalAlignment="Center",
}),
})
ar.UIElements.ContainerFrameCanvas=al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
ar.UIElements.ContainerFrame,
al("Frame",{
Size=UDim2.new(1,-14,1,-14),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Name="ScrollSliderHolder",
}),
al("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=ar.ShowTabTitle or false,
Name="TabTitle",
},{
av,
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.SemiBold),
RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=ar.TabTitleAlign,
}),
}),
al("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=ar.ShowTabTitle or false,
}),
})
ao.Containers[as]=ar.UIElements.ContainerFrameCanvas
ao.Tabs[as]=ar
ar.ContainerFrame=ar.UIElements.ContainerFrameCanvas
ak.AddSignal(ar.UIElements.Main.MouseButton1Click,function()
if not ar.Locked then
ao:SelectTab(as)
end
end)
if Window.ScrollBarEnabled then
an(
ar.UIElements.ContainerFrame,
ar.UIElements.ContainerFrameCanvas.ScrollSliderHolder,
Window,
4,
WindUI
)
end
local aw
local ax
local ay
local az=false
if ar.Desc then
ak.AddSignal(ar.UIElements.Main.InputBegan,function()
az=true
ax=task.spawn(function()
task.wait(0.35)
if az and not aw then
aw=am(ar.Desc,ao.ToolTipParent,true)
aw.Container.AnchorPoint=Vector2.new(0.5,0.5)
local function updatePosition()
if aw then
aw.Container.Position=UDim2.new(0,ai.X,0,ai.Y-4)
end
end
updatePosition()
ay=ai.Move:Connect(updatePosition)
aw:Open()
end
end)
end)
end
ak.AddSignal(ar.UIElements.Main.MouseEnter,function()
if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBackgroundHoverTransparency",
ImageColor3="TabBackgroundHover",
},0.1)
if ar.Glass and not ar.Selected and ak.LGHov then
pcall(ak.LGHov,ar.UIElements.Main,true)
end
end
end)
ak.AddSignal(ar.UIElements.Main.InputEnded,function()
if ar.Desc then
az=false
if ax then
task.cancel(ax)
ax=nil
end
if ay then
ay:Disconnect()
ay=nil
end
if aw then
aw:Close()
aw=nil
end
end
if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
if ar.Glass then ao.WARim(ar,ar.Selected)end
end
end)
function ar.ScrollToTheElement(aA,aB)
ar.UIElements.ContainerFrame.ScrollingEnabled=false
ak.Tween(ar.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,
ar.Elements[aB].ElementFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.spawn(function()
task.wait(0.48)
if ar.Elements[aB].Highlight then
ar.Elements[aB]:Highlight()
end
ar.UIElements.ContainerFrame.ScrollingEnabled=true
end)
return ar
end
local aA=a.load'_'
aA.Load(
ar,
ar.UIElements.ContainerFrame,
aA.Elements,
Window,
WindUI,
nil,
aA,
aq,
ar
)
function ar.LockAll(aB)
for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Lock then
d:Lock()
end
end
end
function ar.UnlockAll(aB)
for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Unlock then
d:Unlock()
end
end
end
function ar.GetLocked(aB)
local b={}
for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==true then
table.insert(b,f)
end
end
return b
end
function ar.GetUnlocked(aB)
local b={}
for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==false then
table.insert(b,f)
end
end
return b
end
function ar.Select(aB)
return ao:SelectTab(ar.Index)
end
task.spawn(function()
local aB
if ar.CustomEmptyPage.Icon then
aB=
ak.Image(ar.CustomEmptyPage.Icon,ar.CustomEmptyPage.Icon,0,"Temp","EmptyPage",true)
aB.Size=
UDim2.fromOffset(ar.CustomEmptyPage.IconSize or 48,ar.CustomEmptyPage.IconSize or 48)
end
local b=al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
Parent=ar.UIElements.ContainerFrame,
},{
al("UIListLayout",{
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
VerticalAlignment="Center",
HorizontalAlignment="Center",
FillDirection="Vertical",
}),
aB,
ar.CustomEmptyPage.Title and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
TextTransparency=0.5,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
})or nil,
ar.CustomEmptyPage.Desc and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Desc,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.65,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
})or nil,
})
local d
d=ak.AddSignal(ar.UIElements.ContainerFrame.ChildAdded,function()
b.Visible=false
d:Disconnect()
end)
end)
return ar
end
function ao.OnChange(ap,aq)
ao.OnChangeFunc=aq
end
function ao.WARim(t,active)
local main=t.UIElements.Main
if t.Glass then
for _,n in ipairs({"WAGfxSpec","WAGfxRefr"})do
local f=main:FindFirstChild(n)
if f then f.Visible=false end
end
pcall(ak.LGSel,main,active==true)
elseif t.Border then
ak.SetThemeTag(main.Outline,{ImageTransparency=active and"TabBorderTransparencyActive"or"TabBorderTransparency"},0.15)
end
end
function ao.SelectTab(ap,aq)
if not ao.Tabs[aq].Locked then
local WAprev=ao.SelectedTab
ao.SelectedTab=aq
for ar,as in next,ao.Tabs do
if not as.Locked then
ak.SetThemeTag(as.UIElements.Main,{
ImageTransparency="TabBorderTransparency",
},0.15)
ao.WARim(as,false)
ak.SetThemeTag(as.UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparency",
},0.15)
if as.UIElements.Icon and not as.IconColor then
ak.SetThemeTag(as.UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparency",
},0.15)
end
as.Selected=false
end
end
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main,{
ImageColor3="TabBackgroundActive",
ImageTransparency="TabBackgroundActiveTransparency",
},0.15)
ao.WARim(ao.Tabs[aq],true)
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparencyActive",
},0.15)
if ao.Tabs[aq].UIElements.Icon and not ao.Tabs[aq].IconColor then
ak.SetThemeTag(ao.Tabs[aq].UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparencyActive",
},0.15)
end
ao.Tabs[aq].Selected=true
task.spawn(function()
for ar,as in next,ao.Containers do
as.AnchorPoint=Vector2.new(0,0.05)
as.Visible=false
end
ao.Containers[aq].Visible=true
local useStackIn=ak.WAStackIn and ak.WAOn and ak.WAOn("WATabStack")
if ak._WALGOn and ak.WALGHandle and not useStackIn then
 task.defer(function()
  task.wait(0.08)
  local container=ao.Containers[aq]
  if not container or not container.Parent or not container.Visible then return end
  local n=0
  for _,d in ipairs(container:GetDescendants())do
   if not container.Parent or not container.Visible then break end
   pcall(ak.WALGHandle,d,ak._WALGDrop)
   n=n+1
   if n%120==0 then task.wait() end
  end
 end)
end
if useStackIn then pcall(ak.WAStackIn,ao.Containers[aq])end
if ak.WAOn and ak.WAOn("WATab")and pcall(ak.WASelectTab,ao.Containers[aq],ao.Tabs[aq])then
else
local ar=game:GetService"TweenService"
local as=TweenInfo.new(0.15,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
local at=ar:Create(ao.Containers[aq],as,{
AnchorPoint=Vector2.new(0,0),
})
at:Play()
end
end)
ao.OnChangeFunc(aq)
end
end
return ao end function a.ab()
local aa={}
local af=a.load'd'
local ai=af.New
local ak=af.Tween
local al=a.load'aa'
function aa.New(am,an,ao,ap,aq)
local ar={
Title=am.Title or"Section",
Icon=am.Icon,
IconThemed=am.IconThemed,
Opened=am.Opened or false,
HeaderSize=42,
IconSize=18,
Expandable=false,
}
local as
if ar.Icon then
as=af.Image(
ar.Icon,
ar.Icon,
0,
ao,
"Section",
true,
ar.IconThemed,
"TabSectionIcon"
)
as.Size=UDim2.new(0,ar.IconSize,0,ar.IconSize)
as.ImageLabel.ImageTransparency=.25
end
local at=ai("Frame",{
Size=UDim2.new(0,ar.IconSize,0,ar.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ai("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=af.Icon"chevron-down"[1],
ImageRectSize=af.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=af.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})
local au=ai("Frame",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Parent=an,
ClipsDescendants=true,
},{
ai("TextButton",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
as,
ai("TextLabel",{
Text=ar.Title,
TextXAlignment="Left",
Size=UDim2.new(
1,
as and(-ar.IconSize-10)*2
or(-ar.IconSize-10),
1,
0
),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=.7,
TextWrapped=true
}),
ai("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10)
}),
at,
ai("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
})
}),
ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,ar.HeaderSize)
},{
ai("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.Gap),
VerticalAlignment="Bottom",
}),
})
})
function ar.Tab(av,aw)
if not ar.Expandable then
ar.Expandable=true
at.Visible=true
end
aw.Parent=au.Content
return al.New(aw,ap)
end
function ar.Open(av)
if ar.Expandable then
ar.Opened=true
ak(au,0.33,{
Size=UDim2.new(1,0,0,ar.HeaderSize+(au.Content.AbsoluteSize.Y/ap))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(at.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ar.Close(av)
if ar.Expandable then
ar.Opened=false
ak(au,0.26,{
Size=UDim2.new(1,0,0,ar.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(at.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
af.AddSignal(au.TextButton.MouseButton1Click,function()
if ar.Expandable then
if ar.Opened then
ar:Close()
else
ar:Open()
end
end
end)
af.AddSignal(au.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ar.Opened then
ar:Open()
end
end)
if ar.Opened then
task.spawn(function()
task.wait()
ar:Open()
end)
end
return ar
end
return aa end function a.ac()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
}end function a.ad()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
aa(game:GetService"UserInputService")
local af={
Margin=8,
Padding=9,
}
local ai=a.load'd'
local ak=ai.New
local al=ai.Tween
function af.new(am,an,ao,aopt)
local ap={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,
Icons=a.load'ac',
}
if aopt then ap.Width=aopt.Width or 280 ap.MaxHeight=aopt.MaxHeight or 280 end
local aq=ak("TextBox",{
Text="",
PlaceholderText="Search...",
ThemeTag={
PlaceholderColor3="Placeholder",
TextColor3="Text",
},
Size=UDim2.new(1,-((ap.IconSize*2)+(ap.Padding*2)),0,0),
AutomaticSize="Y",
ClipsDescendants=true,
ClearTextOnFocus=false,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Regular),
TextSize=18,
})
local ar=ak("ImageLabel",{
Image=ai.Icon"x"[1],
ImageRectSize=ai.Icon"x"[2].ImageRectSize,
ImageRectOffset=ai.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
},{
ak("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
Active=true,
ZIndex=999999999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
local as=ak("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding),
}),
})
local at=ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="WindowSearchBarBackground",
},
ImageTransparency=0,
},{
ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Frame",
},{
ak("Frame",{
Name="WAHeader",
Visible=not aopt,
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{
ak("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("ImageLabel",{
Image=ai.Icon"search"[1],
ImageRectSize=ai.Icon"search"[2].ImageRectSize,
ImageRectOffset=ai.Icon"search"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
aq,
ar,
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ak("UIPadding",{
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
}),
}),
}),
ak("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
as,
ak("UISizeConstraint",{
MaxSize=Vector2.new(ap.Width,ap.MaxHeight),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})
local au=ak("Frame",{
Size=UDim2.new(0,ap.Width,0,0),
AutomaticSize="Y",
Parent=an,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,
ZIndex=99999999,
},{
ak("UIScale",{
Scale=0.9,
}),
at,
})
if aopt then
au.AnchorPoint=Vector2.new(0,0)
au.Position=aopt.Position
au.Size=UDim2.new(0,ap.Width,0,0)
local rim=ai.NewRoundFrame(ap.Radius,"Glass-1.4",{Size=UDim2.new(1,0,1,0),ImageTransparency=0.7,Name="WAFlyRim",ThemeTag={ImageColor3="Outline"}})
rim.Parent=at
end
local function CreateSearchTab(av,aw,ax,ay,az,aA)
local aB=ak("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=ay or nil,
},{
ai.NewRoundFrame(ap.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ai.NewRoundFrame(ap.Radius-11,"Glass-1",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Outline",
},{
ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding-2),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding-2),
}),
ak("ImageLabel",{
Image=ai.Icon(ax)[1],
ImageRectSize=ai.Icon(ax)[2].ImageRectSize,
ImageRectOffset=ai.Icon(ax)[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
ak("Frame",{
Size=UDim2.new(1,-ap.IconSize-ap.Padding,0,0),
BackgroundTransparency=1,
},{
ak("TextLabel",{
Text=av,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ak("TextLabel",{
Text=aw or"",
Visible=aw and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ak("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ak("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-ap.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=az,
},{
ai.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ak("Frame",{
Size=UDim2.new(1,-ap.Padding-2,0,0),
Position=UDim2.new(0,ap.Padding+2,0,0),
BackgroundTransparency=1,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})
aB.Main.Size=UDim2.new(
1,
0,
0,
aB.Main.Outline.Frame.Desc.Visible
and(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y+6+aB.Main.Outline.Frame.Desc.TextBounds.Y)
or(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y)
)
ai.AddSignal(aB.Main.MouseEnter,function()
al(aB.Main,0.04,{ImageTransparency=0.95}):Play()
end)
ai.AddSignal(aB.Main.InputEnded,function()
al(aB.Main,0.08,{ImageTransparency=1}):Play()
end)
ai.AddSignal(aB.Main.MouseButton1Click,function()
if aA then
aA()
end
end)
return aB
end
local function ContainsText(av,aw)
if not aw or aw==""then
return false
end
if not av or av==""then
return false
end
local ax=string.lower(av)
local ay=string.lower(aw)
return string.find(ax,ay,1,true)~=nil
end
local function Search(av)
if not av or av==""then
return{}
end
local aw={}
for ax,ay in next,am.Tabs do
local az=ContainsText(ay.Title or"",av)
local aA={}
for aB,b in next,ay.Elements do
if b.__type~="Section"then
local d=ContainsText(b.Title or"",av)
local f=ContainsText(b.Desc or"",av)
if d or f then
aA[aB]={
Title=b.Title,
Desc=b.Desc,
Original=b,
__type=b.__type,
Index=aB,
}
end
end
end
if az or next(aA)~=nil then
aw[ax]={
Tab=ay,
Title=ay.Title,
Icon=ay.Icon,
Elements=aA,
}
end
end
return aw
end
ai.AddSignal(as.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
al(as,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(
as.UIListLayout.AbsoluteContentSize.Y+(ap.Padding*2),
0,
ap.MaxHeight
)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)
function ap.Open(av)
task.spawn(function()
at.Frame.Visible=true
au.Visible=(not aopt)or(aopt.Box~=nil and aopt.Box.Text~="")
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end
function ap.Close(av,aw)
task.spawn(function()
ao()
at.Frame.Visible=false
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.12)
au.Visible=false
if aw then
au:Destroy()
end
end)
end
ai.AddSignal(ar.TextButton.MouseButton1Click,function()
ap:Close(true)
end)
ap:Open()
function ap.Search(av,aw)
aw=aw or""
if aopt then au.Visible=(aw~="") end
local ax=Search(aw)
as.Visible=true
at.Frame.Results.Frame.Visible=true
for ay,az in next,as:GetChildren()do
if az.ClassName~="UIListLayout"and az.ClassName~="UIPadding"then
az:Destroy()
end
end
if ax and next(ax)~=nil then
for ay,az in next,ax do
local aA=ap.Icons.Tab
local aB=CreateSearchTab(az.Title,nil,aA,as,true,function()
ap:Close()
am:SelectTab(ay)
end)
if az.Elements and next(az.Elements)~=nil then
for b,d in next,az.Elements do
local f=ap.Icons[d.__type]
CreateSearchTab(
d.Title,
d.Desc,
f,
aB:FindFirstChild"ParentContainer"and aB.ParentContainer.Frame
or nil,
false,
function()
ap:Close()
am:SelectTab(ay)
if az.Tab.ScrollToTheElement then
az.Tab:ScrollToTheElement(d.Index)
end
end
)
end
end
end
elseif aw~=""then
ak("TextLabel",{
Size=UDim2.new(1,0,0,70),
Text="No results found",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Parent=as,
Name="NotFound",
})
else
as.Visible=false
at.Frame.Results.Frame.Visible=false
end
end
ai.AddSignal(aq:GetPropertyChangedSignal"Text",function()
ap:Search(aq.Text)
end)
if aopt and aopt.Box then
ai.AddSignal(aopt.Box:GetPropertyChangedSignal"Text",function()
ap:Search(aopt.Box.Text)
end)
end
return ap
end
return af end function a.ae()
local aa=(cloneref or clonereference or function(aa)
return aa
end)
local af=aa(game:GetService"UserInputService")
local ai=aa(game:GetService"RunService")
local ak=aa(game:GetService"Players")
local al=workspace.CurrentCamera
local am=a.load't'
local an=a.load'd'
local ao=an.New
local ap=an.Tween
local aq=a.load'w'.New
local ar=a.load'm'.New
local as=a.load'x'.New
local at=a.load'y'
local au=a.load'z'
return function(av)
local aw={
Title=av.Title or"UI Library",
Author=av.Author,
Icon=av.Icon,
IconSize=av.IconSize or 22,
IconThemed=av.IconThemed,
IconRadius=av.IconRadius or 0,
Folder=av.Folder,
Resizable=av.Resizable~=false,
Background=av.Background,
BackgroundImageTransparency=av.BackgroundImageTransparency or 0,
ShadowTransparency=av.ShadowTransparency or 0.6,
User=av.User or{},
Footer=av.Footer or{},
Topbar=av.Topbar or{Height=52,ButtonsType="Default"},
Size=av.Size,
MinSize=av.MinSize or Vector2.new(560,350),
MaxSize=av.MaxSize or Vector2.new(850,560),
TopBarButtonIconSize=av.TopBarButtonIconSize,
ToggleKey=av.ToggleKey,
ElementsRadius=av.ElementsRadius,
Radius=av.Radius or 16,
Transparent=av.Transparent or false,
HideSearchBar=av.HideSearchBar~=false,
ScrollBarEnabled=av.ScrollBarEnabled or false,
SideBarWidth=av.SideBarWidth or 200,
Acrylic=av.Acrylic or false,
NewElements=av.NewElements or false,
IgnoreAlerts=av.IgnoreAlerts or false,
HidePanelBackground=av.HidePanelBackground or false,
AutoScale=av.AutoScale~=false,
OpenButton=av.OpenButton,
DragFrameSize=160,
Position=UDim2.new(0.5,0,0.5,0),
UICorner=16,
UIPadding=14,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=av.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=av.Resizable~=false,
IsOpenButtonEnabled=true,
CurrentConfig=nil,
ConfigManager=nil,
AcrylicPaint=nil,
CurrentTab=nil,
TabModule=nil,
OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,
IsPC=false,
Gap=5,
TopBarButtons={},
AllElements={},
ElementConfig={},
PendingFlags={},
IsToggleDragging=false,
}
aw.UICorner=aw.Radius
aw.TopBarButtonIconSize=aw.TopBarButtonIconSize or(aw.Topbar.ButtonsType=="Mac"and 11 or 16)
aw.ElementConfig={
UIPadding=(aw.NewElements and 10 or 13),
UICorner=aw.ElementsRadius or(aw.NewElements and 23 or 16),
}
local ax=aw.Size or UDim2.new(0,580,0,460)
aw.Size=UDim2.new(
ax.X.Scale,
math.clamp(ax.X.Offset,aw.MinSize.X,aw.MaxSize.X),
ax.Y.Scale,
math.clamp(ax.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)
if aw.Topbar=={}then
aw.Topbar={Height=52,ButtonsType="Default"}
end
if not ai:IsStudio()and aw.Folder and writefile then
if not isfolder("WindUI/"..aw.Folder)then
makefolder("WindUI/"..aw.Folder)
end
if not isfolder("WindUI/"..aw.Folder.."/assets")then
makefolder("WindUI/"..aw.Folder.."/assets")
end
if not isfolder(aw.Folder)then
makefolder(aw.Folder)
end
if not isfolder(aw.Folder.."/assets")then
makefolder(aw.Folder.."/assets")
end
end
local ay=ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
})
if aw.Folder then
aw.ConfigManager=au:Init(aw)
end
if aw.Acrylic then local
az=am.AcrylicPaint{UseAcrylic=aw.Acrylic}
aw.AcrylicPaint=az
end
local az=ao("Frame",{
Size=UDim2.new(0,32,0,32),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=99,
Active=true,
},{
ao("ImageLabel",{
Size=UDim2.new(0,96,0,96),
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
Position=UDim2.new(0.5,-16,0.5,-16),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local aA=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
ao("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=an.Icon"expand"[1],
ImageRectOffset=an.Icon"expand"[2].ImageRectPosition,
ImageRectSize=an.Icon"expand"[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local aB=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})
aw.UIElements.SideBar=ao("ScrollingFrame",{
Size=UDim2.new(
1,
aw.ScrollBarEnabled and-3-(aw.UIPadding/2)or 0,
1,
not aw.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
ao("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
ao("UIPadding",{
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
ao("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,aw.Gap),
}),
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
})
aw.UIElements.SideBarContainer=ao("Frame",{
Size=UDim2.new(
0,
aw.SideBarWidth,
1,
aw.User.Enabled and-aw.Topbar.Height-42-(aw.UIPadding*2)or-aw.Topbar.Height
),
Position=UDim2.new(0,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
Visible=true,
},{
ao("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not aw.HideSearchBar and-45-aw.UIPadding or-aw.UIPadding/2),
Position=UDim2.new(0,0,1,-aw.UIPadding/2),
AnchorPoint=Vector2.new(0,1),
}),
aw.UIElements.SideBar,
})
if aw.ScrollBarEnabled then
as(
aw.UIElements.SideBar,
aw.UIElements.SideBarContainer.Content,
aw,
3,
av.WindUI
)
end
aw.UIElements.MainBar=ao("Frame",{
Size=UDim2.new(1,-aw.UIElements.SideBarContainer.AbsoluteSize.X,1,-aw.Topbar.Height),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="PanelBackground",
ImageTransparency="PanelBackgroundTransparency",
},
ZIndex=3,
Name="Background",
Visible=not aw.HidePanelBackground,
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
})
local b=ao("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",
},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})
if af.TouchEnabled and not af.KeyboardEnabled then
aw.IsPC=false
elseif af.KeyboardEnabled then
aw.IsPC=true
else
aw.IsPC=nil
end
local d
if aw.User then
local function GetUserThumb()local
f=ak:GetUserThumbnailAsync(
aw.User.Anonymous and 1 or ak.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return f
end
d=ao("TextButton",{
Size=UDim2.new(
0,
aw.UIElements.SideBarContainer.AbsoluteSize.X-(aw.UIPadding/2),
0,
42+aw.UIPadding
),
Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2)),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=aw.User.Enabled or false,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
ao("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="UserIcon",
},{
ao("ImageLabel",{
Image=GetUserThumb(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.93,
},{
ao("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ao("TextLabel",{
Text=aw.User.Anonymous and"Anonymous"or ak.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
ao("TextLabel",{
Text=aw.User.Anonymous and"anonymous"or ak.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
ao("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
}),
}),
})
function aw.User.Enable(f)
aw.User.Enabled=true
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height-42-(aw.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=true
end
function aw.User.Disable(f)
aw.User.Enabled=false
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=false
end
function aw.User.SetAnonymous(f,g)
if g~=false then
g=true
end
aw.User.Anonymous=g
d.UserIcon.ImageLabel.Image=GetUserThumb()
d.UserIcon.Frame.DisplayName.Text=g and"Anonymous"or ak.LocalPlayer.DisplayName
d.UserIcon.Frame.UserName.Text=g and"anonymous"or ak.LocalPlayer.Name
end
if aw.User.Enabled then
aw.User:Enable()
else
aw.User:Disable()
end
if aw.User.Callback then
an.AddSignal(d.MouseButton1Click,function()
aw.User.Callback()
end)
an.AddSignal(d.MouseEnter,function()
ap(d.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ap(d.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
an.AddSignal(d.InputEnded,function()
ap(d.UserIcon,0.04,{ImageTransparency=1}):Play()
ap(d.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end
local f
local g
local h=false
local i
local l=typeof(aw.Background)=="string"and string.match(aw.Background,"^video:(.+)")or nil
local m=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^https?://.+")
or nil
local p=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^rbxassetid://%d+")
or nil
local function GetImageExtension(r)
if not r or typeof(r)~="string"then
return".png"
end
local u=r:match"^([^?#]+)"or r
local v=u:match"%.(%w+)$"
if v then
v=v:lower()
if v=="jpg"or v=="jpeg"or v=="png"or v=="webp"then
return"."..v
end
end
return".png"
end
if typeof(aw.Background)=="string"and l then
h=true
if string.find(l,"http")then
local r=(aw.Folder or"Temp").."/assets/."..an.SanitizeFilename(l)..".webm"
if not isfile(r)then
local u,v=pcall(function()
local u=game.HttpGet and game:HttpGet(l)
or an.Request{
Url=l,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body
writefile(r,u)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to download video: "..tostring(v))
end
end
local u,v=pcall(function()
return getcustomasset(r)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to load custom asset: "..tostring(v))
end
warn"[ WindUI.Window.Background ] VideoFrame may not work with custom video"
l=v
end
i=ao("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=l,
Looped=true,
Volume=0,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
i:Play()
elseif m then
local r=(aw.Folder or"Temp")
.."/assets/."
..an.SanitizeFilename(m)
..GetImageExtension(m)
if isfile and not isfile(r)then
local u,v=pcall(function()
local u=game.HttpGet and game:HttpGet(m)
or an.Request{
Url=m,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body
writefile(r,u)
end)
if not u then
warn("[ Window.Background ] Failed to download image: "..tostring(v))
end
end
local u,v=pcall(function()
return getcustomasset(r)
end)
if not u then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(v))
end
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=v,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif p then
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=p,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif aw.Background then
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=typeof(aw.Background)=="string"and aw.Background or"",
ImageTransparency=1,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
end
local r=an.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
ao("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})
function createAuthor(u)
return ao("TextLabel",{
Text=u,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=aw.UIElements.Main and aw.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="WindowTopbarAuthor",
},
Name="Author",
})
end
local u
local v
if aw.Author then
u=createAuthor(aw.Author)
end
local x=ao("TextLabel",{
Text=aw.Title,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="WindowTopbarTitle",
},
})
aw.UIElements.Main=ao("Frame",{
Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
Position=aw.Position,
BackgroundTransparency=1,
Parent=av.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
},{
av.WindUI.UIScaleObj,
aw.AcrylicPaint and aw.AcrylicPaint.Frame or nil,
b,
an.NewRoundFrame(aw.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="WindowBackground",
},
},{
i,
r,
az,
}),
ay,
aA,
aB,
ao("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",
Visible=false,
ZIndex=97,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
aw.UIElements.SideBarContainer,
aw.UIElements.MainBar,
d,
g,
ao("Frame",{
Size=UDim2.new(1,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
f,
ao("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Name="Title",
Size=UDim2.new(0,0,1,0),
LayoutOrder=2,
},{
ao("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
}),
x,
u,
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
ao("CanvasGroup",{
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Center",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
AutomaticSize="Y",
Visible=false,
},{
ao("ScrollingFrame",{
Name="Holder",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),
},{
ao("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,aw.UIPadding/2),
}),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0,0.5,0),
AnchorPoint=Vector2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0.5),
Name="Right",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.Topbar.ButtonsType=="Default"and 9 or 0),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,aw.UIPadding),
PaddingLeft=UDim.new(
0,
aw.Topbar.ButtonsType=="Default"and aw.UIPadding or aw.UIPadding-2
),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,aw.UIPadding),
}),
}),
}),
})
an.AddSignal(aw.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
local z=0
local A=aw.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
/av.WindUI.UIScale
z=aw.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X/av.WindUI.UIScale
if aw.Topbar.ButtonsType~="Default"then
z=z+A+aw.UIPadding-4
end
aw.UIElements.Main.Main.Topbar.Center.Position=
UDim2.new(0,z+(aw.UIPadding/av.WindUI.UIScale),0.5,0)
aw.UIElements.Main.Main.Topbar.Center.Size=UDim2.new(
1,
-z
-(aw.UIPadding/av.WindUI.UIScale)
-(aw.Topbar.ButtonsType=="Default"and A+aw.UIPadding or 0),
1,
0
)
end)
if aw.Topbar.ButtonsType~="Default"then
an.AddSignal(aw.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
aw.UIElements.Main.Main.Topbar.Left.Position=UDim2.new(
0,
(aw.UIElements.Main.Main.Topbar.Right.AbsoluteSize.X/av.WindUI.UIScale)+aw.UIPadding-4,
0,
0
)
end)
end
function aw.CreateTopbarButton(z,A,B,C,F,G,H,J)
local L=an.Image(
B,
B,
0,
aw.Folder,
"WindowTopbarIcon",
aw.Topbar.ButtonsType=="Default"and true or false,
G,
"WindowTopbarButtonIcon"
)
L.Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,J or aw.TopBarButtonIconSize,0,J or aw.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
L.AnchorPoint=Vector2.new(0.5,0.5)
L.Position=UDim2.new(0.5,0,0.5,0)
L.ImageLabel.ImageTransparency=aw.Topbar.ButtonsType=="Default"and 0 or 1
if aw.Topbar.ButtonsType~="Default"then
L.ImageLabel.ImageColor3=an.GetTextColorForHSB(H)
end
local M=an.NewRoundFrame(
aw.Topbar.ButtonsType=="Default"and aw.UICorner-(aw.UIPadding/2)or 999,
"Squircle",
{
Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=F or 999,
ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=aw.Topbar.ButtonsType~="Default"and(H or Color3.fromHex"#ff3030")or nil,
ThemeTag=aw.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=aw.Topbar.ButtonsType=="Default"and 1 or 0,
},
{
L,
ao("UIScale",{
Scale=1,
}),
},
true
)
local N=ao("Frame",{
Size=aw.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Right,
LayoutOrder=F or 999,
},{
M,
})
aw.TopBarButtons[100-F]={
Name=A,
Object=N,
}
an.AddSignal(M.MouseButton1Click,function()
if C then
C()
end
end)
an.AddSignal(M.MouseEnter,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.15,{ImageTransparency=0.93}):Play()
else
ap(
L.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(L,0.1,{
Size=UDim2.new(
0,
J or aw.TopBarButtonIconSize,
0,
J or aw.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)
an.AddSignal(M.MouseButton1Down,function()
ap(M.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
an.AddSignal(M.MouseLeave,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.1,{ImageTransparency=1}):Play()
else
ap(
L.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(
L,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)
an.AddSignal(M.InputEnded,function()
ap(M.UIScale,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)
return M
end
function aw.Topbar.Button(z,A:{
Name:string,
Icon:string,
Callback:any,
LayoutOrder:number,
IconThemed:boolean,
Color:Color3,
IconSize:number,
})
return aw:CreateTopbarButton(
A.Name,
A.Icon,
A.Callback,
A.LayoutOrder or 0,
A.IconThemed,
A.Color,
A.IconSize
)
end
local z=an.Drag(
aw.UIElements.Main,
{aw.UIElements.Main.Main.Topbar,r.Frame},
function(z,A)
if not aw.Closed then
if z and A==r.Frame then
ap(r,0.1,{ImageTransparency=0.35}):Play()
else
ap(r,0.2,{ImageTransparency=0.8}):Play()
end
aw.Position=aw.UIElements.Main.Position
aw.Dragging=z
end
end
)
if not h and aw.Background and typeof(aw.Background)=="table"then
local A=ao"UIGradient"
for B,C in next,aw.Background do
A[B]=C
end
aw.UIElements.BackgroundGradient=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=aw.UIElements.Main.Background,
ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},{
A,
})
end
aw.OpenButtonMain=a.load'A'.New(aw)
task.spawn(function()
if aw.Icon then
local A=ao("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Left,
})
v=an.Image(
aw.Icon,
aw.Title,
aw.IconRadius,
aw.Folder,
"Window",
true,
aw.IconThemed,
"WindowTopbarIcon"
)
v.Parent=A
v.Size=UDim2.new(0,aw.IconSize,0,aw.IconSize)
v.Position=UDim2.new(0.5,0,0.5,0)
v.AnchorPoint=Vector2.new(0.5,0.5)
aw.OpenButtonMain:SetIcon(aw.Icon)
else
aw.OpenButtonMain:SetIcon(aw.Icon)
end
end)
function aw.SetToggleKey(A,B)
aw.ToggleKey=B
end
function aw.SetTitle(A,B)
aw.Title=B
x.Text=B
end
function aw.SetAuthor(A,B)
aw.Author=B
if not u then
u=createAuthor(aw.Author)
end
u.Text=B
end
function aw.SetSize(A,B)
if typeof(B)=="UDim2"then
aw.Size=B
ap(aw.UIElements.Main,0.08,{Size=B},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function aw.SetBackgroundImage(A,B)
aw.UIElements.Main.Background.ImageLabel.Image=B
end
function aw.SetBackgroundImageTransparency(A,B)
if i and i:IsA"ImageLabel"then
i.ImageTransparency=math.floor(B*10+0.5)/10
end
aw.BackgroundImageTransparency=math.floor(B*10+0.5)/10
end
function aw.SetBackgroundTransparency(A,B)
local C=math.floor(tonumber(B)*10+0.5)/10
av.WindUI.TransparencyValue=C
aw:ToggleTransparency(C>0)
end
local A
local B
an.Icon"minimize"
an.Icon"maximize"
aw:CreateTopbarButton(
"Fullscreen",
aw.Topbar.ButtonsType=="Mac"and"rbxassetid://127426072704909"or"maximize",
function()
aw:ToggleFullscreen()
end,
(aw.Topbar.ButtonsType=="Default"and 998 or 999),
true,
Color3.fromHex"#8E94A6",
aw.Topbar.ButtonsType=="Mac"and 9 or nil
)
local function SetSize(C)
ap(aw.UIElements.Main,0.45,{
Size=not aw.IsFullscreen and B or UDim2.new(
0,
(av.WindUI.ScreenGui.AbsoluteSize.X-20)/av.WindUI.UIScale,
0,
(av.WindUI.ScreenGui.AbsoluteSize.Y-20-52)/av.WindUI.UIScale
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ap(
aw.UIElements.Main,
0.45,
{Position=not aw.IsFullscreen and A or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
function aw.ToggleFullscreen(C)
local F=aw.IsFullscreen
z:Set(F)
if not F then
A=aw.UIElements.Main.Position
B=aw.UIElements.Main.Size
aw.CanResize=false
else
if aw.Resizable then
aw.CanResize=true
end
end
aw.IsFullscreen=not F
SetSize(true)
end
an.AddSignal(av.WindUI.ScreenGui:GetPropertyChangedSignal"AbsoluteSize",function()
if aw.IsFullscreen then
SetSize()
end
end)
aw:CreateTopbarButton("Minimize","minus",function()
if aw.Close then
aw:Close()
end
end,(aw.Topbar.ButtonsType=="Default"and 997 or 998),nil,Color3.fromHex"#8E94A6")
function aw.OnOpen(C,F)
aw.OnOpenCallback=F
end
function aw.OnClose(C,F)
aw.OnCloseCallback=F
end
function aw.OnDestroy(C,F)
aw.OnDestroyCallback=F
end
if av.WindUI.UseAcrylic then
aw.AcrylicPaint.AddParent(aw.UIElements.Main)
end
function aw.SetIconSize(C,F)
local G
if typeof(F)=="number"then
G=UDim2.new(0,F,0,F)
aw.IconSize=F
elseif typeof(F)=="UDim2"then
G=F
aw.IconSize=F.X.Offset
end
if v then
v.Size=G
end
end
function aw.Open(C)
if aw.Destroyed then
return
end
task.spawn(function()
if aw.OnOpenCallback then
task.spawn(function()
an.SafeCallback(aw.OnOpenCallback)
end)
end

task.wait(0.06)
aw.Closed=false

aw.UIElements.Main.Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,100)

ap(aw.UIElements.Main,0.8,{

Size=aw.Size,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

aw.UIElements.Main.Background.ImageTransparency=1
ap(aw.UIElements.Main.Background,0.4,{

ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

if i then
if i:IsA"VideoFrame"then
i.Visible=true
else
ap(i,0.2,{
ImageTransparency=aw.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

if aw.OpenButtonMain and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(false)
end









ap(
b,
0.25,
{ImageTransparency=aw.ShadowTransparency},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()




ap(
r,
0.45,
{Size=UDim2.new(0,aw.DragFrameSize,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
z:Set(true)

if aw.Resizable then
ap(
az.ImageLabel,
0.45,
{ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
aw.CanResize=true
end

aw.CanDropdown=true
aw.UIElements.Main.Visible=true



aw.UIElements.Main:WaitForChild"Main".Visible=true

av.WindUI:ToggleAcrylic(true)

end)
end
function aw.Close(C)
if aw.Destroyed then
return
end

local F={}

if aw.OnCloseCallback then
task.spawn(function()
an.SafeCallback(aw.OnCloseCallback)
end)
end

av.WindUI:ToggleAcrylic(false)

if aw.UIElements.Main and aw.UIElements.Main:WaitForChild"Main"then
aw.UIElements.Main.Main.Visible=false
end

aw.CanDropdown=false
aw.Closed=true

ap(aw.UIElements.Main,0.9,{

Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

ap(aw.UIElements.Main.Background,0.3,{

ImageTransparency=1,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut):Play()








if i then
if i:IsA"VideoFrame"then
i.Visible=false
else
ap(i,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
ap(b,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()




ap(
r,
0.3,
{Size=UDim2.new(0,0,0,4),ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut
):Play()
ap(
az.ImageLabel,
0.3,
{ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
z:Set(false)
aw.CanResize=false

task.spawn(function()
task.wait(0.4)

if not aw.Closed then
return
end

aw.UIElements.Main.Visible=false

if aw.OpenButtonMain and not aw.Destroyed and not aw.IsPC and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(true)
end
end)

function F.Destroy(G)
task.spawn(function()
if aw.OnDestroyCallback then
task.spawn(function()
an.SafeCallback(aw.OnDestroyCallback)
end)
end

if aw.AcrylicPaint and aw.AcrylicPaint.Model then
aw.AcrylicPaint.Model:Destroy()
end

aw.Destroyed=true

task.wait(0.4)

av.WindUI.ScreenGui:Destroy()
av.WindUI.NotificationGui:Destroy()
av.WindUI.DropdownGui:Destroy()
av.WindUI.TooltipGui:Destroy()

an.DisconnectAll()

return
end)
end

return F
end
function aw.Destroy(C)
return aw:Close():Destroy()
end
function aw.Toggle(C)
if aw.Closed then
aw:Open()
else
aw:Close()
end
end
function aw.ToggleTransparency(C,F)
aw.Transparent=F
av.WindUI.Transparent=F
aw.UIElements.Main.Background.ImageTransparency=F and av.WindUI.TransparencyValue or 0
end
function aw.LockAll(C)
for F,G in next,aw.AllElements do
if G.Lock then
G:Lock()
end
end
end
function aw.UnlockAll(C)
for F,G in next,aw.AllElements do
if G.Unlock then
G:Unlock()
end
end
end
function aw.GetLocked(C)
local F={}
for G,H in next,aw.AllElements do
if H.Locked then
table.insert(F,H)
end
end
return F
end
function aw.GetUnlocked(C)
local F={}
for G,H in next,aw.AllElements do
if H.Locked==false then
table.insert(F,H)
end
end
return F
end
function aw.GetUIScale(C,F)
return av.WindUI.UIScale
end
function aw.SetUIScale(C,F)
av.WindUI.UIScale=F
ap(av.WindUI.UIScaleObj,0.2,{Scale=F},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return aw
end
function aw.SetToTheCenter(C)
ap(
aw.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return aw
end
function aw.SetCurrentConfig(C,F)
aw.CurrentConfig=F
end
do
local C=40
local F=al.ViewportSize
local G=Vector2.new(aw.Size.X.Offset,aw.Size.Y.Offset)
if not aw.IsFullscreen and aw.AutoScale then
local H=F.X-(C*2)
local J=F.Y-(C*2)
local L=H/G.X
local M=J/G.Y
local N=math.min(L,M)
local O=0.3
local P=1.0
local Q=math.clamp(N,O,P)
local R=aw:GetUIScale()or 1
local S=0.05
if math.abs(Q-R)>S then
aw:SetUIScale(Q)
end
end
end
if aw.OpenButtonMain and aw.OpenButtonMain.Button then
an.AddSignal(aw.OpenButtonMain.Button.TextButton.MouseButton1Click,function()
aw:Open()
end)
end
an.AddSignal(af.InputBegan,function(C,F)
if F then
return
end
if aw.ToggleKey then
if C.KeyCode==aw.ToggleKey then
aw:Toggle()
end
end
end)
task.spawn(function()
aw:Open()
end)
function aw.EditOpenButton(C,F)
return aw.OpenButtonMain:Edit(F)
end
if aw.OpenButton and typeof(aw.OpenButton)=="table"then
aw:EditOpenButton(aw.OpenButton)
end
local C=a.load'aa'
local F=a.load'ab'
local G=C.Init(aw,av.WindUI,av.WindUI.TooltipGui)
G:OnChange(function(H)
aw.CurrentTab=H
end)
aw.TabModule=G
function aw.Tab(H,J)
J.Parent=aw.UIElements.SideBar.Frame
return G.New(J,av.WindUI.UIScale)
end
function aw.SelectTab(H,J)
G:SelectTab(J)
end
function aw.Section(H,J)
return F.New(
J,
aw.UIElements.SideBar.Frame,
aw.Folder,
av.WindUI.UIScale,
aw
)
end
function aw.IsResizable(H,J)
aw.Resizable=J
aw.CanResize=J
end
function aw.SetPanelBackground(H,J)
if typeof(J)=="boolean"then
aw.HidePanelBackground=J
aw.UIElements.MainBar.Background.Visible=J
if G then
for L,M in next,G.Containers do
M.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
end
end
end
end
function aw.Divider(H)
local J=ao("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local L=ao("Frame",{
Parent=aw.UIElements.SideBar.Frame,
Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
J,
})
return L
end
local H=a.load'o'
function aw.Dialog(J,L)
local M={
Title=L.Title or"Dialog",
Width=L.Width or 320,
Content=L.Content,
Buttons=L.Buttons or{},
TextPadding=14,
}
local N=H.Create(false,"Dialog",aw,av.WindUI,aw.UIElements.Main.Main)
N.UIElements.Main.Size=UDim2.new(0,M.Width,0,0)
local O=ao("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
},{
ao("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,N.UIPadding),
}),
})
local P=ao("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=O,
},{
ao("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,N.UIPadding),
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,M.TextPadding/2),
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
}),
})
local Q
if L.Icon then
Q=an.Image(
L.Icon,
M.Title..":"..L.Icon,
0,
aw,
"Dialog",
true,
L.IconThemed
)
Q.Size=UDim2.new(0,22,0,22)
Q.Parent=P
end
N.UIElements.UIListLayout=ao("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=N.UIElements.Main,
})
ao("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=N.UIElements.Main,
})
N.UIElements.Title=ao("TextLabel",{
Text=M.Title,
TextSize=20,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,Q and-26-N.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=P,
})
if M.Content then
ao("TextLabel",{
Text=M.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=O,
},{
ao("UIPadding",{
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
PaddingBottom=UDim.new(0,M.TextPadding/2),
}),
})
end
local R=ao("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})
local S=ao("Frame",{
Size=UDim2.new(1,0,0,36),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
LayoutOrder=4,
},{
R,
})
local T={}
for U,V in next,M.Buttons do
local W=
ar(V.Title,V.Icon,V.Callback,V.Variant,S,N,true)
table.insert(T,W)
W.Size=UDim2.new(1,0,1,0)
end
N:Open()
return N
end
local J=false
aw:CreateTopbarButton("Close","x",function()
if not J then
if not aw.IgnoreAlerts then
J=true
local _qdlg=aw:Dialog{
Title="Close Window",
Content="Do you want to close this window? You will not be able to open it again.",
Buttons={
{
Title="No",
Callback=function()
J=false
end,
Variant="Secondary",
},
{
Title="Yes",
Callback=function()
J=false
aw:Destroy()
end,
Variant="Primary",
},
},
}
if an.WADialogStyle then pcall(an.WADialogStyle,_qdlg)end
else
aw:Destroy()
end
end
end,(aw.Topbar.ButtonsType=="Default"and 999 or 997),nil,Color3.fromHex"#F4695F")
function aw.Tag(L,M)
if aw.UIElements.Main.Main.Topbar.Center.Visible==false then
aw.UIElements.Main.Main.Topbar.Center.Visible=true
end
M.Window=aw
return at:New(M,aw.UIElements.Main.Main.Topbar.Center.Holder)
end
local L=av.WindUI.GenerateGUID()
local function startResizing(M)
if aw.CanResize then
isResizing=true
aA.Active=true
initialSize=aw.UIElements.Main.Size
initialInputPosition=M.Position
ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
an.AddSignal(M.Changed,function()
if M.UserInputState==Enum.UserInputState.End then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
av.WindUI.CurrentInput=nil
isResizing=false
aA.Active=false
ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end
an.AddSignal(az.InputBegan,function(M)
if
M.UserInputType==Enum.UserInputType.MouseButton1
or M.UserInputType==Enum.UserInputType.Touch
then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
av.WindUI.CurrentInput=L
if aw.CanResize then
startResizing(M)
end
end
end)
an.AddSignal(af.InputChanged,function(M)
if
M.UserInputType==Enum.UserInputType.MouseMovement
or M.UserInputType==Enum.UserInputType.Touch
then
if isResizing and aw.CanResize then
local N=M.Position-initialInputPosition
local O=UDim2.new(0,initialSize.X.Offset+N.X*2,0,initialSize.Y.Offset+N.Y*2)
O=UDim2.new(
O.X.Scale,
math.clamp(O.X.Offset,aw.MinSize.X,aw.MaxSize.X),
O.Y.Scale,
math.clamp(O.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)
local _fx=_G.FARMX
if _fx and _fx.Enable and _fx.Enable.WAResizeFast==false then
ap(aw.UIElements.Main,0.08,{Size=O},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
else
aw._WARSize=O
if an.WARimsHide then an.WARimsHide(true)end
local _stamp=os.clock()
aw._WARLast=_stamp
task.delay(0.25,function()if aw._WARLast==_stamp and an.WARimsHide then an.WARimsHide(false)end end)
if not aw._WARPend then
aw._WARPend=true
task.defer(function()
aw._WARPend=false
local o=aw._WARSize
if o and aw.UIElements.Main.Parent then aw.UIElements.Main.Size=o end
end)
end
end
aw.Size=O
end
end
end)
an.AddSignal(az.MouseEnter,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
an.AddSignal(az.MouseLeave,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
local M=0
local N=0.4
local O
local P=0
function onDoubleClick()
aw:SetToTheCenter()
end
an.AddSignal(r.Frame.MouseButton1Up,function()
local Q=tick()
local R=aw.Position
P=P+1
if P==1 then
M=Q
O=R
task.spawn(function()
task.wait(N)
if P==1 then
P=0
O=nil
end
end)
elseif P==2 then
if Q-M<=N and R==O then
onDoubleClick()
end
P=0
O=nil
M=0
else
P=1
M=Q
O=R
end
end)
if not aw.HideSearchBar then
local Q=a.load'ad'
local R=false
local S=aq("Search","search",aw.UIElements.SideBarContainer,true)
S.Size=UDim2.new(1,-aw.UIPadding/2,0,39)
S.Position=UDim2.new(0,aw.UIPadding/2,0,0)
aw._WASearch=S
an.AddSignal(S.MouseButton1Click,function()
if R then
return
end
if an.WASearchPillOn and an.WASearchPillOn()then
R=true
aw.CanResize=false
local okO,resO=pcall(an.WASearchOpen,S,aw,Q,function()
R=false
if aw.Resizable then
aw.CanResize=true
end
end)
if not(okO and resO)then
R=false
if aw.Resizable then
aw.CanResize=true
end
else
return
end
end
if an.WASearchStretch then pcall(an.WASearchStretch,S)end
Q.new(aw.TabModule,aw.UIElements.Main,function()
R=false
if an.WASearchCollapse then pcall(an.WASearchCollapse,S)end
if aw.Resizable then
aw.CanResize=true
end
ap(aB,0.1,{ImageTransparency=1}):Play()
aB.Active=false
end)
ap(aB,0.1,{ImageTransparency=0.65}):Play()
aB.Active=true
R=true
aw.CanResize=false
end)
end
function aw.DisableTopbarButtons(Q,R)
for S,T in next,R do
for U,V in next,aw.TopBarButtons do
if V.Name==T then
V.Object.Visible=false
end
end
end
end
return aw
end end end
local aa={
Window=nil,
Theme=nil,
Creator=a.load'd',
LocalizationModule=a.load'e',
NotificationModule=a.load'f',
Themes=nil,
Transparent=false,
TransparencyValue=0.04,
UIScale=1,
ConfigManager=nil,
Version="0.0.0",
Services=a.load'k',
OnThemeChangeFunction=nil,
cloneref=nil,
UIScaleObj=nil,
CreateWindow=nil,
CurrentInput=nil,
}
local af=(cloneref or clonereference or function(af)
return af
end)
aa.cloneref=af
local ai=af(game:GetService"HttpService")
local ak=af(game:GetService"Players")
local al=af(game:GetService"CoreGui")
local am=af(game:GetService"RunService")
local an=af(game:GetService"UserInputService")
function aa.GenerateGUID()
return ai:GenerateGUID(false)
end
local ao=aa.GenerateGUID()
an.InputBegan:Connect(function(ap,aq)
task.defer(function()
if
ap.UserInputType==Enum.UserInputType.MouseButton1
or ap.UserInputType==Enum.UserInputType.Touch
then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end
aa.CurrentInput=ao
end
end)
end)
an.InputEnded:Connect(function(ap,aq)
if ap.UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.UserInputType.Touch then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end
aa.CurrentInput=nil
end
end)
local ap=ak.LocalPlayer or nil
local aq=ai:JSONDecode(a.load'l')
if aq then
aa.Version=aq.version
end
local ar=a.load'p'
local as=aa.Creator
local at=as.New
local au=a.load't'
local av=protectgui or(syn and syn.protect_gui)or function()end
local aw=gethui and gethui()or(al or ap:WaitForChild"PlayerGui")
local ax=at("UIScale",{
Scale=aa.UIScale,
})
aa.UIScaleObj=ax
aa.ScreenGui=at("ScreenGui",{
Name="WindUI",
Parent=aw,
IgnoreGuiInset=true,
ScreenInsets="None",
DisplayOrder=-99999,
},{
at("Folder",{
Name="Window",
}),
at("Folder",{
Name="KeySystem",
}),
at("Folder",{
Name="Popups",
}),
at("Folder",{
Name="ToolTips",
}),
})
aa.NotificationGui=at("ScreenGui",{
Name="WindUI/Notifications",
Parent=aw,
IgnoreGuiInset=true,
})
aa.DropdownGui=at("ScreenGui",{
Name="WindUI/Dropdowns",
Parent=aw,
IgnoreGuiInset=true,
})
aa.TooltipGui=at("ScreenGui",{
Name="WindUI/Tooltips",
Parent=aw,
IgnoreGuiInset=true,
})
av(aa.ScreenGui)
av(aa.NotificationGui)
av(aa.DropdownGui)
av(aa.TooltipGui)
as.Init(aa)
function aa.SetParent(ay,az)
if aa.ScreenGui then
aa.ScreenGui.Parent=az
end
if aa.NotificationGui then
aa.NotificationGui.Parent=az
end
if aa.DropdownGui then
aa.DropdownGui.Parent=az
end
if aa.TooltipGui then
aa.TooltipGui.Parent=az
end
end
math.clamp(aa.TransparencyValue,0,1)
local ay=aa.NotificationModule.Init(aa.NotificationGui)
function aa.Notify(az,aA)
aA.Holder=ay.Frame
aA.Window=aa.Window
return aa.NotificationModule.New(aA)
end
function aa.SetNotificationLower(az,aA)
ay.SetLower(aA)
end
function aa.SetFont(az,aA)
as.UpdateFont(aA)
end
function aa.OnThemeChange(az,aA)
aa.OnThemeChangeFunction=aA
end
function aa.AddTheme(az,aA)
aa.Themes[aA.Name]=aA
return aA
end
function aa.SetTheme(az,aA)
if aa.Themes[aA]then
aa.Theme=aa.Themes[aA]
as.SetTheme(aa.Themes[aA])
if aa.OnThemeChangeFunction then
aa.OnThemeChangeFunction(aA)
end
return aa.Themes[aA]
end
return nil
end
function aa.GetThemes(az)
return aa.Themes
end
function aa.GetCurrentTheme(az)
return aa.Theme.Name
end
function aa.GetTransparency(az)
return aa.Transparent or false
end
function aa.GetWindowSize(az)
return aa.Window.UIElements.Main.Size
end
function aa.Localization(az,aA)
return aa.LocalizationModule:New(aA,as)
end
function aa.SetLanguage(az,aA)
if as.Localization then
return as.SetLanguage(aA)
end
return false
end
function aa.ToggleAcrylic(az,aA)
if aa.Window and aa.Window.AcrylicPaint and aa.Window.AcrylicPaint.Model then
aa.Window.Acrylic=aA
aa.Window.AcrylicPaint.Model.Transparency=aA and 0.98 or 1
if aA then
au.Enable()
else
au.Disable()
end
end
end
function aa.Gradient(az,aA,aB)
local b={}
local d={}
for f,g in next,aA do
local h=tonumber(f)
if h then
h=math.clamp(h/100,0,1)
local i=g.Color
if typeof(i)=="string"and string.sub(i,1,1)=="#"then
i=Color3.fromHex(i)
end
local l=g.Transparency or 0
table.insert(b,ColorSequenceKeypoint.new(h,i))
table.insert(d,NumberSequenceKeypoint.new(h,l))
end
end
table.sort(b,function(f,g)
return f.Time<g.Time
end)
table.sort(d,function(f,g)
return f.Time<g.Time
end)
if#b<2 then
table.insert(b,ColorSequenceKeypoint.new(1,b[1].Value))
table.insert(d,NumberSequenceKeypoint.new(1,d[1].Value))
end
local f={
Color=ColorSequence.new(b),
Transparency=NumberSequence.new(d),
}
if aB then
for g,h in pairs(aB)do
f[g]=h
end
end
return f
end
function aa.Popup(az,aA)
aA.WindUI=aa
return a.load'u'.new(aA,aa.ScreenGui.Popups)
end
aa.Themes=a.load'v'(aa,as)
as.Themes=aa.Themes
aa:SetTheme"Dark"
aa:SetLanguage(as.Language)
function aa.CreateWindow(az,aA)
local aB=a.load'ae'
if not am:IsStudio()and writefile then
if not isfolder"WindUI"then
makefolder"WindUI"
end
if aA.Folder then
makefolder(aA.Folder)
else
makefolder(aA.Title)
end
end
aA.WindUI=aa
aA.Window=aa.Window
aA.Parent=aa.ScreenGui.Window
if aa.Window then
warn"You cannot create more than one window"
return
end
local b=true
local d=aa.Themes[aA.Theme or"Dark"]
as.SetTheme(d)
local f=gethwid or function()
return ak.LocalPlayer.UserId
end
local g=f()
if aA.KeySystem then
b=false
local function loadKeysystem()
ar.new(aA,g,function(h)
b=h
end)
end
local h=(aA.Folder or"Temp").."/"..g..".key"
if aA.KeySystem.KeyValidator then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=aA.KeySystem.KeyValidator(i)
if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
elseif not aA.KeySystem.API then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=(type(aA.KeySystem.Key)=="table")and table.find(aA.KeySystem.Key,i)
or tostring(aA.KeySystem.Key)==tostring(i)
if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
else
if isfile(h)then
local i=readfile(h)
local l=false
for m,p in next,aA.KeySystem.API do
local r=aa.Services[p.Type]
if r then
local u={}
for v,x in next,r.Args do
table.insert(u,p[x])
end
local v=r.New(table.unpack(u))
local x=v.Verify(i)
if x then
l=true
break
end
end
end
b=l
if not l then
loadKeysystem()
end
else
loadKeysystem()
end
end
repeat
task.wait()
until b
end
local h=aB(aA)
aa.Transparent=aA.Transparent
aa.Window=h
if aA.Acrylic then
au.init()
end
do
local _ok,_err=pcall(function()
a.load'IS'.Attach(h,aa,aA.Island)
end)
if not _ok then warn("[WindUI Island] "..tostring(_err)) end
end
return h
end
return aa
    end)()
    local Lib = { WindUI = WindUI, Options = {} }
    local Options = Lib.Options
    local ICON = "rbxassetid://106345650859474"
    local Win = WindUI:CreateWindow({
        Title = "T.H HUB",
        Author = "T.H HUB",
        Icon = ICON,
        Folder = "TH_HUB",
        Size = UDim2.fromOffset(580,420),
        Theme = "Dark",
        Transparent = false,
        Resizable = true,
        SideBarWidth = 170,
        HideSearchBar = false,
        ScrollBarEnabled = true,
        ToggleKey = Enum.KeyCode.LeftControl,
        Island = {
            Top = 10,
            Scale = 1,
            IdleText = "fps",
            CollapseAfter = 1.5,
            LiveIntro = 3.2,
        },
    })
    Lib.Window = Win
    local Rec = {}
    Rec.__index = Rec
    function Rec:SetDesc(t)
        t = (t == nil) and "" or tostring(t)
        if self._desc == t then
            return
        end
        self._desc = t
        local e = self.Element
        if e and e.SetDesc then
            pcall(e.SetDesc, e, t)
        end
    end
    Rec.SetContent = Rec.SetDesc
    function Rec:SetTitle(t)
        t = tostring(t or "")
        if self._title == t then
            return
        end
        self._title = t
        local e = self.Element
        if e and e.SetTitle then
            pcall(e.SetTitle, e, t)
        end
    end
    function Rec:SetValue(v)
        self.Value = v
        local e = self.Element
        if not e then
            return
        end
        pcall(function()
            if self.Type == "Toggle" then
                e:Set(v, true)
            elseif self.Type == "Dropdown" then
                e:Select(v)
            else
                e:Set(v)
            end
        end)
    end
    function Rec:SetValues(list)
        local e = self.Element
        if self.Type == "Dropdown" and e and e.Refresh then
            pcall(e.Refresh, e, list)
        end
    end
    function Rec:OnChanged(fn)
        self._onChanged = fn
    end
    function Rec:Destroy()
        local e = self.Element
        if e and e.Destroy then
            pcall(e.Destroy, e)
        end
    end
    local function newRec(id, kind, value)
        local rec = setmetatable({ Id = id, Type = kind, Value = value, _fired = false }, Rec)
        if id then
            Options[id] = rec
        end
        return rec
    end
    local function initFire(rec, cb, v)
        if not cb or v == nil then
            return
        end
        task.delay(0.15, function()
            if not rec._fired then
                task.spawn(pcall, cb, v)
            end
        end)
    end
    local function mkCallback(rec, cb)
        return function(v)
            rec._fired = true
            rec.Value = v
            rec._fires = (rec._fires or 0) + 1
            if rec._onChanged then
                task.spawn(pcall, rec._onChanged, v)
            end
            if cb then
                return cb(v)
            end
        end
    end
    local UIX = {}
    Lib.UIX = UIX
    local function tabTitle(t)
        if type(t) == "table" then
            local ok, v = pcall(function() return t.Title or t.Name end)
            if ok and v then return tostring(v) end
        end
        return nil
    end
    local function descOf(c)
        local d = c.Desc or c.Description or c.Content
        if d == nil or d == "" then
            return nil
        end
        return tostring(d)
    end
    function UIX.Toggle(tab, id, c)
        c = c or {}
    do local _fxg = _G.FARMX
      if not (_fxg and _fxg.Enable and _fxg.Enable.UIXGuard == false) then
        if tab == UIX or type(id) == "table" then
          warn("[UIXGuard] blocked recursive call")
          return nil
        end
      end
    end
        local rec = newRec(id, "Toggle", c.Default == true or c.Value == true)
        rec.TabTitle = tabTitle(tab)
        rec.Title, rec._cb = tostring(c.Title or id or "Toggle"), c.Callback
        local cb = c.Callback
        rec.Element = tab:Toggle({
            Title = tostring(c.Title or id or "Toggle"),
            Desc = descOf(c),
            Value = rec.Value,
            Callback = mkCallback(rec, cb),
        })
        if rec.Value == true then
            initFire(rec, cb, true)
        end
        return rec
    end
    function UIX.Slider(tab, id, c)
        c = c or {}
    do local _fxg = _G.FARMX
      if not (_fxg and _fxg.Enable and _fxg.Enable.UIXGuard == false) then
        if tab == UIX or type(id) == "table" then
          warn("[UIXGuard] blocked recursive call")
          return nil
        end
      end
    end
        local min, max = c.Min or 0, c.Max or 100
        local def = c.Default or c.Value or min
        local step = 1
        if type(c.Rounding) == "number" and c.Rounding > 0 then
            step = 10 ^ (-c.Rounding)
        end
        local rec = newRec(id, "Slider", def)
        rec.TabTitle = tabTitle(tab)
        rec.Title, rec.Min, rec.Max, rec._cb = tostring(c.Title or id or "Slider"), min, max, c.Callback
        local cb = c.Callback
        rec.Element = tab:Slider({
            Title = tostring(c.Title or id or "Slider"),
            Desc = descOf(c),
            Step = step,
            Value = { Min = min, Max = max, Default = def },
            Callback = mkCallback(rec, function(v)
                v = tonumber(v) or v
                rec.Value = v
                if cb then
                    return cb(v)
                end
            end),
        })
        initFire(rec, function(v)
            if cb then
                return cb(v)
            end
        end, def)
        return rec
    end
    function UIX.Dropdown(tab, id, c)
        c = c or {}
    do local _fxg = _G.FARMX
      if not (_fxg and _fxg.Enable and _fxg.Enable.UIXGuard == false) then
        if tab == UIX or type(id) == "table" then
          warn("[UIXGuard] blocked recursive call")
          return nil
        end
      end
    end
        local values = c.Values or {}
        local def = c.Default
        if type(def) == "number" then
            def = values[def]
        end
        local rec = newRec(id, "Dropdown", def)
        rec.TabTitle = tabTitle(tab)
        rec.Title, rec.Values, rec._cb = tostring(c.Title or id or "Dropdown"), values, c.Callback
        local cb = c.Callback
        rec.Element = tab:Dropdown({
            Title = tostring(c.Title or id or "Dropdown"),
            Desc = descOf(c),
            Values = values,
            Value = def,
            Multi = c.Multi == true,
            AllowNone = true,
            Callback = mkCallback(rec, cb),
        })
        if def ~= nil then
            initFire(rec, cb, def)
        end
        return rec
    end
    function UIX.Button(tab, id, c)
        c = c or {}
    do local _fxg = _G.FARMX
      if not (_fxg and _fxg.Enable and _fxg.Enable.UIXGuard == false) then
        if tab == UIX or type(id) == "table" then
          warn("[UIXGuard] blocked recursive call")
          return nil
        end
      end
    end
        local rec = newRec(id, "Button", nil)
        rec.TabTitle = tabTitle(tab)
        local cb = c.Callback
        rec._cb = cb
        rec.Element = tab:Button({
            Title = tostring(c.Title or id or "Button"),
            Desc = descOf(c),
            Callback = function()
                if cb then
                    return cb()
                end
            end,
        })
        return rec
    end
    function UIX.Paragraph(tab, id, c)
        c = c or {}
    do local _fxg = _G.FARMX
      if not (_fxg and _fxg.Enable and _fxg.Enable.UIXGuard == false) then
        if tab == UIX or type(id) == "table" then
          warn("[UIXGuard] blocked recursive call")
          return nil
        end
      end
    end
        local rec = newRec(id, "Paragraph", nil)
        rec.TabTitle = tabTitle(tab)
        rec._desc = descOf(c) or ""
        rec._title = tostring(c.Title or "")
        rec.Element = tab:Paragraph({
            Title = rec._title ~= "" and rec._title or " ",
            Desc = rec._desc ~= "" and rec._desc or " ",
        })
        return rec
    end
    function UIX.Input(tab, id, c)
        c = c or {}
    do local _fxg = _G.FARMX
      if not (_fxg and _fxg.Enable and _fxg.Enable.UIXGuard == false) then
        if tab == UIX or type(id) == "table" then
          warn("[UIXGuard] blocked recursive call")
          return nil
        end
      end
    end
        local rec = newRec(id, "Input", c.Default or c.Value or "")
        rec.TabTitle = tabTitle(tab)
        local cb = c.Callback
        rec.Element = tab:Input({
            Title = tostring(c.Title or id or "Input"),
            Desc = descOf(c),
            Value = rec.Value,
            Placeholder = c.Placeholder,
            Callback = mkCallback(rec, cb),
        })
        return rec
    end
    function Lib:Notify(d)
        d = d or {}
        local isl = WindUI.Island
        if isl then
            local ok = pcall(function()
                isl:Notify({
                    Title = d.Title, Content = d.Content, Duration = d.Duration,
                    Icon = d.Icon, Value = d.Value, Unit = d.Unit,
                })
            end)
            if ok then
                return
            end
        end
        pcall(function()
            WindUI:Notify({ Title = d.Title or "", Content = d.Content or "", Duration = d.Duration or 4 })
        end)
    end
    function Lib:NotifyRed(d)
        d = d or {}
        local f = WindUI.NotifyRed
        if f and pcall(f, WindUI, d) then return end
        return Lib:Notify({ Title = d.Text or d.Title, Content = d.Description, Duration = d.Duration })
    end
    function Lib:NotifyYellow(d)
        d = d or {}
        local f = WindUI.NotifyYellow
        if f and pcall(f, WindUI, d) then return end
        return Lib:Notify({ Title = d.Text or d.Title, Content = d.Description, Duration = d.Duration })
    end
    function Lib:NotifyGreen(d)
        d = d or {}
        local f = WindUI.NotifyGreen
        if f and pcall(f, WindUI, d) then return end
        return Lib:Notify({ Title = d.Text or d.Title, Content = d.Description, Duration = d.Duration })
    end
    Lib.NotifyRedDot, Lib.NotifyYellowDot, Lib.NotifyGreenDot = Lib.NotifyRed, Lib.NotifyYellow, Lib.NotifyGreen
    function Lib:NotifyDot(color, content, duration)
        local f = WindUI.NotifyDot
        if f and pcall(f, WindUI, color, content, duration) then return end
        return Lib:Notify({ Title = tostring(content or ""), Duration = duration })
    end
    return Lib
end)()


-- =========================================================
-- T.H HUB | UI ONLY + DYNAMIC ISLAND
-- Gameplay automation, remotes, ESP, farming, combat and
-- webhook sender logic from the source script are excluded.
-- =========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local StartedAt = os.clock()

local WindUI = Library.WindUI
local Window = Library.Window
-- Reuse the original WindUI window; its Dynamic Island remains attached.

local UIX = Library.UIX

local Tabs = {
    Main = Window:Tab({ Title = "Main", Icon = "house" }),
    Farm = Window:Tab({ Title = "Farm", Icon = "zap" }),
    Stats = Window:Tab({ Title = "Stats", Icon = "chart-no-axes-column-increasing" }),
    Fruit = Window:Tab({ Title = "Fruit", Icon = "apple" }),
    Teleport = Window:Tab({ Title = "Teleport", Icon = "map-pin" }),
    Misc = Window:Tab({ Title = "Misc", Icon = "sliders-horizontal" }),
    Settings = Window:Tab({ Title = "Settings", Icon = "settings" }),
}

local function getDataValue(name)
    local data = LocalPlayer:FindFirstChild("Data")
    local value = data and data:FindFirstChild(name)
    return value and value.Value or nil
end

local function fmt(value)
    if value == nil then return "--" end
    local n = tonumber(value)
    if not n then return tostring(value) end
    local s = tostring(math.floor(n))
    local result
    repeat
        s, result = s:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
    until result == 0
    return s
end

local function getLevel()
    return fmt(getDataValue("Level"))
end

local function getBeli()
    return fmt(getDataValue("Beli"))
end

local function getFragments()
    return fmt(getDataValue("Fragments"))
end

local function getFruit()
    local data = LocalPlayer:FindFirstChild("Data")
    local fruit = data and (data:FindFirstChild("DevilFruit") or data:FindFirstChild("Fruit"))
    return fruit and tostring(fruit.Value) or "Chưa xác định"
end

local function getRace()
    local data = LocalPlayer:FindFirstChild("Data")
    local race = data and data:FindFirstChild("Race")
    return race and tostring(race.Value) or "Chưa xác định"
end

-- MAIN
UIX.Paragraph(Tabs.Main, "TH_Main_Intro", {
    Title = "T.H HUB",
    Desc = "Giao diện đã được làm sạch. Chỉ giữ UI, Dynamic Island và thông tin hiển thị.",
})
local MainInfo = UIX.Paragraph(Tabs.Main, "TH_Main_Info", {
    Title = "Thông tin tài khoản",
    Desc = "Đang tải thông tin...",
})
UIX.Paragraph(Tabs.Main, "TH_Main_Status", {
    Title = "Trạng thái",
    Desc = "UI Only • Không chạy farm, combat, ESP hoặc tự động thao tác trong game.",
})

-- FARM (display-only placeholders)
UIX.Paragraph(Tabs.Farm, "TH_Farm_Intro", {
    Title = "Farm",
    Desc = "Đã loại bỏ toàn bộ chức năng farm tự động. Tab được giữ lại theo bố cục T.H HUB.",
})
UIX.Paragraph(Tabs.Farm, "TH_Farm_Level", {
    Title = "Theo dõi cấp độ",
    Desc = "Level hiện tại: " .. getLevel(),
})

-- STATS
local StatsInfo = UIX.Paragraph(Tabs.Stats, "TH_Stats_Info", {
    Title = "Player Stats",
    Desc = "Đang tải...",
})
UIX.Paragraph(Tabs.Stats, "TH_Stats_Note", {
    Title = "Ghi chú",
    Desc = "Tab này chỉ hiển thị dữ liệu đọc được từ Player.Data.",
})

-- FRUIT
local FruitInfo = UIX.Paragraph(Tabs.Fruit, "TH_Fruit_Info", {
    Title = "Fruit Information",
    Desc = "Trái hiện tại: " .. getFruit(),
})
UIX.Paragraph(Tabs.Fruit, "TH_Fruit_Note", {
    Title = "Fruit Tools",
    Desc = "Các chức năng tự động mua, nhặt, lưu hoặc đổi trái đã được gỡ bỏ.",
})

-- TELEPORT (no teleport callbacks)
UIX.Paragraph(Tabs.Teleport, "TH_Teleport_Info", {
    Title = "Teleport",
    Desc = "Các lệnh dịch chuyển đã được gỡ bỏ. Tab chỉ giữ lại trong giao diện.",
})

-- MISC
local MiscInfo = UIX.Paragraph(Tabs.Misc, "TH_Misc_Info", {
    Title = "Device / Runtime",
    Desc = "FPS: --\nUptime: 00:00",
})
UIX.Paragraph(Tabs.Misc, "TH_Misc_Island", {
    Title = "Dynamic Island",
    Desc = "Dynamic Island của thư viện WindUI được giữ nguyên và bật trong cấu hình cửa sổ.",
})

-- SETTINGS
UIX.Paragraph(Tabs.Settings, "TH_Settings_Info", {
    Title = "T.H HUB Settings",
    Desc = "Giao diện Dark • Phím bật/tắt: LeftControl • Có thể kéo và thay đổi kích thước cửa sổ.",
})
UIX.Paragraph(Tabs.Settings, "TH_Settings_Version", {
    Title = "Phiên bản",
    Desc = "T.H HUB UI Only",
})

-- Read-only UI refresh loop. No game remotes or character manipulation.
task.spawn(function()
    local last = os.clock()
    local frames, fps = 0, 0

    while Window and not Window.Destroyed do
        frames += 1
        local now = os.clock()
        if now - last >= 1 then
            fps = frames
            frames = 0
            last = now

            local elapsed = math.floor(now - StartedAt)
            local uptime = string.format("%02d:%02d:%02d",
                math.floor(elapsed / 3600),
                math.floor((elapsed % 3600) / 60),
                elapsed % 60
            )

            pcall(function()
                MainInfo:SetDesc(
                    "Tên: " .. LocalPlayer.Name ..
                    "\nUser ID: " .. tostring(LocalPlayer.UserId) ..
                    "\nLevel: " .. getLevel() ..
                    "\nBeli: " .. getBeli() ..
                    "\nFragments: " .. getFragments() ..
                    "\nFruit: " .. getFruit() ..
                    "\nRace: " .. getRace()
                )
                StatsInfo:SetDesc(
                    "Level: " .. getLevel() ..
                    "\nBeli: " .. getBeli() ..
                    "\nFragments: " .. getFragments() ..
                    "\nRace: " .. getRace()
                )
                FruitInfo:SetDesc("Trái hiện tại: " .. getFruit())
                MiscInfo:SetDesc("FPS: " .. tostring(fps) .. "\nUptime: " .. uptime)
            end)
        end
        RunService.RenderStepped:Wait()
    end
end)

pcall(function() Tabs.Main:Select() end)
pcall(function()
    Library:Notify({ Title = "T.H HUB", Content = "Đã tải giao diện UI Only + Dynamic Island.", Duration = 4 })
end)
