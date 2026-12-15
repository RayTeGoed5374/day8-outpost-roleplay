# orp-dispatch

Calls to jobs. A player types `/911 <what is happening>` and every police officer on duty sees the
call with the caller's name, the distance and the direction from where they stand. Other resources
raise calls the same way (a death alerts EMS, a robbery or an alarm alerts the police).

## For players
| Command | Calls |
|---|---|
| `/911 <message>` | police |
| `/ems <message>` | EMS |
| `/mechanic <message>` | a mechanic |
| `/taxi <message>` | a taxi |

The commands, their jobs and labels are in `CallCommands`. One call per `CallCooldown` seconds. When
nobody of that job is available, the caller is told right away.

## For jobs
Everyone of the called job who is on duty gets the call (jobs without a duty place: everyone of that
job who is online). Duty itself is orp-core's `/duty`.

| Command | What |
|---|---|
| `/calls` | the open calls of your job, newest first, with distance and direction |
| `/respond <call>` | tells the caller you are coming and your colleagues that you take it |
| `/closecall <call>` | closes a call |
| `/panic` | police and EMS on duty: alerts `PanicAlerts` (police and EMS) to your position |

Calls are kept `CallMinutes` (30) and live in memory; a restart clears them.

## For resource developers
```lua
local ok, callId, receivers = exports['orp-dispatch']:AddCall('police', source, 'Store alarm', pos, 'alarm')
```
`AddCall(job, caller, message, pos, kind)` (caller may be nil for alarms, pos is taken from an
online caller when nil), `GetCalls(job)` (all jobs when nil), `Respond(player, callId)`,
`CloseCall(player, callId)` (0 = console). Event `orp:dispatchCall` (job, call); every call also goes
to `orp:log` category `dispatch`.

## Testing
`resources/[orp-dev]/orp-dispatch-selftest`: 10 checks (calls per job, duty and job checks for
responding, mechanics always on duty, closing).
