---
id: contract-fa67abfd-operator-signature
format: 2
title: Payment router executes payments signed by a key it looks up, with ECDSA
status: candidate
severity:
justification: A key returned by another contract signs payments with ECDSA; what those payments draw on is not established.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf8acf2f18c0518ff725ada2b0fde411553cd430f6998eb5483c66d752474df0a.sol
  proxy_of: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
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
- id: impl
  storage: '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: lookup
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 63e9e974b8
  says: the signer is read with call 0xe9e974b8 on another contract
  for:
  - what
  - evidence-1
- id: pay
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 63f53b9e99
  says: the router dispatches the payment 0xf53b9e99
  for:
  - what
- id: recover
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the router recovers signers with ECDSA
  for:
  - what
  - evidence-1
- id: payment
  tx: '0x4110537a1bc164a76bd6fdf1bcf669fedfca1a7c38a416ac6a697d401ed19173'
  to: '0xfa67abfd7ec55ebeb56d1f15a223541097ebda30'
  ok: 'true'
  says: one signed payment was executed
  for:
  - what
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This router pays out stablecoins on requests that carry a signature. It recovers the signer with ECDSA, requires it to equal an address another contract returns, and marks the nonce used. A quantum computer that recovers that key could sign payments; what they can draw on is not established.

## Evidence

- The [decompiled code](code/0xf8acf2f18c0518ff725ada2b0fde411553cd430f6998eb5483c66d752474df0a.sol) compares the recovered signer with the address returned by 0xe9e974b8 and reverts otherwise.

## Reviewer notes

### Mechanism

The signed function builds a digest (internal 0x1edd, which also returns a contract address X), reads X.e9e974b8(), recovers the signature (OZ tryRecover, pc 10920) and requires equality (error 0x1164832a), then marks a nonce. PAYMENT_GAS per token (USDT 0x8900, USDC 0x8642 at initialisation). UUPS; owner is read from another contract (ecb709c1). One payment, 0.746825 USDT, at block 26,565,131. Holds nothing.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x950032a28cc5d62be16d1b114dcd791b0f100055
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28
- Sourcify/Blockscout for 0xfa67abfd7ec55ebeb56d1f15a223541097ebda30: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x950032a28cc5d62be16d1b114dcd791b0f100055: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.

### Questions

- Is the implementation 0x950032a28cc5d62be16d1b114dcd791b0f100055 upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
- What X is (a per-merchant contract or a global config) and who sets the key it returns.
- Whose tokens a signed payment moves: the router's, a payer's approval, or a merchant's balance.
- Severity, impact and whose: open until those are read.
