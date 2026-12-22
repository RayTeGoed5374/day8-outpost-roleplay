# orp-elections

Elections for mayor (or another office, `Title`). A campaign opens, candidates pay a fee to stand,
then everyone votes at a polling station. The winner holds the office for a term; when the term ends
a new election starts by itself. Everything is in chat.

## The cycle
1. **Campaign** (`CampaignHours`, 48): `/candidate <slogan>` stands for the office (`CandidateFee`,
   1000 from the bank, not refunded). The slogan is announced to everyone.
2. **Voting** (`VotingHours`, 24): `/vote <number>` at a polling station. One vote per Steam account
   (`OneVotePerAccount`), so a second character cannot vote again.
3. **Result:** the most votes wins; a tie is decided by lot. With one candidate that candidate wins
   unopposed; with none the current office holder stays.
4. **Term** (`TermHours`, 168): the winner holds the office until the next winner, also when the term
   is over and a new election runs.

## For players
| Command | Where | What |
|---|---|---|
| `/election` or Press E | anywhere / a polling station | the office holder, the running election and the candidates |
| `/candidate <slogan>` | anywhere | stand in the campaign |
| `/vote <number>` | a polling station | vote during the voting |
| `/election history` | anywhere | the last ten elections |

## For staff
`/election start`, `/election end` (ends the current phase now), `/election cancel` (`orp.admin`, or
the server console). `/pollstation add <id> [label]`, `/pollstation remove <id>`, `/pollstation list`.

## Settings
`PollingStations`, `Title`, `CandidateFee`, `CampaignHours`, `VotingHours`, `TermHours`,
`AutoRepeat`, `OneVotePerAccount`, `Blips`, `BlipIcon`.

## For resource developers
Exports: `GetOffice()` (id, name, since, untilTime, or nil), `IsOfficeHolder(player)`, `GetElection()`
(number, phase, phaseEnds, candidates without vote counts), `StartElection()`. Event
`orp-elections:elected (characterId, name, number)`, for example to give the mayor a job or a key.
Everything goes to `orp:log` category `elections`; votes are logged without the choice.

## How it stores data
Resource values `election` (phase, candidates, who voted), `office`, `history` and `stations`. Phases
move on within a minute, also after a restart.

## Database
`sql/orp-elections.sql`: `orp_elections`. See CONTRIBUTING.md, "Database".
