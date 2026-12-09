---
id: contract-2f0f844c-operator-signature
format: 2
title: Payout contract accepts requests signed by listed keys checked with ECDSA
status: candidate
severity:
justification: Listed keys sign payout requests with ECDSA; who holds them and what they release is not established.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xc883e93ee9a8e0acafb611b52e2c6a999c3439efbee6eba01bd1df310f9d847a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: module
  bytecode: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  has: 7f000000000000000000000000b4ea1188df710cbcc3a6ced49c674345fb0d21f4
  says: unknown calls are forwarded to module 0xb4ea1188, a constant
  for:
  - what
  - evidence-1
- id: not-local
  bytecode: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  has: 63d7b6e8b2
  absent: 'true'
  says: the signed function is not in the contract's own dispatcher
  for:
  - what
- id: signed-1
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 63d7b6e8b2
  says: the module dispatches 0xd7b6e8b2
  for:
  - what
- id: signed-2
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 638334986a
  says: the module dispatches 0x8334986a
  for:
  - what
- id: recover
  bytecode: '0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the module recovers signers with ECDSA
  for:
  - what
  - evidence-1
- id: roles
  logs: '0x2f0f844c566df08b3042ba99e8b69449b11d2cbe'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26515134
  to: 26590000
  min: 9
  says: roles were granted at setup
  for:
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract handles USDC payouts and claims and forwards other calls to a fixed module, whose signed functions recover ECDSA signers and accept one only if a stored list flags it, or need two signatures, the second from an expected address. Who holds the keys and what they release is open.

## Evidence

- The [decompiled module](code/0xc883e93ee9a8e0acafb611b52e2c6a999c3439efbee6eba01bd1df310f9d847a.sol) recovers signers with ECDSA and checks a stored flag for each; the [contract](https://etherscan.io/address/0x2f0f844c566df08b3042ba99e8b69449b11d2cbe#code) forwards to it.

## Reviewer notes

### Mechanism

Fallback delegatecalls the immutable module 0xb4ea1188. In the module, tryRecover (0x4c0d) is used at pc 11577, where the signer must have a flag in mapping slot 0x29, and at 20161/20220, where two signers are recovered and the second must equal an expected address (error 0xc109e3cd). Constants PAYOUT_TYPEHASH, REQUEST_TYPEHASH and roles DOOR, REFEREE, PAUSER. Holds nothing on Blockscout.

### Checks

- eth_getCode at block 26,590,000: 22,484 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x2f0f844c566df08b3042ba99e8b69449b11d2cbe: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the module.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.

### Questions

- Who is flagged in slot 0x29 (referees? doors?) and what a signed payout releases.
- Is the contract upgradeable (the module is a constant; check for another upgrade path)?
- Severity, impact and whose: open until those are read.
