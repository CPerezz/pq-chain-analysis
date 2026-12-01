# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Mizhen Game One's fixed 3,000-gas recovery keeps its pot shut for good

Contract: MZT1 0x0bc146385d4a1b64bf214279d7b84784f1ade72b
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $81, users' and the operator's
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: Mizhen Game One opens its 0.0405 ETH pot only from an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 the pot stays locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) does nothing on a failed proof; only a passed proof reaches winnerCheck, which opens the pot.

# Sentences of What happens

- what-1: Mizhen Game One opens its 0.0405 ETH pot only from an Oraclize callback that checks a proof by ecrecover.  (checks: cb, ver, open, pot)
- what-2: It gets a fixed 3,000 gas, so under EIP-8151 the pot stays locked.  (checks: gas, skip, potopen, share)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks skip, open
- justification: checks gas, no-proxy
- whose (mixed): checks guessline, pot, boss, community
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 1186, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: MZT1.sol lines 1186-1186: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 1025, "has": "if (address(keccak256(pubkey)) == signer) return true;"}
    found: MZT1.sol lines 1025-1025: if (address(keccak256(pubkey)) == signer) return true;
- [ok] cb: the oracle callback runs the draw
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 1530, "has": "function __callback(bytes32 queryId, string result, bytes proof)"}
    found: MZT1.sol lines 1530-1530: function __callback(bytes32 queryId, string result, bytes proof)
- [ok] skip: a failed proof takes the empty branch
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 1546, "has": "if (oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) != 0) {"}
    found: MZT1.sol lines 1546-1546: if (oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) != 0) {
- [ok] open: only the passed-proof branch calls winnerCheck
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 1561, "has": "winnerCheck(now);"}
    found: MZT1.sol lines 1561-1561: winnerCheck(now);
- [ok] potopen: winnerCheck opens the pot
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 2081, "has": "potOpen(_profitToDistributeTotal);"}
    found: MZT1.sol lines 2081-2081: potOpen(_profitToDistributeTotal);
- [ok] share: the winners' dividends grow only in the pot opening
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 2429, "has": "winningPerShare_[i] = SafeMath.add(winningPerShare_[i], winningPerShareNew_[i]);"}
    found: MZT1.sol lines 2429-2429: winningPerShare_[i] = SafeMath.add(winningPerShare_[i], winningPerShareNew_[i]);
- [ok] guessline: players' color bets fill the pot
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 2021, "has": "_totalProfitPot = SafeMath.add(_totalProfitPot, _taxedEthereum);"}
    found: MZT1.sol lines 2021-2021: _totalProfitPot = SafeMath.add(_totalProfitPot, _taxedEthereum);
- [ok] pot: pot of 0.0405 ETH
    {"call": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "fn": "_totalProfitPot()(uint256)", "is": "40500000000000000"}
    found: 40500000000000000
- [ok] boss: fees owed to the MZBoss address
    {"call": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "fn": "payoutsTo(address)(int256)", "args": ["0x16d29707a5f507f9252ae5b7fc5e86399725c663"], "is": "2250000000000000"}
    found: 2250000000000000
- [ok] community: fees owed to the community address
    {"call": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "fn": "payoutsTo(address)(int256)", "args": ["0x43e8587acce957629c9fd2185dd700dcdde1dd1e"], "is": "2250000000000000"}
    found: 2250000000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] resolver: the mainnet Provable resolver names connector 0x3dbd...fcf6
    {"call": "0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed", "fn": "getAddress()(address)", "is": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] unreg: Provable's historical callback sender is not a registered callback address at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] s2unreg: the second known sender is not registered either
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] connadmin: the connector's admin is 0xa35f...61cb
    {"storage": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "slot": "0x3", "is": "0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb"}
    found: 0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb
- [ok] admincode: the admin is an account with no code, which can still register a callback sender
    {"code": "0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] addcb: the connector has addCbAddress, the admin's way to register a callback sender
    {"selector": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "addCbAddress(address,bytes1)"}
    found: 0x627fd3bb present
