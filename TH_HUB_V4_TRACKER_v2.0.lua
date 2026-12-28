--==================================================
-- T.H HUB V4 TRACKER v2.0
-- CLIENT DATA DIAGNOSTIC + DISCORD WEBHOOK
--==================================================

-- CONFIG SYNC
local Defaults = {
    WEBHOOK_URL = "", -- Paste your Discord webhook URL here

    ENABLED = true,
    UPDATE_TIME = 1800, -- 30 minutes

    ACCOUNT_NAME = "AUTO",

    SEND_ON_START = true,
    SHOW_UNKNOWN = true,

    DIAGNOSTIC_MODE = true,
    MAX_RESULTS = 25
}

getgenv().TH_V4_CONFIG = getgenv().TH_V4_CONFIG or {}

local Config = getgenv().TH_V4_CONFIG

for key, value in pairs(Defaults) do
    if Config[key] == nil then
        Config[key] = value
    end
end

-- SERVICES
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer

-- HTTP
local Request =
    request or http_request or
    (syn and syn.request)

if not Request then
    warn("[T.H HUB] HTTP request unavailable")
    return
end

if Config.WEBHOOK_URL == "" then
    warn("[T.H HUB] Please configure WEBHOOK_URL")
    return
end

-- KEYWORD DETECTION
local Keywords = {
    "race",
    "gear",
    "tier",
    "v4",
    "awakening",
    "progress",
    "upgrade",
    "evolution"
}

local function ReadValue(obj)
    if obj:IsA("ValueBase") then
        return tostring(obj.Value)
    end
    return nil
end

local function GetCurrentRace()
    local data = Player:FindFirstChild("Data")
    local race = data and data:FindFirstChild("Race")

    if race then
        return ReadValue(race) or "Unknown"
    end

    return "Unknown"
end

local function ScanAttributes(obj, results)
    for name, value in pairs(obj:GetAttributes()) do
        local lower = name:lower()

        for _, keyword in ipairs(Keywords) do
            if lower:find(keyword, 1, true) then
                table.insert(results,
                    obj:GetFullName()
                    .. " [Attribute: " .. name .. "] = "
                    .. tostring(value)
                )
                break
            end
        end

        if #results >= Config.MAX_RESULTS then
            return
        end
    end
end

local function ScanClientData()
    local results = {}
    local data = Player:FindFirstChild("Data")

    if not data then
        return results, "Player.Data not found"
    end

    for _, obj in ipairs(data:GetDescendants()) do
        local lower = obj.Name:lower()
        local matched = false

        for _, keyword in ipairs(Keywords) do
            if lower:find(keyword, 1, true) then
                matched = true
                break
            end
        end

        if matched then
            local value = ReadValue(obj)
            if value then
                table.insert(results,
                    obj:GetFullName() .. " = " .. value
                )
            end
        end

        ScanAttributes(obj, results)

        if #results >= Config.MAX_RESULTS then
            break
        end
    end

    ScanAttributes(data, results)
    return results, "Scan completed"
end

local function GetAccount()
    if Config.ACCOUNT_NAME == "AUTO" then
        return Player.Name
    end
    return Config.ACCOUNT_NAME
end

local function BuildReport()
    local results, scanStatus = ScanClientData()

    local fields = {
        {
            name = "Account",
            value = "`" .. GetAccount() .. "`",
            inline = true
        },
        {
            name = "Current Race",
            value = "`" .. GetCurrentRace() .. "`",
            inline = true
        },
        {
            name = "Diagnostic Status",
            value = "`" .. scanStatus .. "`",
            inline = false
        }
    }

    if #results > 0 then
        local output = table.concat(results, "\n")
        table.insert(fields, {
            name = "Detected Client Data",
            value = "```text\n" .. output:sub(1, 950) .. "\n```",
            inline = false
        })
    else
        table.insert(fields, {
            name = "Detected Client Data",
            value = "`No matching data found`",
            inline = false
        })
    end

    table.insert(fields, {
        name = "Scan Results",
        value = "`" .. #results .. " entries`",
        inline = true
    })

    table.insert(fields, {
        name = "Update Time",
        value = "`" .. os.date("%d/%m/%Y %H:%M:%S") .. "`",
        inline = true
    })

    return {
        username = "T.H HUB V4 TRACKER",
        embeds = {{
            title = "V4 Client Diagnostic v2.0",
            description = "Replicated client data diagnostic report.",
            color = 3447003,
            fields = fields,
            footer = { text = "T.H HUB • V4 Tracker v2.0" }
        }}
    }
end

local function SendReport()
    local payload = BuildReport()

    local success, response = pcall(function()
        return Request({
            Url = Config.WEBHOOK_URL,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = HttpService:JSONEncode(payload)
        })
    end)

    if success then
        local status = response and response.StatusCode
        if status == 200 or status == 204 then
            print("[T.H HUB] Report sent successfully")
        else
            warn("[T.H HUB] HTTP status:", status)
        end
    else
        warn("[T.H HUB] Webhook error:", response)
    end
end

if Config.ENABLED then
    print("================================")
    print("T.H HUB V4 TRACKER v2.0")
    print("Account:", Player.Name)
    print("Interval:", Config.UPDATE_TIME)
    print("================================")

    if Config.SEND_ON_START then
        SendReport()
    end

    while Config.ENABLED do
        task.wait(Config.UPDATE_TIME)
        if Config.ENABLED then
            SendReport()
        end
    end
end
