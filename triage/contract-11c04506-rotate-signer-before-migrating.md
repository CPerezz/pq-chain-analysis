---
id: contract-11c04506-rotate-signer-before-migrating
format: 2
title: Swap pool's signed releases stop if its signer keys take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signer keys' accounts take real code; the owner can replace signers with updateSigner.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a#code
  proxy_of:
  copies: 2
  family: "0xdf8ead3f5377ed4cd5438ad21246a2db04693b9264956a24157ff47fe2ee8606"
  upgradeable: "no"
  admin: "0xd79ee932cae422adb5df10ac5590d8205de63395"
value:
  usd: 189
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace any signer key that will take real code with updateSigner before it does, keeping two signers able to sign.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  has: 60015afa
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: release-foreign
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xd9df4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: a relayer's call to 0xd9df4000 with two signatures that recover no signer returns false
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: signers
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: getSigners()(address[])
  is: ["0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2", "0xf9dd704b12701f93f6411c52faaef1367ce7c395", "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"]
  says: the pool has three signers
  for: [what, evidence-2]
- id: threshold
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: signatureThreshold()(uint256)
  is: "2"
  says: two of them must sign
  for: [what, evidence-2]
- id: signer-1-code
  code: "0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2"
  is: empty
  says: signer 1 is a plain key
  for: [justification]
- id: signer-2-code
  code: "0xf9dd704b12701f93f6411c52faaef1367ce7c395"
  is: empty
  says: signer 2 is a plain key
  for: [justification]
- id: signer-3-code
  code: "0xd69249093b55c45c2dfb5ad52640d757e2b1d291"
  is: empty
  says: signer 3 is a plain key
  for: [justification]
- id: relayer
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: isRelayer(address)(bool)
  args: ["0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95"]
  is: true
  says: the caller used above is a relayer
  for: [notes]
- id: update-other
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xf460590b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: updateSigner is refused to anyone but the owner (OwnableUnauthorizedAccount)
  for: [evidence-2]
- id: update-owner
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  data: "0xf460590b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  is: "0x"
  says: and accepted from the owner
  for: [justification, action, evidence-2]
- id: owner
  call: "0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a"
  fn: owner()(address)
  is: "0xd79ee932cae422adb5df10ac5590d8205de63395"
  says: the owner is 0xd79e...3395
  for: [evidence-2]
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

This unverified swap pool releases funds on a relayer's call only with two of its three signers' ECDSA signatures; its
code asks no ERC-1271. If signer keys' accounts take real code, releases stop until the owner replaces them with
updateSigner.

## Evidence

- [The pool](https://etherscan.io/address/0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a#code) calls the ecrecover precompile, and a relayer's release with
  signatures that recover no signer returns false.
- [The pool](https://etherscan.io/address/0x11c045067fcbab0fc99cdf4f35a36c2481c99d3a#readContract) names three signers, plain keys, needs two, and only its
  owner can change them.

## Reviewer notes

### Mechanism

The code is unverified; its named selectors show a liquidity pool with relayers, operators, a signer set and a
threshold. 0xd9df4000 (token, amounts, recipient, nonce, deadline and a list of signatures) recovers each signature
with the ecrecover precompile, two calls in a debug_traceCall with two signatures, and returns false when they do not
recover two signers. updateSigner and setSignatureThreshold are the owner's. Under EIP-8151 a signer whose account has
real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 1910 of the post-snapshot rows (#465, task #604), family `0xdf8ead3f`, 2 rows of the post-snapshot rows run this code.
- The three signers have nonce 0; the owner is a plain key with nonce 426. The pool holds about $189.
- 0xd9df4000 run in eth_simulateV1 at the block from the relayer 0xd8d979cc, for PYUSD (which the pool holds), with the ecrecover precompile replaced by code that returns each signature's r and two signatures naming the signers 0x0ef9ca24 and 0xd6924909: it returns 2 and moves no PYUSD. No call to 0xd9df4000 or 0x8e208caf appears in traces from block 25,000,000 to the block; the pool has taken 17 calls of 0x095ff22d.

### Questions

- Which function pays a swap out, and to whom? 0xd9df4000 accepted two signers' signatures in a simulation and moved nothing (it returned 2), so "releases funds on a relayer's call" is not yet backed. 0x8e208caf (nine arguments, gated by a caller flag) is the likely payout; it has never run.
- removeLiquidity is open to liquidity providers for their own liquidity, a different act from a swap payout; it does not void the notice.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: second reading for #709 (parithosh:01a257b2-5f1e): 0xd9df4000 simulated with two accepted signatures: it pays nothing, so the payout path stays open; kept as a candidate.
