repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer
getgenv().Key          = "tzhd152lqtrjcgc08l5euryb"    -- Enter your key here / Nhập Key của bạn tại đây
getgenv().Hide_UI      = false -- true = hide all Kaitun UIs and keep game screen untouched / true = ẩn toàn bộ giao diện Kaitun và giữ nguyên màn hình game
getgenv().LowCPU       = true  -- true = disable heavy effects, cut-ins, shake and shadows for smooth AFK / true = tắt hiệu ứng nặng, cắt cảnh, rung màn hình và bóng đổ để treo mượt
getgenv().Mini_Tab     = false -- true = auto-switch to Black Mini Tab only when window is shrunk <= 720x500; false = always keep UI Normal / true = tự chuyển sang Mini Tab nền đen khi thu nhỏ cửa sổ <= 720x500; false = luôn giữ UI Normal
getgenv().White_Screen = false -- true = full-tab White Screen with black text and render paused / true = phủ kín toàn Tab nền trắng chữ đen và tạm dừng render siêu nhẹ GPU
getgenv().Studio = {
    ["APL"] = {
        ["One Click"] = {
            ["Redeem Codes"] = {
                ["Enable"] = true,
                ["Codes"]  = {
                    "40KCCU", "60KCCU", "PIXELMAS", "CONTRACTQUEEN", "50KCCU", "100KCCU", "150KCCU", "200KCCU", "310KCCU",
                },
            },

            ["Claim Rewards"] = {
                ["Daily"]      = true,
                ["Group"]      = true,
                ["Offline"]    = true,
                ["Quests"]     = true,
                ["Milestones"] = true,
                ["Loot Bags"]  = true,
            },

            ["Summon"] = {
                ["Free Daily"]     = true,
                ["Enable"]         = true,
                ["Banner"]         = "Standard",
                ["Use Big Pull"]   = true,
                ["Min Gems"]       = 0,
                ["Awaken Reserve"] = 10000,
            },

            ["Auto Team"] = {
                ["Enable"]          = true,
                ["Mode"]            = "Balanced",
                ["Max Tanks"]       = 1,
                ["Priority Heroes"] = {},
                ["Focus Boss"]      = true,
                ["Auto Ultimate"]   = true,
                ["Auto Gear Skill"] = true,
            },

            ["Upgrade Heroes"] = {
                ["Upgrade Target First"] = true,
                ["Use Scrolls"]  = true,
                ["Limit Break"]  = true,
                ["Awaken"]       = true,
                ["Craft Medals"] = true,
                ["Skill Tree"]   = true,
                ["Bond Focus"]   = true,
            },

            ["Gear"] = {
                ["Enable"]             = true,
                ["Auto Equip"]         = true,
                ["Upgrade"]            = true,
                ["Max Upgrade Lv"]     = 5,
                ["Craft"]              = true,
                ["Craft Mythic"]       = true,
                ["Auto Salvage"]       = true,
                ["Salvage Max Rarity"] = 3,
            },

            ["Pets"] = {
                ["Enable"]       = true,
                ["Auto Hatch"]   = true,
                ["Hatch Beast"]  = true,
                ["Hatch Winter"] = true,
                ["Xmas Capsule"] = true,
                ["Auto Equip"]   = true,
                ["Sell Extras"]  = true,
            },

            ["Pixelmas"] = {
                ["Enable"]        = true,
                ["Claim Quests"]  = true,
                ["Auto Buy"]      = false,
                ["Shop Items"]    = {},
                ["Open Crystals"] = false,
                ["Crystal Batch"] = "10x",
                ["Min Shards"]    = 0,
            },

            ["Crests"] = {
                ["Enable"]      = true,
                ["Min Rarity"]  = 3,
                ["Keep Tokens"] = 5,
            },

            ["Ramen"] = {
                ["Enable"]    = true,
                ["Auto Cook"] = true,
                ["Auto Eat"]  = true,
            },

            ["Tavern"] = {
                ["Enable"]        = true,
                ["Auto Collect"]  = true,
                ["Auto Dispatch"] = true,
            },

            ["Guild & Shop"] = {
                ["Guild Check In"] = true,
                ["Guild Claim"]    = true,
                ["Guild Boss"]     = true,
                ["Buy Shop"]       = false,
                ["Shop Items"]     = {},
            },

            ["Webhook"] = {
                ["Enable"]      = false,
                ["Url"]         = "",
                ["Ping"]        = "",
                ["Rare Pull"]   = true,
                ["Min Rarity"]  = "Mythic",
                ["Stage Clear"] = true,
            },
        },
    },

    ["Misc"] = {
        ["Mode"] = "Auto",

        ["Story"] = {
            ["Difficulty"]    = "Auto",
            ["Power Ratio"]   = 0.96,
            ["Farm On Wall"]  = true,
            ["Wall Cooldown"] = 75,
        },

        ["Raids"] = {
            ["Enable"]     = true,
            ["Krampus"]    = true,
            ["Boss"]       = "Auto",
            ["Difficulty"] = "Auto",
        },

        ["Events"] = {
            ["World Boss"]      = true,
            ["Elemental Rush"]  = true,
            ["Boss Rush"]       = true,
            ["Secret Boss"]     = true,
            ["Arena Season"]    = true,
            ["Arena Use Bonus"] = false,
            ["Solo Dungeon"]    = false,
        },

        ["Setting"] = {
            ["Battle Speed"] = "Max",
            ["Wave Reset"]   = 0,
            ["Revive Mode"]  = "GiveUp",
            ["Target Gems"]  = "Inf",
            ["Auto Rejoin"]  = 8,
            ["Lock Fps"]     = 20,
        },
    },
}
loadstring(game:HttpGet("https://api.vxezehub.xyz/files/v3/loaders/ktzfihkjxhx9j692s1qwxwe0avv0pm47.lua"))()
