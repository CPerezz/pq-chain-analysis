---
id: contract-25c60e04-fixed-gas-recovery
format: 2
title: A 1,168-copy wallet's two-signature payout fails for good under EIP-8151
status: candidate
severity: CRITICAL
justification: The STATICCALL to the precompile gets a fixed 3,072 gas; no proxy or upgrade path exists.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25c60e04012219f5144698030f13976b03ed559a'
  code: decompiled
  code_url: code/0x08b417379dea69621e151474a028a33ed19219a26491e1387695cf7e130d59e1.sol
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign a transfer of any tokens it holds to a new wallet before EIP-8151 activates; this code has no upgrade
  path.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: 6001610c00fa
  says: the precompile is called with a fixed 3,072 gas
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb8114610098
  says: the dispatcher lists the two payouts, three owner setters and two getters
  for:
  - what
- id: owner-check
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: '805415811517'
  says: the first recovered signer's storage flag must be non-zero
  for:
  - evidence-2
  - what
- id: priv-check
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: '90506003815414158115'
  says: the second recovered signer's storage flag must equal 3
  for:
  - evidence-2
  - what
- id: execute
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: 6024356044356000808a61010684865af1
  says: after both recoveries, the call's destination and calldata come from the signed message, forwarding all
    remaining gas
  for:
  - evidence-2
  - what
- id: addowner
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: '600435600081541415303314151715'
  says: adding an owner requires the slot to be empty and the caller to be this contract
  for:
  - what
- id: rmowner
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: '600435600181541415303314151715'
  says: removing an owner requires the flag to be 1 and the caller to be this contract
  for:
  - what
- id: selfcall
  bytecode: '0x25c60e04012219f5144698030f13976b03ed559a'
  has: 6024356044356000808a
  says: the call's destination is CALLDATALOAD(0x24), not a hardcoded address, so it can be set to this contract
    itself
  for:
  - what
- id: no-proxy
  storage: '0x25c60e04012219f5144698030f13976b03ed559a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: o1
  storage: '0x25c60e04012219f5144698030f13976b03ed559a'
  slot: '0x00000000000000000000000075a1c30d4ceccce289f2d1d63ba70fbe456f87cb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x75a1c30d… is a stored key
  for:
  - action
  - whose
- id: o2
  storage: '0x25c60e04012219f5144698030f13976b03ed559a'
  slot: '0x0000000000000000000000003b7bd10c22eb85ede68d6e5c33696ff7894344be'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x3b7bd10c… is a stored key
  for:
  - action
  - whose
- id: c1
  code: '0x75a1c30d4ceccce289f2d1d63ba70fbe456f87cb'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: c2
  code: '0x3b7bd10c22eb85ede68d6e5c33696ff7894344be'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25c60e04012219f5144698030f13976b03ed559a'
  is: '0'
  says: the wallet holds no ETH
  for:
  - action
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-5ee190e8-fixed-gas-recovery
---

## What happens

A copy of a 1,168-wallet family: an owner and a privileged co-signer must each sign a payout. Both go through a STATICCALL given a fixed 3,072 gas, so every recovery fails and no payout runs. The owner setters run only through that same gated call, so a key cannot be rotated either.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0x25c60e04012219f5144698030f13976b03ed559a#code) gives the ecrecover precompile a fixed 3,072 gas at a STATICCALL.
- [0x9d55b53f](https://etherscan.io/address/0x25c60e04012219f5144698030f13976b03ed559a#code) checks one recovered address against any owner flag and a second against flag 3, then calls the signed destination.

## Reviewer notes

### Mechanism

The same runtime code as 0x5ee190e83ed4f83182da958c10582d60849486af (code hash 0x08b417379dea69621e151474a028a33ed19219a26491e1387695cf7e130d59e1), whose card (contract-5ee190e8-fixed-gas-recovery) gives the path through the code: every payout recovers its signers through one STATICCALL to the precompile with a fixed 0x0c00 (3,072) gas, and the key-changing functions accept only the wallet itself as caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,168 addresses run this code.
- Read at this address: its code (the parent's checks on the bytes, asked here), its two keys 0x75a1…87cb and 0x3b7b…44be (the address arguments of its creating transaction 0x2146c1c0bdd9328c6ea43cfb86b09de9d38c4a359c364ac8477c86c39413fdfa, each stored with flag 3 at the block, neither with code), its ETH and its priced tokens.
- Not read here: whether other keys are stored, and tokens the registry does not price.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the same reasoning on every copy, the facts above read at this address and every check run here. No author or refuter read this address.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 1,168 addresses that run this code.
- 2026-12-07: written by script from the card of 0x5ee190e83ed4f83182da958c10582d60849486af.
