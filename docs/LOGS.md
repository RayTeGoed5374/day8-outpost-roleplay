# orp-logs

Sends ORP logs to Discord: money, society accounts, jobs, staff actions, reports and joins/leaves.
Every ORP resource raises `orp:log` (category, message, data); orp-logs collects them and sends one
embed per category every few seconds, so Discord's rate limit (about 30 per minute per webhook) is
never hit.

## Setup (server owner)
The webhook addresses are secrets: anyone who has one can post in your channel. **They do not go in
`config.lua`**, because players receive that file. Put them in `day8.cfg`, which stays on the server:
```
day8_httpAllow "discord.com"
set orp_logs_webhook        "https://discord.com/api/webhooks/..."   # every category
set orp_logs_webhook_money  "https://discord.com/api/webhooks/..."   # optional: own channel per category
```
Categories: `money`, `society`, `job`, `admin`, `report`, `player`, `core`. In `config.lua` you can
switch a category off, change its colour and title, the batch interval and the sender name.
Without a webhook, logs are dropped quietly (only the server log keeps them).

## Testing
`DryRun = true` in `config.lua` prints the Discord payload to the server log instead of sending it.

## For resource developers
`TriggerEvent('orp:log', 'admin', 'Mia closed report #4')`, or `exports['orp-logs']:Log(category, message)`.
Messages longer than 900 characters are cut; a queue holds at most 200 messages per category while
Discord is unreachable, and a 429 from Discord pauses sending for 15 s.
