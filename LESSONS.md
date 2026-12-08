# LESSONS.md: what we tried

Read this before taking a lane. Add an entry whenever an approach is dropped, and whenever an attempt finds nothing: a
zero over a known scope is evidence. Newest first. Link evidence (pull request, branch and SHA, CI run, issue); never
paste logs here. Nothing about a fault usable today goes here (SWARM.md, "Confidentiality and disclosure").

## 2026-12-07: dropping idle rows without review (the idle rule)

- Tried: before the hand-over, rows whose address held nothing and got no call were dropped as "no finding", unread.
- Scope: 27,323 rows of the EIP-8151 study.
- Yield: none filed; the rule decided by value and activity, which `AGENTS.md` says decide neither a card nor its
  rating.
- Retry of: no
- Killed by: the owner's ruling "file everything we find" (2026-12-07); the rows are open again from queue position
  20,000.
- Worth retrying: no
- Evidence: CPerezz/pq-chain-analysis#182, CPerezz/pq-chain-analysis#185

## Template

```
## <date>: <short name of the approach>

- Tried: <what was attempted, by which lane or issue>
- Scope: <rows, positions, or issue covered; coverage>
- Yield: <what it found; 0 is a valid entry>
- Retry of: <no | earlier entry>
- Killed by: <the concrete reason it failed or stopped; "-" for a completed zero-yield pass>
- Worth retrying: <no | yes, if ...>
- Evidence: <links: pull request, issue, branch@SHA, CI run>
```
