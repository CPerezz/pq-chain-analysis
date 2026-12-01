# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw for good

Contract: LuckyStrike 0x433c32ee665c932986710e6dc028b6fb3b2fd126
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $36, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: LuckyStrike pays jackpots only from an Oraclize callback whose proof check gets a fixed 3,000 gas. Under EIP-8151 it fails, so no jackpot is drawn; no bet was placed. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x433c32ee665c932986710e6dc028b6fb3b2fd126#code) reverts on a failed proof; only the success branch pays a jackpot pool to its winner.

# Sentences of What happens

- what-1: LuckyStrike pays jackpots only from an Oraclize callback whose proof check gets a fixed 3,000 gas.  (checks: cb, ver, gas, pay, nootherpay)
- what-2: Under EIP-8151 it fails, so no jackpot is drawn; no bet was placed.  (checks: gas, revert, bets, s1, s2, s3, s4)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert, pay
- justification: checks gas, no-proxy
- whose (operator): checks init, king, kingset, games, bets, bal, s1, s2, s3, s4, s5, s6, s7, s8
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "line": 1325, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: LuckyStrike.sol lines 1325-1325: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "line": 1159, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: LuckyStrike.sol lines 1159-1159: if (address(sha3(pubkey)) == signer) return true;
- [ok] cb: the oracle callback is the only path to a jackpot draw
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "line": 2024, "has": "function __callback(bytes32 _queryId, string _result, bytes _proof) public {"}
    found: LuckyStrike.sol lines 2024-2024: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
- [ok] revert: a failed proof reverts the whole callback
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "lines": [2028, 2030], "has": "revert();"}
    found: LuckyStrike.sol lines 2028-2030: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) { // the proof verification has failed, d
- [ok] pay: only the success branch pays a jackpot pool to its winner
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "line": 2058, "has": "winner.transfer(sum[jackpotType]);"}
    found: LuckyStrike.sol lines 2058-2058: winner.transfer(sum[jackpotType]);
- [ok] nootherpay: the pool is cleared only in that same success branch
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "line": 2077, "has": "sum[jackpotType] = 0;"}
    found: LuckyStrike.sol lines 2077-2077: sum[jackpotType] = 0;
- [ok] init: the deployer paid at least one ticket in init, credited to no bucket
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "line": 1499, "has": "require(msg.value / ticketPriceInWei >= 1);"}
    found: LuckyStrike.sol lines 1499-1499: require(msg.value / ticketPriceInWei >= 1);
- [ok] kingset: init makes its caller the king of the hill
    {"source": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "file": "LuckyStrike.sol", "line": 1507, "has": "kingOfTheHill = msg.sender;"}
    found: LuckyStrike.sol lines 1507-1507: kingOfTheHill = msg.sender;
- [ok] king: the king of the hill is still the init caller
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "kingOfTheHill()(address)", "is": "0x18559fec3da99c730b60c4dcd59151d76e9ce932"}
    found: 0x18559fec3da99c730b60c4dcd59151d76e9ce932
- [ok] games: no instant game was ever played
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "instantGameCounter()(uint256)", "is": 0}
    found: 0
- [ok] bets: no bet was ever placed
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "betCounter()(uint256)", "is": 0}
    found: 0
- [ok] bal: the contract holds 0.02 ETH, one ticket's price
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x433c32ee665c932986710e6dc028b6fb3b2fd126"], "is": "20000000000000000"}
    found: 20000000000000000
- [ok] s1: daily jackpot pool is empty
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [1], "is": 0}
    found: 0
- [ok] s2: weekly jackpot pool is empty
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [2], "is": 0}
    found: 0
- [ok] s3: monthly jackpot pool is empty
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [3], "is": 0}
    found: 0
- [ok] s4: yearly jackpot pool is empty
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [4], "is": 0}
    found: 0
- [ok] s5: income bucket is empty
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [5], "is": 0}
    found: 0
- [ok] s6: marketing bucket is empty
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [6], "is": 0}
    found: 0
- [ok] s7: affiliate rewards bucket is empty
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [7], "is": 0}
    found: 0
- [ok] s8: no players' bets are pending
    {"call": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "fn": "sum(uint8)(uint256)", "args": [8], "is": 0}
    found: 0
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x433c32ee665c932986710e6dc028b6fb3b2fd126", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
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
