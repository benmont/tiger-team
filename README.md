# tiger-team

Adversarial architecture reviewers for coding agents. Each skill is one member of the team: a
critic with a single job and a hostile brief. Point one at your design and it comes back with
findings ranked by cost-if-wrong. Nothing about what is good.

| Member | Hunts for |
|---|---|
| `principal-engineer` | Unjustified assumptions, premature abstraction, speculative scale, single points of failure, lock-in, YAGNI. The broadest; run it first. |
| `simplifier` | Components with no job today, and the 80% design that replaces them; audits each component's stated justification. Most valuable before a schema freezes. |
| `completeness-auditor` | Requirements nothing delivers or tests: gaps, untested "done when" criteria, phase seams, unowned obligations. The simplifier's complement. |
| `alternatives-architect` | The simplest, cheapest and lowest-risk alternatives, and which assumptions make your design win. |
| `scaling-skeptic` | Scalability mechanisms with no measured bottleneck behind them. |
| `failure-engineer` | Every failure walked through detection, recovery and time to recover. Aim it at a migration. |
| `ops-reviewer` | Operational cost of each decision, in hours per month. |
| `debt-investor` | Five-year return on each decision, including build-vs-buy and exit cost. |
| `ten-years-later` | What you will regret in a decade, and which decisions freeze with the first real data. |

## How a review runs

Every member follows the same [protocol](PROTOCOL.md):

- **Fresh context.** The critic runs in a subagent, or a new session, that did not write the design.
  A reviewer that shares the author's context inherits the author's bias.
- **Verified findings.** Each finding must quote the location it cites. The running agent then opens
  every citation and marks the finding `verified`, `partial` (holds, but the design qualifies it) or
  `misread` (dropped, with a pointer to where the design already answers it).
- **Settled decisions stay settled.** The critic finds your decision record (ADRs, `AGENTS.md` /
  `CLAUDE.md`, "rejected alternatives" sections). Reopening a recorded decision requires naming new
  information the original reasoning missed. Otherwise the finding goes in a one-line appendix.
- **No repeats.** Each member reads earlier reviews in `docs/reviews/` and extends a prior finding only
  with something new, so running several members builds up coverage instead of noise.
- **Read-only, privacy-aware.** The critic changes nothing and reports counts and shapes of real data,
  never the data itself.
- **A written record.** Each run writes `docs/reviews/<date>-<member>.md`. On request it files one
  self-contained issue per finding, cross-linked.

Every finding has the same shape: the assumption, why it may be false, cost if wrong (S/M/L), a
specific simpler alternative, and whether it reopens a settled decision.

## Install

**Claude Code**

```
/plugin marketplace add benmont/tiger-team
/plugin install tiger-team@tiger-team
```

Then run a member with an optional scope, for example
`/tiger-team:failure-engineer the database migration`.

**Other agents.** The skills use the open `SKILL.md` format, so Codex, Gemini CLI, Cursor and others
can load them. Copy the member folders you want from `skills/` into your agent's skills directory.
Each folder is self-contained. Where an agent cannot spawn a subagent, the protocol writes the critic
prompt to a file for you to run in a new session.

## Which member next?

Start with `principal-engineer`. Then pick by what is about to become expensive to change:

- **Before a schema or wire format freezes:** `simplifier`, then `completeness-auditor` so the cuts did not remove anything a requirement needs.
- **Before a migration or cutover:** `failure-engineer`, scoped to it.
- **Before go-live:** `ops-reviewer`.
- **Once open questions are settled:** `alternatives-architect`, so it compares against the real design.

## Contributing

`PROTOCOL.md` at the root is the source of truth. Each skill carries a copy so it works installed
alone. After editing the root file, run `scripts/sync-protocol.sh`. CI fails if a copy has drifted.

## License

MIT
