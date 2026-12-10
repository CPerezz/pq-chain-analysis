---
id: smartaccountproxy-296213ca-signer-upgrade-only
format: 2
title: Smart account's owner key can only be replaced by upgrading its code
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop once the owner's account takes real code; only a self-authorized upgrade replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x296213cae53a3530ce954897c6e1f445db40f057'
  name: SmartAccountProxy
  code: verified
  code_url: https://etherscan.io/address/0x296213cae53a3530ce954897c6e1f445db40f057#code
  copies: 1515
  family: 775f9f4e73d3d81e75569bdf23921cf7
value:
  usd: 711
  basis: held
activity: {}
impact: funds-locked
action: Before the owner's account takes real code, authorize an upgrade to post-quantum verification, or move the
  funds out.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x296213cae53a3530ce954897c6e1f445db40f057'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40'
  says: slot 0 points the proxy at implementation 0x5147ce3947a407c95687131be01a2b8d55fd0a40
  for:
  - evidence-1
  - what
- id: setuponce
  call: '0x296213cae53a3530ce954897c6e1f445db40f057'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Initialized already
  says: the one-time setup already ran and refuses to run again
  for:
  - evidence-1
  - what
- id: owner
  call: '0x296213cae53a3530ce954897c6e1f445db40f057'
  fn: getOwner()(address)
  is: '0xd928ace81df2f0646666791bba50a24f43524bee'
  says: the stored owner at the block
  for:
  - evidence-3
  - justification
  - what
- id: owncode
  code: '0xd928ace81df2f0646666791bba50a24f43524bee'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
  - what
- id: ecrec
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 20604051602081039080840390855afa
  says: a signature is recovered by a call to the ECDSA precompile
  for:
  - evidence-2
  - what
- id: onlyself
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 5b33301461
  says: several state-changing functions require the caller to be the account itself
  for:
  - action
- id: noxfer
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nosetowner
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: setOwner(address)
  absent: true
  says: no setOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nochange
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: changeOwner(address)
  absent: true
  says: no changeOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x296213cae53a3530ce954897c6e1f445db40f057'
  is: '394039840451451346'
  says: the account holds 0.39 ETH
  for:
  - evidence-3
- id: balearly
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x296213cae53a3530ce954897c6e1f445db40f057'
  at: 26000000
  is: '294368840451451346'
  says: it held 0.29 ETH at block 26,000,000
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show slot0 implementation, setup reverts 'Initialized already', owner getOwner has no code, ecrecover present, no owner setter selectors; matches PQ-17 notice."
  claims: "a733c7c49a3b00721effd2d126b4a008d9cf91f24030c9895786a5c559b3a1d0"
related: []
---

## What happens

This smart account forwards calls to a shared implementation and runs a user operation only when it recovers the stored owner's ECDSA signature. No function sets a new owner. If the owner's account takes real code, its signatures stop counting.

## Evidence

- [The account](https://etherscan.io/address/0x296213cae53a3530ce954897c6e1f445db40f057) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40#code) recovers signatures with the ECDSA precompile and dispatches no owner setter.
- [The stored owner](https://etherscan.io/address/0xd928ace81df2f0646666791bba50a24f43524bee) has no code at the block; the account holds 0.39 ETH, up from 0.29 ETH at block 26,000,000.

## Reviewer notes

### Mechanism

The proxy's fallback delegatecalls the implementation named in slot 0. Its initialize(address,bytes) reverts once slot 0 is set. The implementation stores the owner at slot 2 during that setup and recovers the signature with ecrecover against it; it dispatches no transferOwnership, setOwner or changeOwner. Same implementation as the parent card's account, but this account has its own owner and balance.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,515 addresses run this code.
- Ruled out: an owner setter: transferOwnership, setOwner and changeOwner are not dispatched by the implementation.
- Ruled out: the owner already has real code: its code is empty at the block.
- Ruled out: breaks by itself: the recovery forwards the remaining gas, not a fixed amount (as the parent card's bytecode reading shows).
- Ruled out: calls in the 90 days before the block: not read; the card does not say the account is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
