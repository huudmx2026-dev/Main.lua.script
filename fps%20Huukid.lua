--====================================
--            HUUKID HUD V3
--====================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "HuukidHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- TEXT
local label = Instance.new("TextLabel")
label.Name = "InfoText"
label.Parent = gui
label.BackgroundTransparency = 1
label.BorderSizePixel = 0
label.Position = UDim2.new(0, 12, 0, 8)
label.Size = UDim2.new(0, 370, 0, 90)

-- ROUND FONT
label.Font = Enum.Font.FredokaOne
label.TextSize = 18
label.TextColor3 = Color3.fromRGB(255, 0, 0)
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextYAlignment = Enum.TextYAlignment.Center
label.TextWrapped = false
label.TextStrokeTransparency = 0.65

-- FPS
local frames = 0
local fps = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt

    if elapsed >= 1 then
        fps = math.floor(frames / elapsed)
        frames = 0
        elapsed = 0
    end
end)

-- INFORMATION
task.spawn(function()
    while gui.Parent do
        local ping = "N/A"
        local ram = "N/A"

        pcall(function()
            ping = Stats.Network.ServerStatsItem
                ["Data Ping"]:GetValueString()
        end)

        pcall(function()
            ram = string.format(
                "%.0f MB",
                Stats:GetTotalMemoryUsageMb()
            )
        end)

        label.Text = string.format(
            "%s | %d FPS\nPing: %s | RAM: %s\n(by Huukid)",
            player.Name,
            fps,
            ping,
            ram
        )

        task.wait(1)
    end
end)

-- 7 COLOR RAINBOW
local colors = {
    Color3.fromRGB(255, 0, 0),
    Color3.fromRGB(255, 140, 0),
    Color3.fromRGB(255, 255, 0),
    Color3.fromRGB(0, 255, 0),
    Color3.fromRGB(0, 170, 255),
    Color3.fromRGB(100, 0, 255),
    Color3.fromRGB(200, 0, 255)
}

task.spawn(function()
    local index = 1

    while gui.Parent do
        local nextIndex = (index % #colors) + 1

        local tween = TweenService:Create(
            label,
            TweenInfo.new(0.6, Enum.EasingStyle.Linear),
            {TextColor3 = colors[nextIndex]}
        )

        tween:Play()
        tween.Completed:Wait()

        index = nextIndex
    end
end)

print("HUUKID HUD V3 LOADED")
