---
id: sp1blobstream-7cf3876f-proof-signatures
format: 2
title: Celestia root bridge trusts validator signatures a quantum computer could forge
status: candidate
severity: LOW
justification: Forged Ed25519 votes give an honest proof of false Celestia roots; the guardian can freeze the dormant contract.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae"
  name: "SP1Blobstream"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae#code
  proxy_of: "0x46ebfc399d3913bb9b99e73675722417f9c5d416"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8bf34d8df1ef0a8a7f27fc587202848e528018e6"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Freeze the contract, since it no longer receives updates and its signers' keys cannot be made post-quantum here.
evidence_level: source
checks:
- id: program-key
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: blobstreamProgramVkey()(bytes32)
  is: '0x00b451fcd696cd0a4025e30bfed96343b1767ac6523a360fee1183f9e2e20745'
  says: the contract pins one program by its key
  for:
  - what
  - notes
- id: verify-proof
  source: '0x46ebfc399d3913bb9b99e73675722417f9c5d416'
  file: src/SP1Blobstream.sol
  line: 160
  has: 'verifier.verifyProof(blobstreamProgramVkey, publicValues, proof);'
  says: commitHeaderRange accepts a header range when the SP1 proof of the pinned program verifies
  for:
  - what
  - evidence-1
- id: guardian-sets-key
  source: '0x46ebfc399d3913bb9b99e73675722417f9c5d416'
  file: src/SP1Blobstream.sol
  line: 118
  has: 'function updateProgramVkey(bytes32 _programVkey) external onlyGuardian {'
  says: the guardian can replace the program key
  for:
  - action
  - justification
  - evidence-3
- id: guardian-freeze
  source: '0x46ebfc399d3913bb9b99e73675722417f9c5d416'
  file: src/SP1Blobstream.sol
  line: 102
  has: 'function updateFreeze(bool _freeze) external onlyGuardian {'
  says: the guardian can freeze the contract, which stops new header ranges
  for:
  - evidence-3
  - action
  - justification
- id: guardian
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x8bf34d8df1ef0a8a7f27fc587202848e528018e6'
  is: true
  says: the Safe 0x8bf34d8d holds the guardian role
  for:
  - admin
  - justification
- id: timelock
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf66846415d2bf9eabda9e84793ff9c0ea96d87f50fc41e66aa16469c6a442f05'
  - '0x8bf34d8df1ef0a8a7f27fc587202848e528018e6'
  is: true
  says: the same Safe holds the timelock role, which upgrades the proxy
  for:
  - admin
  - upgradeable
- id: guardian-code
  code: '0x8bf34d8df1ef0a8a7f27fc587202848e528018e6'
  is: contract
  says: the guardian is a contract (a multisig)
  for:
  - notes
- id: program-verifier
  ref: 'https://github.com/succinctlabs/sp1-blobstream/blob/32bfa21071cd20675f90472745ea2ae982ca3fb1/primitives/src/lib.rs#L11-L20'
  says: the Blobstream program checks a header update with tendermint's ProdVerifier
  for:
  - evidence-2
  - what
- id: ed25519
  ref: 'https://github.com/cometbft/tendermint-rs/blob/c7025490235ccfae3757a543607baf2d1109123a/tendermint/src/crypto/default/signature.rs#L8-L20'
  says: tendermint-rs verifies each validator vote with Ed25519
  for:
  - evidence-2
  - what
  - justification
- id: latest
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: latestBlock()(uint64)
  is: 13814400
  says: the last Celestia block it recorded is 13,814,400
  for:
  - notes
- id: not-frozen
  call: '0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae'
  fn: frozen()(bool)
  is: false
  says: the contract is not frozen, so a new proof is still accepted
  for:
  - notes
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- sp1vector-02993cdc-proof-signatures
---

## What happens

This contract records Celestia data roots when an SP1 proof shows that Celestia's validators signed the headers. Their signatures are Ed25519, checked inside the proof; a quantum attacker who forges them gets a valid proof of false roots. Updates stopped, but it is not frozen.

## Evidence

- [commitHeaderRange](https://etherscan.io/address/0x46ebfc399d3913bb9b99e73675722417f9c5d416#code) records a header range when a proof of the pinned program verifies.
- The [program](https://github.com/succinctlabs/sp1-blobstream/blob/32bfa21071cd20675f90472745ea2ae982ca3fb1/primitives/src/lib.rs#L11-L20) checks validator votes with tendermint's verifier, which uses [Ed25519](https://github.com/cometbft/tendermint-rs/blob/c7025490235ccfae3757a543607baf2d1109123a/tendermint/src/crypto/default/signature.rs#L8-L20).
- The [guardian](https://etherscan.io/address/0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae#readProxyContract) can replace the program key or the verifier, or freeze it; the signers are Celestia's validators.

## Reviewer notes

### Mechanism

commitHeaderRange (line 160) verifies an SP1 proof against blobstreamProgramVkey and stores a data commitment for the range. The program's get_header_update_verdict runs tendermint-light-client-verifier's ProdVerifier, whose voting-power check verifies every vote with ed25519_consensus. Celestia validators' Ed25519 keys are public. With their private keys a forger signs headers of its choosing and the proof of them is honest. A post-quantum proof system would not stop it. The guardian Safe 0x8bf34d8d can replace the program key or the verifier, or freeze the contract (updateFreeze), and also holds the timelock role that upgrades the proxy.

### Checks

- eth_getCode at block 26,588,000: 177 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x46ebfc399d3913bb9b99e73675722417f9c5d416
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x7cf3876f681dbb6eda8f6ffc45d66b996df08fae: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x46ebfc399d3913bb9b99e73675722417f9c5d416: verified, name SP1Blobstream
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Dormant: the last recorded Celestia block is 13,814,400; no log of the contract in the 10,000 blocks to the block (a reading, not a check). Celestia's documentation says Succinct's Blobstream deployments are no longer maintained (a lead).
- The program source is succinctlabs/sp1-blobstream at commit 32bfa210; the tendermint-rs commit is the v0.40.3 tag its lock file pins.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #266.

### Questions

- What on Ethereum still trusts these roots? Not established; the rating follows the fix only.
- Rating: LOW proposed (one known operator, the guardian Safe, can freeze the dormant contract by one setting); MEDIUM if consumers still rely on it.
- Which team runs it: the source is Succinct's sp1-blobstream for Celestia; not confirmed from the chain.
