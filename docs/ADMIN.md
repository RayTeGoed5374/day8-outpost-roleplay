# orp-admin

Player reports and staff tools. Staff need the ace `orp.staff`, admins `orp.admin` (7DTD admins
always have both). In `day8.cfg`, for example:
```
add_ace group.staff orp.staff allow
add_ace group.admin orp.admin allow
add_principal identifier.steam:7656119xxxxxxxxxx group.staff
```

| Command | Who | What |
|---|---|---|
| `/report <text>` | everyone | sends a report to the staff (cooldown `ReportCooldown`) |
| `/staff` | everyone | which staff members are online |
| `/reports` | staff | the open reports (10 at a time) |
| `/closereport <number> [note]` | staff | closes a report; the reporter gets the note when online |
| `/announce <text>` | staff | an announcement to everyone |
| `/kick <id> <reason>` | staff | kicks a player |
| `/ban <id> [30m\|12h\|7d\|2w\|permanent] <reason>` | admin | bans (Steam id and the licence owner, so Family Sharing copies too) |
| `/unban <SteamID64>` | admin | lifts a ban |
| `/bans` | admin | the last bans |

- Staff who join get a line with the number of open reports.
- Reports survive restarts (resource value `reports`, at most `MaxOpenReports`, oldest dropped first).
- Every staff action and report goes to `orp:log` (Discord through orp-logs).
- Exports: `GetOpenReports()`, `AddReport(source, text)`, `CloseReport(id)`.

## Not yet
- Teleport (`/goto`, `/bring`) and spectate: they need Day8 natives that are still planned.
- A staff panel in HTML (needs NUI, ORP 0.2); refunds and a staff tag come with it.

Item icons in the panel come in parts through orp-ui's `orp-icons.js`: one icon too big for one answer is left out and the
others still show.
