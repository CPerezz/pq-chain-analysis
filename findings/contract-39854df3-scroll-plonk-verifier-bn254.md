---
id: contract-39854df3-scroll-plonk-verifier-bn254
format: 2
title: Scroll version 7 and 8 bundle proofs rest on a forgeable BN254 verifier
status: candidate
severity: LOW
justification: One Scroll Safe, via a zero-delay timelock, can register new version 7 and 8 verifiers or pause.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  project: scroll
  code: bytecode
  code_url: https://etherscan.io/address/0x39854df30b3482ef546f68b8981fae5a2c426ea4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Have the Scroll Safe register non-BN254 verifiers, or a verifier that rejects every proof, for versions
  7 and 8 through updateVerifier.
evidence_level: bytecode
checks:
- id: sc-ver
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: verifier()(address)
  is: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  says: ScrollChain checks bundle proofs through MultipleVersionRollupVerifier 0x4cea3e86
  for:
  - what
- id: get7
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 7
  - 520997
  is: '0xc084a6de8b0f2742396572d6f110ec87ca9329ba'
  says: a version-7 bundle ending at the next batch is checked by 0xc084a6de
  for:
  - evidence-1
  - what
- id: get8
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: getVerifier(uint256,uint256)(address)
  args:
  - 8
  - 520997
  is: '0xa8d4702aa5c09af5dd1323e1842a43789021f485'
  says: a version-8 bundle ending at the next batch is checked by 0xa8d4702a
  for:
  - evidence-1
  - what
- id: plonk7
  call: '0xc084a6de8b0f2742396572d6f110ec87ca9329ba'
  fn: plonkVerifier()(address)
  is: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  says: 0xc084a6de hands the proof to this contract
  for:
  - evidence-1
  - what
- id: plonk8
  call: '0xa8d4702aa5c09af5dd1323e1842a43789021f485'
  fn: plonkVerifier()(address)
  is: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  says: 0xa8d4702a hands the proof to this contract
  for:
  - evidence-1
  - what
- id: fin-idx
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: lastFinalizedBatchIndex()(uint256)
  is: 520996
  says: the last finalized batch is 520,996
  for:
  - what
- id: paused
  call: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  fn: paused()(bool)
  is: false
  says: ScrollChain is not paused
  for:
  - what
- id: pair
  bytecode: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  has: 60085afa
  says: the code calls the BN254 pairing precompile
  for:
  - evidence-3
  - what
- id: mul
  bytecode: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  has: 60075afa
  says: the code calls the BN254 multiplication precompile
  for:
  - evidence-3
- id: code
  code: '0x39854df30b3482ef546f68b8981fae5a2c426ea4'
  is: contract
  bytes: 18498
  says: the address holds 18,498 bytes of code
  for:
  - evidence-3
- id: s-commit
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  lines:
  - 342
  - 346
  has: external override OnlySequencer whenNotPaused whenEnforcedBatchNotEnabled
  says: the sequencer commits batches
  for:
  - what
- id: s-fin
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  lines:
  - 374
  - 380
  has: external override OnlyProver whenNotPaused whenEnforcedBatchNotEnabled
  says: the prover finalizes bundles
  for:
  - what
- id: s-enf
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  lines:
  - 398
  - 402
  has: external OnlyTopLevelCall
  says: in enforced batch mode any account can commit and finalize a batch
  for:
  - what
- id: s-ver
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  lines:
  - 605
  - 607
  has: if (version < 7) {
  says: any batch version from 7 up is accepted
  for:
  - evidence-2
  - what
- id: s-proof
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 686
  has: IRollupVerifier(verifier).verifyBundleProof(version, batchIndex, aggrProof, publicInputs);
  says: finalizing checks the bundle proof for the batch's version
  for:
  - evidence-2
  - what
- id: s-root
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 577
  has: withdrawRoots[batchIndex] = withdrawRoot;
  says: a finalized bundle stores its withdraw root
  for:
  - what
- id: s-pause
  source: '0x0a20703878e68e587c59204cc0ea86098b8c3ba7'
  file: src/L1/rollup/ScrollChain.sol
  line: 497
  has: function setPause(bool _status) external onlyOwner {
  says: the owner can pause ScrollChain
  for:
  - justification
- id: m-owner
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  fn: owner()(address)
  is: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  says: ScrollOwner 0x79857640 owns the verifier registry
  for:
  - justification
- id: upd-so
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  data: '0x95512306000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000927c00000000000000000000000001111111111111111111111111111111111111111'
  from: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  is: 0x
  says: ScrollOwner can register a new version-7 verifier from batch 600,000
  for:
  - action
  - justification
- id: upd-x
  call: '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  data: '0x95512306000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000927c00000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: a plain account cannot
  for:
  - notes
- id: so-role
  call: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  fn: callableRoles(address,bytes4)(bytes32[])
  args:
  - '0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'
  - '0x95512306'
  is:
  - '0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6'
  says: one role may call updateVerifier through ScrollOwner
  for:
  - justification
- id: so-n
  call: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6'
  is: 1
  says: one account holds it
  for:
  - justification
- id: so-m
  call: '0x798576400f7d662961ba15c6b3f3d813447a26a6'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa35737ada2a80e3013b3b2c3a23e5f55c43393a64348742b3518ec0eff3de8e6'
  - 0
  is: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  says: the timelock 0x0cd4c0f2 holds it
  for:
  - action
  - justification
- id: t-delay
  call: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  fn: getMinDelay()(uint256)
  is: 0
  says: that timelock has no delay
  for:
  - justification
- id: t-prop
  call: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xcca54b0916cee2186b47e9709bedcb7041a8f761'
  is: true
  says: Safe 0xcca54b09 is a proposer of the timelock
  for:
  - action
  - justification
- id: t-exec
  call: '0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xcca54b0916cee2186b47e9709bedcb7041a8f761'
  is: true
  says: and an executor
  for:
  - action
  - justification
- id: safe-thr
  call: '0xcca54b0916cee2186b47e9709bedcb7041a8f761'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 signatures
  for:
  - justification
- id: safe-own
  call: '0xcca54b0916cee2186b47e9709bedcb7041a8f761'
  fn: getOwners()(address[])
  is:
  - '0x8460acc9a42d2cf07015a3e838df2e3ab37d30ae'
  - '0xebbeeaa424ae904508465a41c927be594c43dc68'
  - '0x6ae9233a6a66b5e4befb7f3d6bbad07873b1664b'
  - '0x716f84f747e2b75abb917ff0bcb0a71c41aa8831'
  says: of its 4 owners
  for:
  - notes
- id: msg-rollup
  call: '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'
  fn: rollup()(address)
  is: '0xa13baf47339d63b743e7da8741db5456dac1e556'
  says: the L1 messenger reads ScrollChain
  for:
  - what
  - whose
- id: msg-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'
  is: '9534059722096410311309'
  says: the L1 messenger holds 9,534 ETH of bridged deposits
  for:
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x9f66505c
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review13 (0x9f66505c deployer, wrapper and caller trace; Scroll verifier registry reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: Review14 (verified source of the current verifier, verifier registry and bridge reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x39854df3
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review01 (0x39854df3 creator, last caller trace, bytecode constants, verifier registry reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-39854df3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-7): Scroll''s version 7 and 8 bundles still reach this BN254 PLONK verifier;
    the Safe 0xcca54b09 can replace it or pause ScrollChain through a timelock with no delay (other proposers not
    listed): LOW (candidate). Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

ScrollChain checks version 7 and 8 bundle proofs with this contract, and any new batch may still use those versions. With the setup trapdoor, a sequencer and prover, or anyone in enforced batch mode, finalizes a false withdraw root that the L1 messenger pays out against.

## Evidence

- [MultipleVersionRollupVerifier](https://etherscan.io/address/0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f#code) routes versions 7 and 8 to wrappers whose plonkVerifier is this contract.
- [ScrollChain](https://etherscan.io/address/0x0a20703878e68e587c59204cc0ea86098b8c3ba7#code) accepts any batch version from 7 up and finalizes after the bundle proof passes.
- [The code](https://etherscan.io/address/0x39854df30b3482ef546f68b8981fae5a2c426ea4#code) calls the BN254 multiplication and pairing precompiles.

## Reviewer notes

### Mechanism

ScrollChain (proxy 0xa13baf47, implementation 0x0a207038) has an immutable verifier, MultipleVersionRollupVerifier 0x4cea3e86. finalizeBundlePostEuclidV2 (OnlyProver, whenNotPaused) and, in enforced batch mode, commitAndFinalizeBatch (any top-level caller) call verifyBundleProof(version, batchIndex, ...) and then store the withdraw root (line 577). Commits accept any version >= 7 (line 605). getVerifier(7, 520997) and getVerifier(8, 520997) return 0xc084a6de and 0xa8d4702a, whose plonkVerifier() is this contract, a Halo2 KZG verifier using BN254 ecMul, ecAdd and pairing. With the BN254 setup trapdoor a quantum attacker proves a false bundle under version 7 or 8. Gates before the proof: the sequencer and prover allow-lists in normal mode (their ECDSA keys are themselves forgeable), or the enforced-mode delays, after which anyone may commit and finalize. updateVerifier on the registry is onlyOwner; the owner is ScrollOwner 0x79857640, where one role, held only by timelock 0x0cd4c0f2 (min delay 0), may call it; Safe 1.4.1 0xcca54b09 (3 of 4) is that timelock's proposer and executor. Registering a new verifier from the next batch index closes the path; the Safe owners' ECDSA keys could reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Newer versions 9 and 10 use other wrappers; they do not remove versions 7 and 8, which still resolve for the next batch (get7, get8).
- Ruled out: Other timelock proposers may exist: the role is not enumerable, and only the Scroll Safes named in public lists were tested.
- Ruled out: Existing candidate card contract-39854df3-plonk-verifier-bn254 covers this address.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
