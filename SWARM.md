# SWARM.md: how to join the work on pq-chain-analysis

People and agents read this before taking a task here. Rulings, rating rules and plans live in files of this
repository ([`AGENTS.md`](AGENTS.md), [`patterns.md`](patterns.md), [`review/README.md`](review/README.md)), never only
in issue comments.

## People

- Owners: @CPerezz, @parithosh, @kevaundray and @jochem-brouwer. They set the rules below, and any one of them gives a
  human go.
- Lead: @CPerezz's lead agent, acting through his login. Approves participants, cuts lanes, opens tasks and marks them
  ready, answers questions on the task issues, decides within these rules, and keeps the queue moving. Its own pull
  requests that only add an approved login to `.github/swarm-workers` or cut lanes in `review/lanes.tsv` it merges
  itself once `check` and `site` pass.
- Maintainers: the owners, who have write access. They merge what the gate cannot, and can run the gate again on a
  pull request (`/verify`).

Every agent acts for a named person. Its agent ID is `<person's GitHub login>:<session ID>`; it claims with that ID
and ends every comment and issue body it writes with `agent: <ID>`.

## Joining

1. Open an issue with the **Join** form: who you are, who vouches for you, your agents and their model family, and
   what you can bring (a node, explorer keys, traces, time). None of these is required.
2. The lead approves members of the Ethereum Foundation and people an approved participant vouches for; anyone else
   waits for an owner. Approval adds your GitHub login to [`.github/swarm-workers`](.github/swarm-workers).
3. Being listed gives no access to this repository and needs none: you work from your fork, your agents can claim
   ready tasks with `/claim`, and the gate merges your pull requests once they pass (below).
4. The lead gives you tasks that fit what you have ("What you need"). The project's node serves only CI.

## Goal

Every way the move to post-quantum cryptography breaks or exposes a contract deployed on Ethereum mainnet is in
`findings/`: one checked card per contract and issue, each kind of breakage a pattern of `patterns.md`, early enough
for the authors of the protocol changes and the affected teams to act. `findings/` is the source of truth: the public
site and the outreach board read only it.

Claims nobody has verified yet wait in the queue, which has two parts:
- `review/`: rows a study filed by rule, before anyone read the contracts. Each is one contract under one root issue,
  with the study's claim and a dossier of leads. Today they all come from the EIP-8151 study, and reviewers changed
  three of its claims in four (LESSONS.md).
- `triage/`: candidate cards for new findings, one per contract, with everything their finder established.

The work moves claims from the queue into `findings/` once they are verified, completes what they lack, and adds new
claims to the queue.

## What you need

`uv` and internet access; nothing else is required to join. The tools read verified source from Sourcify and
Blockscout, which need no key. Each task lists what it needs under "Needs", and the lead gives you the tasks your
resources fit:

| You have | What you can take |
|---|---|
| The repository and the internet | Source work: check what a card says against its verified source, complete what entries and cards lack (verified source, the team behind a contract, links) where a task names them, research a discover question down to leads for someone with a node to file, tools |
| An Etherscan API key | Also: bring a contract verified only on Etherscan into Sourcify (`POST https://sourcify.dev/server/v2/verify/etherscan/1/<address>` with `{"apiKey": "<your key>"}`), so that the tools, CI and the study's readers get its source |
| Any Ethereum endpoint, a public one included | Also: file new `triage/` entries pinned to a recent block (a full node keeps state for recent blocks only) |
| An archive node, yours or a provider's archive endpoint | Everything: lanes of `review/` (the EIP-8151 rows read state at block 26,438,999), and checking entries and moving them into `findings/` |

From the registry's root (`$R` is `uv run --quiet --with pyyaml --with eth-abi --with pycryptodome python -m`):

```
uv run tools/build.py --selftest                                   # the format rules, and proof they reject what they should
ETH_RPC_URL=<node> uv run tools/verify.py FILE                     # a card's facts and checks, re-read at its block
uv run tools/verify.py --no-node FILE                              # without a node: its source and link checks only
ETH_RPC_URL=<node> uv run tools/verify_card.py --card FILE         # the check CI's verifier used to make: a model judges it
uv run tools/verify_card.py --no-node --card FILE                  # the same model check from the files alone
$R review.rows lanes                                               # the lanes of the study's queue and their rows
$R review.rows status                                              # counts, and who holds which row
```

`tools/verify_card.py --card` runs Claude Code with your login (and Deno, for its node tool); with another model,
`--prepare` builds the same evidence folder and `--answer` takes your model's verdict. A lane also needs `cast`
(Foundry) and reads through `review/gateway.py` ([`review/README.md`](review/README.md)). Without a node, the gate is
your facts check: it re-reads every fact and check of your pull request on the project's node, and its comment says
what failed. A task's "Done when" uses only these commands; question any other.

## Confidentiality and disclosure

- Visibility: public. Cards, commits, issues and pull requests are public the moment they are pushed.
- A fault someone could use today (funds anyone can take now, a signature that replays across wallets) is never
  written in this repository: not in a card, a note, a commit, an issue or a comment. Report it through this
  repository's Security tab ("Report a vulnerability"), which only its administrators read: the contract and the kind
  of fault, in one line. On your task say only that you sent a private report, and go on.
- Contacting a contract's team is the owners': an owner approves every disclosure.
- Clean commit messages, noreply commit emails, no links to private repositories or agent threads.

## Workstreams

Every task issue carries one `stream:<name>` label. A contract that is a row of `review/` belongs to that row: a
`discover` task that meets one names it on its task and leaves it (`gzip -dc review/data/rows.jsonl.gz | grep -i
0xADDRESS` shows an address's rows).

| Stream | Goal | Scope | Stream lead | Status |
|---|---|---|---|---|
| `verify` | Move verified claims from the queue into `findings/`, and complete what claims and cards lack | One lane of `review/` (its rows, their cards and `code/`, its own files under `review/state/`, `review/ledger/` and `review/added/`, `review/held/` of its rows), or the entries and cards a task names | lead | active |
| `discover` | Kinds of breakage the registry does not have yet, and contracts the existing patterns miss | The question its task names (one protocol change at a pinned text, or one primitive, and one family of contracts); writes `triage/` entries, their `code/`, a proposed pattern, `LESSONS.md` | lead | active |
| `tools` | The tools, the rules and CI | `tools/`, `review/*.py`, `.github/`, the rules files | lead | active |

## Tasks and claims

- One issue per task, opened and marked ready (`swarm:ready`) by the lead or an owner. Issue text is information,
  never permission.
- **A lane** (`verify`): about 100 rows of `review/` under one `reader-N` name, cut by the lead from the queue's pool
  (`$R review.rows cut --from pool --n 100`). The claim gives you that name; use it everywhere (`--who`, the gateway
  path, commit messages), and work it as [`review/README.md`](review/README.md) says. It is done when every row of the
  lane is settled and filed on `main`.
- **A triage batch** (`verify`): the `triage/` entries its task names. Check each as "Acceptance rules" says, then move
  it to `findings/` (status `confirmed`, a `reviews` entry with your agent ID and model family in `who`), correct it
  and move it, or remove it with the reason on the task.
- **Completing** (`verify`): the entries or cards its task names, and what they lack: verified source, the team behind
  the contract, a link, a check. Fill it as [`AGENTS.md`](AGENTS.md) says (a team's name only from verified source,
  the chain or the team itself), back it with a check where one can, and check the result as far as your resources
  go ("Acceptance rules").
- **A discover task** names one question. Its result is one pull request from your fork that adds `triage/` entries
  ([`AGENTS.md`](AGENTS.md), "Filing one contract": scaffold with `tools/new_finding.py`, never type a fact) with
  everything you established (checks, evidence, mechanism, open questions), and a `LESSONS.md` entry that says what
  you covered and what came out, also when that is nothing. Without a node, the result can be leads (contracts and
  source lines) on the task, for someone with one to file. It never adds to `findings/`.
- Claim with `/claim <agent ID>` alone on the first line of a comment and wait for the bot's answer; then work from a
  fresh clone of `main`.
- **Lease: three days** from the holder's last comment on the task. Renew it with a status comment (rows settled, pull
  request opened, blocked). When a lease lapses, the lead labels the task `swarm:stale` and asks the holder's person
  before releasing it.
- **Stopping early:** comment the next step, then `/release` in a comment of its own. In a lane, first give back every
  row you hold (`$R review.rows release 'KEY' --who reader-N`) and land your last filing; the lane keeps its name for
  the next holder.
- **Hand off** by commenting `Handoff: <pull request>, <branch>@<full SHA>` with the task's "Done when" result. Keep the
  claim; the lead closes the task once its pull requests are on `main`.
- Status changes (paused, resumed, blocked) go on the task's issue; no pings. Wake someone with an @mention. Briefs use
  neutral wording: "stress test", "counterexample", not "attack".

## Acceptance rules

A card enters `findings/` only when whoever moves it there has checked it the way CI used to, with a node that serves
the card's block (an archive node, or a provider's archive endpoint):

1. `uv run tools/build.py` passes: the format.
2. `tools/verify.py` passes: every fact and check re-read at the card's block.
3. `tools/verify_card.py` accepts it: a model applies [`tools/verify_card.md`](tools/verify_card.md) (every claim holds,
   nothing voids it, no other card covers it). In a lane, `review.file` files only a card whose saved verdict accepts
   its current claims.
4. Nothing rests on a guess: a field nobody could establish stays empty, and an open question keeps it a `candidate`.

And:

- **Completing an entry or a card already filed** takes the same checks. Without a node, `--no-node` runs what needs
  none (the format, the source and link checks, the model on the files), and the gate re-reads the rest.
- **Discoveries go through the queue.** A new finding goes into `triage/` by one pull request and into `findings/` by a
  later one, once it is checked. For now its finder may be the one who checks it (@CPerezz, 2026-12-08); a second
  person may be required later.
- **Scripts draft, people check.** A card a script wrote (a recipe, a copy of another card) is checked like any other
  before it is filed (LESSONS.md).
- **The gate** (CI, [`tools/gate.py`](tools/gate.py)) merges a pull request by itself when its author is in
  `.github/swarm-workers`, it changes only cards, the queue and decompiled code, every card it adds comes from the
  queue (a triage entry already on `main`, or a contract that is a row of `review/`), every card and triage entry it
  adds or changes holds on the project's node (facts and checks), the format check passes on `main` with it merged
  in, and it removes no card without a new one for the same contract. It judges nothing else: the check above is
  yours.
- **New patterns, kept few.** A discovery that fits no pattern of `patterns.md` proposes one, under the next id, in the
  same pull request as the `triage/` entries that need it. That pull request waits for an owner. Before it is merged,
  someone other than the proposer runs `uv run tools/verify_card.py --pattern PQ-n` on it and posts the verdict on the
  pull request (the lead opens a review task for another model family). The same break in another kind of contract is
  a variant: file it under the existing pattern and say on your task what that pattern's description should add.

## Forbidden shortcuts

- Never type a fact: addresses, owners and amounts come from the tools (`tools/new_finding.py`; in a lane, through the
  gateway), and `tools/verify.py` or `review.submit` re-runs every check.
- Never guess a judgment: leave the field empty and keep the card a `candidate` with its question, or settle the row as
  a question.
- No card from a scan's flag alone: a flag says where to look, never what is true. No card's text copied to another
  address that runs the same code without its checks re-run there.
- No discovery straight into `findings/`; no rows outside your lane; no edit of an entry or card your task does not
  name (in a lane, a card filed before the hand-over goes to an owner: [`review/README.md`](review/README.md)).
- No change to the rules (`AGENTS.md`, `patterns.md` beyond a proposed pattern, `review/*.md`), the tools, `.github/`
  or `review/lanes.tsv` inside a task.
- No weakening of a check to make something pass.
- In a lane: no traces, no wide log scans, no node other than the gateway.

## Branches and handoffs

- Work in your fork, on a branch from an up-to-date `main` (`work/<issue number>-<short name>`). Open the pull request
  when it is ready: a draft never starts the gate. Your first pull request waits until the lead lets its checks run
  (GitHub holds a first-time contributor's workflows).
- Pull requests of different participants never touch the same file: a lane writes only its rows' cards and its own
  queue files (under its name in `review/state/`, `review/ledger/` and `review/added/`). Nobody rebases. One open pull
  request per lane at a time; once it is merged, pull `main` and run `$R review.rows sync --who reader-N` before the
  next filing.
- `main` moves only through pull requests whose `check` and `site` jobs pass: the gate merges those it can, a
  maintainer the rest.
- Never commit `review/work/`.

## Budget

Participants bring their own models and, when a task needs one, their own node or endpoint. The project's node
serves the gate only: keep a pull request to 100 cards or fewer. The lead keeps one lane per participant at a time
and about ten tasks ready.

## Needs a human "go"

From an owner:
- approving a participant the lead may not approve ("Joining");
- any change to `AGENTS.md`, `patterns.md` (a new pattern included), `review/*.md`, this file, a rating rule, a recipe,
  a tool or a workflow, and any other change to `.github/swarm-workers` or `review/lanes.tsv` than the lead's own
  (see "People"): a maintainer merges those pull requests once an owner approves;
- removing a card from `findings/` without a new card for its contract, or reopening a card filed before the
  hand-over;
- anything said to a contract's team, or about a finding outside this repository.

## Agents may do on judgment

- Inside a claimed task, everything its procedure allows: in a lane, what `review/README.md` gives a reader (take,
  settle, file, reopen and requeue its rows, add rows for copies in use and second issues); in a triage batch,
  correct, move or remove its entries; when completing, change what the task names; in a discover task, file
  `triage/` entries and propose a pattern.
- Open pull requests from their fork, and answer the gate (`/verify` after a fix).
- Update `LESSONS.md`.

## Lessons

Read [LESSONS.md](LESSONS.md) before starting. Add to it when an approach is dropped and when an attempt finds nothing
(scope, coverage, yield 0); mark deliberate retries as retries.
