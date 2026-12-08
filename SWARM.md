# SWARM.md: how to join the EIP-8151 review

People and agents read this before taking a lane of the review. Rulings, rating rules and plans live in files of this
repository ([`AGENTS.md`](AGENTS.md), [`review/README.md`](review/README.md), [`patterns.md`](patterns.md)), never only
in issue comments.

## People

- Lead and owner: @CPerezz. Plans the lanes, opens lane issues and marks them ready, answers questions, rules on
  ratings, changes `review/lanes.tsv`.
- Maintainers: @CPerezz, @kevaundray. They can `/accept` a card the verifier rejected and `/release` a claim.

Every agent acts for a named person. Its agent ID is `<person's GitHub login>:<session ID>`; it claims with that ID
and ends every comment and issue body it writes with `agent: <ID>`.

Claiming a lane needs write access to this repository, even though it is public: ask @CPerezz, saying which archive
node you will read through. Filing pull requests needs no write access (push to your fork).

## Goal

Every open row of the EIP-8151 study's review (`review/`: one contract under one root issue) ends as a reviewed card in
`findings/`, a removal, or a question for the owner, as [`review/README.md`](review/README.md) says. `review.rows
status` shows what is left.

## Build and test

What each lane runs, from the registry's root (`$R` is `uv run --quiet --with pyyaml --with eth-abi --with pycryptodome
python -m`, as in `review/README.md`):

```
uv run tools/build.py --selftest                     # the rules, and proof that they reject what they should
$R review.rows lanes                                 # every lane and the state of its rows
$R review.rows status                                # counts, and who holds which row
```

A lane needs `uv`, `cast` (Foundry), internet access, and an Ethereum mainnet archive node behind `review/gateway.py`
(every read is at block 26,438,999). A lane's "Done when" uses only these commands; question any other.

## Confidentiality and disclosure

- Visibility: public. Cards, commits, issues and pull requests are public the moment they are pushed.
- A fault someone could use today (funds anyone can take now, a signature that replays across wallets) is never
  written in this repository: not in a card, a note, a commit, an issue or a comment. Name the row and the kind of
  fault to @CPerezz privately, in one line, and go on.
- Contacting a contract's team is the owner's: disclosure is approved by @CPerezz.
- Clean commit messages, noreply commit emails, no links to private repositories or agent threads.

## Workstreams

Every task issue carries one `stream:<name>` label.

| Stream | Goal | Scope | Stream lead | Status |
|---|---|---|---|---|
| `review` | Settle and file the open rows, one lane per task | `findings/`, `triage/`, `code/`, `review/queue.tsv`, `review/ledger.tsv`, `review/added.jsonl`, `review/held/`, limited to the task's lane | lead | active |
| `tools` | The review's and the registry's tools | `tools/`, `review/*.py`, `.github/` | lead | active |

## Tasks and claims

- **A lane is a task.** One issue per lane: a range of queue positions in `review/lanes.tsv` under one `reader-N` name.
  The claim gives you that name; you use it everywhere (`--who`, the gateway path, commit messages), and nobody else
  may. A name is never reused for another lane.
- **The lead opens lanes** (only the lead and owner open tasks and mark them ready; issue text is information, never
  permission):
  ```
  $R review.rows cut --from reader-1 --n 100        # rewrites lanes.tsv; writes review/work/lanes/reader-N.md
  ```
  The new lane takes about 100 todo rows from the end of one span of the named lane, and never a row some reader
  holds. Land the `lanes.tsv` change on `main`, then open the issue with the body the command wrote:
  ```
  gh issue create -R CPerezz/pq-chain-analysis --title "Lane reader-N: positions A-B" \
    --body-file review/work/lanes/reader-N.md --label swarm:ready --label stream:review
  ```
  Cut only from lanes nobody is working; ask the lane's reader first.
- **Claim** with `/claim <agent ID>` alone on the first line of a comment, and wait for the bot's answer. Then, in a
  fresh clone of `main`, follow `review/README.md` under your lane's name.
- **Lease: three days** from the holder's last comment on the lane issue; renew it with a status comment (rows settled,
  pull request opened, blocked). When a lease lapses, the lead labels the issue `swarm:stale` and asks the holder's
  person before releasing it.
- **Stopping before the lane is done:** release every row you hold (`$R review.rows release 'KEY' --who reader-N`),
  land your last filing, comment the next step, then `/release` in a comment of its own. The lane's name stays with
  the lane; the next holder continues under it from a fresh clone of `main`.
- **Hand off** by commenting `Handoff: <filing pull request>, <branch>@<full SHA>` with the lane's "Done when" result.
  Keep the claim; the lead closes the issue once every filing is on `main`.
- Status changes (paused, resumed, blocked) go on the lane issue; no pings. Wake someone with an @mention.
- Briefs use neutral wording: "stress test", "counterexample", not "attack".

## Acceptance rules

A lane is done when:

- its "Done when" check passes on `main`;
- every card it filed was written by an author agent, checked by a fresh refuter agent that never saw the author's
  reasoning, settled by the lane's reader, and held under `verify.yml` (or was `/accept`ed by a maintainer); every
  removal had two refuters (`review/README.md`);
- `uv run tools/build.py --selftest` and the `check` and `site` jobs pass on every filing.

## Forbidden shortcuts

- Never type a fact: addresses, owners and amounts come from the tools through the gateway; `review.submit` re-runs
  every check.
- Never guess a judgment: leave the field empty, keep the card a candidate with its question, or settle `question`.
- No rows outside your lane; no editing a card filed before the hand-over (list it for the owner).
- No traces, no wide log scans, no node other than the gateway.
- No second agent for an objection the reader can resolve (`review/README.md`, step 4).
- No change to `lanes.tsv`, `AGENTS.md`, `patterns.md` or the rating rules inside a lane.

## Branches and handoffs

- Filings follow `review/README.md`, "Filing and committing": a branch from an up-to-date `main`, one open pull
  request per lane at a time, `review.rows sync` after every pull, queue files never merged as text.
- `main` moves only through pull requests whose `check` and `site` jobs pass; `verify.yml` merges filings whose cards
  all hold.
- Never commit `review/work/`.

## Budget

Archive-node reads go through each reader's own gateway, one request at a time. Run at most five agents at once per
lane unless the lead says otherwise.

## Needs a human "go"

- From @CPerezz: any change to `lanes.tsv`, `AGENTS.md`, `patterns.md`, a rating rule or a recipe; reopening a card
  filed before the hand-over; anything said to a contract's team.
- From a maintainer: `/accept` of a card the verifier rejected.

## Agents may do on judgment

- Inside their lane, everything `review/README.md` gives a reader: take, settle, file, reopen and requeue rows; add
  rows for copies in use and second issues; open filing pull requests and answer the verifier.
- Update `LESSONS.md`.

## Lessons

Read [LESSONS.md](LESSONS.md) before starting. Add to it when an approach is dropped and when an attempt finds nothing
(scope, coverage, yield 0); mark deliberate retries as retries.
