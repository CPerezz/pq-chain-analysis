---
id: nullmask-d64ef141-verifier-in-storage
format: 2
title: 'Nullmask''s shielded pool pays out on proofs a quantum computer could forge'
status: candidate
severity: LOW
justification: 'A forged withdrawal proof drains the pool; its admin can point the stored verifier elsewhere.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd64ef1417eb047ed0b54736a5a41f01178c391c6"
  name: "Nullmask"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd64ef1417eb047ed0b54736a5a41f01178c391c6#code
  proxy_of: "0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 39614
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Repoint shieldedWithdrawalVerifier and the other two verifiers to post-quantum ones with setVerifiers once they exist.'
evidence_level: source
checks:
- id: 'getter'
  call: '0xd64ef1417eb047ed0b54736a5a41f01178c391c6'
  fn: 'shieldedWithdrawalVerifier()(address)'
  is: '0x8ef11508ee2bdb615af89a10e9f8b020c9c28d2d'
  says: 'the pool keeps its withdrawal verifier''s address in storage'
  for:
  - what
  - evidence-1
- id: 'verify-call'
  source: '0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b'
  file: 'project/contracts/Nullmask.sol'
  line: 1449
  has: 'if (!IVerifier(verifier).verify(proof, inputs)) revert InvalidProof();'
  says: 'the pool accepts a withdrawal when the stored verifier returns true'
  for:
  - what
  - evidence-1
  - justification
- id: 'withdraw-uses'
  source: '0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b'
  file: 'project/contracts/Nullmask.sol'
  line: 1236
  has: '_verifyProof(shieldedWithdrawalVerifier, proof, publicInputs);'
  says: 'shieldedWithdrawal checks its proof with the stored withdrawal verifier'
  for:
  - what
- id: 'setter'
  source: '0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b'
  file: 'project/contracts/Nullmask.sol'
  line: 967
  has: 'function setVerifiers('
  says: 'setVerifiers replaces the stored verifiers'
  for:
  - justification
  - action
- id: 'pairing'
  source: '0x8ef11508ee2bdb615af89a10e9f8b020c9c28d2d'
  file: 'project/contracts/ShieldedWithdrawalVerifier.sol'
  line: 1902
  has: '(bool success, bytes memory result) = address(0x08).staticcall(input);'
  says: 'the withdrawal verifier ends in a BN254 pairing check'
  for:
  - what
  - evidence-2
- id: 'controller'
  call: '0xd64ef1417eb047ed0b54736a5a41f01178c391c6'
  fn: 'upgradeController()(address)'
  is: '0xcd12496c9821075fd807c3488f3e0020715ded27'
  says: 'the admin is the pool''s upgrade controller'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This shielded pool holds ETH and USDT and pays a withdrawal once the verifier whose address it keeps in storage accepts a Honk proof over BN254. A quantum computer that recovers the setup secret forges a withdrawal of every deposit. The pool's admin can repoint the verifier.

## Evidence

- The [pool](https://etherscan.io/address/0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b#code) pays a withdrawal when the verifier stored in shieldedWithdrawalVerifier accepts the proof.
- The stored [withdrawal verifier](https://etherscan.io/address/0x8ef11508ee2bdb615af89a10e9f8b020c9c28d2d#code) ends in a call to the BN254 pairing precompile.

## Reviewer notes

### Mechanism

shieldedWithdrawal (Nullmask.sol line 1223) builds the public inputs, calls _verifyProof with the stored shieldedWithdrawalVerifier (line 1236), which reverts unless IVerifier(verifier).verify returns true (line 1449), then pays the recipient (_payWithdrawal). The verifier is a generated Honk verifier over BN254 whose final step calls precompile 0x08 (ShieldedWithdrawalVerifier.sol line 1902). setVerifiers (line 967) lets the admin (the upgrade controller's authorised caller) replace all three verifiers, so the fix is one setting once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,588,000: 934 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd64ef1417eb047ed0b54736a5a41f01178c391c6: verified, name NullmaskProxy
- Sourcify/Blockscout for 0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b: verified, name Nullmask
- value at block 26,588,000: 18.76 ETH + 1 priced token = $39,614
- Found from XATU traces: the proxy's implementation calls 0x8ef11508, a BN254 verifier of the curve census (#307), in 17,299 transactions from block 25,890,000; the proxy does not hold the verifier address in its code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #309.

### Questions

- Who holds the upgrade controller's admin role, and is it a multisig?
