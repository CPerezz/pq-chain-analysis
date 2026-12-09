---
id: escrowimplementation-1f0ac87c-fixed-signer
format: 2
title: Swap escrow refunds stop if its fixed backend signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the backend signer's account takes real code that answers no ERC-1271; the key is fixed in the code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1f0ac87c8df1c6522aa542936a0d85c2aa4406f3"
  name: "EscrowImplementation"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1f0ac87c8df1c6522aa542936a0d85c2aa4406f3#code
  proxy_of: "0xeb1dbed5cbd6eb1b72c499c36e798b91af21236b"
  copies: 11
  family: "0xf6422750c9aa5136ca1ef1f7571f6d40c4c3b9fca41b541300c9d570c05f61c1"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the backend signer's account without real code, or give it code that answers ERC-1271, while escrows can still need a refund.
evidence_level: source
checks:
- id: refund-signed
  source: "0xeb1dbed5cbd6eb1b72c499c36e798b91af21236b"
  file: contracts/EscrowImplementation.sol
  line: 138
  has: "_checkSignature(orderHash, signature, REFUND_TYPEHASH);"
  says: a refund to the user after the deadline needs the backend's signature
  for: [what, evidence-1]
- id: backend-signer
  source: "0xeb1dbed5cbd6eb1b72c499c36e798b91af21236b"
  file: contracts/EscrowImplementation.sol
  line: 219
  has: "bool isValid = SignatureChecker.isValidSignatureNow(SIGNER_ADDRESS, typedDataHash, signature);"
  says: checked against SIGNER_ADDRESS
  for: [what, evidence-1]
- id: immutable
  source: "0xeb1dbed5cbd6eb1b72c499c36e798b91af21236b"
  file: contracts/EscrowImplementation.sol
  line: 44
  has: "address public immutable SIGNER_ADDRESS;"
  says: which is fixed in the implementation's code
  for: [what, justification, evidence-2]
- id: code-first
  source: "0xeb1dbed5cbd6eb1b72c499c36e798b91af21236b"
  file: "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol"
  lines: [23, 28]
  has: "return isValidERC1271SignatureNow(signer, hash, signature);"
  says: a signer with code is asked through ERC-1271, one without is recovered with ECDSA
  for: [what, justification, action]
- id: signer
  call: "0x1f0ac87c8df1c6522aa542936a0d85c2aa4406f3"
  fn: SIGNER_ADDRESS()(address)
  is: "0xc40623f7ac1dd755e780975234801b31bef2f92e"
  says: the backend signer is 0xc406...f92e
  for: [evidence-2]
- id: signer-code
  code: "0xc40623f7ac1dd755e780975234801b31bef2f92e"
  is: empty
  says: the signer has no code
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [notes]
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
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: refund needs the immutable backend signer's signature; the key has no code and no setter exists."
  claims: "6cd0dd5109f5557ed33f4dfb3cf18a877f74f11de01669d8a24eaf6ee217e428"
related: []
---

## What happens

This per-order escrow pays the resolver who reveals the secret, or refunds the user after the deadline on a signature
from a backend key fixed in its code. If that key's account takes real code that answers no ERC-1271, refunds stop and
an order nobody completes stays locked.

## Evidence

- [refund](https://etherscan.io/address/0xeb1dbed5cbd6eb1b72c499c36e798b91af21236b#code) needs the backend signature, checked with OpenZeppelin's
  SignatureChecker against an immutable SIGNER_ADDRESS.
- [The escrow](https://etherscan.io/address/0x1f0ac87c8df1c6522aa542936a0d85c2aa4406f3#readContract) names its backend signer, `0xc406…f92e`.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of EscrowImplementation `0xeb1dbed5`, a hashed-timelock escrow for one order.
withdraw (lines 73-106) pays a whitelisted resolver who reveals the secret; refund (lines 116-147) pays the user after
the deadline with the backend's signature (line 138), and fastRefund needs both the backend's and the resolver's. The
signature goes through SignatureChecker 5.1 (lines 22-29): ECDSA for a code-less signer, ERC-1271 for one with code.
SIGNER_ADDRESS is an immutable of the implementation, so no escrow can change it. If the backend's account takes real
code that answers no ERC-1271, no refund passes.

### Checks

- Header facts at block 26,590,000; 11 escrows created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465), none holding anything at the block; this is the first.
- The backend signer has no code and nonce 10.
- The code is checked before any recovery, so the break follows the signer's migration, as on the registry's other
  SignatureChecker signer cards.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #531, family 24 of the post-snapshot rows).
