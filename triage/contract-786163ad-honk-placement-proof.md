---
id: contract-786163ad-honk-placement-proof
format: 2
title: Tall Grass's landscape places entities on quantum-forgeable Honk proofs
status: candidate
severity: CRITICAL
justification: Forged proofs could place the edition's remaining entities; no way to change the check is known.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x786163ade83bf2bd14d096f6a529aa1853e15ee1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x786163ade83bf2bd14d096f6a529aa1853e15ee1#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xfffbf521b5b7cf1a37b1dd5bdf16dae31f423fff"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Plan a post-quantum placement path before quantum computers arrive; the entities contract accepts no other landscape.
evidence_level: bytecode
checks:
- id: v1
  bytecode: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  has: e0a8d53f09f329df99a206ca929118d857ce3bdf
  says: 'the landscape''s code embeds the Honk claim verifier 0xe0a8d53f as a constant'
  for:
  - what
  - evidence-1
  - justification
- id: v2
  bytecode: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  has: b2db78e5b03e254712d80c62e165fea3cac9029f
  says: 'the landscape''s code embeds a second Honk verifier, 0xb2db78e5, as a constant'
  for:
  - notes
- id: invalid
  selector: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  fn: InvalidProof()
  says: 'the landscape''s code has an InvalidProof error'
  for:
  - what
- id: pairing
  source: '0xe0a8d53f09f329df99a206ca929118d857ce3bdf'
  file: src/verifiers/ClaimVerifier.sol
  line: 1863
  has: '(bool success, bytes memory result) = address(0x08).staticcall(input);'
  says: 'the claim verifier ends in the BN254 pairing precompile at address 8'
  for:
  - what
  - evidence-1
  - justification
- id: landscape
  call: '0x813492045b2ace94219ff67744da02aea02671cc'
  fn: 'landscape()(address)'
  is: '0x786163aDe83bF2bd14d096F6a529AA1853e15ee1'
  says: 'the Tall Grass entities contract names this landscape as the only one allowed to place entities'
  for:
  - what
  - evidence-2
- id: place
  source: '0x813492045b2ace94219ff67744da02aea02671cc'
  file: src/Entities.sol
  line: 133
  has: 'function place(uint256 number, address to) external onlyLandscape {'
  says: 'placing an entity is open to the landscape only'
  for:
  - what
  - evidence-2
- id: mint
  source: '0x813492045b2ace94219ff67744da02aea02671cc'
  file: src/Entities.sol
  line: 140
  has: '_mint(recipient, number);'
  says: 'placing mints the entity''s token'
  for:
  - what
  - evidence-2
- id: publicclaim
  tx: '0xee12f6bb9595bcf803bd4a88b5a349ec892a4c32bf7672fc490d772d2b8d2778'
  to: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  ok: true
  says: 'a placement call (selector 0xb24d40bf) from an account other than the owner succeeded'
  for:
  - evidence-3
  - what
- id: minted
  logs: '0x813492045b2ace94219ff67744da02aea02671cc'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26558611
  to: 26558611
  count: 1
  says: 'in that block the entities contract minted one token'
  for:
  - evidence-3
- id: edition
  call: '0x813492045b2ace94219ff67744da02aea02671cc'
  fn: 'editionSize()(uint256)'
  is: '110'
  says: 'the edition has 110 entities'
  for:
  - justification
  - notes
- id: placed
  call: '0x813492045b2ace94219ff67744da02aea02671cc'
  fn: 'totalPlaced()(uint256)'
  is: '12'
  says: '12 entities have been placed so far'
  for:
  - justification
  - notes
- id: noproxy
  storage: '0x786163ade83bf2bd14d096f6a529aa1853e15ee1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the landscape has no EIP-1967 implementation: it is not a proxy'
  for:
  - justification
  - action
- id: once
  source: '0x813492045b2ace94219ff67744da02aea02671cc'
  file: src/EntitiesAdmin.sol
  line: 77
  has: 'if (landscape != address(0)) revert LandscapeAlreadySet();'
  says: 'the entities contract''s landscape can be set only once'
  for:
  - action
  - justification
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This landscape places the entities of the Tall Grass edition: a placement mints an entity once a Honk proof over BN254 verifies, and anyone may submit one. With the setup's secret, which a quantum computer could recover, forged proofs could place the edition's remaining entities.

## Evidence

- [The landscape's code](https://etherscan.io/address/0x786163ade83bf2bd14d096f6a529aa1853e15ee1#code) holds its [claim verifier](https://etherscan.io/address/0xe0a8d53f09f329df99a206ca929118d857ce3bdf#code) as a constant; that verifier ends in a BN254 pairing.
- [The entities contract](https://etherscan.io/address/0x813492045b2ace94219ff67744da02aea02671cc#code) lets only this landscape place, and placing mints the entity.
- [A placement](https://etherscan.io/tx/0xee12f6bb9595bcf803bd4a88b5a349ec892a4c32bf7672fc490d772d2b8d2778) sent by an account other than the owner succeeded and minted an entity.

## Reviewer notes

### Mechanism

The landscape (unverified) is called with selector 0xb24d40bf; in the placement transactions it reads the EIP-2935 block-hash history, calls the Honk claim verifier 0xe0a8d53f (verified, ClaimVerifier.sol, a Barretenberg Honk verifier whose last step is the pairing at line 1863, with its transcript library by delegatecall), then calls `place(number, to)` on the entities contract 0x81349204 (Entities.sol lines 133-140), which mints the entity. A second Honk verifier 0xb2db78e5 is called by selector 0xcd1b9224. Both verifier addresses are PUSH20 constants in the runtime code, and the landscape is not a proxy, so the proof check cannot be swapped unless an unverified setter exists. Placement is open: account 0xb630abd9 placed entity #42. With the trapdoor, a forged proof passes the same check, so the 98 entities not yet placed (of 110) could be placed by whoever forges.

### Checks

- Header facts: this address at block 26,590,000; unverified; owner 0xfffbf521.
- Value: the landscape holds placed entities (unpriced NFTs), so `value.usd` is 0.
- The verifiers were not filed separately: this landscape is their only caller.
- The entities contract's own cartridge claims use device ECDSA keys, a separate pattern not judged here.

### Questions

- What the claim proof states (a walk across the landscape, a hidden secret, a block hash) and whether the recipient is bound by it were not established: the landscape's source is not published.
- Whether an owner function can replace the verifiers was not established; the rating assumes it cannot (rule 4).

### History

- 2026-12-09: created at block 26,543,196 (task #465: deployed after the study's snapshot). Judgment written: immutable BN254 Honk proofs gate the placement (mint) of an art edition; CRITICAL by rule 4, nobody shown able to change the check.
