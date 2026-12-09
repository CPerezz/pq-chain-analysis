---
id: tokenusdt-011f6f0d-rotate-signer-before-migrating
format: 2
title: 'TokenUSDT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  name: TokenUSDT
  code: verified
  code_url: https://etherscan.io/address/0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 90
  has: address signer = digest.recover(signature);
  says: mintWithSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 91
  has: if (signer != mintSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  file: TokenUSDT.sol
  line: 49
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89'
  fn: mintSigner()(address)
  is: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
  says: The signer it keeps in storage is 0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 90-91 compare the ECDSA-recovered address with the stored mintSigner, and the owner can change it with setMintSigner (line 49). The signer 0x77e5\u20269d0b has no code, and neither 1271 selector is in the bytecode."
  claims: "be98fb11c2d4680026a3ac2a8803c1a2546f424039bf7c237bfc942d68e1ac2b"
related: []
---

## What happens

TokenUSDT accepts a call to mintWithSignature only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMintSigner changes the signer.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner](https://etherscan.io/address/0x011f6f0d81bdec68a5acbf9264f08ebdb1218a89#code) changes the signer; only the owner can call it.
- The signer at the block is [0x77e5…9d0b](https://etherscan.io/address/0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b), an account without code.

## Reviewer notes

### Mechanism

mintWithSignature (TokenUSDT.sol, line 62) recovers a signer on line 90 and tests it on line 91 against the signer it keeps in storage (mintSigner() returns 0x77e5bf16e82710e411e5b95f0d424b6d1cbf9d0b). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (TokenUSDT.sol, line 49) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
