---
id: contract-7a30f773-rotate-signer-before-migrating
format: 2
title: An oracle confirmation registry lets its signers replace themselves
status: candidate
severity: INFORMATIONAL
justification: confirm recovers a signature and checks isOracle; an oracle can replace itself via a new key's signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  code: decompiled
  code_url: code/0x6e9fdbc89fce0f8814743928d82f32237b6bb7cb8ca4f8f03237f0df1efe2cc7.sol
  copies: 2
  family: 86d647c02e9befc67125c8206bbfbc21
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: An oracle can call 0x51a64cff with a replacement key's signature to swap itself in, even after migrating.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  has: 600192608080840193601f198301929081900390910190868661646e5a03f1
  says: confirm/confirmMany CALL the ecrecover precompile with the submitted signature
  for:
  - evidence-1
  - justification
  - what
- id: isoracle
  call: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  fn: isOracle(address)(bool)
  args:
  - '0xd4d3dc019054d1cae403f590f59b7529d56c78e5'
  is: 'true'
  says: this address is a registered oracle
  for:
  - what
- id: other-notoracle
  call: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  fn: isOracle(address)(bool)
  args:
  - '0x809f68410036cec2315e16591e100f23482ed471'
  is: 'false'
  says: the other signer seen in the registry's last traced use is not a registered oracle
  for:
  - what
- id: replcaller
  bytecode: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  has: 3386868686610d3356
  says: 0x51a64cff passes CALLER and its four arguments to the internal routine at 0x0d33
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replrecover
  bytecode: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  has: 87308888886108b756
  says: 0x0d33 hashes this address with an argument and recovers the new oracle from the supplied (v,r,s)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removed
  bytecode: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  has: 7f9c8e7d83025bef8a04c664b2f753f64b8814bdb7e27291d7e50935f18cc3c712
  says: an event is emitted for the caller as it leaves the oracle set
  for:
  - what
- id: oraclenonce
  nonce: '0xd4d3dc019054d1cae403f590f59b7529d56c78e5'
  is: 0
  says: this oracle has never sent a transaction, so it is still a plain account
  for:
  - what
- id: quorum
  call: '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  fn: oraclesCount()(uint256)
  is: '3'
  says: the live confirmation threshold is 3
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a30f7736e48d6599356464ba4c150d8da0302ff'
  is: '0'
  says: the registry holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a30f773-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified oracle registry: an oracle can replace itself with 0x51a64cff (gated by the caller plus
    the new key''s own signature), so a signer can be rotated before (or after) its account takes code; only one
    of the three oracles is confirmed a plain account. Moved to rotate-signer-before-migrating, INFORMATIONAL (candidate).
    The first refuter''s objections were applied; a second round agreed.'
related: []
---

## What happens

confirm and confirmMany recover a signature with ecrecover, accepted only from a registered oracle. An oracle can replace itself by calling 0x51a64cff with a new key's own signature. One of three registered oracles is confirmed a plain account; the other two are unidentified.

## Evidence

- The [runtime code](https://etherscan.io/address/0x7a30f7736e48d6599356464ba4c150d8da0302ff#code) CALLs address 1 with the submitted (v,r,s) before comparing the result against the oracle mapping.
- The [replace selector](https://etherscan.io/address/0x7a30f7736e48d6599356464ba4c150d8da0302ff#code) drops CALLER and adds the key recovered from the supplied signature as oracle.

## Reviewer notes

### Mechanism

Unverified code (decompiled). confirm (0x4a96712e) and confirmMany (0x3d6ea8b2) take (hash, subject, value, v, r, s) and CALL the precompile at address 1 (bytes 600192608080840193601f198301929081900390910190868661646e5a03f1 at 0x8ee-0x90c, the pre-Byzantium CALL form of ecrecover), recording a confirmation only when the recovered address is a registered oracle (isOracle). A second selector, 0x51a64cff (bytes 3386868686610d3356 at 0x6ba-0x6c2), passes CALLER and its arguments to an internal routine at 0x0d33, which hashes this contract's address with one argument, recovers a signer from the supplied (v,r,s) (bytes 87308888886108b756 at 0xd0c-0xd1b, via the ecrecover wrapper at 0x08b7), requires CALLER to already be an oracle ('Not an oracle' otherwise), then removes CALLER and adds the recovered address instead. So this is a self-replacement: a live oracle swaps itself for a key it already holds off chain, by presenting that key's own signature; it is not a signature-free add of a chosen address. The gate is CALLER, not ecrecover, so an oracle can replace itself even after taking real code; EIP-8151 breaks confirm/confirmMany's own check for a migrated oracle, not this replacement. Only one of three oracles, 0xd4d3dc...c78e5, is confirmed a plain account; the other signer in the registry's last traced use, 0x809f6841...482ed471, is not a registered oracle, so the other two are unidentified. The registry holds no ETH or tokens; oraclesCount() reads 3, the quorum threshold.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed, unreplaceable oracle set: the replace selector 0x51a64cff lets a registered oracle swap itself for a new key it supplies a signature for, gated only by CALLER, not by a separate owner.
- Ruled out: A signature-free add of a chosen address: the new oracle is whatever address the supplied (v,r,s) recovers to, not an address argument chosen directly; a garbage signature registers a garbage address, not the caller's intended one.
- Ruled out: Funds at risk: the registry holds $0 in ETH and priced tokens, and no dependent contract was found holding this address as a constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
