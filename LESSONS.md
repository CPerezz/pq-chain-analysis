# LESSONS.md: what we tried

Read this before taking a task. An entry is added whenever an approach is dropped, and whenever an attempt finds
nothing: a zero over a known scope is evidence. Say it on your task, in the template's shape; the lead files it here
(SWARM.md, "Lessons, and what to do when something goes wrong"). Newest first. Link evidence (pull request, branch and
SHA, CI run, issue); never paste logs here. Nothing about a fault usable today goes here (SWARM.md, "Confidentiality
and disclosure").

## 2026-12-08: the permit recipe's cards, sampled one by one

- Tried: a reading of 100 of the 2,167 cards the permit recipe filed by script (#191), drawn with seed 8151, each
  through `tools/verify_card.py --prepare` and `tools/verify_card.md`.
- Scope: 100 cards, by @parithosh's agent (model family Claude).
- Yield: 98 hold. 2 cite the base ERC20 `approve` that the token overrides; the override writes the same allowance
  that `permit` writes, so verdict and rating stand and only the line was wrong (#228). A sweep of all 2,167 cards for
  a cited `approve` or `delegate` with a second body in the source flagged 53 more, which #231 and #232 read.
- Retry of: the stored-signer recipe's check, which found one card in ten wrong (entry below).
- Killed by: nothing; the recipe's cards stand. A recipe that cites a function must cite the one that runs: the
  most derived override.
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#200, ethereum/pq-chain-analysis#228, ethereum/pq-chain-analysis#231

## 2026-12-08: a model reviewing every card in CI

- Tried: from 2026-11-23, CI's verifier had Claude review every card a pull request added, against the archive node,
  and merged the pull request when every card held.
- Scope: every filing pull request up to #195.
- Yield: it caught real errors (one recipe card in ten on #193 and #195), but at most about 130 cards an hour (258
  cards took 1 h 55 min on #178), on two logins whose usage limits paused it.
- Retry of: no
- Killed by: the owner's decision of 2026-12-08: CI checks the format and the facts only, and whoever files a card
  runs the same review first (`tools/verify_card.py`), so checking grows with the number of people filing.
- Worth retrying: no.
- Evidence: ethereum/pq-chain-analysis#178, ethereum/pq-chain-analysis#193, ethereum/pq-chain-analysis#195

## 2026-12-08: script-written cards without a review of each (stored signers)

- Tried: the stored-signer recipe writes cards for `rotate-signer-before-migrating` rows by script. Its back-test was
  clean: no card on any of the 754 rows that reviewers had settled otherwise.
- Scope: a random sample of 300 returned rows (seed 8151), of which 41 fit the recipe.
- Yield: the verifier accepted 37 cards and rejected 4 as not affected.
- Retry of: no
- Killed by: one card in ten was wrong although the back-test found none, so a clean back-test does not replace a
  review of each card.
- Worth retrying: yes, with every card checked by its filer before it is filed (`tools/verify_card.py`).
- Evidence: ethereum/pq-chain-analysis#192, ethereum/pq-chain-analysis#193

## 2026-12-08: naming a token by its own symbol

- Tried: the permit recipe titled each card from the token's own name and symbol.
- Scope: the 2,221 returned permit rows the recipe fitted in its dry run.
- Yield: 54 took the name or symbol of a priced token at another address, so their cards would have read "USDT
  holders"; other code named itself an implementation, a template or a proxy.
- Retry of: no
- Killed by: a name read from a contract is that contract's own claim. Both kinds now go to a reader.
- Worth retrying: no
- Evidence: ethereum/pq-chain-analysis#190

## 2026-12-08: findings filed from a scan's claims, unread

- Tried: the EIP-8151 study filed its rows in bulk, by rules, before anyone read the contracts.
- Scope: the 2,477 rows that reviewers have judged since (every outcome but `trusted` in `review/queue.tsv`).
- Yield: 590 rows (24 %) kept the claim as written; 761 were re-rated, 611 removed as not affected, 199 moved to
  another pattern, 268 became questions and 48 were covered by another card.
- Retry of: no
- Killed by: three claims in four did not survive a reading.
- Worth retrying: no. A scan's flag says where to look, never what is true.
- Evidence: the `outcome` column of `review/queue.tsv` at `9e418bf92`

## 2026-12-07: dropping idle rows without review (the idle rule)

- Tried: before the hand-over, rows whose address held nothing and got no call were dropped as "no finding", unread.
- Scope: 27,323 rows of the EIP-8151 study.
- Yield: none filed; the rule decided by value and activity, which `AGENTS.md` says decide neither a card nor its
  rating.
- Retry of: no
- Killed by: the owner's ruling "file everything we find" (2026-12-07); the rows are open again from queue position
  20,000.
- Worth retrying: no
- Evidence: ethereum/pq-chain-analysis#182, ethereum/pq-chain-analysis#185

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
