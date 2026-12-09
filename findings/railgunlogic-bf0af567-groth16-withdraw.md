---
id: railgunlogic-bf0af567-groth16-withdraw
format: 2
title: "Railgun's first shielded pool pays out on proofs a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged proof could empty the pool; the fix takes new circuits and an upgrade passed by Railgun's token vote"
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbf0af567d60318f66460ec78b464589e3f9da48e"
  name: "RailgunLogic"
  project: railgun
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
impact: funds-loss
action: "Withdraw what this old pool holds, or pass an upgrade through the DAO that pauses it or adds a post-quantum verifier"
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
  for: [notes, project]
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
- {"id": "paused", "storage": "0xbf0af567d60318f66460ec78b464589e3f9da48e", "slot": "0x8dea8703c3cf94703383ce38a9c894669dccd4ca8e65ddb43267aa0248711450", "is": 0, "says": "the proxy's paused flag is false, so transact is open", "for": ["what", "notes"]}
- {"id": "adminslot", "storage": "0xbf0af567d60318f66460ec78b464589e3f9da48e", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0000000000000000000000004f8e20f55f879bee7bc010bd6bd2138b34ac65c8", "says": "the proxy's admin is the ProxyAdmin 0x4f8e20f5", "for": ["justification", "action", "notes"]}
- {"id": "pupgrade", "selector": "0xbf0af567d60318f66460ec78b464589e3f9da48e", "fn": "upgrade(address)", "says": "the proxy has the upgrade function its admin calls", "for": ["justification", "action"]}
- {"id": "pa", "source": "0x4f8e20f55f879bee7bc010bd6bd2138b34ac65c8", "file": "contracts/proxy/ProxyAdmin.sol", "lines": [37, 38], "has": "function upgrade(PausableUpgradableProxy _proxy, address _newImplementation) external onlyOwner{ _proxy.upgrade(_newImplementation);", "says": "the ProxyAdmin's owner can upgrade the proxy", "for": ["justification", "action"]}
- {"id": "paowner", "call": "0x4f8e20f55f879bee7bc010bd6bd2138b34ac65c8", "fn": "owner()(address)", "is": "0xb6d513f6222ee92fff975e901bd792e2513fb53b", "says": "the ProxyAdmin's owner is the Delegator 0xb6d513f6", "for": ["justification", "notes"]}
- {"id": "delowner", "call": "0xb6d513f6222ee92fff975e901bd792e2513fb53b", "fn": "owner()(address)", "is": "0xc480f68a3dcc3edd82134fab45c14a0fcf1da3cc", "says": "the Delegator's owner is the Voting contract 0xc480f68a", "for": ["justification", "notes"]}
- {"id": "delexec", "source": "0xb6d513f6222ee92fff975e901bd792e2513fb53b", "file": "contracts/governance/Delegator.sol", "lines": [150, 154], "has": "return _contract.call{value: _value}(_data);", "says": "the Delegator forwards calls from its owner", "for": ["justification"]}
- {"id": "vexec", "source": "0xc480f68a3dcc3edd82134fab45c14a0fcf1da3cc", "file": "contracts/governance/Voting.sol", "lines": [387, 407], "has": "require(proposal.yayVotes >= QUORUM, \"Voting: Quorum hasn't been reached\");", "says": "Voting executes a proposal through the Delegator only after a token-vote quorum", "for": ["justification", "action"]}
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transact verifies a BN254 Groth16 proof (RailgunLogic 210, Snark pairing at 8) then pays out (257); proxy unpaused; upgrade only via token vote"
  claims: "d079a39af95052f2ec40c1c2c06a013ec44c340878c1fbc06e63227a0ca55498"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: railgun` is now backed by the existing `author` source check (line 19: \"* @author Railgun Contributors\"), which re-runs ok at the block."
  claims: "15fd31c9c88e1ce2210279d08853572a3e01c4e5e0e6420a9d0f504d7f39d6c7"
related: []
---

## What happens

Railgun's first pool holds what its users shielded and pays a withdrawal when a Groth16 proof over BN254 verifies.
With the setup's trapdoor a quantum computer forges such proofs and withdraws what the pool still holds. The pool is not paused; Railgun's token vote can upgrade it.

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
- Paused slot (keccak256('eip1967.proxy.paused') - 1) is 0. Admin slot is the ProxyAdmin 0x4f8e20f5, owned by the Delegator 0xb6d513f6, owned by the Voting contract 0xc480f68a: the main pool's upgrade path, so a fix needs a token-vote proposal.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: filed from issue #418 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: second reading: re-read the pause flag, admin slot, upgrade selector and the ProxyAdmin -> Delegator -> Voting chain at the block, and the verifier and payout lines; rated MEDIUM at step 3 (fix is an upgrade by governance vote).
