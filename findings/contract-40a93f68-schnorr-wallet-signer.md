---
id: contract-40a93f68-schnorr-wallet-signer
format: 2
title: A smart wallet's Schnorr signer uses a key a quantum attacker could recover
status: confirmed
severity: MEDIUM
justification: Forging the stored key authorizes the wallet; a live multisig can upgrade the implementation to fix it.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x40a93f687a2ee1de4bcb3192ef9b18dc096641ea"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x40a93f687a2ee1de4bcb3192ef9b18dc096641ea#code
  proxy_of: "0x9478b84381fdc6c0f634efe431c16c027eec0b9d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2bb6f89fd28f4856731d981fabaad71c88f5d0f1"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
  last:
impact: funds-loss
action: Deploy a post-quantum signer implementation and call upgradeToAndCall from the wallet's admin multisig.
evidence_level: bytecode
checks:
- id: curve-check
  bytecode: "0x9478b84381fdc6c0f634efe431c16c027eec0b9d"
  has: "fffffffffffffffffffffffffffffffffffffffffffffffffffffffefffffc2f8060078180"
  says: the implementation's constructor-like initializer checks a point (x, y) against the secp256k1 curve equation y^2 = x^3 + 7 mod p
  for: [what, evidence-1]
- id: ecrecover-gadget
  bytecode: "0x9478b84381fdc6c0f634efe431c16c027eec0b9d"
  has: "60015afa"
  says: the isValidSignature path calls the ecrecover precompile (address 1) with all available gas
  for: [what, evidence-1, notes]
- id: eip1271
  selector: "0x9478b84381fdc6c0f634efe431c16c027eec0b9d"
  fn: isValidSignature(bytes32,bytes)
  says: the wallet exposes the ERC-1271 signature-check entrypoint
  for: [what]
- id: impl-slot
  storage: "0x40a93f687a2ee1de4bcb3192ef9b18dc096641ea"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000009478b84381fdc6c0f634efe431c16c027eec0b9d"
  says: this is an EIP-1967 proxy pointing at the implementation above
  for: [proxy_of, upgradeable]
- id: upgrade-fn
  selector: "0x9478b84381fdc6c0f634efe431c16c027eec0b9d"
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has a UUPS upgrade function
  for: [upgradeable, action]
- id: admin-role
  call: "0x40a93f687a2ee1de4bcb3192ef9b18dc096641ea"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x2bb6f89fd28f4856731d981fabaad71c88f5d0f1"]
  is: true
  says: a live address holds DEFAULT_ADMIN_ROLE, which gates upgradeToAndCall
  for: [admin, justification, action, notes]
- id: admin-is-safe
  selector: "0x2bb6f89fd28f4856731d981fabaad71c88f5d0f1"
  fn: masterCopy()
  says: the admin address is a Gnosis Safe proxy, not a dead or renounced address
  for: [admin, justification, notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25d61-1e56-72e4-bef2-9c8d7d98af13, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode has the secp256k1 curve check and an ecrecover call behind isValidSignature; the EIP-1967 slot, upgradeToAndCall and the admin Safe back the fix"
  claims: "d609b6a6fe41656ea39851559d0bf0d52daa95bc9a8aa138504c0f1916e9ecdc"
related: []
---

## What happens

This wallet's signer is a secp256k1 public key, stored as a curve point, and it checks ERC-1271 signatures with a Schnorr verifier built from ecrecover. A quantum attacker who recovers the key's secret from the point could sign for this wallet. A live Safe multisig can upgrade the implementation.

## Evidence

- The implementation's [bytecode](https://etherscan.io/address/0x9478b84381fdc6c0f634efe431c16c027eec0b9d#code) checks a stored point against the secp256k1 curve equation `y^2 = x^3 + 7 mod p`, then later calls the `ecrecover` precompile as a Schnorr-verification gadget.

## Reviewer notes

### Mechanism

`initialize(address, uint256 x, uint256 y, address)` (selector `0x9e3d87cd`) requires `y*y % p == (x*x*x % p + 7) % p` and `x < n`, `y < p` — the standard secp256k1 point-on-curve check — before storing the point, the same construction as Chainflip's `SchnorrSECP256K1` (`keymanager-cd351d36-aggkey-schnorr-ecrecover`, already in findings) and as the project's own `DeltaProof` library (`ae22f951...`/`450a4858...`/`3ab4c749...`, out of this cluster's scope). `isValidSignature(bytes32,bytes)` (selector `0x1626ba7e`) and `isValidSignature(bytes,bytes)` (`0x20c13b0b`) reach a `GAS STATICCALL` to address `0x01` (bytecode offset 14,773) after arithmetic on the signature's components, consistent with the same Schnorr-over-secp256k1 verify-by-recovery gadget. The implementation (`0x9478b843...`) is shared by a second proxy (`0x98c66c71...`, not separately filed here: its own `0x3d3158ea...` proxy is already a `review/` row, `rotate-signer-before-migrating`, PQ-17, todo). This proxy (`0x40a93f68...`) is upgradeable: `RoleGranted` events show `DEFAULT_ADMIN_ROLE` held first by `0x069ed98e...` (construction, block 26,205,513) then transferred to `0x2bb6f89f...` (block 26,276,260), which `hasRole` confirms still holds it; that address is itself a Gnosis Safe proxy (its `masterCopy()` selector answers), not a dead address.

### Checks

- Header facts from `tools/new_finding.py` at block 26,590,000; `eth_getCode`: 141 bytes (an ERC-1967 proxy), verified as `ParkERC1967Proxy`; the implementation (15,680 bytes) is not verified on Sourcify or Blockscout.
- `upgradeToAndCall`/`upgradeToAndCall_23573451` and `grantRole`/`revokeRole`/`hasRole` selectors are all present on the implementation, consistent with OpenZeppelin's `AccessControlUpgradeable` + UUPS.
- The wallet has one transaction in the 90 days to the block (an `upgradeToAndCall` call at block 26,537,863, whose `Upgraded` event names this same implementation, `0x9478b843...`, replacing an earlier one, `0xf98d7c34...`, read from the implementation slot at block 26,537,000 — confirming the upgrade path is not just present but has actually been used).
- Value: 0.00 ETH + 0 priced tokens at block 26,590,000.
- Not established: the exact byte offsets of the point-on-curve check and the `isValidSignature` bodies against named Solidity lines (the implementation is unverified; evidence here is bytecode-level, consistent with AGENTS.md's `evidence_level: bytecode`).

### History

- 2026-12-09: reported; the proxy was created at block 26,205,513, before the study's snapshot, but the implementation it currently points to (`0x9478b84381fdc6c0f634efe431c16c027eec0b9d`, created at block 26,537,861) was deployed after it (task #465); reported for the signer logic live at block 26,590,000.
- 2026-12-10: PQ-11 to PQ-12 on the lead's ruling on #209 (the key is the wallet's own signer); confirmed for #960 by casparschwa, MEDIUM as one wallet.
