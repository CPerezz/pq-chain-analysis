---
id: contract-6d367e9d-signed-shortcut-lost
format: 2
title: A gated-call module takes signed permissions beside direct ones
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code
  proxy_of: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  copies: 1
  family: "0x3628f947ef36e7c23fef764332410a56abff02dfa88d82c5cb2e8fe9190d5c39"
  upgradeable: "yes"
  admin: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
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
  bytecode: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: sibling
  bytecode: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  has: "73faf57a0bd933ac1a30f156a712bfe52e4436ea8e3303"
  says: the implementation hardcodes its sibling ACL module proxy 0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e and compares the caller against it
  for: [what, evidence-2, justification]
- id: no1271
  bytecode: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  has: "1626ba7e"
  absent: true
  says: the code carries no ERC-1271 isValidSignature branch, so a signer account that takes real code cannot pass the check at all
  for: [what, justification]
- id: ecdsa
  bytecode: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the code carries the OZ ECDSA recover routine with the secp256k1 group-order constant, so the recovery is a raw ecrecover precompile call
  for: [what, evidence-2]
- id: owner
  call: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  fn: owner()(address)
  is: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
  says: the module's owner, who can re-key the stored permissions by a call
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews: []
related: []
---

## What happens

This UUPS module gates handler calls behind stored permissions and signed entries; a signer whose account takes real code loses the signed paths.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code) hardcodes its sibling ACL module proxy 0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e as a caller compare and carries no ERC-1271 selector.
- The [proxy](https://etherscan.io/address/0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6#code) reads owner 0x5FDBEC90… at the block.

## Reviewer notes

### Mechanism

A UUPS proxy whose implementation 0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1 resolves getGCHandlerAddress, isPermitted, isPermittedPersistent, isPermittedTransient, pause and an owner with a pending owner. The signed entries recover with the ecrecover precompile (OZ routine, group-order constant present) and carry no ERC-1271 branch, so a signer account that takes real code cannot pass. The implementation hardcodes its sibling ACL module proxy 0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e in a caller compare, tying the two modules' permission state together. The narrowed open question is which address the recovered signature must equal in the permitTransient TIMESTAMP/NUMBER window flow. Path state at the block: live as far as its read guards go — the permitTransient window is block-scoped per authorization and no global flag was read on the path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- State read at the block through the proxy: owner() reads the address above.
- Bytecode: the ecrecover staticcall, the OZ group-order constant, the hardcoded sibling compare, and the absence of any ERC-1271 selector.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the owner, the sibling compare and the recovery path at the block; the permitTransient flow's expected address is the narrowed read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
