---
id: contract-faf57a0b-rotate-signer-before-migrating
format: 2
title: An ACL module's stored signer keys stop counting once accounts take code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting until the stored set is re-keyed.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x77223f8738bcb5141f8bdfce65a3ed2b295985aa#code
  proxy_of: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  copies: 1
  family: "0x0f43369019a3d16b08c78735a8281af3b026ef335f8dcb56e8602e1fea2e308e"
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
action: Re-key a stored signer to a fresh key before its account takes code.
evidence_level: bytecode
checks:
- id: slot
  storage: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000077223f8738bcb5141f8bdfce65a3ed2b295985aa"
  says: the EIP-1967 implementation slot names 0x77223f87, so the address is an upgradeable proxy
  for: [proxy_of, upgradeable]
- id: signers
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  fn: getSigners()(address[])
  is: ["0x6e27f89306f6ea6ebd5cb77163334544d7dbcd80", "0x351a3ec114647a685ee9270955a484bad3d97a14", "0xaba72acd443600d3da4e30f8ae1303e36a2d78ea", "0xca9be9dc9c0a36b5d8d7aede467bc841c2fb05d5", "0x147de09919fc25849fd40f0c54cfe2231a958b3c", "0xf69507a12983c4fd1c02af4652d7a417417a4c2d"]
  says: six signers are enrolled at the block
  for: [what, evidence-1]
- id: threshold
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  fn: getT()(uint256)
  is: 2
  says: the threshold field reads two
  for: [what, evidence-1, justification]
- id: quorum
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  fn: getN()(uint256)
  is: 3
  says: the companion field getN reads three
  for: [what, evidence-1]
- id: owner
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  fn: owner()(address)
  is: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
  says: the module's owner() getter reads an address at the block
  for: [notes]
- id: staticcall
  bytecode: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-2]
- id: invalid
  bytecode: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  has: "63bf18af4360e01b"
  says: the code pushes the InvalidSigner(address) error selector for a signature that recovers to no enrolled signer
  for: [what, evidence-2, justification]
- id: setter
  bytecode: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  has: "b6658343"
  says: the code dispatches setSigners(address[],uint256,uint256), the stored re-key call
  for: [what, evidence-2, action]
- id: no1271
  bytecode: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  has: "1626ba7e"
  absent: true
  says: the code carries no ERC-1271 isValidSignature branch, so a signer account that takes real code cannot pass the check at all
  for: [what, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: six stored signers with threshold 2 read at the block; raw ecrecover with InvalidSigner membership revert and no ERC-1271 branch in the bytecode"
  claims: "128d372335fec765186295548122c5149b9b90bf92a37c02104cad01354966d7"
related: []
---

## What happens

This ACL module exposes a stored signer set (getSigners, getT, isSigner) whose signatures gate its permissions; a signer key whose holder migrates stops counting until the stored set is re-keyed.

## Evidence

- The [proxy](https://etherscan.io/address/0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e#code) holds six enrolled signers with a threshold field of two at the block (getSigners, getT).
- The [implementation bytecode](https://etherscan.io/address/0x77223f8738bcb5141f8bdfce65a3ed2b295985aa#code) recovers with the ecrecover precompile and reverts InvalidSigner(address) for a signature that recovers to no enrolled signer.

## Reviewer notes

### Mechanism

An EIP-1967 proxy (implementation slot names 0x77223f8738bcb5141f8bdfce65a3ed2b295985aa). The signature checks recover with an inline ecrecover staticcall and revert InvalidSigner(address) when the recovered address is not among the stored signers, so the compare target is the stored signer set. The set reads as six addresses with a threshold field of two (getT) beside a companion field of three (getN); no ERC-1271 branch exists, so a signer account that takes real code cannot pass and stops counting until the re-key. The re-key path is the setSigners(address[],uint256,uint256) dispatch, and owner() reads 0x5FDBEC90D8b00a4b83E2FC0cCcDdCdCd1e2a1B34e2 at the block; whether the owner alone may call the re-key is not established in the bytecode read. Path state at the block: live as far as its read guards go — the signer set is populated and the threshold field reads two of six.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- State read at the block through the proxy: getSigners returns the six addresses above, getT is 2, getN is 3, and owner() reads the address above.
- Bytecode: the ecrecover staticcall, the InvalidSigner(address) error selector, the setSigners dispatch, and the absence of any ERC-1271 selector.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the signer set, the threshold fields, the owner, and the verification and re-key paths at the block; the compare target is the stored signer set, and the signed path is live as far as its read guards go. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: confirmed at the stamp; reworded the title, justification and action to what the checks back (the re-key dispatch, not the owner gating). parithosh:01a25b36-9d47 (Zhipu (GLM)).
