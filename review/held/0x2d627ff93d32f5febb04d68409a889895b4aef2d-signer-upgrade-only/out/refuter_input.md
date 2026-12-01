# The card, as a reader sees it

[HIGH] Breaks when another party migrates · candidate  (as of 2026-11-18)
Gluon spot exits stop if the operator's account takes real code

Contract: SpotLogic 0x2d627ff93d32f5febb04d68409a889895b4aef2d · project gluon
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code)

Why this severity: Halted-app exits recheck old operator signatures; no upgrade runs while off, so funds lock.

What happens: Gluon's spot app is switched off; users take their funds back by showing a balance entry the operator signed before the halt. If the operator account takes real code, those signatures no longer recover and the app's 6.56 ETH stays locked.

What the team can do: Keep the operator account 0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8 free of real code until every user has exited the halted app.

Evidence:
- [exitOnHalt](https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code) accepts only an entry whose recovered signer is the stored operator.
- [upgrade](https://etherscan.io/address/0x2d627ff93d32f5febb04d68409a889895b4aef2d#code) runs only while the app is on, and the app is off at the block.

# Sentences of What happens

- what-1: Gluon's spot app is switched off; users take their funds back by showing a balance entry the operator signed before the halt.  (checks: off, halt-exit, rechecked)
- what-2: If the operator account takes real code, those signatures no longer recover and the app's 6.56 ETH stays locked.  (checks: rechecked, app-eth, no-upgrade)

# Other parts and their checks

- evidence-1: checks halt-exit, rechecked, recover
- evidence-2: checks no-upgrade, off
- justification: checks rechecked, off, halt-exit, no-upgrade, activate-only-logic
- action: checks operator, operator-eoa, rechecked
- whose (users): checks app-eth, halt-exit
- pattern PQ-15, severity HIGH, impact funds-locked, evidence level source
- facts the author states beside the tool's: {"project": "gluon"}

# The author's checks, as run

- [ok] recover: entries are recovered with ecrecover
    {"source": "0x2d627ff93d32f5febb04d68409a889895b4aef2d", "file": "SpotLogic.sol", "line": 1741, "has": "ecrecover(hash, v, r, s);"}
    found: SpotLogic.sol lines 1741-1741: return (v != 27 && v != 28) ? (address(0x0)) : ecrecover(hash, v, r, s);
- [ok] rechecked: an entry counts only if the stored operator signed it
    {"source": "0x2d627ff93d32f5febb04d68409a889895b4aef2d", "file": "SpotLogic.sol", "line": 2105, "has": "require(entry.signer == operator, \"failed to verify signature\");"}
    found: SpotLogic.sol lines 2105-2105: require(entry.signer == operator, "failed to verify signature");
- [ok] halt-exit: the exit while halted needs an operator-signed balance entry
    {"source": "0x2d627ff93d32f5febb04d68409a889895b4aef2d", "file": "SpotLogic.sol", "lines": [2035, 2039], "has": "Entry memory entry = parseAndValidateEntry(entry_, signature, account);"}
    found: SpotLogic.sol lines 2035-2039: function exitOnHalt(address account, bytes memory parameters) private whenOff returns (address asset, uint quantity) { (
- [ok] no-upgrade: the logic can be replaced only while the app is on
    {"source": "0x2d627ff93d32f5febb04d68409a889895b4aef2d", "file": "SpotLogic.sol", "line": 1905, "has": "function upgrade() external override whenOn onlyUpgradeOperator {"}
    found: SpotLogic.sol lines 1905-1905: function upgrade() external override whenOn onlyUpgradeOperator {
- [ok] activate-only-logic: only the current logic can install a new version
    {"source": "0x2d627ff93d32f5febb04d68409a889895b4aef2d", "file": "SpotLogic.sol", "line": 1242, "has": "function activate(uint32 appId) external override onlyCurrentLogic(appId) provisioned(appId) {"}
    found: SpotLogic.sol lines 1242-1242: function activate(uint32 appId) external override onlyCurrentLogic(appId) provisioned(appId) {
- [ok] off: the app is switched off at the block
    {"call": "0x2d627ff93d32f5febb04d68409a889895b4aef2d", "fn": "isOn()(bool)", "is": "false"}
    found: False
- [ok] operator: the stored operator
    {"call": "0x2d627ff93d32f5febb04d68409a889895b4aef2d", "fn": "operator()(address)", "is": "0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8"}
    found: 0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8
- [ok] operator-eoa: the operator account has no code today
    {"code": "0x5ccaaae7bea14e8e04fb0fc7ed16df49d5678eb8", "is": "empty"}
    found: empty, 0 bytes
- [ok] app-eth: Gluon holds 6.56 ETH of users' deposits for this app
    {"call": "0x75ace7a086ea0fb1a79e43cc6331ad053d8c67cb", "fn": "getBalance(uint32,address)(uint256)", "args": ["2", "0x0000000000000000000000000000000000000000"], "is": "6555736859311926002"}
    found: 6555736859311926002
