# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good

Contract: LuckyStrike 0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $59, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: LuckyStrike pays its four jackpot pools only through an Oraclize callback that checks a proof by signature recovery. The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof always fails, and no other function pays the pools. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code) reverts on a failed proof; only the success branch pays a jackpot pool to its winner.

# Sentences of What happens

- what-1: LuckyStrike pays its four jackpot pools only through an Oraclize callback that checks a proof by signature recovery.  (checks: cb, ver, pay)
- what-2: The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof always fails, and no other function pays the pools.  (checks: gas, revert, nootherpay)
- what-3: The oracle's known senders have sent nothing since January 2022.  (checks: o1a, o1b, o2a, o2b, o2c)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert, pay
- justification: checks gas, no-proxy
- whose (users): checks s1, s2, s3, s4, play
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 1328, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: LuckyStrike.sol lines 1328-1328: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 1162, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: LuckyStrike.sol lines 1162-1162: if (address(sha3(pubkey)) == signer) return true;
- [ok] cb: the oracle callback is the only path to a jackpot draw
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 2019, "has": "function __callback(bytes32 _queryId, string _result, bytes _proof) public {"}
    found: LuckyStrike.sol lines 2019-2019: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
- [ok] revert: a failed proof reverts the whole callback
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "lines": [2023, 2025], "has": "revert();"}
    found: LuckyStrike.sol lines 2023-2025: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) { // the proof verification has failed, d
- [ok] pay: only the success branch pays a jackpot pool to its winner
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 2053, "has": "winner.transfer(sum[jackpotType]);"}
    found: LuckyStrike.sol lines 2053-2053: winner.transfer(sum[jackpotType]);
- [ok] nootherpay: the pool is cleared only in that same success branch
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 2072, "has": "sum[jackpotType] = 0;"}
    found: LuckyStrike.sol lines 2072-2072: sum[jackpotType] = 0;
- [ok] play: instant-game bets keep adding to the jackpot pools regardless of a pending draw
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 1917, "has": "prize = allocateSum(playerBet, loser);"}
    found: LuckyStrike.sol lines 1917-1917: prize = allocateSum(playerBet, loser);
- [ok] s1: daily jackpot pool
    {"call": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "fn": "sum(uint8)(uint256)", "args": [1], "is": "2500000000000000"}
    found: 2500000000000000
- [ok] s2: weekly jackpot pool
    {"call": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "fn": "sum(uint8)(uint256)", "args": [2], "is": "1500000000000000"}
    found: 1500000000000000
- [ok] s3: monthly jackpot pool
    {"call": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "fn": "sum(uint8)(uint256)", "args": [3], "is": "500000000000000"}
    found: 500000000000000
- [ok] s4: yearly jackpot pool, from players' bets
    {"call": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "fn": "sum(uint8)(uint256)", "args": [4], "is": "500000000000000"}
    found: 500000000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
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
