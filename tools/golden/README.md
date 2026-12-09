# The golden set for `tools/verify_card.py`

`verify_card.py` is the check a card passes before it enters `findings/`. This set says how well it does that: cards it must
reject, cards it must not, and the verdict of each. `tools/golden.py` runs and scores it; `cases.tsv` is the set (198 cases).

## What a case is

A line of `cases.tsv`: a case id, its source, the verdict expected (`accept` or `reject`), a commit and a path. The card is read
from git (`git show COMMIT:PATH`), so the set holds no copy of a card and nothing here can drift from the history it came from.

|Kind|Cases|What it is|
|---|---|---|
|`before`|97|The card as a recorded check let it in: the parent of the merge that corrected it, or removed it. Expected: reject|
|`after`|84|The same card after the correction. Expected: accept|
|`remains`|17|A card that two or more readers confirmed, one per pattern that has one, plus the two controls behind #567 and #591: what a pattern says remains must not be rejected. Expected: accept|

Sources, by the task or pull request that made the correction; every card a correction changed is a case, so the counts are the pull
requests' own: #347 (23 signer cards, PR #371), #538 (23), #546 (15), #564 (15, PR #599), #601 (12 removals), #218 (2, PR #259),
#200 (2, PR #228), #203 (3, PR #258), #338 (3: the KZG mechanism claim, one pair, and the removed Kailua entry; these are `triage/`
entries of four discovery pull requests). #338's other corrections are not here: twelve wallet entries carry a category that
`patterns.md` has since changed (PQ-9 was `quantum-exposure`, is `classical-exposure`), so today's check rejects them before and
after alike and a label would be wrong; Momiji and Zasset are rating changes, which the check does not judge; one more only drops
a cross-reference.
The `remains` controls: `contract-0229c005-signed-shortcut-lost` (PQ-19: a reader rejected it because a direct call survives, which
is what the pattern says remains, #567) and `bow-7aa811bc-rotate-signer-before-migrating` (PQ-17: an owner path that mints the same
tokens is not the same act for the same party, #591). PQ-4 has no control: its only twice-confirmed card needs a log read wider
than the 2,000 blocks a node may give.

## Running it

```
uv run tools/golden.py --check          # offline, in CI: the table parses, each card is in git (a shallow clone skips that)
uv run tools/golden.py --selftest       # offline, in CI: the scoring
ETH_RPC_URL=<archive node> uv run tools/golden.py --run claude [--only 347] [--limit 20] [--out DIR]
uv run tools/golden.py --materialize DIR     # the cards as files, for a reader or a harness that is not verify_card.py
uv run tools/golden.py --score DIR           # DIR/<case with : as __>.json = {"verdict", "class", "reason"}, as --answer takes it
```

The reader run is the step for every change to `tools/verify_card.md`, the briefs, a recipe, or the model behind a reader: run
it before and after, and read the misses, not only the rate. CI cannot run it: it needs a node and a model.

## What a label does and does not say

- `before` means a later reading corrected the card, not that every sentence of it was false. In the signer sources (#347, #538, #546:
  61 of the 97) the card said it had not read whether the signed path can still run, and the correction states that it cannot
  (a window that ended, a pause) and who can reopen it. Nothing it said was untrue; AGENTS.md rule 7 asks for the state.
  A reader that judges the claims as written accepts it. The cases test whether the reader enforces the rule.
- A card is judged against the checkout's current findings, not those of its day: a corrected card can come back `duplicate`
  of a sibling filed since (two of #203's).
- `remains` cards are as right as their confirmations: a control the reader rejects may be a card to re-read, not a reader error.

## First run, 2026-12-09

Reader: Claude (`anthropic/claude-sonnet-5-5`), through a one-shot harness: the evidence folder of `verify_card.py --prepare`, the
brief of `tools/verify_card.md`, a snapshot of the card's contract at its block, one round of reads it may ask for. Not the `claude`
CLI reader (not logged in where it ran) and no MCP node tool, so a CLI run can differ. A rejection `tools/verify.py` makes (a fact
the node contradicts) counts as the pipeline's.

|Source|Rejected of those to reject|Rejected of those to accept|
|---|---|---|
|#200, #218, #203, #338 (9 wrong claims)|1 of 9, and not for its claim: a `duplicate` of a sibling filed since|2 of 8 (both `duplicate` of that kind)|
|#347, #538, #546, #564 (76)|0 of 76|0 of 75|
|#601 (12 removals)|6 of 12 (supply equals its cap: closed for good)||
|`remains`||0 of 17|
|**all**|**7 of 97 (7%)**, six for the reason the card was removed|**2 of 100 (2%)**|

One case did not run (`546:artisttoken-034f95d5-rotate-signer-before-migrating:after`: the reader asked twice for a storage slot).

### The same run with one added sentence

The set separates rule variants, which is its use. The same harness, with this sentence appended to the brief and nothing else changed:

> A card on a signed path must say whether that path is live, dormant or closed, from the guards read at the block. Reject it as
> `unproven` when its text says it did not read whether the signed function can still run (a sale that ended, a cap reached, a window),
> or when a guard you can read says the path is not running and the card does not say so. A card that states the state it read is not
> rejected for this.

|Source|Rejected, of the cards to reject|Rejected, of the cards to accept|
|---|---|---|
|#347, #538 (46)|46 of 46|0 of 46|
|#546 (15)|14 of 14 (one did not run)|0 of 15|
|#564 (30)|1 of 15|2 of 15|
|#601 (12 removals)|5 of 12 (6 without the sentence)||
|#200, #218, #203, #338 (17)|0 of 9|1 of 7 (one did not run)|
|`remains`||0 of 17|
|**all**|**66 of 96 (69%)**|**3 of 100 (3%)**|

Read the three false rejects before the rate. Two are corrected #564 cards (`contract-b499e214-rotate-signer-before-migrating`,
`dunediamond-07f4d069-signer-upgrade-only`) that are still `candidate` and carry an open question on exactly this point ("I read no
logs or transactions of this function"): the sentence holds back a card that says it does not know whether the path runs, which is
what AGENTS.md rule 7 asks of a card, so they are not false in substance. The third, `338:onestepproverhostio-a07cd154...:after`,
is rejected for a reason unrelated to the sentence and was accepted without it: one run has noise of a case or two, and neither
table was repeated.

That sentence is not in any rule. It is an experiment, and whether `tools/verify_card.md` should say it is the owner's call.
What it does not touch: #564's 15 first cards never said "Not read here", and the sentence catches 1 of them.
