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
- id: verifier-fixed
  bytecode: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  has: 7f000000000000000000000000dd14913119cfbc20207b7dbb06ae21159e986101
  says: 'the verifier''s address is a constant in the oracle''s code'
  for:
  - notes
- id: verifier-codehash
  bytecode: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  has: 3f7fd4f2a6a00fa814c0b76eccc24ad0ec340ab5a1d38bebfdc0d3ff264de0bb8ddd
  says: 'each update checks the verifier''s code hash against a constant'
  for:
  - notes
- id: anyone-updates
  call: '0x5c7446264557b7e7eb279a772d75b3be1c75a7a9'
  data: '0xba053fe60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000052000000000000000000000000000000000000000000000000000000000000004c05341544f53484946495f5452414e534954494f4e5f5632000000000000000000626974636f696e2d6d61696e6e6574000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c7446264557b7e7eb279a772d75b3be1c75a7a957b745493ad30db2575477ea8d3af5ff0ecde06c5174c8d8926f560dfc2d1f2679d49106405bc84cc2ee150a43b9dcac822f1e68e2230100000000000000000000000000000000000000000000000000000000000000000000000000000ee38093c283691033d7816cf9654dd4a348513acddc544cde6509344957e12f98e37e633247a39f43a1235ffeb98c143cb20a6a478737402d422a5e3b3cd1c1028e196922571a8d50cabf1c561cd69e9ddfeab5c7992ed1b562b6a67a97e533a9e9a6f91a53c3edf19fd2d538154705fbf8d69bb9c3d7cbdd5e19c5e6d2d8abae5e716c4133cb35a0bc31bcb16db03b03eca3a7c44c9124b50100000000000000000000000000000000000000000000000000000000000000000000000000000ef04200000000000000000000000000000000000000015e70f615b1800d1c37ed10ae000000000000000000000000000000000000000000000000000000006b1555ecaf7661add167feebb0ccd35ed483330956ab8f7f227a0000000000000000000000000000000000000000000000000000000000000000000000000000000ef08200000000000000000000000000000000000000015e91f3805949f178e9facf2e000000000000000000000000000000000000000000000000000000006b15e6702d135d504831db8fe5a90b557f0d102d5673db074e62cb1cb2e8740f8845cdf9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000405341544f53484946495f4845414445525f54494d455f563100000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b15e670000000000000000000000000000000000000000000000000000000006b15e6700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f5c2a675cc629a91a49685b7fbf82d056d0932c03396a916a864f6e955b66638db462ab00fd2c373e3c063a6210be484aa8110a38cce6b6ec67d99527c516610000000000000000000000000000000000000000000000000000000000000cc38a8d19b55bdc80db49cc87d8311117f2a3c2421c82d8d6fdc99c063252334846c86b3e7e9066422017a82620075c7781bdacaec5b3dfa8b19cdce9d87d2c6fbe0000000000000000000000000000000000000000000000000000000000000d030000000000000000000000000000000000000000000000000000000000000104e71e662010c30e47671d28b3ac8dbf57f2e2b6200ee8c7468fc5c5d0ec3d6f3aac8a427f1b65fbb9769e9c2cbbc32ac2e8060deee9da813eff533dffbd44a205637df3b21bd64c1cbc117508baa136201d11ff53be48d4f761342eb01d52b03909445d462708cb89766d8d8e7abb440af9d5c638915929ac87b3b96e800b927841fbe69d11b8d37ae72989ff019c21f1fafdb68ea51c0a95caad2d3078453773dd4536731776b8f58a7927489f00306501761bbb153e81589fb873b962cf598deef464e4106892b38c5a6728fb4409c697597e52f212ea06f8374d183d2f1c336899fe0004c58deb9b772a8ddf318eac9ea64692f11b9953fb4a6e6974efa755f1cf710f00000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  at: 26575721
  is: '0x'
  says: 'the last update, sent from any other address one block earlier, is accepted: anyone with a valid proof can update'
  for:
  - notes
- id: updater-nonce
  nonce: '0xf66458bb45059b0e817d9ece6504acf322aa94f4'
  min: 120
  says: 'the account that sends the updates is active'
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifier, g16 and pairing show the BN254 check; verifier-fixed, verifier-codehash and anyone-updates settle who updates and that it cannot change"
  claims: "551471dd14be8ed0b67d4e6dbd4a67b530a5546a2064729f2875696dd69aa0cf"
related: []
---

## What happens

This oracle records the state of another chain (its head and height) when a RISC Zero proof, wrapped in Groth16 over BN254, verifies. Contracts read it to check that chain's transactions. With the setup's secret, which a quantum computer could recover, a forged proof could record a false state.

## Evidence

- [The oracle's verifier](https://etherscan.io/address/0xdd14913119cfbc20207b7dbb06ae21159e986101) has RISC Zero's verify and a Groth16 check ending in the BN254 pairing precompile.
- [The oracle](https://etherscan.io/address/0x5c7446264557b7e7eb279a772d75b3be1c75a7a9) is live: its state has been updated 119 times and reports a main-chain height of 979,074.
- [Its adapter](https://etherscan.io/address/0x851e364287f1cd6ab08a593da1d5086721ce4791), which answers transaction-inclusion queries, and another contract embed its address.

## Reviewer notes

### Mechanism

The oracle (unverified) is updated with selector 0xba053fe6; every update so far came from 0xf66458bb, but the function has no caller check. Each update calls `verify(seal, imageId, journalDigest)` on 0xdd149131, an unverified RISC Zero Groth16 verifier that the oracle deployed (its control root and BN254 control ID differ from the verified RiscZeroGroth16Verifier 0x1c41bfb0, which nothing calls and is not filed). That verifier folds the claim into five public signals and runs a Groth16 pairing on BN254. The proven journal gives the main chain's head and height (getMainchainHead, getMainchainHeight, getState, isFresh). The adapter 0x851e3642 (deployed by the oracle) answers checkTxInclusion and getBlockStatus from that state. Three contracts from one deployer, 0x46cbf096, read the oracle's configuration by staticcall when they were created: 0x95dcbdde (pool, deposits, payment, transfer functions), 0xdfe2a172 (a policy snapshot) and 0x31b4442d (federation routes). With the trapdoor, a forged proof records a main-chain state in which an invented transaction is included.

### Checks

- Header facts: this address at block 26,590,000; unverified; not a proxy.
- Value: the oracle holds nothing; its readers hold nothing and 0x95dcbdde has no transaction of its own yet.
- Ruled out: a halted oracle: `halted()` is false at this block.
- Who may update: anyone with a valid proof. The only state-changing function is 0xba053fe6 (journal, seal), with no caller check (read from the disassembly); the last update replayed from another address one block earlier is accepted. All 119 updates so far came from 0xf66458bb.
- Can the verifier be replaced: no. Its address is a constant in the oracle's code, each update checks its code hash, the oracle has no setter or owner, and the verifier has no storage writes; the reader 0xdfe2a172 also pins the oracle's code hash.
- Readers: 0xdfe2a172, 0x31b4442d and 0x95dcbdde read only its configuration, at their creation; the adapter's inclusion queries are embedded in 0xd8650559 and 0xd9c6ad47 (strings about Bitcoin deposits and mints), which called it only at creation. All hold nothing (Blockscout).
- Project: not established. Its code carries SATOSHIFI_* domain tags, a lead, not a team's name.

### Questions

- What do the issuance contracts that query the adapter (0xd8650559, 0xd9c6ad47) release on its answer once they are live? None has acted on it yet, so severity, impact and action wait on it.

### History

- 2026-12-10: checked by casparschwa (#1048): anyone with a valid proof may update, and the verifier cannot be replaced; what its readers release stays open. Stays a candidate.
- 2026-12-09: created at block 26,479,481 (task #465: deployed after the study's snapshot). Filed as a candidate: the oracle trusts BN254 Groth16 (RISC Zero) proofs; what its readers move is open.
