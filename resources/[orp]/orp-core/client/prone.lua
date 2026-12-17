-- Outpost Roleplay: Z-key Prone & Crawl bind (uses Day8Core A12 ToggleProne / IsProne).
RegisterCommand('orp_prone', function()
    if type(ToggleProne) ~= 'function' then return end
    ToggleProne()
end)

RegisterKeyMapping('orp_prone', 'Prone / Crawl', 'keyboard', 'Z')
