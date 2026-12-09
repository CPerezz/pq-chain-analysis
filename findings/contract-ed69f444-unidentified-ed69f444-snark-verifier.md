---
id: contract-ed69f444-unidentified-ed69f444-snark-verifier
format: 2
title: RISC Zero prover trusts a Groth16 setup; its live admin can pause it
status: candidate
severity: LOW
justification: One known live admin can pause it or revoke the submitter by a call, then upgrade the verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  code: decompiled
  code_url: code/0x1f3c498bfd5f47c6b2c25a308bb1d167d49c081ec1404434ec68915e20b816eb.sol
  proxy_of: '0x93d20f8b2798392db91b7cf9ebc111fe2e596378'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 213
impact: liveness
action: From the admin account, pause the contract or revoke the submitter, and upgrade to a STARK or hash-based
  verifier.
evidence_level: bytecode
checks:
- id: admin-dep
  call: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9db30c656fd33ba494ea605f78ae523e5ef55085'
  is: 'true'
  says: the deployer holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-1
  - justification
- id: pause-dep-ok
  call: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  data: '0x8456cb59'
  from: '0x9db30c656fd33ba494ea605f78ae523e5ef55085'
  is: ''
  says: the deployer can call pause() without reverting
  for:
  - action
  - evidence-1
  - justification
- id: pause-sub-fail
  call: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  data: '0x8456cb59'
  from: '0xdb8455a49c0e9251c2eba2bfc3cd2cb26938484c'
  reverts_with: '0xe2517d3f'
  says: the submitter cannot call pause()
  for:
  - notes
- id: revoke-dep-ok
  call: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  data: '0xd547741f14823911f2da1b49f045a0929a60b8c1f2a7fc8c06c7284ca3e8ab4e193a08c8000000000000000000000000db8455a49c0e9251c2eba2bfc3cd2cb26938484c'
  from: '0x9db30c656fd33ba494ea605f78ae523e5ef55085'
  is: ''
  says: the deployer can revoke the submitter's USER_ROLE without reverting
  for:
  - action
  - justification
- id: dep-eoa
  code: '0x9db30c656fd33ba494ea605f78ae523e5ef55085'
  is: empty
  says: the deployer is a plain EOA, not a dead/zero or code address
  for:
  - justification
- id: dep-live
  nonce: '0x9db30c656fd33ba494ea605f78ae523e5ef55085'
  min: '1'
  says: the deployer has sent transactions (live, not a never-used key)
  for:
  - justification
- id: dep-granted
  logs: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 22330883
  to: 22330883
  has: '0000000000000000000000000000000000000000000000000000000000000000'
  says: the creation block's RoleGranted log grants DEFAULT_ADMIN_ROLE to the deployer
  for:
  - notes
- id: pairing
  bytecode: '0x93d20f8b2798392db91b7cf9ebc111fe2e596378'
  has: 60086107d05a03fa
  says: the implementation calls the bn254 pairing precompile (Groth16 check)
  for:
  - evidence-1
  - what
- id: imgsel
  selector: '0x93d20f8b2798392db91b7cf9ebc111fe2e596378'
  fn: setImageId(bytes32)
  says: the implementation sets a RISC Zero image id
  for:
  - notes
- id: upsel
  selector: '0x93d20f8b2798392db91b7cf9ebc111fe2e596378'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation is UUPS-upgradeable
  for:
  - action
- id: notpaused
  call: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  fn: paused()(bool)
  is: 'false'
  says: submissions are open at the block
  for:
  - what
- id: sub-user
  call: '0xed69f44448f597f55b3a9f1ad5bf61feee54c14c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x14823911f2da1b49f045a0929a60b8c1f2a7fc8c06c7284ca3e8ab4e193a08c8'
  - '0xdb8455a49c0e9251c2eba2bfc3cd2cb26938484c'
  is: 'true'
  says: the submitter EOA holds USER_ROLE, which submission requires
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-ed69f444-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-7): a Groth16 block-metadata verifier; submission needs USER_ROLE and the
    unpaused flag; the deployer 0x9db30c65 (a live plain account) holds DEFAULT_ADMIN_ROLE and can pause, revoke
    the submitter or upgrade (all checked from it at the block): one known operator closes the path, LOW. A forger
    needs the trapdoor and the submitter''s key and reaches only false metadata; whether anything reads latestBlockMetadata()
    stays open (candidate). Re-rated MEDIUM to LOW. The refuter answered the author''s question; a second round
    agreed.'
related: []
---

## What happens

This contract records block metadata after a Groth16 proof over BN254 verifies; only a USER_ROLE account may submit, and it is not paused. A quantum attacker with the setup trapdoor and the submitter's key records any metadata. It holds nothing; no reader is known.

## Evidence

- [Implementation](https://etherscan.io/address/0x93d20f8b2798392db91b7cf9ebc111fe2e596378#code) calls the bn254 pairing precompile; the admin 0x9db30c65 can pause and revoke.

## Reviewer notes

### Mechanism

ERC1967 proxy to unverified implementation 0x93d20f8b. Selector 0xe21962c8 requires USER_ROLE and not paused, checks the previous metadata, computes a sha256 claim digest with the image id (setImageId) and runs a Groth16 pairing check, then advances latestBlockMetadata. USER_ROLE is held by EOA 0xdb8455a4, an ECDSA key. DEFAULT_ADMIN_ROLE is held by the deployer EOA 0x9db30c65 (nonce >= 1), which can pause(), revokeRole(USER_ROLE, submitter) and upgradeToAndCall; the submitter cannot pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Funds at stake: the proxy holds no ETH or tokens.
- Ruled out: An unreachable admin: the deployer is a live plain account holding DEFAULT_ADMIN_ROLE and its pause and revoke calls succeed at the block.

### Questions

- Does any contract or service read latestBlockMetadata()/initialBlockMetadata() of 0xed69f444…c14c? The study's scan lists no dependents; traces would be needed to rule out a consumer.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
