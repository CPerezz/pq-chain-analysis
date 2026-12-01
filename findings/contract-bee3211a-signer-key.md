---
id: contract-bee3211a-signer-key
format: 2
title: Market maker's signer key could be forged by a quantum computer
status: candidate
severity: LOW
justification: A forged signer key lets Permit2 pull the tokens; LOW, the live owner alone can swap the signer.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  code: decompiled
  code_url: code/0x584580c37e7bc6056aded08ac4938178fbab186363d4c9c5a6455dedd8c47a29.sol
  proxy_of: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  copies: 1
  upgradeable: 'yes'
  admin: '0x29dfb2d5341fd10cb99f191970d8ac85948fbf44'
value:
  usd: 10419984
  whose: operator
  basis: held
activity:
  txs_90d: 435657
impact: funds-loss
action: Set the signer to a contract with no ECDSA key that checks a post-quantum signature through ERC-1271.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 60015afa1561081457
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: ivs-signer
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 609a54169060405160208101917f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: isValidSignature loads the signer from slot 0x9a and hashes the message with the Ethereum signed-message
    prefix
  for:
  - evidence-1
  - justification
  - what
- id: checker-cmp
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 905073ffffffffffffffffffffffffffffffffffffffff8083169116145f6130eb56
  says: the recovered address is compared with the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: checker-1271
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 7f1626ba7e0000000000000000000000000000000000000000000000000000000087
  says: when ECDSA does not match, the signer is asked through ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - justification
- id: fwd-cmp
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 610d6b610d52609a54
  says: the forwarder functions compare their ECDSA-recovered address with the same slot-0x9a signer
  for:
  - action
- id: setter
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 6112bd82603354163314612454565b16807fffffffffffffffffffffffff0000000000000000000000000000000000000000609a541617609a55
  says: a function checks the caller against the owner (slot 0x33) and writes a new signer to slot 0x9a
  for:
  - action
  - evidence-3
  - justification
- id: ew-owner
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 73ffffffffffffffffffffffffffffffffffffffff6033541690611aa93383
  says: emergencyWithdraw compares the caller with the owner, who can take the tokens out directly
  for:
  - whose
- id: signer
  call: '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  data: '0x61acbdcb'
  is: '0x000000000000000000000000e9f191c09679a745a1d7a7f20658681b18d9a31a'
  says: the stored signer is 0xe9f191c0…
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xe9f191c09679a745a1d7a7f20658681b18d9a31a'
  is: empty
  says: the signer is an account without code
  for:
  - what
- id: owner
  call: '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  fn: owner()(address)
  is: '0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569'
  says: the owner is 0x97f7d409…
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: owner-code
  code: '0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569'
  is: 245
  says: the owner has sent 245 transactions and is live
  for:
  - action
  - evidence-3
  - justification
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  is: 1690913111680985347081
  says: the contract holds about 1,691 WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  is: 1910892943496
  says: the contract holds about 1.91M USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  is: 4661733428995
  says: the contract holds about 4.66M USDT
  for:
  - what
- id: p2-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: Permit2 may spend all its WETH
  for:
  - evidence-2
  - what
- id: p2-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: 115792089237316195423570985008687907853269984665640564039457583250457523397069
  says: Permit2 may spend all its USDC
  for:
  - evidence-2
  - what
- id: p2-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: Permit2 may spend all its USDT
  for:
  - evidence-2
  - what
- id: p2-1271
  source: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  file: src/pkgs/permit2/src/libraries/SignatureVerification.sol
  line: 43
  has: IERC1271(claimedSigner).isValidSignature(hash, signature)
  says: Permit2 asks an owner with code through ERC-1271 isValidSignature
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (implementation bytecode strings and selectors, operator and admin reads, sibling check)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-bee3211a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ECDSA is tried before ERC-1271, so the new signer must be a contract account with no
    secp256k1 key; an EIP-7702-delegated EOA with a PQ isValidSignature stays forgeable. The card should say so
    (rating LOW unchanged). (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): a market maker''s contract holding about 1,691 WETH, 1.91M USDC and
    4.66M USDT (Permit2 may spend all three) approves any hash its stored signer signs with ECDSA, tried before
    an ERC-1271 fallback. The live owner alone can set the signer to a contract with no ECDSA key: one known operator
    changes a setting, LOW. Re-rated MEDIUM to LOW. The refuter objected that a delegated EOA would still pass the
    ECDSA branch; the reader corrected the action to a contract with no ECDSA key.'
related: []
---

## What happens

The contract holds about 1,691 WETH, 1.91M USDC and 4.66M USDT and lets Permit2 spend all three. It approves any hash signed with the ECDSA key of its signer 0xe9f191c0…, an account without code. Whoever forges that key can sign Permit2 transfers that take these tokens.

## Evidence

- The [implementation](https://etherscan.io/address/0xe89e1c84076dbd917f6d71608db579d3f4995487#code) checks isValidSignature against the stored signer, by ECDSA first and ERC-1271 second.
- The [contract](https://etherscan.io/address/0xbee3211ab312a8d065c4fef0247448e17a8da000) stores signer 0xe9f191c0… and gives Permit2 unlimited allowances on WETH, USDC and USDT.
- Only the [owner](https://etherscan.io/address/0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569), an account without code, can replace the signer.

## Reviewer notes

### Mechanism

EIP-1967 proxy to the unverified implementation 0xe89e1c84. isValidSignature(bytes32,bytes) (dispatcher 0x1626ba7e -> 0x04de) loads the signer from slot 0x9a, wraps the hash as an Ethereum signed message (offset 0x24b9) and calls an OpenZeppelin SignatureChecker routine (0x30cd): tryRecover (0x37cd, ecrecover at 0x3f9f with all remaining gas); if there is no error and the recovered address equals the signer it returns true (0x31bc), otherwise it asks the signer through ERC-1271 (staticcall at 0x3135). It returns 0x1626ba7e or 0xffffffff (0x2520-0x256b). The isValidSignature path has no CALLER comparison. The two forwarder functions 0x4cf3fe9c and 0x8594ac40 (callers flagged in mapping 0x9c, sender must equal the caller) recover an EIP-712 request with ECDSA.recover (0x3382, reverting on error) and require it to equal the same slot-0x9a signer (0x0d1b-0x0d72). The function 0x61bb41a7(address) writes slot 0x9a after checking CALLER against the owner in slot 0x33 (0x12af-0x12e8); 0x61acbdcb reads it. Permit2 asks an owner with code through isValidSignature, so a forged signer signature authorises permitTransferFrom of every token Permit2 may spend. With a smart-account signer, no ECDSA signature can match its address, and the ERC-1271 branch asks the account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that three operator EOAs sign: isOperator(0xe9f191c0…) is false; operators are checked as callers, and the recovered address is compared with the slot-0x9a signer only.
- Ruled out: a CALLER branch that skips the recovery on the isValidSignature path: none between 0x04de and the return (0x2520-0x256b).
- Ruled out: an owner nobody can reach: owner 0x97f7d409… has no code and has sent 245 transactions; it also owns the ProxyAdmin 0x29dfb2d5….
- Ruled out: the operator and owner accounts are ECDSA keys that act by sending transactions; that exposure is the accounts' own, not a signature this contract checks.

### Questions

- Which addresses do the forwarder mapping (slot 0x9c) and the module registry (mapping 0xa0, read by 0x7d6a4568) hold at block 26,438,999? Only their logs list them.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
