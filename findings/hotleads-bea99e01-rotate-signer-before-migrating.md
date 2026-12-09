---
id: hotleads-bea99e01-rotate-signer-before-migrating
format: 2
title: 'Hotleads: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No crime report is left at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  name: Hotleads
  code: verified
  code_url: https://etherscan.io/address/0xbea99e0183630efcacebe883657b58b75a14ba9c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95cc8265edf5ab14427f027c4be0746e513b3468'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAddresses before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  file: contracts/Hotleads.sol
  line: 64
  has: require(_recoverSigner(msg.sender, _sig) == SIGNER, "Not on allowlist");
  says: commitACrime recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  file: contracts/Hotleads.sol
  line: 100
  has: function setAddresses
  says: setAddresses changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  file: 'Hotleads.sol'
  line: 62
  has: 'require(CRIMEREPORTS.balanceOf(address(this)) > 0, "No more...");'
  says: 'commitACrime reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  data: '0x1e9feade000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'No more...'
  says: 'a simulated commitACrime fails at line 62: the contract holds no crime report'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  file: 'Hotleads.sol'
  lines: [100, 105]
  has: 'function setAddresses('
  says: 'the owner can stock it again with setAddresses'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xbea99e0183630efcacebe883657b58b75a14ba9c'
  fn: 'owner()(address)'
  is: '0x95cc8265edf5ab14427f027c4be0746e513b3468'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: commitACrime (Hotleads.sol:64) compares the ECDSA-recovered signer with the stored SIGNER, no 1271 selector; onlyOwner setAddresses (line 100) rewrites it; owner is a live EOA"
  claims: "a476e17c945ff510821e9f992a957a2473d5f0fb169071812a2ddc3ba95b1e7c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: commitACrime is shut at the block (opened() read; Hotleads.sol:62); the owner can reopen it with setAddresses (line 100); recovery against the signer, no 1271 selector."
  claims: "ab85f85dfec06b60b2b7ddf484e67a7b7265a4f3c2133001b71072fb3900016b"
related: []
---

## What happens

Hotleads's commitACrime checks the stored signer's ECDSA signature and is shut at the block: the contract holds no crime report to hand out. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [commitACrime](https://etherscan.io/address/0xbea99e0183630efcacebe883657b58b75a14ba9c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAddresses](https://etherscan.io/address/0xbea99e0183630efcacebe883657b58b75a14ba9c#code) changes the signer; only the owner can call it.
- At the block the contract holds no crime report to hand out; the owner can stock it again with [setAddresses](https://etherscan.io/address/0xbea99e0183630efcacebe883657b58b75a14ba9c#code).

## Reviewer notes

### Mechanism

commitACrime (contracts/Hotleads.sol, line 60) recovers a signer on line 64 and tests it on line 64 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAddresses (contracts/Hotleads.sol, line 100) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: opened() is true, but the contract holds no crime report, so commitACrime reverts "No more..." at line 62. The owner, an account without code that has sent transactions, can stock it by sending reports or point it at another collection with setAddresses (line 100); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
