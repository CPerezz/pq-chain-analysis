---
id: contract-8c756069-fixed-signer
format: 2
title: Signed batch calls stop if this contract's signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; no function is known to replace it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8c75606988864190246ada2befa41dbf62eeab52"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8c75606988864190246ada2befa41dbf62eeab52#code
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
impact: liveness
action: Before the signer key's account takes real code, confirm whether the signer can be replaced and plan a new deployment if not.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0x8c75606988864190246ada2befa41dbf62eeab52"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0x84651a6ee7f2af5b9e78679a020a87250d4892e445ccef43261b50d495adf376"
  to: "0x8c75606988864190246ada2befa41dbf62eeab52"
  ok: true
  says: a real call of 0x237e793b succeeded; in its trace the precompile returned the signer
  for: [what, evidence-1]
- id: signed-other-key
  call: "0x8c75606988864190246ada2befa41dbf62eeab52"
  data: "0x237e793b0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c664199472e30c5b468cbaf1444c4adc35586b0c843048d44087f2b94c4c59732494bf9d590ae490bfce6a3497f560a5043034572da2b67f99c89a24780770361c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xa1b035c8"
  says: a 0x237e793b call signed by another key is refused
  for: [what, evidence-1]
- id: signer
  call: "0x8c75606988864190246ada2befa41dbf62eeab52"
  fn: "signer()(address)"
  is: "0x0187e799dfa592ebee21e28305a6559efcf3ef45"
  says: the signer is 0x0187...ef45
  for: [evidence-2]
- id: signer-code
  code: "0x0187e799dfa592ebee21e28305a6559efcf3ef45"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified contract accepts 0x237e793b batches only with a signature from its signer key, recovered with ECDSA.
No function to replace the signer was found, so if that key's account takes real code, those calls stop.

## Evidence

- [A real call](https://etherscan.io/tx/0x84651a6ee7f2af5b9e78679a020a87250d4892e445ccef43261b50d495adf376) of 0x237e793b
  recovered the signer with the ecrecover precompile; another key's signature is refused.
- [The contract](https://etherscan.io/address/0x8c75606988864190246ada2befa41dbf62eeab52#readContract) names its signer, a plain key.

## Reviewer notes

### Mechanism

The code is unverified; its named selectors show wallets created per user (create, walletOf), quotes, cancel and
routers. In the real calls cited (43 since block 26,438,000) 0x237e793b recovers the signer `0x0187e799`; 0x6a889300
recovers a user's own key. No selector named to set the signer exists; two are unnamed.

### Checks

- Header facts at block 26,590,000; row 248 of the post-snapshot rows (#465, task #534), family `0xfbdab970`.
- The signer key has nonce 49.

### Questions

- Can the unnamed selectors 0xbf568a2d or 0x237e793b replace the signer? What does 0x6a889300 let a user do with
  its own signature, and does a direct path exist for it?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
