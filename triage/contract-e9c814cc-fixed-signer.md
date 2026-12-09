---
id: contract-e9c814cc-fixed-signer
format: 2
title: Signed pulls from this WETH holder stop if its fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; it is fixed in the code, but a guardian can move the funds out.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe9c814cc646e88db3c193e58be67afd9cfdd33b9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 74719
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the signer key's account takes real code, evacuate the tokens to the cold wallet and deploy a copy with a new signer.
evidence_level: bytecode
checks:
- id: pull-signed
  call: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  data: "0x09ded174000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222"
  from: "0x0000000021526b5c055653a55df60b21b73da999"
  reverts_with: "0xf645eedf"
  says: the pull 0x09ded174, sent by its one allowed caller, checks an ECDSA signature (a bad one reverts ECDSAInvalidSignature)
  for: [what, evidence-1]
- id: pull-caller
  call: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  data: "0x09ded174000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xa9101a29"
  says: anyone but the caller 0x0000000021526b5c fixed in the code is refused
  for: [what]
- id: signer
  call: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  fn: SIGNER()(address)
  is: "0x2cf84c0e03b9ada9b9f8d5a885c06fe7ccbef8b9"
  says: the signer is 0x2cf8...f8b9
  for: [what, evidence-2]
- id: signer-fixed
  bytecode: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  has: 7f0000000000000000000000002cf84c0e03b9ada9b9f8d5a885c06fe7ccbef8b9
  says: and is written into the runtime code, an immutable no function changes
  for: [what, justification, evidence-2]
- id: signer-code
  code: "0x2cf84c0e03b9ada9b9f8d5a885c06fe7ccbef8b9"
  is: empty
  says: the signer is a plain key
  for: [justification]
- id: no-1271
  bytecode: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: evacuate
  call: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  data: "0x329946b600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  from: "0x3b155c09802a124ffab2898a37f54614b37e5d1a"
  is: "0x"
  says: the guardian's evacuate succeeds; it sends the listed tokens to the cold wallet 0x6dac...6034
  for: [justification, action, evidence-3]
- id: evacuate-other
  call: "0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"
  data: "0x329946b600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xef6d0f02"
  says: anyone else is refused (NotGuardian)
  for: [evidence-3]
- id: weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xe9c814cc646e88db3c193e58be67afd9cfdd33b9"]
  is: "52885433192747769429"
  says: the contract holds 52.89 WETH
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified contract holds 52.89 WETH and lets one fixed caller pull tokens with a signature from a signer key
written into its code, recovered with ECDSA. If that key's account takes real code, pulls stop for good; its guardian
can still move the tokens to its cold wallet.

## Evidence

- [The pull](https://etherscan.io/address/0xe9c814cc646e88db3c193e58be67afd9cfdd33b9#code) checks an ECDSA signature and is open only to the caller
  0x0000000021526b5c fixed in the code.
- [The contract](https://etherscan.io/address/0xe9c814cc646e88db3c193e58be67afd9cfdd33b9#readContract) names its signer, a plain key written into the runtime
  code, and holds 52.89 WETH.
- [evacuate](https://etherscan.io/address/0xe9c814cc646e88db3c193e58be67afd9cfdd33b9#code) lets the guardian send the tokens to the cold wallet.

## Reviewer notes

### Mechanism

The code is unverified; a decompile shows 0x09ded174 (two addresses, two amounts with the first at most the second, a
nonce kept in a bitmap, a deadline and a compact signature) open only to `0x0000000021526b5c`, an EIP-1967 proxy, and
the one call to the ecrecover precompile on its path. SIGNER, COLD, GUARDIAN and that caller are immutables. evacuate
(guardian only) sends ETH and the listed tokens to COLD; a debug_traceCall moves the whole WETH balance. Under EIP-8151
the signer's signatures stop counting once its account has real code, and no function changes the signer.

### Checks

- Header facts at block 26,590,000; row 244 of the post-snapshot rows (#465, task #534), family `0xf007b1b4`.
- The signer, guardian and cold wallet are plain keys with nonce 0. No event was logged since block 26,438,000.

### Questions

- What does a pull move, and to whom (the selector is not public)? Whose WETH is it?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
