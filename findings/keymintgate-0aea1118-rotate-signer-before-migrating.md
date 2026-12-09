---
id: keymintgate-0aea1118-rotate-signer-before-migrating
format: 2
title: 'KEYMintGate: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aea11184b840554f648c7061a7e1d7594e17767'
  name: KEYMintGate
  code: verified
  code_url: https://etherscan.io/address/0x0aea11184b840554f648c7061a7e1d7594e17767#code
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
  source: '0x0aea11184b840554f648c7061a7e1d7594e17767'
  file: project/contracts/KEYMintGate.sol
  line: 129
  has: require(_recover(_typedDataHash(a), signature) == attestationSigner, "bad attestation");
  says: mintWithAttestation recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0aea11184b840554f648c7061a7e1d7594e17767'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0aea11184b840554f648c7061a7e1d7594e17767'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0aea11184b840554f648c7061a7e1d7594e17767'
  file: project/contracts/KEYMintGate.sol
  line: 88
  has: function setAttestationSigner
  says: setAttestationSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0aea11184b840554f648c7061a7e1d7594e17767'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 129 checks the ecrecover result against the stored attestationSigner, and setAttestationSigner (line 88, onlyOwner) replaces it. The signer 0x4eda\u2026eb97 has no code and there is no ERC-1271 path."
  claims: "1090e363192bed83dd2b3f51c0b91faac2b8b81a24ce60bd9e32e80bcf78c015"
related: []
---

## What happens

KEYMintGate accepts a call to mintWithAttestation only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAttestationSigner changes the signer.

## Evidence

- [mintWithAttestation](https://etherscan.io/address/0x0aea11184b840554f648c7061a7e1d7594e17767#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAttestationSigner](https://etherscan.io/address/0x0aea11184b840554f648c7061a7e1d7594e17767#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4eda…eb97](https://etherscan.io/address/0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97), an account without code.

## Reviewer notes

### Mechanism

mintWithAttestation (project/contracts/KEYMintGate.sol, line 117) recovers a signer on line 129 and tests it on line 129 against the signer it keeps in storage (attestationSigner() returns 0x4eda1e67cd6c20aad3f5fe2d3fc12aa18276eb97). Neither isValidSignature selector is in the code, so that account is never asked. setAttestationSigner (project/contracts/KEYMintGate.sol, line 88) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
