---
id: contract-5c744626-risc0-groth16-oracle
format: 2
title: A main-chain state oracle accepts quantum-forgeable RISC Zero Groth16 proofs
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5c7446264557b7e7eb279a772d75b3be1c75a7a9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5c7446264557b7e7eb279a772d75b3be1c75a7a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: verifier
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'verifier()(address)'
  is: '0xDD14913119cfbC20207b7Dbb06aE21159e986101'
  says: 'the oracle''s proof verifier is 0xdd149131'
  for:
  - what
  - evidence-1
- id: r0
  selector: '0xdd14913119cfbc20207b7dbb06ae21159e986101'
  fn: verify(bytes,bytes32,bytes32)
  says: 'the verifier has RISC Zero''s verify(seal, imageId, journalDigest) entry point'
  for:
  - what
  - evidence-1
- id: g16
  selector: '0xdd14913119cfbc20207b7dbb06ae21159e986101'
  fn: verifyProof(uint256[2],uint256[2][2],uint256[2],uint256[5])
  says: 'the verifier has a Groth16 verifyProof over five public signals, as RISC Zero''s Groth16 verifier does'
  for:
  - what
  - evidence-1
- id: pairing
  bytecode: '0xdd14913119cfbc20207b7dbb06ae21159e986101'
  has: 600861030092fa
  says: 'the verifier makes a 768-byte staticcall to the BN254 pairing precompile at address 8'
  for:
  - what
  - evidence-1
  - justification
- id: image
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'programImageId()(bytes32)'
  is: '0xa4c00c90dcc2600acd756df56ae4915e2180d0ebacc20c157382ec184fe0adea'
  says: 'the oracle accepts proofs of one RISC Zero program image'
  for:
  - notes
- id: updates
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'stateVersion()(uint256)'
  is: '119'
  says: 'the oracle''s state has been updated 119 times'
  for:
  - evidence-2
- id: height
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'getMainchainHeight()(uint256)'
  is: '979074'
  says: 'the oracle reports a main-chain height of 979,074'
  for:
  - evidence-2
  - what
- id: lastupdate
  tx: '0x98a0f9d0d488451fb4b147a00d6ada86f645d033627bc2f39b80679f998063bc'
  to: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  ok: true
  says: 'a state update (selector 0xba053fe6) to the oracle succeeded'
  for:
  - evidence-2
- id: adapter
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  fn: 'adapter()(address)'
  is: '0x851E364287f1CD6aB08A593DA1D5086721Ce4791'
  says: 'the oracle''s adapter, which answers checkTxInclusion and getBlockStatus, is 0x851e3642'
  for:
  - evidence-3
- id: adapterreads
  bytecode: '0x851e364287f1cd6ab08a593da1d5086721ce4791'
  has: 5c7446264557b7e7eb279a772d75b3be1c75a7a9
  says: 'the adapter''s code embeds the oracle''s address'
  for:
  - evidence-3
- id: policyreads
  bytecode: '0xdfe2a172caa389e5b45c7f38690c5e742f45676a'
  has: 5c7446264557b7e7eb279a772d75b3be1c75a7a9
  says: 'the policy contract 0xdfe2a172 embeds the oracle''s address'
  for:
  - evidence-3
- id: inclusion
  selector: '0x851e364287f1cd6ab08a593da1d5086721ce4791'
  fn: checkTxInclusion(bytes32,bytes32,bytes32[],uint256)
  says: 'the adapter answers whether a main-chain transaction is included'
  for:
  - evidence-3
  - what
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This oracle records the state of another chain (its head and height) when a RISC Zero proof, wrapped in Groth16 over BN254, verifies. Contracts read it to check that chain.s transactions. With the setup's secret, which a quantum computer could recover, a forged proof could record a false state.

## Evidence

- [The oracle's verifier](https://etherscan.io/address/0xdd14913119cfbc20207b7dbb06ae21159e986101) has RISC Zero's verify and a Groth16 check ending in the BN254 pairing precompile.
- [The oracle](https://etherscan.io/address/0x5c7446264557b7e7eb279a772d75b3be1c75a7a9) is live: its state has been updated 119 times and reports a main-chain height of 979,074.
- [Its adapter](https://etherscan.io/address/0x851e364287f1cd6ab08a593da1d5086721ce4791), which answers transaction-inclusion queries, and another contract embed its address.

## Reviewer notes

### Mechanism

The oracle (unverified) is updated with selector 0xba053fe6 by the account 0xf66458bb. Each update calls `verify(seal, imageId, journalDigest)` on 0xdd149131, an unverified RISC Zero Groth16 verifier that the oracle deployed (its control root and BN254 control ID differ from the verified RiscZeroGroth16Verifier 0x1c41bfb0, which nothing calls and is not filed). That verifier folds the claim into five public signals and runs a Groth16 pairing on BN254. The proven journal gives the main chain's head and height (getMainchainHead, getMainchainHeight, getState, isFresh). The adapter 0x851e3642 (deployed by the oracle) answers checkTxInclusion and getBlockStatus from that state. Three contracts from one deployer, 0x46cbf096, read the oracle by staticcall in recent transactions: 0x95dcbdde (pool, deposits, payment, transfer functions), 0xdfe2a172 (a policy snapshot) and 0x31b4442d (federation routes). With the trapdoor, a forged proof records a main-chain state in which an invented transaction is included.

### Checks

- Header facts: this address at block 26,590,000; unverified; not a proxy.
- Value: the oracle holds nothing; its readers hold nothing and 0x95dcbdde has no transaction of its own yet.
- Ruled out: a halted oracle: `halted()` is false at this block.

### Questions

- Who may submit an update (only 0xf66458bb, or anyone with a valid proof) and whether the verifier can be replaced were not established: the code is unverified.
- What the readers pay or release on the oracle's answer was not established, so severity, impact and action are left empty.
- The project behind the oracle and its readers was not identified.

### History

- 2026-12-09: created at block 26,479,481 (task #465: deployed after the study's snapshot). Filed as a candidate: the oracle trusts BN254 Groth16 (RISC Zero) proofs; what its readers move is open.
