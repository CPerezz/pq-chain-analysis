---
id: bridge-bbbd1bbb-oracle-signer
format: 2
title: Stopped Allbridge Classic bridge releases tokens on one forgeable oracle key
status: candidate
severity: MEDIUM
justification: One forged ECDSA key would sign any unlock; one key holder can install a new validator contract.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbbbd1bbb4f9b936c3604906d7592a644071de884"
  name: "Bridge"
  project: allbridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbbbd1bbb4f9b936c3604906d7592a644071de884#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4be5ef97b7cfd37f536324c7f18a2ffde5892074"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the bridge stopped, or give it a validator contract that checks post-quantum signatures before restarting it.
evidence_level: source
checks:
- {"id": "callval", "source": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "file": "Bridge.sol", "line": 1584, "has": "IValidator(validator).createUnlock(", "says": "unlock first asks the validator contract to accept the signed unlock", "for": ["what", "evidence-1"]}
- {"id": "release", "source": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "file": "Bridge.sol", "line": 1615, "has": "IERC20(tokenAddress).safeTransfer(recipient, amountWithTokenPrecision);", "says": "then transfers a held token to the recipient", "for": ["what"]}
- {"id": "mint", "source": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "file": "Bridge.sol", "line": 1621, "has": "WrappedToken(tokenAddress).mint(recipient, amountWithTokenPrecision);", "says": "or mints a wrapped token to the recipient", "for": ["what"]}
- {"id": "validator", "call": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "fn": "validator()(address)", "is": "0x93746538d4519c809827205bd1c2c7a0e15bd74b", "says": "the bridge's validator contract", "for": ["evidence-1"]}
- {"id": "oraclechk", "source": "0x93746538d4519c809827205bd1c2c7a0e15bd74b", "file": "Validator.sol", "line": 194, "has": "require(recoverSigner(prefixed(hash), signature) == oracle, \"Validator: invalid signature\");", "says": "the validator accepts an unlock only if the signature recovers to its one oracle key", "for": ["what", "evidence-1", "justification"]}
- {"id": "ecrec", "source": "0x93746538d4519c809827205bd1c2c7a0e15bd74b", "file": "Validator.sol", "line": 224, "has": "return ecrecover(message, v, r, s);", "says": "the recovery is ECDSA", "for": ["what", "evidence-1"]}
- {"id": "oracle", "storage": "0x93746538d4519c809827205bd1c2c7a0e15bd74b", "slot": 3, "is": "0x000000000000000045544800d513b05905cdd1d5595b384a97ebea15d1e79f97", "says": "the oracle key is 0xd513b059, packed with the chain id ETH", "for": ["notes"]}
- {"id": "inactive", "storage": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "slot": 1, "is": "0x000000000000000000000093746538d4519c809827205bd1c2c7a0e15bd74b00", "says": "the bridge's active flag (low byte) is false, packed with the validator address", "for": ["what", "evidence-2", "action"]}
- {"id": "isactive", "source": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "file": "Bridge.sol", "line": 1490, "has": "require(active, \"Bridge: is not active\");", "says": "unlock reverts while the bridge is not active", "for": ["evidence-2"]}
- {"id": "startb", "source": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "file": "Bridge.sol", "line": 1708, "has": "function startBridge() external onlyRole(BRIDGE_MANAGER) {", "says": "a bridge manager can make it active again", "for": ["evidence-2"]}
- {"id": "setval", "source": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "file": "Bridge.sol", "line": 1695, "has": "function setValidator(address _validator ) external onlyRole(BRIDGE_MANAGER) {", "says": "a bridge manager can install another validator contract", "for": ["evidence-3", "action", "justification"]}
- {"id": "mgr", "call": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x77eacfcb6207f26b72edc4f15c48e5518843e7e98ccfd7e0d6c16f92ed1fef8d", "0x4be5ef97b7cfd37f536324c7f18a2ffde5892074"], "is": true, "says": "0x4be5ef97 holds BRIDGE_MANAGER", "for": ["evidence-2", "evidence-3", "justification", "admin"]}
- {"id": "dadmin", "call": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x4be5ef97b7cfd37f536324c7f18a2ffde5892074"], "is": true, "says": "0x4be5ef97 holds the default admin role", "for": ["admin", "notes"]}
- {"id": "vowner", "call": "0x93746538d4519c809827205bd1c2c7a0e15bd74b", "fn": "owner()(address)", "is": "0x4be5ef97b7cfd37f536324c7f18a2ffde5892074", "says": "0x4be5ef97 also owns the validator", "for": ["notes"]}
- {"id": "setor", "source": "0x93746538d4519c809827205bd1c2c7a0e15bd74b", "file": "Validator.sol", "line": 202, "has": "function setOracle(address _oracle) public onlyOwner {", "says": "the validator's owner can only replace the oracle address, still an ECDSA key", "for": ["notes"]}
- {"id": "eoa", "code": "0x4be5ef97b7cfd37f536324c7f18a2ffde5892074", "is": "empty", "says": "that key holder is an account with no code", "for": ["evidence-3", "justification"]}
- {"id": "team", "source": "0xbbbd1bbb4f9b936c3604906d7592a644071de884", "file": "Bridge.sol", "line": 1309, "has": "Allbridge's staking token", "says": "the verified source names Allbridge", "for": ["project"]}
sources:
- who: "skylenet:T-01a261d8-b065-7686-84b2-a0cefe093544"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Allbridge Classic's Ethereum bridge releases or mints tokens for an unlock that its validator contract accepts, and the validator checks one ECDSA signature against a single oracle key. A quantum computer could forge that key. The bridge is stopped and holds no priced token.

## Evidence

- The [bridge](https://etherscan.io/address/0xbbbd1bbb4f9b936c3604906d7592a644071de884#code) asks its [validator](https://eth.blockscout.com/address/0x93746538d4519c809827205bd1c2c7a0e15bd74b?tab=contract), which recovers the signature with ecrecover and compares it with one oracle key.
- The [bridge](https://etherscan.io/address/0xbbbd1bbb4f9b936c3604906d7592a644071de884#readContract) is not active, so unlocks revert; its bridge manager can start it again.
- That manager, [one account with no code](https://etherscan.io/address/0x4be5ef97b7cfd37f536324c7f18a2ffde5892074), can install another validator contract.

## Reviewer notes

### Mechanism

unlock (Bridge.sol 1577-1633) is external behind isActive. It calls the validator's createUnlock, which hashes the lock id, recipient, amount, sources and chain id, requires the recovered signer to equal the oracle (Validator.sol 177-200), and marks the lock received. The bridge then sends ETH, transfers a held token or mints a wrapped token to the recipient. The oracle is 0xd513b059 (slot 3). 0x4be5ef97 holds the default admin, BRIDGE_MANAGER, TOKEN_MANAGER and STOP_MANAGER roles and owns the validator: it can only swap the oracle for another ECDSA key, or set a new validator contract. A post-quantum fix is a new validator deployment set by one key holder: MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 19,273 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xbbbd1bbb4f9b936c3604906d7592a644071de884: verified, name Bridge
- value at block 26,590,000: 0.00 ETH + 1 priced token = $0
- The constructor's admin 0x83f53c07 holds none of the roles at the block; 0x4be5ef97 was found through a RoleGranted event and confirmed by hasRole.
- The ABR token on Ethereum is not registered with this bridge (tokenInfos empty). Other registered tokens, and which wrapped tokens the bridge can mint, were not enumerated.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judgment written for issue #1435; proposed MEDIUM.

### Questions

- Which tokens are registered with this bridge, and can it mint any wrapped token with a supply on Ethereum?
