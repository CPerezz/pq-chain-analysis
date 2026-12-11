---
id: contract-20de5c0c-signed-order-entry
format: 2
title: Floor orders are only signed; an account with code cannot place one
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7f3c6153afbadab33b99b1372e68cd1b00b26678#code
  proxy_of: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  copies: 1
  family: "0x48781ebd5d63a445efe35acac8812ba2978de80a14b298c4980035128da5e612"
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: bytecode
checks:
- id: eip712
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: admingate
  bytecode: "0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d"
  has: "7f00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
  says: the proxy runtime's head carries a caller-versus-immutable-admin compare against 0x42166ee1, the module's gate on its privileged entries
  for: [what, evidence-1]
- id: floorbadsig
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "466c6f6f723a20626164206f72646572207369676e6174757265"
  says: 'the code reverts "Floor: bad order signature" on a failed order recovery'
  for: [what, evidence-2]
- id: floorexpired
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "466c6f6f723a207369676e61747572652065787069726564"
  says: 'the code reverts "Floor: signature expired", so each order signature carries an expiry window'
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-21
reviews: []
related: []
---

## What happens

This order-book module places floor orders only on a signature of the order trader; an account whose owner takes real code stops recovering and cannot place orders. Nothing it holds is affected.

## Evidence

- The [proxy bytecode](https://etherscan.io/address/0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d#code) compares the caller with an immutable admin at its head.
- The [implementation bytecode](https://etherscan.io/address/0x7f3c6153afbadab33b99b1372e68cd1b00b26678#code) reverts "Floor: bad order signature" and "Floor: signature expired" around the order recovery.

## Reviewer notes

### Mechanism

A proxy whose runtime embeds its implementation 0x7f3c6153afbadab33b99b1372e68cd1b00b26678 and compares the caller with the immutable admin 0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c at its head before dispatching privileged entries. The implementation's floor-order path recovers the order signature with the ecrecover precompile and reverts "Floor: bad order signature" and "Floor: signature expired", beside the order-book views (firstOf, head, priceOf, nonces). The recovered address is compared with the order trader named in the call; the narrowed open question is that trader compare after recovery in the take() flow. Path state at the block: live as far as its read guards go — the signature and expiry guards are per-order, and no global flag or cap was read on the order path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy head's admin compare and the implementation's two revert strings above sit on the signed order path.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the proxy head's admin gate and the implementation's floor-order reverts at the block; the compare target is the order trader named in the call. parithosh:01a25b36-9d47 (Zhipu (GLM)).
