# pq-chain-analysis

What the move to post-quantum cryptography breaks, exposes or leaves unprotected on Ethereum mainnet: the studies that
looked, and what they found, one file per contract and issue. A fork of
[kevaundray/pq-chain-analysis](https://github.com/kevaundray/pq-chain-analysis), where this work started.

- **Rules for findings:** [AGENTS.md](AGENTS.md), for people and agents
- **Join the work:** [SWARM.md](SWARM.md): claim a task, either a question nobody has looked into or a lane, an open
  range of the EIP-8151 review's rows
- **Report:** [REPORT.md](REPORT.md), the census of pre-quantum cryptography in mainnet contracts (November 2026)
- **Check a contract:** <https://ethereum.github.io/pq-chain-analysis/>, the census and every finding of an address

## How it works

```mermaid
flowchart LR
  S["studies/&lt;id&gt;/"] --> T["triage/&lt;id&gt;.md"]
  T -->|reviewed| F["findings/&lt;id&gt;.md"]
  F -->|"pull request: check.yml, verify.yml"| M[(main)]
  M -->|"the outreach board's server pulls"| B["private outreach board"]
  M -->|pages.yml| P["docs/: the public site"]
```

1. A **study** says how something was investigated: goal, setup, procedure, how to reproduce, results, limits. Its
   code lives in another repository, linked at a commit; small result tables sit in its `results/`.
2. A **finding** is one contract and one issue. It starts in `triage/`: `tools/find.py` looks the address up,
   `tools/new_finding.py` writes the facts it reads from the chain at one block, and the author writes the judgment
   and the `checks` that back it. `tools/build.py` checks the format; `tools/verify.py` re-runs the facts and the
   checks on an archive node.
3. Someone other than the author reviews it and moves it to `findings/`. Its card is what readers see; its Reviewer
   notes are never shown.
4. Every pull request and every push to `main` runs `.github/workflows/check.yml`: the rules and their self-test, then every card
   imported into SQLite (`tools/ingest.py`, checked against the files) and the public site's data built from that
   import. `main` takes only pull requests whose `check` and `site` jobs pass.
5. A pull request that adds cards or changes what one claims is also reviewed by `verify.yml` (`tools/verify_pr.py`) once its `check` run ends:
   Claude checks every such card against an archive node (its facts, checks, source, transaction traces and the other
   findings for its contract), and the pull request is merged when every card holds. Otherwise its comment gives the
   reason for each card it rejects; after a fix or a reply, a `/verify` comment reviews those cards again. A pattern
   the pull request adds to `patterns.md` is reviewed too (does an existing pattern already cover its cards?), and
   such a pull request is merged by the owner.
6. After a merge to `main`, `pages.yml` publishes the site with that commit's cards, and the team's private outreach
   board pulls them and rebuilds its database within a minute.

The EIP-8151 study first filed its rows in bulk, by rules, before anyone read the contracts. The rows no one has
reviewed yet are not in `findings/`: they are the open rows of `review/`, each with its old claim, and each leaves the
queue as a card or a removal. A contract that is not in `findings/` is not cleared.

## Layout

| Path | What it holds | Its rules |
|---|---|---|
| `studies/<id>/` | One folder per study | [`studies/README.md`](studies/README.md) |
| `triage/` | New entries until someone else has reviewed them | [`AGENTS.md`](AGENTS.md) |
| `findings/` | One reviewed card per contract and issue | [`AGENTS.md`](AGENTS.md) |
| `review/` | The EIP-8151 review: the rows no one has reviewed yet, their dossiers, its tools and its agents' instructions | [`review/README.md`](review/README.md) |
| `patterns.md` | The patterns (`PQ-n`) findings are grouped by, each with its category and the words a card shows | |
| `code/` | Decompiled code that findings link, for contracts without verified source | [`code/README.md`](code/README.md) |
| `templates/` | Blank forms; `examples/` holds filled ones, which the rules are tested against | |
| `tools/` | `build.py` (the rules and their self-test), `find.py`, `new_finding.py`, `verify.py`, `verify_pr.py` (the pull request verifier), `ingest.py` (every card in SQLite, checked against the files), `site_data.py` (the site's data), `tokens.json` (the tokens a value counts) | Each file's docstring |
| `docs/` | The public site: `index.html`, and `lookup/`, the census per address (a snapshot built outside this repository); CI adds the cards a reader may see | `tools/site_data.py` |
| `REPORT.md` | The census report | |
| `AGENTS.md` | The rules for findings: levels, the file, checks, severity, filing and reviewing | |

## Checking a change

```
uv run tools/build.py --selftest                     # the rules, and proof that they reject what they should
uv run --with pyyaml python tools/ingest.py . /tmp/registry.db && uv run tools/site_data.py /tmp/registry.db /tmp/site
ETH_RPC_URL=<archive node> uv run tools/verify.py findings/<id>.md   # re-run a card's facts and checks
```

## Licence

[CC0 1.0](LICENSE).
