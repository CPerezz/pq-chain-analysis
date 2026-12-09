---
id: contract-6a704e4c-group-schnorr-mint
format: 2
title: Bridged Monero token mints on a Schnorr key a quantum attacker could recover
status: candidate
severity: MEDIUM
justification: A forged group signature would authorize mints; the token cannot change, so the fix is a new token holders move to.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x9cd47c637e56a84967d8f2495ce50a880b1857ca52d7f4161e0e2295788f36e5.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a token whose mint checks a post-quantum signature, and move holders to it before they rely on this one.
evidence_level: bytecode
checks:
- id: token
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: symbol()(string)
  is: zXMR
  says: the token's symbol is zXMR
  for: [what]
- id: decimals
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: decimals()(uint8)
  is: 12
  says: the token has 12 decimals, as Monero amounts do
  for: [what]
- id: curve-order
  bytecode: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  has: "70014551231950b75fc4402da1732fc9bebe19"
  says: the code computes modulo the secp256k1 group order (PUSH17 0x0145...bebe, NOT)
  for: [what, evidence-1, notes]
- id: ecrecover-gadget
  bytecode: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  has: "60019060a0016020604051602081039080840390855afa"
  says: the code calls the ecrecover precompile (address 1) with all remaining gas, after that arithmetic
  for: [what, evidence-1, notes]
- id: key-source
  bytecode: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  has: "7f000000000000000000000000a59bc21366b4dd229353926f86f6a10c55212d366001600160a01b03169063a52b4b2e"
  says: the code reads slots(bytes32) of the registry 0xa59b...2d36, fixed in the code, before checking a signature
  for: [what, evidence-2, notes]
- id: registry
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: registry()(address)
  is: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  says: the token's registry is 0xa59b...2d36
  for: [evidence-2, notes]
- id: no-key-zero
  bytecode: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  has: "905080610a6c57604051634cb1391b60e01b815260040160405180910390fd5b"
  says: the signature-check path reverts with CustomError_4cb1391b unless the registry key's x-coordinate is nonzero
  for: [notes]
- id: mint-guard
  bytecode: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  has: "90205460ff16610cfe5760405163ea8e4eb560e01b815260040160405180910390fd5b"
  says: the mint path (selector 0xca53cd04) reads a storage byte (authorized[keyId][digest]) and reverts with CustomError_ea8e4eb5 unless it is set
  for: [what, evidence-3, notes]
- id: authorized
  selector: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: authorized(bytes32,bytes32)
  says: the token keeps a public set of authorized digests per key id
  for: [evidence-3, notes]
- id: supply
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: totalSupply()(uint256)
  is: 0
  says: no zXMR exists at the block
  for: [notes]
- id: no-proxy
  storage: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, justification, action]
- id: no-upgrade
  selector: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no UUPS upgrade function
  for: [upgradeable, justification, action]
- id: no-upgrade-to
  selector: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  selector: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: owner()
  absent: true
  says: the code has no owner function
  for: [justification, action]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

zXMR is a token for Monero. Its code checks Schnorr signatures on secp256k1 through the ecrecover precompile, against keys its registry holds, and it mints only for an authorized digest. A quantum attacker could recover such a key from the public key and authorize any mint.

## Evidence

- The [bytecode](https://etherscan.io/address/0x6a704e4cf233269a77fed8fea9fa2f311a114338#code) does arithmetic modulo the secp256k1 order and then calls the ecrecover precompile.
- The [bytecode](https://etherscan.io/address/0x6a704e4cf233269a77fed8fea9fa2f311a114338#code) reads the signing key from its [registry](https://etherscan.io/address/0xa59bc21366b4dd229353926f86f6a10c55212d36), fixed in the code.
- The mint call of the [token](https://etherscan.io/address/0x6a704e4cf233269a77fed8fea9fa2f311a114338#code) refuses a digest the token has not marked authorized.

## Reviewer notes

### Mechanism

Decompiled (code/0x9cd47c63...sol). 0xf8e72b25(keyId, sigs, addr, x) reads the key from registry.slots(keyId) (line 289), then computes n - s*Px mod n and n - e*Px mod n (line 302) and calls ecrecover: the usual gadget that checks a Schnorr signature by a secp256k1 key, with no fixed gas. 0xca53cd04(keyId, digest, ..., address, uint64, bytes) requires authorized[keyId][digest] (line 236) and reaches the SSTOREs on supply and balance and a Transfer log (bytecode near 0x1450 and 0x14b2), which is the mint. 0xae61e88b passes a signed payload to registry.applyPayload (line 159), which is how the registry's keys change. With the secret recovered from a registry key, anyone can sign a digest and mint. Rotating the key does not help while the token verifies only this scheme.

### Checks

- Header facts from tools/new_finding.py at block 26,590,000. The one DELEGATECALL byte the scaffold saw is at offset 7,435 of 7,472, inside the metadata after the code. The token has no proxy slot, upgrade, or owner function.
- Linked by ZFIStaking 0xb993...b101 (verified): setZxmr at block 26,494,129. Created at block 26,494,126 by 0x803b...bc6a, which also created the registry and staking.
- Not checked: which key ids the registry holds; key id 0 holds none.

### Questions

- The tie between 0xf8e72b25 and the authorized set, and the mint path, rest on decompiled bytecode: no signed digest exists on chain to replay (supply 0).
- Do the nodes release XMR on Monero for a burn of forged zXMR, so that pooled funds would be at stake (HIGH or CRITICAL rather than MEDIUM)?

### History

- 2026-12-09: reported; created at block 26,494,126, deployed after the study's snapshot (task #465).
