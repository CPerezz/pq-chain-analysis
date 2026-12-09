---
id: entrypoint-ea3e5a86-kzg-opening
format: 2
title: Privacy rollup checks blob data with KZG openings a quantum computer could fake
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  name: "Entrypoint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x2e991c2ae866b46c0ea5775ffea9d52b77ece150"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action:
evidence_level: source
checks:
- id: kzg
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: BlobData.sol
  line: 186
  has: "0x0A, // point evaluation precompile address"
  says: block data in blobs is checked with KZG openings
  for: [what, evidence-1]
- id: post
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Entrypoint.sol
  line: 55
  has: "function post(BlockData memory data, uint256[] memory blobIndices) external {"
  says: sequencers post blocks with their data in blobs
  for: [what]
- id: withdraw
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Withdraw.sol
  line: 31
  has: "function withdraw("
  says: withdrawals prove output leaves of posted blocks
  for: [what, evidence-1]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This optimistic privacy rollup takes blocks whose data sits in blobs, opened with KZG point evaluations when a
block is challenged, and pays withdrawals proven against posted blocks. With the KZG setup's trapdoor a quantum
computer opens a blob to values it does not hold, which can sway a challenge.

## Evidence

- In the [verified source](https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code), BlobData opens blob regions with the point-evaluation precompile, and Withdraw pays outputs of posted blocks.

## Reviewer notes

### Mechanism

Entrypoint.post records a block with blob indices; DepositChallenge, NullifierChallenge, TransactionChallenge and
TreeUpdateChallenge let anyone prove fraud, opening blob data through BlobData (precompile 0x0a) and checking Groth16
transfer proofs. Withdraw pays leaves of blocks past the challenge period. 6 calls in 2025 from one account.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces, grouped by call type.

### Questions

- What does the rollup hold, and can a false opening both hide fraud and win a false challenge?

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
