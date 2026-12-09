---
id: contract-dc327d19-cosigner-signatures-stop
format: 2
title: Multisig account's cosigner signatures stop if signers take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; its ECDSA signatures then stop counting.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6#code
  proxy_of: "0xe253b523e799a7e49e1ecd865f6fd792a280b7d2"
  copies: 12
  family: "0x0cd5bcb6bd80384bcccaa7e1c7a80067c5fac93bb06987a8ac4445d9afea262a"
  upgradeable: "no"
  admin:
value:
  usd: 5
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: onchain
checks:
- id: signers
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  fn: getSigners()(address[])
  is: ["0x35f92446ae50ba1dcdeeefab7fdb6e53876a82cf", "0x602327971ac25ab98eaf5fd830978b23fe827c30", "0xb81630de5a454668356981457dda04cd24e3da8d"]
  says: the account has three signers
  for: [what, evidence-2]
- id: threshold
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  fn: signerThreshold()(uint256)
  is: "2"
  says: two of them must agree
  for: [what, evidence-2]
- id: signer-codes
  code: "0x602327971ac25ab98eaf5fd830978b23fe827c30"
  is: empty
  says: the signers are plain keys (this one, and the next check)
  for: [justification]
- id: signer-codes-2
  code: "0xb81630de5a454668356981457dda04cd24e3da8d"
  is: empty
  says: the third signer is a plain key too
  for: [justification]
- id: only-signer
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x4a6a76be00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x813daa50"
  says: its operations are refused to anyone but a signer (OnlySigner)
  for: [what, evidence-1]
- id: signer-passes
  call: "0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6"
  data: "0x4a6a76be00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x35f92446ae50ba1dcdeeefab7fdb6e53876a82cf"
  reverts_with: "0x947d5a84"
  says: a signer passes that gate and reaches the checks of the signed input (InvalidLength on empty input)
  for: [what, evidence-1]
- id: ecrecover
  bytecode: "0xe253b523e799a7e49e1ecd865f6fd792a280b7d2"
  has: 60015afa
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xe253b523e799a7e49e1ecd865f6fd792a280b7d2"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, evidence-1]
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

This 2-of-3 multisig account runs operations submitted by a signer with the other signers' ECDSA signatures; its code
recovers them with ecrecover and asks no ERC-1271. If signers' accounts take real code, their signatures stop counting.

## Evidence

- [The account](https://etherscan.io/address/0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6#code) refuses operations from anyone but a signer; its unverified code
  calls ecrecover and has no ERC-1271 check.
- [The account](https://etherscan.io/address/0xdc327d1961ab48dd7fb70f36e11cb0b5c971e4d6#readContract) names three signers, two of whom must agree.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code `0xe253b523` (EIP-712 domain "MultisigAccount"). Nine of its
functions are signer-only; a decompile shows three that take a co-signer, a nonce of one of three kinds, a deadline and
(v, r, s) signatures. The code calls the ecrecover precompile and has no ERC-1271 selector, so under EIP-8151 a signer
whose account has real code can no longer co-sign. It can still submit, since that is a check of the caller.

### Checks

- Header facts at block 26,590,000; 12 accounts created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465; two implementations with identical code). This one holds the most, $5.
- The first signer has nonce 243, the other two nonce 0; none has code.
- The function names are not public; the gates were read by calls (OnlySigner, InvalidLength).

### Questions

- Does the submitting signer count toward the threshold, so that one co-signature still lets it act?
- Can the signers or the threshold be changed, and by whom? The selectors do not say, and no change was found by name.
  This decides between a key rotation before migrating and fixed signers, and whether funds lock.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #531, family 21 of the post-snapshot rows).
