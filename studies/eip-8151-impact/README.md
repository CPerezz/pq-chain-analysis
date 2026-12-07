---
id: eip-8151-impact
title: "EIP-8151 as written: what breaks, what a migrating account loses, and where its protection does not reach"
authors: [CPerezz]
status: running
started: 2026-11-17
published: null
topic: eip-8151
code: none
spec:
  repo: ethereum/EIPs
  path: EIPS/eip-8151.md
  commit: 8194528a2ee9a4893a398a5871c470ab0ac3b09a
---

## Goal

Find every deployed contract whose behaviour EIP-8151 changes, as specified at the pinned commit:

- what breaks for everyone on activation day (`regression`);
- what is lost when a signer's account takes real code (`migration-hazard`);
- what it means to protect and does not reach (`protection-gap`).

## Setup

- **The change.** `ecrecover` reads the recovered address's code. It returns the address only when the code is empty
  or a 7702 delegation indicator, and empty output otherwise. A successful recovery costs 200 gas more (warm) or 3,100
  more (cold).
- **State** pinned at block 26,438,999. A reth archive node serves traces, state and replays.
- **Engine.** The fork's reference implementation with only the precompile changed. It reproduces real receipts
  exactly.

## Procedure

1. **Inventory.** Every contract creation, and the code each address holds at the pinned block.
2. **Static scan.** Every unique runtime code is scanned for calls to `0x01`: the gas given, how the result is used,
   and what the recovered address is compared with. The scan is checked against verified source and against traces.
3. **Families.** Identical code is grouped. A family is read once and stands for all its copies. The common ways of
   calling the precompile get one template each.
4. **Traces.** The last 100,000 blocks, for every recovery's gas and context.
5. **Replays.** Real transactions of each active family run four ways: today; under EIP-8151; under EIP-8151 with code
   at the recovered signer; with a 7702 delegation there. Failures are re-run with more gas to separate the price from
   the code.
6. **Reading.** Every recovery site with verified source is read and classed by what a signer with code loses.
   Families without source are judged from bytecode, function names, decompiled code and their own traces. Measured
   rules place the rest.
7. **Rating.** By shape and by who can fix it (`AGENTS.md`, "Severity"). Value and activity never lower a rating.
   The entries were filed in bulk, by these rules, before anyone read the contracts.
8. **Review.** Every entry is read again, one contract under one issue at a time (`review/README.md`): an author
   agent writes the card from checks that re-run, a second agent tries to break it, and a reader settles it. Notices
   whose shape a reviewed card fixes (a token permit, a stored or fixed signer) are written by script from the
   contract's own source and state, each saying what it did not read. An address that held nothing at the block and
   that nothing called in the 90 days before it is dropped without review.
9. **Systems around contracts (area S, added 2026-11-25).** Systems that reuse `ecrecover`'s answer outside the call
   that produced it leave no trace on mainnet: the fault-proof oracles below have never received a transaction. They
   are found from code and state instead.
   - **Manufactured calls.** Every code alive at the block that calls a target taken from calldata is called on chain
     state, with nothing sent. Each address argument is aimed at `0x01` and each bytes argument carries a valid
     recovery for our own key. A tracer follows the recovered address into storage, logs, hashes and calls.
   - **Consumers from on-chain registration.** Every dispute game factory, its games, their VM and the VM's oracle.
   - **ERC-4337 validation frames.** Taken from the traces, grouped by the address they recover.
   - **Execution.** Each oracle in use loads one recovery with and without code at the signer. Real bundles are
     replayed with code at a signer that several of their operations recover.
   - **Registries for context.** L2BEAT, DefiLlama and the OP Superchain registry.
   - **Off-chain components.** Code that assumes `ecrecover` reads no state (clients, bundlers, zkVM provers, SDKs,
     tools) is read. It has no address, so the registry holds none of it.

## Reproduce

Not yet possible: the code will be linked at a commit when it is published.

## Results

Filed in `findings/` as reviewed cards. The rows no one has reviewed yet are the open rows of `review/`; a contract that
is not in `findings/` is not cleared.

`results/` holds what the site needs of the scan's code families, from the outreach board's valuation (`value.py
export`, kept with the private board): what each family of more than one address behind a card or a review row holds
(`family_value.csv`, ETH and every priced token, on the date it gives) and the code hashes that run as each
(`code_family.csv.gz`). The site shows a card's family total beside the card's own figure, and finds the cards of
whatever code an address runs.

`results/copies/<family>.txt` lists every address that runs the code of a fixed-gas card (pattern PQ-14) that has
copies: one file per code family, named by the card's `contract.family`, one address per line, the reviewed card's
own among them. A card's `copies` is the number of lines: 29 families, 19,749 addresses. They are the addresses that
hold one of the family's code hashes (`code_family.csv.gz`) at block 26,579,537 (2026-12-07). The count per code hash
is the archive node's own, from its account table, and every address was read back at that block.

One card per family was reviewed. Every other listed address has a card of its own, written by script from the
reviewed one (19,703 cards): its Reviewer notes say so, and `related` names the reviewed card. Such a card never says
more than the reviewed card. Its header facts, its value and its keys are read at the copy. Every check of the
reviewed card is asked of the copy, with the copy's own owner and balance. A sentence, an Evidence bullet, the action,
`whose` or a funds impact stays only while the checks behind it give the reviewed card's answer there; a card that
lost one is a `candidate` and lists what the copy answers differently. Its `activity` counts transactions under this
study's rule (a call, static call or call code to the address), read from the node's call traces of every block
that touched the address since block 18,664,000 (2023-11-27); on the 115 reviewed fixed-gas cards that reading gives
the study's own 90-day counts. `results/copies/no-card.tsv` lists the 17 copies without a card, each with the reason.

## Limits

- Code at a signer is simulated: no account can take real code before the fork.
- Only the precompile's price is measured; other gas changes of the same fork are not.
- Run-time data covers only the traced window. Paths that never ran rely on the scan and on reading.
- Code without source is judged from bytecode. Template copies are compared with their template, not read one by
  one; low-shaped copies are counted, not listed, and copies no rule places are not filed.
- Scam kits are left out: 3,373 code families in which a hidden fixed key drains the deposits through a signature.
  They are counted, not filed.
- Below the value cut (under 0.1 ETH and fewer than 10 addresses) a family is read only when it is busy: 10,000 or
  more lifetime transactions or token transfers at its busiest address (Blockscout counters, 2026-11-20). Of 205 busy
  families, 186 are decided (138 LOW, 34 MEDIUM, 2 HIGH, 12 not affected) and 19 are not. The other families below the
  cut are placed by rules or left unread.
- In the cut, 376 families without source are not settled: decompiling did not show what their recovery authorizes.
- Value is ETH plus 49 tokens at the pinned block.
- The rows still open in `review/` are unreviewed. Cards written by script were read by no agent; each says so in its
  Reviewer notes.
- Area S calls each function once with one filling. A function behind access control is reached only through its
  `owner()`, and tuple arguments are not filled. Selectors that no signature database decodes get six fixed argument
  layouts. Consumers are found for dispute games only. Other systems that answer another chain's computation with an
  L1 precompile would need their own registration graph.
