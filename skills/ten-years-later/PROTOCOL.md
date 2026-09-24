# Tiger team review protocol

Every member of the tiger team runs this protocol. The member's own `SKILL.md` supplies the
**brief**: who the critic is and what they hunt for. This file supplies how the review is run,
checked and recorded.

> Source of truth: the repository-root `PROTOCOL.md`. Each skill folder holds an identical copy so a
> single skill still works when installed on its own. Edit the root file, then run
> `scripts/sync-protocol.sh`.

## Steps

1. **Resolve the scope.** The invocation argument, if any, narrows the review, for example `the
   migration plan`, `auth`, or a path. With no argument, review the whole design. Done when you
   can state the scope in one sentence.

2. **Assemble the corpus.** Find and list, by path:
   - **Design:** architecture documents, RFCs and design docs (`ARCHITECTURE*`, `docs/architecture*`,
     `docs/design*`, `docs/rfcs/`), and the current plan or spec.
   - **Decision record:** ADRs (`docs/adr/`, `docs/decisions/`), agent instruction files
     (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.cursor/rules`), and any section recording decisions
     made or alternatives rejected.
   - **Prior reviews:** `docs/reviews/`, or wherever earlier tiger-team reviews were written.
   - **Code**, if the design is already partly built and the scope touches it.

   If no design document can be found, ask the user for its path, and stop until you have it.
   Done when every item is a concrete path.

3. **Dispatch the critic in fresh context.** The session running this skill has often written or
   edited the design, and a critic that shares that context inherits its bias. Fresh context is
   the point of the tiger team.
   - If your agent can spawn a subagent with its own context, spawn one.
   - Otherwise, write the critic prompt to a file and ask the user to run it in a new session,
     then continue from step 4 with its output.

   The critic prompt contains, in order: the member's **brief** verbatim; the scope; the corpus
   paths, with the instruction to read each design document in full before writing; and the
   **critic rules** and **finding format** below, verbatim.

4. **Verify every finding.** Open each cited location and confirm the source says what the
   finding claims, and that each quoted phrase appears there. Mark each finding:
   - `verified`: the claim holds as stated;
   - `partial`: it holds, but the design or the decision record qualifies it; write the
     qualification in one or two sentences;
   - `misread`: the design already answers it; say where.

   Check external facts (vendor limits, prices, library behaviour) against their sources where
   you can, and say which ones you could not re-check. Done when every finding carries a mark.

5. **Write the review** to `docs/reviews/<YYYY-MM-DD>-<member>.md`: a header naming the member,
   scope, corpus and commit; findings ranked by cost if wrong, each with its mark; then restated
   rejections; then dropped misreadings, one line each. Leave the design unedited. Acting on the
   findings is the user's decision.

6. **Report** the strongest findings and the review's path. Group them by when they must be
   decided, for example before the schema freezes, before the next phase, or later, because
   that is how the user will act on them.

7. **File issues only when asked.** One self-contained issue per finding, carrying the evidence
   and options in full so it reads without the review file. Cross-link findings that answer the
   same question. Record the issue numbers back in the review file.

## Critic rules

- **Read-only.** Edit, write, move or delete nothing. Run no migrations, start or stop no
  services. Open databases read-only.
- **Findings only.** Say nothing about what is good.
- **Evidence.** Every finding cites a location you actually read and quotes a short phrase from
  it, so the claim can be checked.
- **Privacy.** When the corpus or the code touches real user data, report counts and shapes,
  never the data itself.
- **No repeats.** Read the prior reviews. Raise an earlier finding again only to add something
  materially new, and name the finding you extend.
- **Settled decisions.** The decision record holds choices already argued, with their reasoning.
  A finding that reopens one is a **relitigation**. It belongs in the main list only if it names
  **new information**: a fact, number or consequence the recorded reasoning did not consider.
  Quote the recorded reasoning and say what it missed. A relitigation without new information
  goes in a *Restated rejections* appendix, one line each.
- **Rank** by cost if wrong, largest first. Aim for the 8–20 strongest findings, not every one.

## Finding format

```
### F<n> — <one-line claim>
- Criterion: <which item of the brief this answers>
- Where: <section / file:line — with a short quoted phrase>
- Assumption: <what the design takes as true>
- Why it may be false: <evidence or reasoning>
- Cost if wrong: <S | M | L> — <concrete consequence>
- Simpler alternative: <a specific design or control, not "consider simplifying">
- Relitigates: <no | yes — new information: …>
```
