# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good

Contract: LuckyStrike 0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $36, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: LuckyStrike pays its jackpot pools only from an Oraclize callback whose proof check recovers a signature. That recovery gets a fixed 3,000 gas, so under EIP-8151 every callback reverts. No bet was ever placed and the pools are empty; the oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b#code) reverts on a failed proof; only the success branch pays a jackpot pool.

# Sentences of What happens

- what-1: LuckyStrike pays its jackpot pools only from an Oraclize callback whose proof check recovers a signature.  (checks: cb, ver, pay, clear)
- what-2: That recovery gets a fixed 3,000 gas, so under EIP-8151 every callback reverts.  (checks: gas, revert)
- what-3: No bet was ever placed and the pools are empty; the oracle's known senders have sent nothing since January 2022.  (checks: bets, s1, s2, s3, s4, o1a, o1b, o2a, o2b, o2c)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert, pay
- justification: checks gas, no-proxy
- whose (operator): checks bal, initdep, price, bets, events, s1, s2, s3, s4, s5, s6, s7, s8
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "ret := call(3000, 1, 0, size, 128, size, 32)", "line": 1325}
    found: LuckyStrike.sol lines 1325-1325: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "if (address(sha3(pubkey)) == signer) return true;", "line": 1159}
    found: LuckyStrike.sol lines 1159-1159: if (address(sha3(pubkey)) == signer) return true;
- [ok] cb: the oracle callback draws the jackpot
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "function __callback(bytes32 _queryId, string _result, bytes _proof) public {", "line": 2026}
    found: LuckyStrike.sol lines 2026-2026: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
- [ok] revert: a failed proof reverts the whole callback
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "revert();", "lines": [2030, 2032]}
    found: LuckyStrike.sol lines 2030-2032: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) { // the proof verification has failed, d
- [ok] pay: only the success branch pays a jackpot pool to its winner
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "winner.transfer(sum[jackpotType]);", "line": 2060}
    found: LuckyStrike.sol lines 2060-2060: winner.transfer(sum[jackpotType]);
- [ok] clear: the pool is cleared only in that success branch
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "sum[jackpotType] = 0;", "line": 2079}
    found: LuckyStrike.sol lines 2079-2079: sum[jackpotType] = 0;
- [ok] alloc: each instant game adds part of the bet to the four jackpot pools
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "sum[i] = sum[i].add(sumToAdd);", "line": 1634}
    found: LuckyStrike.sol lines 1634-1634: sum[i] = sum[i].add(sumToAdd);
- [ok] initdep: init requires the deployer to pay at least one ticket price (0.02 ETH)
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "require(msg.value / ticketPriceInWei >= 1);", "line": 1501}
    found: LuckyStrike.sol lines 1501-1501: require(msg.value / ticketPriceInWei >= 1);
- [ok] price: one ticket is 0.02 ETH
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "ticketPriceInWei()(uint256)", "is": "20000000000000000"}
    found: 20000000000000000
- [ok] bets: no bet was ever placed
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "betCounter()(uint256)", "is": "0"}
    found: 0
- [ok] events: no game event, jackpot start or withdrawal ever ran
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "eventsCounter()(uint256)", "is": "0"}
    found: 0
- [ok] bal: the contract holds 0.02 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b"], "is": "20000000000000000"}
    found: 20000000000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] s1: bucket 1 (daily jackpot) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [1], "is": "0"}
    found: 0
- [ok] s2: bucket 2 (weekly jackpot) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [2], "is": "0"}
    found: 0
- [ok] s3: bucket 3 (monthly jackpot) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [3], "is": "0"}
    found: 0
- [ok] s4: bucket 4 (yearly jackpot) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [4], "is": "0"}
    found: 0
- [ok] s5: bucket 5 (income) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [5], "is": "0"}
    found: 0
- [ok] s6: bucket 6 (marketing fund) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [6], "is": "0"}
    found: 0
- [ok] s7: bucket 7 (affiliate rewards) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [7], "is": "0"}
    found: 0
- [ok] s8: bucket 8 (players bets) is empty
    {"call": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "fn": "sum(uint8)(uint256)", "args": [8], "is": "0"}
    found: 0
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
