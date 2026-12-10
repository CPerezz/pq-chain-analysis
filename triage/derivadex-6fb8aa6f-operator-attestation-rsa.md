---
id: derivadex-6fb8aa6f-operator-attestation-rsa
format: 2
title: 'DerivaDEX admits exchange operators on an Intel RSA attestation token'
status: candidate
severity: MEDIUM
justification: 'A forged Intel token registers an operator who signs the checkpoints that pay withdrawals; a DAO vote can fix it'
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  name: "DerivaDEX"
  project: derivadex
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6fb8aa6fc6f27e591423009194529ae126660027#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6fb8aa6fc6f27e591423009194529ae126660027"
value:
  usd: 440350
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Through governance, replace the register facet so operator registration no longer rests on an RSA-signed attestation token.'
evidence_level: trace
checks:
- id: route
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  fn: facetAddress(bytes4)(address)
  args: ["0xebc1b8ff"]
  is: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  says: 'The diamond routes register(bytes32,bytes,bytes) to the facet 0x60b2e927.'
  for: [what, evidence-1, notes]
- id: facet-claims
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "7367785f6d72656e636c617665"
  says: 'The register facet reads the sgx_mrenclave claim of an attestation token.'
  for: [what, evidence-1]
- id: facet-role
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "65786368616e67652d6f70657261746f72"
  says: 'The register facet names the exchange-operator role.'
  for: [what, notes]
- id: facet-modexp
  bytecode: "0x60b2e9277eb7890b8b143671f4c8bd3201e25e73"
  has: "60056107d05a03fa"
  says: 'The register facet calls the modexp precompile (staticcall to address 5 with gas minus 2,000), the RSA step of a PKCS#1 check.'
  for: [what, evidence-1]
- id: reg-tx
  tx: "0x386629b150ec38191a23a235d2c5f2fca1b6afb3ae44b1bd2bc5be718b2c9a00"
  to: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  ok: true
  says: 'A registration whose token names RS256 and Intel Trust Authority keys, with a 384-byte (RSA-3072) signature.'
  for: [evidence-2, what]
- id: admin
  call: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  fn: getAdmin()(address)
  is: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  says: 'The diamond is its own admin, so only its governance can change facets.'
  for: [admin, upgradeable, justification, action]
- id: cut
  source: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  file: contracts/diamond/DiamondFacet.sol
  line: 33
  has: 'require(msg.sender == dsDerivaDEX.admin, "DiamondFacet: Must own the contract");'
  says: 'diamondCut can only be called by the admin.'
  for: [admin, upgradeable, action, evidence-3]
- id: project
  source: "0x6fb8aa6fc6f27e591423009194529ae126660027"
  file: contracts/DerivaDEX.sol
  line: 42
  has: 'require(address(_ddxToken) != address(0), "DerivaDEX: ddx token is zero address.");'
  says: 'The verified source is DerivaDEX''s diamond.'
  for: [project]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

DerivaDEX holds traders' collateral and pays withdrawals against checkpoints its exchange operators sign. An operator registers its signer with an Intel attestation token signed with RSA-3072. Whoever can forge that RSA signature can register a signer of its own.

## Evidence

- [register](https://etherscan.io/address/0x60b2e9277eb7890b8b143671f4c8bd3201e25e73) reads the token's SGX claims and checks its signature with the modexp precompile.
- [A registration](https://etherscan.io/tx/0x386629b150ec38191a23a235d2c5f2fca1b6afb3ae44b1bd2bc5be718b2c9a00) carries a token whose header names RS256 and Intel Trust Authority's keys, with a 384-byte signature.
- [diamondCut](https://etherscan.io/address/0x6fb8aa6fc6f27e591423009194529ae126660027#code) needs the admin, which is the diamond itself: only governance can replace the facet.

## Reviewer notes

### Mechanism

The diamond (DerivaDEX, verified) routes register(bytes32,bytes,bytes) (selector 0xebc1b8ff) to facet 0x60b2e927 (unverified; DerivaDEX's DIP-15 proposal replaced this selector with a RegistrationDip15 facet). The call carries a role (bytes32 "exchange-operator"), an Intel Trust Authority JWT (RS256, kid 9612356c..., attester_type SGX) and its 384-byte RSA signature. The facet parses the token's claims (sgx_mrenclave, sgx_isvsvn, sgx_report_data, attester_runtime_data), checks the signature with modexp (bytes 60056107d05a03fa), and records the signer bound in the report data. Per DerivaDEX's documentation, registered operators sign the ten-minute checkpoints, and a trader's withdrawal is paid on a Merkle proof against a checkpoint the signers' majority agreed. RSA-3072 falls to a quantum computer, so a forged token would admit a signer that runs no approved enclave. The admin is the diamond itself (getAdmin), so a fix is a governance vote and a diamond cut, as DIP-15 was.

### Checks

- eth_getCode at block 26,598,000: 5,883 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0x6fb8aa6fc6f27e591423009194529ae126660027: verified, name DerivaDEX
- value at block 26,598,000: 0.00 ETH + 4 priced tokens = $440,350
- Found by a structlog scan of callers of the modexp precompile (task #1139); the facet's call cost 7,077,888 gas in transaction 0x386629b1.
- The facet is unverified: its function, claims and modexp call are read from its bytecode and from a registration transaction's calldata.

### Questions

- Where is Intel's RSA key held (facet code or diamond storage), and who can change it?
- How many registered signers, and what bond, does a checkpoint need, so that one forged registration cannot reach the consensus threshold alone?

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
