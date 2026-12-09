---
id: contract-1ca300ed-schnorr-authority-withdrawals
format: 2
title: A quantum computer could forge the keys this bridge vault trusts
status: candidate
severity: MEDIUM
justification: Withdrawals pass on operator and guardian Schnorr signatures a quantum computer could forge; a new vault can fix it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1ca300edbaa68159bc29a87636cc2713bbe300d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the vault to a post-quantum authority scheme in a new deployment before it holds deposits.
evidence_level: bytecode
checks:
- id: gx
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the code pushes secp256k1's generator x
  for: [what, evidence-1]
- id: order
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "7ffffffffffffffffffffffffffffffffebaaedce6af48a03bbfd25e8cd0364141"
  says: and the curve's order
  for: [what, evidence-1]
- id: ecrecover-call
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "600060018260001b601c"
  says: it calls ecrecover (address 1) with v = 28 after two products modulo the order, the shape of a Schnorr check through ecrecover
  for: [what, evidence-1]
- id: key-1
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: P()(uint256)
  is: "90841977081004710034242444071925075027860271726372431089536700057693345318756"
  says: it stores a public key's x-coordinate
  for: [what]
- id: key-2
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: G()(uint256)
  is: "23386960097686450990394661619982951474388828715514709110266339361199229105542"
  says: and a second one
  for: [what]
- id: operator-signature
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a20696e76616c6964207369676e6174757265"
  says: the code rejects a batch with "Vault - invalid signature"
  for: [what, evidence-1, justification]
- id: guardian-signature
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a20696e76616c696420677561726469616e207369676e61747572"
  says: and with "Vault - invalid guardian signature", a second key
  for: [what, evidence-1, justification]
- id: batch-sequence
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a2077726f6e672062617463682073657175656e6365"
  says: withdrawals come in numbered batches
  for: [what]
- id: key-handover
  bytecode: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  has: "5661756c743a20696e76616c6964207075626c6963206b6579"
  says: keys are replaced by signed handovers whose public keys are checked
  for: [notes]
- id: batch-size
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "MAX_WITHDRAWALS_PER_BATCH()(uint256)"
  is: "64"
  says: a batch releases up to 64 withdrawals
  for: [evidence-2]
- id: chain
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "dexChainId()(uint256)"
  is: "51025"
  says: the vault serves chain 51025
  for: [what, evidence-2]
- id: legacy
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "legacyVault()(address)"
  is: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  says: its predecessor vault is 0x6f55d4fc
  for: [evidence-2, notes]
- id: no-proxy
  storage: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable]
- id: no-upgrade
  selector: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification]
- id: no-owner
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: owner()(address)
  reverts: true
  says: the contract answers no owner
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This vault holds deposits for chain 51025 and releases withdrawal batches signed by an operator key and a guardian key,
checked as Schnorr signatures on secp256k1 through the `ecrecover` precompile. A quantum computer could recover both
keys from their public keys and sign any withdrawal.

## Evidence

- [The code](https://etherscan.io/address/0x1ca300edbaa68159bc29a87636cc2713bbe300d1#code) calls `ecrecover` with
  secp256k1's order and generator as constants, and rejects a batch on an invalid operator or guardian signature.
- [The code](https://etherscan.io/address/0x1ca300edbaa68159bc29a87636cc2713bbe300d1#code) names chain 51025, batches of
  up to 64 withdrawals, and its predecessor vault `0x6f55d4fc`.

## Reviewer notes

### Mechanism

The code is unverified; its revert strings and decompiled code show a bridge vault: deposits of ETH and tokens,
withdrawals released in numbered batches (a domain, a target, a batch sequence, at most 64 per batch) on a signature
by the operator key and one by the guardian key (they must differ), key handovers in a signed chain whose new public
keys are checked against the curve order, public-key updates signed by both, rewards, and claims and sweeps from the
legacy vault. The signature check is Schnorr through `ecrecover`: it refuses a key whose x is zero, at least the
curve's order or the generator's x, computes two products modulo the order and calls `ecrecover` with v = 28
(Chainflip's KeyManager checks its aggregate key the same way); a second `ecrecover` call takes a key's x as `r`. A
quantum computer recovers both secrets from the public keys the vault stores and signs any batch, so the deposits it
holds can be taken; the handover path only moves to another secp256k1 key.

### Checks

- Block 26,588,000: unverified, not a proxy, no owner, no upgrade function; holds nothing; `authorityNonce()` is 1;
  `P()` and `G()` return two valid secp256k1 x-coordinates (checked off chain).
- Use: created on 2026-12-08 by `0x481b82d3`; no transaction to it by block 26,592,325. Its predecessor `0x6f55d4fc`
  (created 2026-11-28 by the same deployer, live, with the same revert strings and no generator constant) is filed
  separately under task #465.
- Found by the post-snapshot sweep of task #465 (creations holding the generator's x).

### Questions

- The exact signature scheme (Schnorr variant, key encoding) is read from bytecode only; who runs chain 51025 is not
  established.
- If, as in Chainflip's scheme, the address `ecrecover` returns is the signature's nonce, a signer that knows its
  nonce could void a batch it signed under EIP-8151; who submits batches is not established.
- Whether the operator or guardian keys can be moved to a post-quantum scheme without a new vault is not established;
  the rating treats a new deployment as the fix.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #465, filed on the owner's request with the post-snapshot sweep).
