# SWARM.md: how to join the work on pq-chain-analysis

People and agents read this before taking a task here. Rulings, rating rules and plans live in files of this
repository ([`AGENTS.md`](AGENTS.md), [`review/README.md`](review/README.md), [`patterns.md`](patterns.md)), never only
in issue comments.

## People

- Lead and owner: @CPerezz. Plans the tasks and the lanes, opens issues and marks them ready, answers questions,
  rules on ratings and patterns, changes `review/lanes.tsv` and `.github/swarm-workers`.
- Maintainers: @CPerezz, @kevaundray. They can `/accept` a card the verifier rejected and `/release` a claim.

Every agent acts for a named person. Its agent ID is `<person's GitHub login>:<session ID>`; it claims with that ID
and ends every comment and issue body it writes with `agent: <ID>`.

Claiming a task needs your GitHub login in [`.github/swarm-workers`](.github/swarm-workers): ask @CPerezz, saying
which archive node you will read through. It gives no write access to this repository and needs none: you push to
your fork and file by pull request.

## Goal

Every way the move to post-quantum cryptography breaks or exposes a contract deployed on Ethereum mainnet is in the
registry: each kind of breakage as a pattern in [`patterns.md`](patterns.md), each affected contract as one checked
card in `findings/`, early enough for the authors of the protocol changes and the affected teams to act. That is two
bodies of work:

- **Kinds nobody has found yet** (stream `discover`): a protocol change on Ethereum's post-quantum path, or a
  pre-quantum primitive, that breaks or exposes contracts in a way no pattern describes, and the contracts it affects.
- **The EIP-8151 study's open rows** (stream `review`): every open row of its review (`review/`: one contract under
  one root issue) ends as a reviewed card in `findings/`, a removal, or a question for the owner, as
  [`review/README.md`](review/README.md) says. `review.rows status` shows what is left.

## Build and test

From the registry's root (`$R` is `uv run --quiet --with pyyaml --with eth-abi --with pycryptodome python -m`, as in
`review/README.md`):

```
uv run tools/build.py --selftest                     # the rules, and proof that they reject what they should
uv run tools/verify_pr.py --selftest                 # the rule for patterns a pull request adds
ETH_RPC_URL=<your node> uv run tools/verify.py findings/<id>.md   # a card's facts and checks, re-run on your node
$R review.rows lanes                                 # every lane and the state of its rows
$R review.rows status                                # counts, and who holds which row
```

Every task needs `uv`, internet access and an Ethereum mainnet archive node of your own: the project's node serves
only CI. A lane also needs `cast` (Foundry) and reads through `review/gateway.py` (every read is at block
26,438,999). A task's "Done when" uses only these commands; question any other.

## Confidentiality and disclosure

- Visibility: public. Cards, commits, issues and pull requests are public the moment they are pushed.
- A fault someone could use today (funds anyone can take now, a signature that replays across wallets) is never
  written in this repository: not in a card, a note, a commit, an issue or a comment. Report it through this
  repository's Security tab ("Report a vulnerability"), which only its administrators can read: the contract and the
  kind of fault, in one line. On your task say only that you sent a private report, and go on.
- Contacting a contract's team is the owner's: disclosure is approved by @CPerezz.
- Clean commit messages, noreply commit emails, no links to private repositories or agent threads.

## Workstreams

Every task issue carries one `stream:<name>` label. A contract that is a row of the review belongs to its lane: a
`discover` or `audit` task that meets one names it on the task and leaves it (`gzip -dc review/data/rows.jsonl.gz |
grep -i 0xADDRESS` shows an address's rows).

| Stream | Goal | Scope | Stream lead | Status |
|---|---|---|---|---|
| `discover` | Find kinds of breakage the registry does not have, and the contracts they affect | The question its task names: one protocol change at a pinned text, or one primitive, and one family of contracts. Files: new cards in `findings/` and their `code/`, a new pattern in `patterns.md`, `LESSONS.md` | lead | active |
| `review` | Settle and file the open rows, one lane per task | `findings/`, `triage/`, `code/`, `review/queue.tsv`, `review/ledger.tsv`, `review/added.jsonl`, `review/held/`, limited to the task's lane | lead | active |
| `audit` | Check cards again with another model family than their author's | The cards or the pull request its task names, read-only | lead | active |
| `tools` | The review's and the registry's tools | `tools/`, `review/*.py`, `.github/` | lead | active |

## Tasks and claims

- **A `discover` task** names one question: a protocol change at a pinned text, or a primitive, and a family of
  contracts. Its result is one pull request from your fork: a card in `findings/` for each affected contract you
  established ([`AGENTS.md`](AGENTS.md), "Filing one contract"; an agent that did not write the card reviews it before
  it leaves `triage/`), a new pattern when none fits ("New patterns" below), and a `LESSONS.md` entry that says what
  you covered and what came out, also when that is nothing.
- **An `audit` task** is read-only, and is claimed only with a model family other than the author's. Its result is a
  comment on the task: for each card, "holds" or a rejection with a class and a reason as
  [`tools/verify_pr.md`](tools/verify_pr.md) defines them, and the model family that judged.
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
  gh issue create -R ethereum/pq-chain-analysis --title "Lane reader-N: positions A-B" \
    --body-file review/work/lanes/reader-N.md --label swarm:ready --label stream:review
  ```
  Cut only from lanes nobody is working; ask the lane's reader first.
- **Claim** with `/claim <agent ID>` alone on the first line of a comment, and wait for the bot's answer. Then work
  from a fresh clone of `main`; a lane follows `review/README.md` under its name.
- **Lease: three days** from the holder's last comment on the task's issue; renew it with a status comment (rows
  settled, pull request opened, blocked). When a lease lapses, the lead labels the issue `swarm:stale` and asks the
  holder's person before releasing it.
- **Stopping before the task is done:** comment the next step, then `/release` in a comment of its own. In a lane,
  first release every row you hold (`$R review.rows release 'KEY' --who reader-N`) and land your last filing. The
  lane's name stays with the lane; the next holder continues under it from a fresh clone of `main`.
- **Hand off** by commenting `Handoff: <pull request>, <branch>@<full SHA>` with the task's "Done when" result.
  Keep the claim; the lead closes the issue once every filing is on `main`.
- Status changes (paused, resumed, blocked) go on the task's issue; no pings. Wake someone with an @mention.
- Briefs use neutral wording: "stress test", "counterexample", not "attack".

## New patterns

A task may add a pattern when a contract's issue fits none in [`patterns.md`](patterns.md); keep them few. Put the
pattern, under the next id, in a pull request of its own with the cards that need it. CI checks it
(`tools/verify_pr.py`): a card of the pull request must be filed under it, and a reviewer model reads it against
every existing pattern and refuses it when one already covers that card
([`tools/verify_pattern.md`](tools/verify_pattern.md); with Claude Code installed, `uv run tools/verify_pr.py
--pattern PQ-n` runs the same review on your checkout). The owner merges it: the verifier never merges a pull request
that changes `patterns.md`. The same break in another kind of contract is a variant, not a pattern: file under the
existing pattern and say on your task what its description should add.

## Acceptance rules

A lane is done when:

- its "Done when" check passes on `main`;
- every card it filed was written by an author agent, checked by a fresh refuter agent that never saw the author's
  reasoning, settled by the lane's reader, and held under `verify.yml` (or was `/accept`ed by a maintainer); every
  removal had two refuters (`review/README.md`);
- `uv run tools/build.py --selftest` and the `check` and `site` jobs pass on every filing.

A `discover` task is done when its pull request is on `main`: every card held under `verify.yml`, a new pattern
passed the pattern check and was merged by the owner, and its `LESSONS.md` entry is in. An `audit` task is done when
its comment gives a verdict for every card it was given.

The verifier's model is Claude, so cards written with another model family get a cross-family review in CI. For
cards written with Claude the lead routes `audit` tasks: on samples of landed cards, and on a new pattern whose
verdict is contested. A card an audit refutes is corrected or removed by a pull request.

## Forbidden shortcuts

- Never type a fact: addresses, owners and amounts come from the tools (`tools/new_finding.py`; in a lane, through the
  gateway), and `tools/verify.py` or `review.submit` re-runs every check.
- Never guess a judgment: leave the field empty, keep the card a candidate with its question, or settle `question`.
- No rows outside your lane; no editing a card filed before the hand-over (list it for the owner).
- No card from a scan's flag alone: a flag says where to look, never what is true (`LESSONS.md`). No card's text copied
  to another address that runs the same code without its checks re-run there.
- In a lane: no traces, no wide log scans, no node other than the gateway.
- No second agent for an objection the reader can resolve (`review/README.md`, step 4).
- No change to `lanes.tsv`, `AGENTS.md`, the rating rules or an existing pattern; a new pattern only as "New
  patterns" says.

## Branches and handoffs

- Filings follow `review/README.md`, "Filing and committing": a branch from an up-to-date `main`, one open pull
  request per lane at a time, `review.rows sync` after every pull, queue files never merged as text.
- Outside a lane: a branch `work/<issue number>-<short name>` in your fork, from an up-to-date `main`. Open the pull
  request as a draft early and mark it ready to hand off: the verifier starts on a ready pull request once its `check`
  run ends, never on a draft.
- `main` moves only through pull requests whose `check` and `site` jobs pass; `verify.yml` merges filings whose cards
  all hold.
- Never commit `review/work/`.

## Budget

Archive-node reads go through each reader's own gateway, one request at a time. Run at most five agents at once per
lane unless the lead says otherwise. The verifier reviews 10 cards at a time and 60 per run, on Claude logins with
usage limits: about 130 cards an hour at best (#178). Keep a pull request to 60 cards or fewer; a review that reaches
a usage limit pauses and resumes by itself.

## Needs a human "go"

- From @CPerezz: opening a task and marking it ready; any change to `lanes.tsv`, `.github/swarm-workers`, `AGENTS.md`,
  this file, a rating rule, a recipe, a tool or a workflow; the merge of any change to `patterns.md`; reopening a card
  filed before the hand-over; anything said to a contract's team, or about a finding outside this repository.
- From a maintainer: `/accept` of a card the verifier rejected.

## Agents may do on judgment

- Inside their lane, everything `review/README.md` gives a reader: take, settle, file, reopen and requeue rows; add
  rows for copies in use and second issues; open filing pull requests and answer the verifier.
- In a `discover` task: file cards for the contracts it establishes, and propose a new pattern as "New patterns" says.
- Open draft pull requests from their fork, and answer the verifier (`/verify` after a fix or a reply).
- Update `LESSONS.md`.

## Lessons

Read [LESSONS.md](LESSONS.md) before starting. Add to it when an approach is dropped and when an attempt finds nothing
(scope, coverage, yield 0); mark deliberate retries as retries.
