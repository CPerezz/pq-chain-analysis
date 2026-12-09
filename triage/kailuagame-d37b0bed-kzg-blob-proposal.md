---
id: kailuagame-d37b0bed-kzg-blob-proposal
format: 2
title: BOB's ZK fault-proof game checks intermediate outputs by a forgeable KZG opening
status: candidate
severity: LOW
justification: Not the portal's respected game type today; a forged opening releases nothing through this check now.
category: quantum-exposure
pattern: PQ-8
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xd37b0bedd9094988a31dbbb6bf77dc97269e742b"
  name: "KailuaGame"
  project: bob
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd37b0bedd9094988a31dbbb6bf77dc97269e742b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
primitive: kzg
checks:
- id: blobhash-required
  source: "0xd37b0bedd9094988a31dbbb6bf77dc97269e742b"
  file: KailuaGame.sol
  lines: [4492, 4499]
  has: "bytes32 hash = blobhash(i);"
  says: "a proposal needs a real L1 blob transaction: initialize reverts if a required blobhash is missing"
  for: [what, evidence-1]
- id: verify-output
  source: "0xd37b0bedd9094988a31dbbb6bf77dc97269e742b"
  file: KailuaGame.sol
  lines: [4593, 4609]
  has: "KailuaKZGLib.verifyKZGBlobProof(proposalBlobHash, blobPosition, outputFe, blobCommitment, kzgProof)"
  says: "a later dispute step checks a claimed intermediate output against the stored blob hash with a KZG proof"
  for: [what, evidence-2]
- id: kzg-precompile
  source: "0xd37b0bedd9094988a31dbbb6bf77dc97269e742b"
  file: KailuaGame.sol
  lines: [2490, 2496]
  has: "(bool _success, bytes memory kzgResult) = KZG.staticcall(kzgCallData);"
  says: "the check is the point-evaluation precompile accepting the caller-supplied value and proof against the blob commitment"
  for: [what, evidence-2]
- id: factory-maps-1337
  call: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  fn: gameImpls(uint32)(address)
  args: [1337]
  is: "0xd37b0bedd9094988a31dbbb6bf77dc97269e742b"
  says: "BOB's dispute game factory maps game type 1337 to this contract"
  for: [what, evidence-3]
- id: game-type
  call: "0xd37b0bedd9094988a31dbbb6bf77dc97269e742b"
  fn: gameType()(uint32)
  is: 1337
  says: "this game reports its own type as 1337"
  for: [notes]
- id: respected-is-1
  call: "0x8adee124447435fe03e3cd24df3f4cae32e65a3e"
  fn: respectedGameType()(uint32)
  is: 1
  says: "BOB's portal currently honors withdrawals proved against game type 1, not 1337"
  for: [justification, evidence-3]
- id: standard-impl-1
  call: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  fn: gameImpls(uint32)(address)
  args: [1]
  is: "0x642d1cc835a81c738313ebe85ed61979a44897bf"
  says: "type 1 is a different, standard Cannon game (filed separately), not this contract"
  for: [notes]
- id: in-use
  logs: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 26431999
  to: 26438999
  min: 1
  says: "BOB's factory created dispute games (of either type) in the day before the block"
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [preimageoracle-70a3e311-fault-proof-blob-opening]
---

## What happens

BOB's Kailua fault-proof game stores each proposal's blob hashes from real L1 transactions, then a dispute step accepts a claimed output once a KZG proof opens that hash to it. Whoever holds the ceremony's secret can open a hash to any value. BOB's portal does not yet trust this game type.

## Evidence

- Lines 4492-4499 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xd37b0bedd9094988a31dbbb6bf77dc97269e742b) require a real blob transaction to start a proposal.
- Lines 4593-4609 of the [same source](https://sourcify.dev/server/repo-ui/1/0xd37b0bedd9094988a31dbbb6bf77dc97269e742b) check a claimed intermediate output with a KZG proof, through the precompile call at lines 2490-2496.
- BOB's [dispute game factory](https://etherscan.io/address/0x96123dbfc3253185b594c6a7472ee5a21e9b1079#readContract) maps type 1337 to this contract, but the [portal](https://etherscan.io/address/0x8adee124447435fe03e3cd24df3f4cae32e65a3e#readContract)'s `respectedGameType()` reads 1 (a different, standard Cannon game).

## Reviewer notes

### Mechanism

A proposal's `initialize()` reads one `blobhash(i)` per claimed output blob straight from the EVM, so the hash is always a real, already-published L1 commitment; it cannot be substituted. A later step, `verifyIntermediateOutput`, accepts an output value for that hash only if `verifyKZGBlobProof` succeeds, which is exactly the point-evaluation precompile (0x0a) accepting the caller's (value, commitment, proof) tuple; with the ceremony's secret an opening for any value verifies. Unlike the OP Stack and Arbitrum cards, this is a validity (ZK) design: Kailua's design intends the output to also be checked by a RISC Zero proof elsewhere in the game, which this review did not examine; this card is only about the KZG opening step.

### Checks

Separate root issue from the ecrecover-style PQ-22 cards: this is a different contract (no PreimageOracle here) and a different mechanism (a direct precompile call inside the game, not a cached oracle answer).

- BOB's portal (`respectedGameType()` = 1) does not currently honor this game type (1337) for withdrawals: a forged opening here cannot today release the portal or bridge's holdings, which are covered instead by [[preimageoracle-70a3e311-fault-proof-blob-opening]] (BOB's respected, standard Cannon game). Games of type 1337 are still being created (seen in the factory's recent logs), alongside type 1.
- Rating: the check guards a game type the portal does not act on, an auxiliary path through which nothing can be taken today. LOW.

### History

- 2026-12-09: reported (KZG opening of a non-respected game type on BOB).

### Questions

- If BOB later makes 1337 the respected type, is the KZG step the only way to win a dispute, or does Kailua's RISC Zero validity proof also need to accept it? That would decide whether a future switch raises this to MEDIUM/HIGH; not established here.
