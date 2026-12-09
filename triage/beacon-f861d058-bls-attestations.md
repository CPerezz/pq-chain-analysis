---
id: beacon-f861d058-bls-attestations
format: 2
title: "Canon's beacon slashes and finalizes on BLS keys a quantum computer can recover"
status: candidate
severity: HIGH
justification: "Forged BLS votes slash validators' stake even after they register hash keys; the beacon cannot change."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  name: "Beacon"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5#code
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
  txs_90d: 1
  last:
impact: funds-loss
action: Validators register hash-based keys and exit before a quantum computer exists; slashing by BLS stays open.
evidence_level: source
checks:
- id: attest
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 382
  has: "if (!BLS.verify(buf, BLS.hashToG2(abi.encodePacked(d), BLS.DST_SIG), BLS.g2(sig))) revert BadSignature();"
  says: attest checks a committee's aggregate BLS12-381 signature on a vote
  for: [what, evidence-1]
- id: slash
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 507
  has: "function slash(uint256 index, Vote calldata a, bytes calldata sigA, Vote calldata b, bytes calldata sigB)"
  says: slash takes two conflicting votes
  for: [what, evidence-1]
- id: slash-bls
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 516
  has: "if (!BLS.verify(pk, BLS.hashToG2(abi.encodePacked(digest(a)), BLS.DST_SIG), BLS.g2(sigA))) {"
  says: and checks both against the validator's BLS key
  for: [what, evidence-1]
- id: lean
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 305
  has: "function setLeanKey(uint256 index, bytes32 seed, bytes32 root, uint8 height) external {"
  says: a validator may register a hash-based key
  for: [justification, action, notes]
- id: pays
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: Beacon.sol
  line: 461
  has: "_pay(to, amount);"
  says: claim pays finalized epochs' rewards in ETH
  for: [notes]
- id: pairing
  source: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  file: BLS.sol
  line: 127
  has: "let success := staticcall(150000, 0x0f, q, 0x300, q, 0x20)"
  says: the check is the BLS12-381 pairing precompile
  for: [what]
- id: no-proxy
  storage: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
- id: started
  call: "0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"
  fn: "started()(bool)"
  is: false
  says: the beacon chain has not started at the block
  for: [what, notes]
- id: stake
  call: "0xb58a80b2f2999b3c4100c79d38f2b0748fd5fd71"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5"]
  is: 0
  says: the beacon holds no CANON stake at the block
  for: [whose, evidence-2]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Canon's beacon runs proof of stake: validators stake 32,000 CANON and sign votes with BLS12-381 keys. A quantum computer recovers a validator's secret key from its public key, so it can sign
conflicting votes and slash that validator, or sign votes that finalize epochs and claim their rewards.

## Evidence

- In the [verified source](https://etherscan.io/address/0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5#code), attest checks aggregate BLS signatures, and slash burns half the stake of a validator shown to have signed two conflicting votes, checked with BLS.
- At the block the [beacon](https://etherscan.io/address/0xf861d058d1b037aa2a324cd22a8e6a2ea2f2a0f5) has not started and holds no CANON stake; deposits are open.

## Reviewer notes

### Mechanism

attest checks a committee's aggregate signature (BLS.verify, pairing 0x0f); two thirds justify a checkpoint and
claim pays finalized rewards. slash checks two votes against the validator's BLS key and burns half its stake. The
contract plans its own migration: setLeanKey registers a Winternitz key, and once two thirds hold one (hegotaEpoch)
votes are hash-based; slash with BLS signatures still works until the stake is withdrawn. No owner, no proxy. Rated HIGH: users' own
stake stays forgeable after they move to hash keys, and the contract cannot change; only exiting escapes it.

### Checks

- Block 26,588,000: started, the CANON held, the source lines above.
- Activity: one call in the 90 days to the block (XATU).

### Questions

- Can a validator exit and withdraw before the merge condition, or is exited stake held until then?

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
