---
id: gldt-084b8b98-voucher-and-admin-signers
format: 2
title: GLDT mints and admin calls rest on two stored keys a signed execute replaces
status: confirmed
severity: LOW
justification: One stored key authorises mint vouchers and another all admin calls; a signed execute replaces both.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x084b8b9819573a5ebc92b834e06608e0f41f383b"
  name: "GLDT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x084b8b9819573a5ebc92b834e06608e0f41f383b#code
  proxy_of: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  copies: 1
  family: "0xde7c07de07e4a0c79004a1b6d209a213cea651c680f5734a611f41f131013db2"
  upgradeable: "yes"
  admin: "0x084b8b9819573a5ebc92b834e06608e0f41f383b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the admin key's holder able to rotate both signers by a signed execute before any of them migrates.
evidence_level: source
checks:
- id: claim-src
  source: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  file: src/GLDT.sol
  line: 126
  has: "if (ECDSA.recover(digest, signature) != $.icpSigner) revert BadSignature();"
  says: claimFromIcp mints against a voucher of the stored icpSigner
  for: [what, evidence-1, justification]
- id: execute-src
  source: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  file: src/GLDT.sol
  line: 173
  has: "if (ECDSA.recover(digest, signature) != $.adminSigner) revert BadSignature();"
  says: execute runs arbitrary calls on a signature of the stored adminSigner
  for: [what, evidence-1, justification, evidence-2]
- id: setters-src
  source: "0x3edee9cc86d58036587fb00a8b6f68a81572b708"
  file: src/GLDT.sol
  lines: [201, 214]
  has: "function setAdminSigner(address signer) external onlySelf {"
  says: both signers are replaceable only by the contract itself, through a signed execute
  for: [justification, action]
- id: icp-signer
  call: "0x084b8b9819573a5ebc92b834e06608e0f41f383b"
  fn: icpSigner()(address)
  is: "0x0a82d20142d067c8af32f48664bddfb65ecae507"
  says: the stored mint-voucher signer
  for: [what]
- id: admin-signer
  call: "0x084b8b9819573a5ebc92b834e06608e0f41f383b"
  fn: adminSigner()(address)
  is: "0x216c1e5f2b9eb767cec5c7d4dfa2d02b5a0aa143"
  says: the stored admin signer
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-4
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: claimFromIcp mints against vouchers of the stored icpSigner and execute runs admin calls on the stored adminSigner (claim-src, execute-src); a signed execute replaces both (setters-src, icp-signer, admin-signer)"
  claims: "1cf53e17f33d5c221f1376b11dffc56176dcd0d5b0ea6e7079775450e12481ae"
related: []
---

## What happens

This GLDT token proxy mints against ICP-burn vouchers signed by a stored icpSigner and runs admin calls on a stored adminSigner's signature. Forging either key mints unbacked tokens or drives the contract; the keys change only through a signed execute.

## Evidence

- [claimFromIcp](https://etherscan.io/address/0x3edee9cc86d58036587fb00a8b6f68a81572b708#code) recovers the voucher and requires the stored icpSigner.
- [execute](https://etherscan.io/address/0x3edee9cc86d58036587fb00a8b6f68a81572b708#code) recovers the action and requires the stored adminSigner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of GLDT 0x3edee9cc86d58036587fb00a8b6f68a81572b708. claimFromIcp (src/GLDT.sol lines 112-127) mints to a recipient on a voucher whose ECDSA recovery must equal the stored icpSigner; execute (lines 167-192) runs an arbitrary call batch on a signature of the stored adminSigner, and setIcpSigner and setAdminSigner (lines 201-214) are onlySelf — reachable through execute. At the block the signers are live keys. A forger of the icpSigner mints unbacked GLDT; a forger of the adminSigner drives the contract through execute. The OZ permit (ERC20PermitUpgradeable) beside approve is a further signed shortcut that only stops for a migrating holder's own account; the two stored keys are the exposure here.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Rating: the keys are replaceable by one operator's signed execute, so a forged key alone does not lock the token (LOW).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
