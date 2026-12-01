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

What happens: Mizhen Game One opens its 0.0405 ETH pot only from an Oraclize callback whose proof is checked by signature recovery. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the pot stays locked. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) does nothing on a failed proof; only a passed proof reaches winnerCheck, which opens the pot.

# Sentences of What happens

- what-1: Mizhen Game One opens its 0.0405 ETH pot only from an Oraclize callback whose proof is checked by signature recovery.  (checks: cb, ver, open, pot)
- what-2: That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the pot stays locked.  (checks: gas, skip, potopen, share)
- what-3: The oracle's known senders have sent nothing since January 2022.  (checks: o1a, o1b, o2a, o2b, o2c)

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
- [ok] bal: the contract holds 0.045 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0bc146385d4a1b64bf214279d7b84784f1ade72b"], "is": "45000000000000000"}
    found: 45000000000000000
- [ok] idle: no oracle query is pending; the next guess sends one
    {"call": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "fn": "sendRandomRequest()(bool)", "is": true}
    found: True
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] o1a: Oraclize sender nonce in 2021
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] o1b: unchanged at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] o2a: second sender in August 2021
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] o2b: second sender in January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
- [ok] o2c: unchanged since January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
