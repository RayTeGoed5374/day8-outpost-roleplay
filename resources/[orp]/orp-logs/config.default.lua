-- orp-logs settings. The webhook addresses are NOT here: config.lua is also sent to players.
-- Put them in day8.cfg (server only), and allow Discord for HTTP:
--   day8_httpAllow "discord.com"
--   set orp_logs_webhook        "https://discord.com/api/webhooks/..."   -- every category
--   set orp_logs_webhook_money  "https://discord.com/api/webhooks/..."   -- optional, per category
Config = {
    -- Name shown as the sender in Discord
    Username = 'ORP Logs',

    -- Collect messages and send them every N seconds (Discord allows about 30 per minute per webhook)
    BatchSeconds = 5,

    -- true: print what would be sent to the server log instead of sending it (for testing)
    DryRun = false,

    -- Categories: false turns one off. color is the embed colour (decimal RGB).
    Categories = {
        money   = { enabled = true, color = 3066993, title = 'Money' },
        society = { enabled = true, color = 15844367, title = 'Society accounts' },
        job     = { enabled = true, color = 3447003, title = 'Jobs' },
        admin   = { enabled = true, color = 15158332, title = 'Staff' },
        report  = { enabled = true, color = 15105570, title = 'Reports' },
        player  = { enabled = true, color = 9807270, title = 'Players' },
        core    = { enabled = false, color = 9807270, title = 'Core' },
    },
    -- Categories of other resources that are not listed above (police, ems, vehicles, housing, ...): true sends them
    -- under their own name, false drops them. List one above to give it a colour and title, or switch it off.
    OtherCategories = true,

    -- Also log joins and leaves (category player)
    LogJoins = true,
}
