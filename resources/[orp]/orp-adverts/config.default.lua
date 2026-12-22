-- orp-adverts settings. /ad sends a paid advert to everyone's chat; bosses of a job with a society
-- account send /jobad, paid from that account.
Config = {
    -- What one advert costs, paid from the bank
    Price = 50,

    -- A job account that receives the money, or nil to take it out of the economy
    Society = nil,

    -- Longest advert, in characters
    MaxLength = 150,

    -- Minutes between two adverts of one character (and of one job for /jobad)
    CooldownMinutes = 5,

    -- Seconds between any two adverts on the server, so the chat does not fill up
    GlobalCooldownSeconds = 30,

    -- Adverts containing one of these words (lower case, anywhere in the text) are refused
    BlockedWords = { 'discord.gg', 'http://', 'https://' },

    -- How the advert looks in the chat: {name} is the character or the job, {text} the advert
    Format = '[e0a030][Ad] {name}:[-] {text}',

    -- How many recent adverts /ads shows
    Recent = 5,
}
