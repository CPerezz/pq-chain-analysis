---
id: lightclient-927fd4f3-light-client-proof
format: 2
title: "Unused Telepathy light client for Gnosis trusts forgeable BN254 proofs"
status: confirmed
severity: MEDIUM
justification: "Unused, but any contract may read it later and nothing here can change: whoever reads it must move to a new deployment."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  name: "LightClient"
  project: succinct
  label:
  code: verified
  code_url: https://etherscan.io/address/0x927fd4f31d679f2ae3a60de409e854ea46cab8e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have any contract that reads it use a light client that checks a post-quantum proof; this one cannot change."
evidence_level: source
checks:
- id: step-proof
  source: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  file: src/lightclient/LightClient.sol
  line: 159
  has: "require(verifyProofStep(proof.a, proof.b, proof.c, inputs));"
  says: step() accepts an update only if its Groth16 proof verifies
  for: [what, evidence-1]
- id: store-root
  source: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  file: src/lightclient/LightClient.sol
  line: 209
  has: "executionStateRoots[slot] = root;"
  says: a verified update stores the slot's execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  file: src/lightclient/StepVerifier.sol
  line: 129
  has: "staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile 0x08
  for: [what, evidence-1]
- id: fixed-key
  source: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  file: src/lightclient/StepVerifier.sol
  line: 216
  has: "function verifyingKeyStep() internal pure returns (VerifyingKeyStep memory vk) {"
  says: the verifying key is fixed in the code
  for: [notes]
- id: source-chain
  call: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  fn: "SOURCE_CHAIN_ID()(uint32)"
  is: 100
  says: the light client follows chain 100 (Gnosis)
  for: [what]
- id: never-updated
  call: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  fn: "head()(uint256)"
  is: 0
  says: no update was ever stored
  for: [what, evidence-2, justification]
- id: router-elsewhere
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [100]
  is: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  says: the Telepathy router reads chain 100 from another light client, not this one
  for: [justification, evidence-2, notes]
- id: author
  source: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  file: src/lightclient/LightClient.sol
  line: 32
  has: "/// @author Succinct Labs"
  says: the verified source names Succinct Labs as author
  for: [notes, project]
- id: no-implementation
  storage: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [action, notes]
- id: no-admin-slot
  storage: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [action, notes]
- id: no-beacon
  storage: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: no-owner-fn
  selector: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  fn: owner()
  absent: true
  says: the code has no owner() function
  for: [action, notes]
- id: no-admin-fn
  selector: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  fn: admin()
  absent: true
  says: the code has no admin() function
  for: [action, notes]
- id: no-upgrade-fn
  selector: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [action, notes]
- id: no-upgrade-and-call-fn
  selector: "0x927fd4f31d679f2ae3a60de409e854ea46cab8e2"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade-and-call function
  for: [action, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: step() stores roots only after a Groth16 check ending in pairing 0x08; head() is 0, all six proxy slots are empty, no owner/admin/upgrade selector exists, and the router reads 0x3f5ab4ac."
  claims: "5d181282fb77e567b8a52cd440325ecf8c9018a008b5c80ebc616d53de057d17"
related: [lightclient-3f5ab4ac-light-client-proof, lightclient-dec8643c-light-client-proof]
---

## What happens

This Succinct light client for Gnosis records block roots on Groth16 proofs over BN254, which the setup's trapdoor
lets an attacker with that classical computing forge. It stored no root yet and the Telepathy router reads another
client, but any contract may read it later and it cannot change.

## Evidence

- In the [verified source](https://etherscan.io/address/0x927fd4f31d679f2ae3a60de409e854ea46cab8e2#code), step() requires the Groth16 proof (pairing precompile 0x08) and stores the execution state root.
- [head() is 0](https://etherscan.io/address/0x927fd4f31d679f2ae3a60de409e854ea46cab8e2#readContract): no root was ever stored, and the Telepathy router reads chain 100 from another light client.

## Reviewer notes

### Mechanism

step() (LightClient.sol 94-111) requires verifyProofStep, a Groth16 verifier with a constant key ending in the pairing
precompile; setHead and setExecutionStateRoot then store the roots. rotate() works the same way for the next sync
committee. The contract has no owner, no admin slot and no upgrade function, so nothing in it can change. head() is
still 0: no step ever succeeded and no reader has had a forged root to read. Rated MEDIUM, not LOW: a client with no
update path can only be fixed by a new deployment that whoever reads it must move to, and any contract may read it now
or later (the ruling on the same copy in #666, 0x44f8457c and 0x80403170).

### Checks

- eth_getCode at block 26,588,000: 18,680 bytes
- EIP-1967 implementation and admin, beacon, EIP-1822 and both ZeppelinOS slots empty at block 26,588,000
- not a proxy: no DELEGATECALL opcode and no owner(), admin(), upgradeTo or upgradeToAndCall selector
- Sourcify/Blockscout for 0x927fd4f31d679f2ae3a60de409e854ea46cab8e2: verified, name LightClient
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source. SOURCE_CHAIN_ID and head() at block 26,588,000.
- Telepathy router 0x41ea857c: lightClients(100) at block 26,588,000 is not this address.
- Author from the source header (LightClient.sol line 32): Succinct Labs.
- Blockscout lists no transaction to this address since its creation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: checked for #870 by qu0b:coord-20261209 at block 26,588,000; head() 0, no transaction since creation,
  no owner or admin slot, no upgrade function, the router still reads 0x3f5ab4ac for chain 100. Re-rated LOW to
  MEDIUM: an ownerless client has no update path, so the fix is a new deployment whoever reads it must move to, and
  "the router names other clients" does not show nothing can be taken (the #666 ruling on 0x44f8457c, same copy).
