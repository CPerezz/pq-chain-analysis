---
id: contract-0b8626ca-rotate-signer-before-migrating
format: 2
title: Game contract's signed calls stop if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0b8626ca7fa6befbe493cffb1eda528741fdef64#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh signer with setSigner before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  has: "600160805f825afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-other-key
  call: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  data: "0x1ecc016400000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041bad433564ef9093f9fe9de7ce3c907aa165ae4200efc93a8c1efcc9be140dcf42b7a7acfa0c50f43c19dd0d3b1d4522d8fc65c06464e399651e04df9b722f21a1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: a 0x1ecc0164 call signed by another key is refused
  for: [what, evidence-1]
- id: signer
  call: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  fn: "signer()(address)"
  is: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  says: the signer is 0x2cb0...e478
  for: [evidence-2]
- id: signer-code
  code: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter-other
  call: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: setSigner is refused to an outside caller
  for: [evidence-2]
- id: setter-owner
  call: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x2cb083d315844f0b05d472094d1ed31fb0dae478"
  is: "0x"
  says: and accepted from the owner 0x2cb0...e478
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0x0b8626ca7fa6befbe493cffb1eda528741fdef64"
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

This unverified game contract (prize pool and team wallets) accepts calls to 0x1ecc0164 only with a signature from its
signer key, recovered with ECDSA. If that key's account takes real code, those calls stop until the owner sets another
signer; owner and signer are the same key today.

## Evidence

- [The contract](https://etherscan.io/address/0x0b8626ca7fa6befbe493cffb1eda528741fdef64#code) calls the ecrecover precompile and
  refuses a 0x1ecc0164 call signed by another key (InvalidSignature).
- [The contract](https://etherscan.io/address/0x0b8626ca7fa6befbe493cffb1eda528741fdef64#readContract) names its signer, a plain key, which the owner alone can replace.

## Reviewer notes

### Mechanism

The code is unverified. 0x1ecc0164 recovers its signature with the ecrecover precompile: signed by a known key it
reverts InvalidSignature, so the recovered address is compared with a stored signer; the named setter setSigner is the
owner's. Under EIP-8151 a signer whose account has real code is not recovered, so those calls stop.

### Checks

- Header facts at block 26,590,000; row 257 of the post-snapshot rows (#465, task #534), family `0x020f43b1`.
- The signer and owner are one plain key with nonce 6; the contract holds nothing.

### Questions

- What does 0x1ecc0164 do (the selector is not public), and can players leave without it?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
