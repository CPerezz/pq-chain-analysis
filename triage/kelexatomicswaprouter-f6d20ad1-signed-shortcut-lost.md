---
id: kelexatomicswaprouter-f6d20ad1-signed-shortcut-lost
format: 2
title: "Kelex router's relayed swap signatures stop when a signer's account takes code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the signer's account takes real code; the owner and claimer still act by direct call."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  name: "KelexAtomicSwapRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6d20ad1ec2702d908f545d05d55fbefd56c084b#code
  proxy_of:
  copies: 1
  family: "0x362d6f99979e610b180c5affa8dd9bed99ca0ad21cffd0d29b82ed28e43635c1"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "A signer whose account takes code calls setReady, refund or claim directly instead of through a relayer."
evidence_level: "source"
checks:
- id: ready-sig
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [274, 284]
  has: "address signer = _recoverEip712Signer(digest, readySig);"
  says: the relayed setReady recovers a signature and accepts the swap's owner or its per-swap delegate
  for: [what, evidence-1]
- id: ready-direct
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [264, 266]
  has: "if (msg.sender != swap.owner) revert Unauthorized();"
  says: the swap's owner sets a pending swap ready directly
  for: [what, evidence-1, action]
- id: refund-sig
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [377, 385]
  has: "if (signer != swap.owner) revert InvalidSignature();"
  says: the relayed refund recovers a signature and requires the swap's owner
  for: [what, evidence-1]
- id: refund-direct
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [370, 372]
  has: "if (msg.sender != swap.owner) revert Unauthorized();"
  says: the swap's owner refunds directly
  for: [what, evidence-1, action]
- id: claim-relay
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [319, 326]
  has: "if (msg.sender != swap.claimer) {"
  says: a claim by anyone but the swap's claimer needs the claimer's signature
  for: [what, evidence-2]
- id: claim-recover
  source: "0xf6d20ad1ec2702d908f545d05d55fbefd56c084b"
  file: src/KelexAtomicSwapRouter.sol
  lines: [546, 547]
  has: "if (signer != expectedSigner) revert InvalidSignature();"
  says: the relayed claim requires the swap's designated claimer, recovered with ecrecover
  for: [what, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [kelexatomicswaprouter-f6d20ad1-revealed-secret-blocked]
---

## What happens

This atomic swap router lets a swap's owner mark it ready or refund it through a relayer's call that carries their EIP-712 signature, and lets a third party claim with the swap claimer's signature. A signer whose account takes real code is no longer recovered by ecrecover, so those relayed calls stop for them; the owner's setReady and refund and the claimer's own claim still work as direct calls.

## Evidence

- [setReadyWithSig and refundWithSig](https://etherscan.io/address/0xf6d20ad1ec2702d908f545d05d55fbefd56c084b#code) recover the signer and require the swap's owner; setReady and refund take the same acts directly from the owner.
- [A claim](https://etherscan.io/address/0xf6d20ad1ec2702d908f545d05d55fbefd56c084b#code) by anyone but the swap's claimer needs the claimer's signature; the claimer calls claim directly.

## Reviewer notes

### Mechanism

setReadyWithSig builds the EIP-712 SET_READY_AUTH digest and recovers it with ecrecover; the recovered address must be swap.owner or a delegate stored under readyAuthorities[swapId]. refundWithSig recovers the REFUND_AUTH digest and requires swap.owner. claim with msg.sender != swap.claimer recovers the CLAIM_AUTH digest over the recipient and routing parameters and requires swap.claimer. All three recover through _recoverEip712Signer, which reverts when ecrecover returns nothing (EIP-8151, an account with real code). The direct paths take no signature: setReady and refund check msg.sender == swap.owner; claim takes the claimer's own call with a zero relayer fee. An EIP-7702 delegation still recovers, so only real code stops the signed paths.

### Checks

- Header facts at block 26,590,000; row 341 of the post-snapshot rows (#465 scan, #527 file, task #535), family `362d6f99`, 1 address of the sweep runs this code.
- The same address is filed as PQ-35 (kelexatomicswaprouter-f6d20ad1-revealed-secret-blocked), a different issue: the secret scalar recovery, not these signature checks.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
