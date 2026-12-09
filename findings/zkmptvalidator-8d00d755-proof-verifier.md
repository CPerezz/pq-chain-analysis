---
id: zkmptvalidator-8d00d755-proof-verifier
format: 2
title: "zkBridge receipt validator accepts Groth16 proofs a quantum computer forges"
status: confirmed
severity: MEDIUM
justification: "A forged proof proves a false receipt to whatever reads it; fixing it needs an upgrade or a new validator."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8d00d755932610cb6a8ab1071195a5c731fcfbc5"
  name: "ZKMptValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d00d755932610cb6a8ab1071195a5c731fcfbc5#code
  proxy_of: "0xdf75790c76f38b43b331cb190efd2f3e9074fa2c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x61dfdbcc65daf1f60fb1dbe703d84940da28526c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the admin's owner Safe, who owns the other zkBridge oracles too, upgrade or retire this validator."
evidence_level: source
checks:
- id: verify
  source: "0xdf75790c76f38b43b331cb190efd2f3e9074fa2c"
  file: "contracts/mpt/ZKMptValidator.sol"
  line: 32
  has: "require(verifyProof(proofData.a, proofData.b, proofData.c, compressInput), \"invalid zkProof\");"
  says: "validateMPT requires the Groth16 proof to verify"
  for: [what, evidence-1]
- id: receipt
  source: "0xdf75790c76f38b43b331cb190efd2f3e9074fa2c"
  file: "contracts/mpt/ZKMptValidator.sol"
  line: 34
  has: "receipt = Receipt(parsedInput.receiptHash, parsedInput.logHash);"
  says: "it returns the receipt and log hashes the proof covers"
  for: [what, evidence-1]
- id: pairing
  source: "0xdf75790c76f38b43b331cb190efd2f3e9074fa2c"
  file: "contracts/mpt/MptVerifier.sol"
  line: 135
  has: "success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: "the proof check ends in the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: impl
  storage: "0x8d00d755932610cb6a8ab1071195a5c731fcfbc5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000df75790c76f38b43b331cb190efd2f3e9074fa2c"
  says: "the proxy runs this implementation, set by an upgrade"
  for: [justification, notes]
- id: admin
  storage: "0x8d00d755932610cb6a8ab1071195a5c731fcfbc5"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000061dfdbcc65daf1f60fb1dbe703d84940da28526c"
  says: "the proxy's admin, which can upgrade it"
  for: [justification, notes]
- id: admin-owner
  call: "0x61dfdbcc65daf1f60fb1dbe703d84940da28526c"
  fn: "owner()(address)"
  is: "0xa926f089e07a9fd7a1a9438b1bb801963807a6d7"
  says: "the proxy admin's owner is the same Safe that owns the other zkBridge oracles"
  for: [action, notes]
- id: oracle1-not-named
  call: "0xe014fe8c4d5c23edb7ac4011f226e869ac7ef5cc"
  fn: "zkMptValidator()(address)"
  is: "0x9c8bc8647ce2d885307c4e7588cff622a542febe"
  says: "the first zkBridge oracle's single validator slot names a different, later validator, not this one"
  for: [notes, action]
- id: oracle2-not-named
  call: "0x58ad3a43cd7a0b1adb70814f3602f049c48ac3f8"
  fn: "zkMptValidator()(address)"
  is: "0x8a75eea8a994a6e9885e6354941f2e53adb1c998"
  says: "the second zkBridge oracle's single validator slot names a different, later validator, not this one"
  for: [notes, action]
- id: oracle3-default-not-named
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "defaultZkValidator()(address)"
  is: "0x276816f1931afac123bdaea54aff02be6fd73e14"
  says: "the third zkBridge oracle's default validator is a different address, not this one"
  for: [notes, action]
- id: oracle3-sei-not-named
  call: "0x8ddf05f9a5c488b4973897e278b58895bf87cb24"
  fn: "getZkValidator(uint32)(address)"
  args: [30280]
  is: "0x35db80b4331930c4a636b62d30cd14df71d49cea"
  says: "and its Sei (eid 30280) entry names the Sei validator, not this one"
  for: [notes, action]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMPT (ZKMptValidator.sol 26-35) requires a Groth16 proof ending in pairing 0x08 (MptVerifier 135) and returns its hashes; proxy slot, admin and admin owner match the node"
  claims: "8d1e4b74c7ee0815294397f07dad9884131e5ff6c20792f0109953710672424b"
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateMPT (ZKMptValidator.sol:32-34) needs a Groth16 proof on pairing 0x08 (MptVerifier.sol:135) and returns the proven hashes; proxy admin's owner is the oracles' Safe"
  claims: "21b7520d68c23e589b6c9e0bc24bcc5e5318fc5ca7e8ac70560093d2a67f4090"
related: []
---

## What happens

This validator checks Groth16 proofs over BN254 that a receipt and log sit in a source-chain block, and returns the proven hashes. With the setup's trapdoor a quantum computer proves a receipt that never happened, and whatever trusts this validator accepts it.

## Evidence

- In the [verified source](https://etherscan.io/address/0xdf75790c76f38b43b331cb190efd2f3e9074fa2c#code), validateMPT requires a Groth16 proof (pairing precompile 0x08) and returns the receipt and log hashes it proves.

## Reviewer notes

### Mechanism

Same validator design as the zkBridge MPT validator 0x9c8bc864, in an earlier build: validateMPT (ZKMptValidator.sol 26-35) requires verifyProof (MptVerifier, pairing at 135) and returns the proven receipt and log hashes. The proxy was created at block 17,362,953 with implementation 0x63863b69 and upgraded to 0xdf75790c at 17,377,965 by its admin 0x61dfdbcc. No oracle we know names it, and no call to validateMPT on it was traced from block 15,000,000. Rated as its sibling: whoever reads it must switch to a post-quantum validator, or the admin upgrades it.

### Checks

- eth_getCode at block 26,588,000: 2,214 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xdf75790c76f38b43b331cb190efd2f3e9074fa2c
- EIP-1967 admin slot at block 26,588,000: 0x61dfdbcc65daf1f60fb1dbe703d84940da28526c
- Sourcify/Blockscout for 0x8d00d755932610cb6a8ab1071195a5c731fcfbc5: verified, name OptimizedTransparentUpgradeableProxy
- Sourcify/Blockscout for 0xdf75790c76f38b43b331cb190efd2f3e9074fa2c: verified, name ZKMptValidator
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Implementation and admin slots at block 26,588,000; source lines from the verified implementation.
- Not found: an oracle event naming this validator (zkBridge oracles 0xe014fe8c, 0x58ad3a43, 0x8ddf05f9); none of
  their per-eid or single-slot validator mappings names it at the block.
- No activity at all: Blockscout shows no transaction to this address beyond its creation and its one upgrade, and
  no log beyond those two events' own; admin-owner shows the same Safe (0xa926f089...) that owns the other three
  zkBridge oracles controls this proxy's admin.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; closed the open question: none of the three zkBridge oracles
  names this validator at the block, and Blockscout lists no transaction to it beyond its creation and upgrade. Per
  AGENTS.md ("What an address holds and whether anything calls it decide neither whether it has a finding nor its
  rating"), MEDIUM stays: its admin (owned by the same Safe as the other zkBridge oracles) can still upgrade it.
  Filled the action accordingly.
- 2026-12-09: CPerezz:01a257f1 backed 'no oracle names it' with the oracles' mappings at the block (the lead, #666).
