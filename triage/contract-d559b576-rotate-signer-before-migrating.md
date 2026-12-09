---
id: contract-d559b576-rotate-signer-before-migrating
format: 2
title: Trusted-signer calls stop if this contract's signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd559b57670cdb6d8c2478efe2c897e818591e4ed#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x71fa21f899492a879bef526cbfca460bcefda9ab"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Propose and accept a fresh trusted signer before the current signer key's account takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0x1cda97c17911a10323108cddded3df066694d0c714ee06affbe594d8f5c82730"
  to: "0xdb9b1e94b5b69df7e401ddbede43491141047db3"
  ok: true
  says: a real call of 0x6f24fc69 succeeded; in its trace the precompile returned the signer
  for: [what, evidence-1]
- id: signer
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  fn: "trustedSigner()(address)"
  is: "0x143c663310dbbbf2b87319b4528c45fcdc4f2225"
  says: the signer is 0x143c...2225
  for: [evidence-2]
- id: signer-code
  code: "0x143c663310dbbbf2b87319b4528c45fcdc4f2225"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter-other
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  data: "0xab404fb5000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: proposeTrustedSigner is refused to an outside caller
  for: [evidence-2]
- id: setter-owner
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  data: "0xab404fb5000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x71fa21f899492a879bef526cbfca460bcefda9ab"
  is: "0x"
  says: and accepted from the owner 0x71fa...a9ab
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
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

This unverified contract accepts 0x6f24fc69 calls only with a signature from its trusted signer key, recovered with
ECDSA. If that key's account takes real code, those calls stop until the owner proposes and installs another signer.

## Evidence

- [A real call](https://etherscan.io/tx/0x1cda97c17911a10323108cddded3df066694d0c714ee06affbe594d8f5c82730) of 0x6f24fc69
  recovered the trusted signer with the ecrecover precompile.
- [The contract](https://etherscan.io/address/0xd559b57670cdb6d8c2478efe2c897e818591e4ed#readContract) names its signer, a plain key, which the owner alone can replace.

## Reviewer notes

### Mechanism

The code is unverified. In the real call cited, through the relayer `0xdb9b1e94`, the precompile returns the trusted
signer `0x143c6633`. proposeTrustedSigner is the owner's and acceptTrustedSigner completes it after a delay
(pendingSignerProposedAt). Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 295 of the post-snapshot rows (#465, task #534), family `0x17718599`.
- The trusted signer has nonce 0; the owner is a contract.

### Questions

- What does 0x6f24fc69 do, and how long is the signer change's delay?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
