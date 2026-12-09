---
id: lightclient-dec8643c-light-client-proof
format: 2
title: "Unused Telepathy light client for Goerli trusts forgeable BN254 proofs"
status: candidate
severity: LOW
justification: "No update was ever stored and the Telepathy router does not read it, so nothing rests on it today."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  name: "LightClient"
  project: succinct
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdec8643c045dbacd408c16920559e520f5d3a22e#code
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
action:
evidence_level: source
checks:
- id: step-proof
  source: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  file: src/lightclient/LightClient.sol
  line: 159
  has: "require(verifyProofStep(proof.a, proof.b, proof.c, inputs));"
  says: step() accepts an update only if its Groth16 proof verifies
  for: [what, evidence-1]
- id: store-root
  source: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  file: src/lightclient/LightClient.sol
  line: 209
  has: "executionStateRoots[slot] = root;"
  says: a verified update stores the slot's execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  file: src/lightclient/StepVerifier.sol
  line: 129
  has: "staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile 0x08
  for: [what, evidence-1]
- id: fixed-key
  source: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  file: src/lightclient/StepVerifier.sol
  line: 216
  has: "function verifyingKeyStep() internal pure returns (VerifyingKeyStep memory vk) {"
  says: the verifying key is fixed in the code
  for: [notes]
- id: source-chain
  call: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  fn: "SOURCE_CHAIN_ID()(uint32)"
  is: 5
  says: the light client follows chain 5 (Goerli)
  for: [what]
- id: never-updated
  call: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  fn: "head()(uint256)"
  is: 0
  says: no update was ever stored
  for: [what, evidence-2, justification]
- id: router-elsewhere
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [5]
  is: "0x34b5378de786389a477b40dd710812c250185f83"
  says: the Telepathy router reads a different light client, 0x34b5378d, for chain 5
  for: [justification, evidence-2, notes]
- id: author
  source: "0xdec8643c045dbacd408c16920559e520f5d3a22e"
  file: src/lightclient/LightClient.sol
  line: 32
  has: "/// @author Succinct Labs"
  says: the verified source names Succinct Labs as author
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [lightclient-3f5ab4ac-light-client-proof, lightclient-927fd4f3-light-client-proof]
---

## What happens

This Succinct light client for Goerli would record block roots once a Groth16 proof over BN254 verifies. With the
setup's trapdoor a quantum computer proves a false root. It has never stored one, and the Telepathy router does not
read it, so nothing relies on it today.

## Evidence

- In the [verified source](https://etherscan.io/address/0xdec8643c045dbacd408c16920559e520f5d3a22e#code), step() requires the Groth16 proof (pairing precompile 0x08) and stores the execution state root.
- [head() is 0](https://etherscan.io/address/0xdec8643c045dbacd408c16920559e520f5d3a22e#readContract): no update was ever stored, and the Telepathy router reads another light client for chain 5.

## Reviewer notes

### Mechanism

step() (LightClient.sol 94-111) requires verifyProofStep, a Groth16 verifier with a constant key ending in the pairing
precompile; setHead and setExecutionStateRoot then store the roots. rotate() works the same way for the next sync
committee. The contract has no owner and no upgrade path. head() is still 0, so no step ever succeeded. Rated LOW: no
reader is known, so nothing can be taken through it; a consumer that starts reading it would change that.

### Checks

- eth_getCode at block 26,588,000: 18,680 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xdec8643c045dbacd408c16920559e520f5d3a22e: verified, name LightClient
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source. SOURCE_CHAIN_ID and head() at block 26,588,000.
- Telepathy router 0x41ea857c: lightClients(5) at block 26,588,000 is 0x34b5378d, not this contract.
- Author from the source header (LightClient.sol line 32): Succinct Labs.
- Blockscout lists no transaction to this address since its creation.

### Questions

- Does any contract other than the Telepathy router read this light client?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
