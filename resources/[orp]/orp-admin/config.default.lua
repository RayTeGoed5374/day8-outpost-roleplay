-- orp-admin settings. Staff need the ace orp.staff, admins orp.admin (7DTD admins always have both).
-- In day8.cfg, for example:  add_ace group.staff orp.staff allow   /   add_ace group.admin orp.admin allow
Config = {
    -- Seconds a player has to wait between two /report messages
    ReportCooldown = 60,
    -- Open reports kept at most (the oldest is dropped first)
    MaxOpenReports = 100,
    -- Longest report text
    MaxReportLength = 300,
    -- Prefix of announcements in chat (colour codes work)
    AnnouncePrefix = '[ff8800]Announcement:[-] ',
    -- Ban duration when /ban gets none: 30m, 12h, 7d, 2w or permanent
    DefaultBanDuration = '7d',
}
