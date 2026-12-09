---
id: keymintgatev2-41ed7e9e-rotate-signer-before-migrating
format: 2
title: 'KEYMintGateV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  name: KEYMintGateV2
  code: verified
  code_url: https://etherscan.io/address/0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc488803b1dbc13754e1ca7241e9335e3777c1fec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAttestationSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  file: project/contracts/KEYMintGateV2.sol
  line: 146
  has: require(_recover(_typedDataHash(a), signature) == attestationSigner, "bad attestation");
  says: mintWithAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  file: project/contracts/KEYMintGateV2.sol
  line: 98
  has: function setAttestationSigner
  says: setAttestationSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd'
  fn: attestationSigner()(address)
  is: '0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97'
  says: The signer it keeps in storage is 0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 146 checks an ECDSA recovery against the stored attestationSigner, with no 1271 path; setAttestationSigner (line 98) is owner-only and the owner is a live EOA; the signer is a code-less EOA."
  claims: "7ed212662e02ff2177f01edfc2a8a61efda3e7389fe11262f6abb16cf8ab6a67"
related: []
---

## What happens

KEYMintGateV2 accepts a call to mintWithAttestation only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAttestationSigner changes the signer.

## Evidence

- [mintWithAttestation](https://etherscan.io/address/0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAttestationSigner](https://etherscan.io/address/0x41ed7e9e9f2dfd5a4ff9711eac9182746564cafd#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4eda…eb97](https://etherscan.io/address/0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97), an account without code.

## Reviewer notes

### Mechanism

mintWithAttestation (project/contracts/KEYMintGateV2.sol, line 135) recovers a signer on line 146 and tests it on line 146 against the signer it keeps in storage (attestationSigner() returns 0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97). Neither isValidSignature selector is in the code, so that account is never asked. setAttestationSigner (project/contracts/KEYMintGateV2.sol, line 98) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
