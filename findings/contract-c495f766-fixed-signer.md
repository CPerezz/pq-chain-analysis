---
id: contract-c495f766-fixed-signer
format: 2
title: A trading contract's ERC-1271 key is fixed in code, lost once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the key's account takes real code; the key sits in the code, so only a new deployment
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  code: bytecode
  code_url: https://etherscan.io/address/0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement with a new key before the key's account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: erc1271-sel
  selector: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 function
  for:
  - what
- id: recover
  bytecode: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  has: 60015afa
  says: the code calls the recovery precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp-key
  bytecode: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  has: 7f000000000000000000000000d3ff34fbe635e294eb29810a9edbef0bbae52a631614
  says: the recovered address is compared with the constant 0xd3ff34fb… written in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrong-sig
  call: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  data: '0x1626ba7e9acb94b80c1b11e8faa0da5a9c9ab5ae3c8e81ba2ea39ccea3fc6b3d43cd0f7e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004050398dc7561f397e8862736afa790de934b6c055b4dd0ea823018a3aaa8b6872ea0a43949729ae8d275a7012a1588cd2c821e1bb7e654d4ba609404c68dd0cb2'
  reverts_with: '0xc6cc12ee'
  says: a compact signature by another key is refused
  for:
  - what
- id: key-eoa
  code: '0xd3ff34fbe635e294eb29810a9edbef0bbae52a63'
  is: empty
  says: the key's account holds no code today, so it still signs
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-live
  nonce: '0xd3ff34fbe635e294eb29810a9edbef0bbae52a63'
  min: 59000
  says: the key's account is in use
  for:
  - evidence-2
- id: no-proxy
  storage: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
  - what
- id: direct-ok
  call: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  data: '0xb1b3d3f60000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd3ff34fbe635e294eb29810a9edbef0bbae52a63'
  is: 0x
  says: the key's own address can call the operator function directly
  for:
  - whose
- id: direct-other
  call: '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  data: '0xb1b3d3f60000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1234000000000000000000000000000000000001'
  reverts_with: '0x16cece48'
  says: another caller is refused, so the contract serves its operator
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda'
  is: 0
  says: the contract holds no WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-c495f766, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract: its isValidSignature (ERC-1271) and three relayed functions accept
    only a compact ECDSA signature by one key written as a constant in its code (no setter, no proxy); the key is
    a plain account with about 59,000 transactions. Re-rated from HIGH to INFORMATIONAL, PQ-17: it breaks only if
    that key''s account moves to real code (a migration notice); the relayed acts stay open to the key by direct
    call. Holds no ETH or WETH; the operator''s own money. A candidate on bytecode evidence. The refuter agreed
    with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks (erc1271-sel, recover, cmp-key, wrong-sig, key-eoa, key-live, no-proxy, direct-ok/other, eth, weth) confirmed on node at 26438999; no other finding for this address"
  claims: "8f9356304f3f83ecb7887e3b4012289c1ed941aa6af81efb0788ce06015d6c86"
related: []
---

## What happens

This unverified contract answers ERC-1271 checks with yes only for a compact ECDSA signature by one key written in code. If that key's account takes real code, the contract stops approving its signatures until redeployed; an EIP-7702 delegation keeps working. It holds no ETH or WETH at the block.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc495f766b0e93999679380a0f8cdc2f7d2fe1cda#code) compares the recovered signer with the constant 0xd3ff34fbe635e294eb29810a9edbef0bbae52a63.
- The [key's account](https://etherscan.io/address/0xd3ff34fbe635e294eb29810a9edbef0bbae52a63) has sent over 59,000 transactions and holds no code at the block.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) reads a 64-byte compact signature (r, vs), recovers it through the precompile at address 1 with all remaining gas (PUSH1 0x01 GAS STATICCALL), and compares the result with a PUSH32 constant 0xd3ff34fbe635e294eb29810a9edbef0bbae52a63 (AND EQ at pc 0x15c7); a mismatch reverts with error 0xc6cc12ee, a match returns 0x1626ba7e. The same recovery and constant gate signed relayed functions (0x08c9fdc9, 0x7570ac98, 0xa2c608ee: deadline and a nonce bitmap in storage). The key's own address also passes a caller check against the same constant (AND CALLER EQ), and a list of other fixed caller addresses is checked by caller; these direct functions (0x61461954, 0x8119c065, 0xb1b3d3f6) do the relayed acts without a signature. Confirmed locally: the runtime code with the first constant swapped for a test key returns 0x1626ba7e for that key's compact signature; the original code reverts with 0xc6cc12ee for it. The key is in the runtime code, the address is no proxy, so nothing replaces it short of a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas on the recovery: the precompile call forwards all gas (GAS STATICCALL), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 or code-size path for a key with code: isValidSignature only recovers ECDSA and compares with the constant.
- Ruled out: the relayed signed calls: the key can do the same acts by calling directly (a call from the key succeeds, another caller reverts with 0x16cece48), so for them only the gasless shortcut is lost; the ERC-1271 answer has no direct twin in this code.
- Ruled out: key unset or already code: the key's account has no code and over 59,000 transactions at the block.
- Ruled out: an update path: no proxy slot is set and the key is a constant in the runtime code; DELEGATECALL targets cannot change this address's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
