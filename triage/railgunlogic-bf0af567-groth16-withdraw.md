---
id: railgunlogic-bf0af567-groth16-withdraw
format: 2
title: "Railgun's first shielded pool pays out on proofs a quantum computer could forge"
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbf0af567d60318f66460ec78b464589e3f9da48e"
  name: "RailgunLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf0af567d60318f66460ec78b464589e3f9da48e#code
  proxy_of: "0xc6368d9998ea333b37eb869f4e1749b9296e6d09"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4f8e20f55f879bee7bc010bd6bd2138b34ac65c8"
value:
  usd: 7252
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action:
evidence_level: source
checks:
- id: verify
  source: "0xc6368d9998ea333b37eb869f4e1749b9296e6d09"
  file: RailgunLogic.sol
  line: 210
  has: "Verifier.verifyProof("
  says: transact requires a SNARK proof to verify
  for: [what, evidence-1]
- id: withdraw
  source: "0xc6368d9998ea333b37eb869f4e1749b9296e6d09"
  file: RailgunLogic.sol
  line: 257
  has: "token.safeTransfer(_outputEthAddress, _withdrawAmount - feeAmount);"
  says: a withdrawal sends the pool's tokens to the output address
  for: [what, evidence-1]
- id: author
  source: "0xc6368d9998ea333b37eb869f4e1749b9296e6d09"
  file: RailgunLogic.sol
  line: 19
  has: "* @author Railgun Contributors"
  says: the verified source names Railgun as its author
  for: [notes]
- id: pairing
  source: "0xc6368d9998ea333b37eb869f4e1749b9296e6d09"
  file: Snark.sol
  lines: [130, 132]
  has: "success := staticcall( sub(gas(), 2000), 8,"
  says: the proof check calls the BN254 pairing precompile at address 8
  for: [what, evidence-1]
- id: impl
  storage: "0xbf0af567d60318f66460ec78b464589e3f9da48e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000c6368d9998ea333b37eb869f4e1749b9296e6d09"
  says: the proxy delegates to the RailgunLogic implementation 0xc636...6d09
  for: [notes]
- id: main-admin
  storage: "0xfa7093cdd9ee6932b4eb2c9e1cde7ce00b1fa4b9"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000004f8e20f55f879bee7bc010bd6bd2138b34ac65c8"
  says: the main Railgun pool's EIP-1967 admin is the same ProxyAdmin
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Railgun's first pool holds what its users shielded and pays a withdrawal when a Groth16 proof over BN254 verifies.
With the setup's trapdoor a quantum computer forges such proofs and withdraws what the pool still holds.

## Evidence

- In the [implementation's verified source](https://etherscan.io/address/0xc6368d9998ea333b37eb869f4e1749b9296e6d09#code), transact verifies a SNARK proof and then sends the withdrawn tokens out.

## Reviewer notes

### Mechanism

A PausableUpgradableProxy deployed at block 12,802,674 by Railgun's deployer 0x76eb...4624, which later deployed the
main pool 0xfa70...a4b9 (carded). transact (RailgunLogic.sol 151-262) checks the Merkle root and nullifiers, verifies
the proof (Verifier.verifyProof, pairing precompile) and withdraws. 14 calls since block 15,000,000, the last at
block 15,314,681. Its EIP-1967 admin is 0x4f8e...65c8, the ProxyAdmin that also holds the main pool's upgrade.

### Checks

- Block 26,588,000: the source lines above; the scaffold's header facts.
- Activity from XATU traces since block 15,000,000, grouped by call type.

### Questions

- Is the pool paused? Does the main pool's upgrade path (that ProxyAdmin, owned through Railgun's Delegator by its Voting contract) apply here, which would make it MEDIUM like the main pool?

### History

- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
