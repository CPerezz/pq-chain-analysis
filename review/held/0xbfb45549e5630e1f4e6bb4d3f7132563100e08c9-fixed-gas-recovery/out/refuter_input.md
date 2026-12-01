# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
LuckyStrike's fixed 3,000-gas recovery stops every jackpot draw

Contract: LuckyStrike 0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2,070, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code)

Why this severity: A fixed gas amount in code with no upgrade path; draws fail from activation.

What happens: LuckyStrike pays jackpots only from an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 the pools are never paid. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9#code) treats a failed proof as a failed draw; only a passing draw moves the jackpot pool to a winner.

# Sentences of What happens

- what-1: LuckyStrike pays jackpots only from an Oraclize callback that checks a proof by ecrecover.  (checks: cb, ver)
- what-2: It gets a fixed 3,000 gas, so under EIP-8151 the pools are never paid.  (checks: gas, fail, zero)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks fail, zero
- justification: checks gas, cb, fail
- whose (users): checks s1, s2, s3, s4
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "file": "LuckyStrike.sol", "line": 1326, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: LuckyStrike.sol lines 1326-1326: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: the proof's signatures are accepted only when the recovery returns the expected key
    {"source": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "file": "LuckyStrike.sol", "line": 1160, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: LuckyStrike.sol lines 1160-1160: if (address(sha3(pubkey)) == signer) return true;
- [ok] cb: only the Oraclize callback sender delivers a draw
    {"source": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "file": "LuckyStrike.sol", "line": 2141, "has": "require(msg.sender == oraclize_cbAddress());"}
    found: LuckyStrike.sol lines 2141-2141: require(msg.sender == oraclize_cbAddress());
- [ok] fail: a failed proof check takes the failure branch, which pays nothing
    {"source": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "file": "LuckyStrike.sol", "line": 2147, "has": "if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {"}
    found: LuckyStrike.sol lines 2147-2147: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
- [ok] zero: only the success branch moves the jackpot pool to the winner
    {"source": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "file": "LuckyStrike.sol", "line": 2195, "has": "lastJackpotSumWon[jackpotType] = lastJackpotSumWon[jackpotType].add(sum[jackpotType]);"}
    found: LuckyStrike.sol lines 2195-2195: lastJackpotSumWon[jackpotType] = lastJackpotSumWon[jackpotType].add(sum[jackpotType]);
- [ok] s1: daily jackpot pool
    {"call": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "fn": "sum(uint8)(uint256)", "args": [1], "is": "5500000000000000"}
    found: 5500000000000000
- [ok] s2: weekly jackpot pool
    {"call": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "fn": "sum(uint8)(uint256)", "args": [2], "is": "3480000000000000"}
    found: 3480000000000000
- [ok] s3: monthly jackpot pool
    {"call": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "fn": "sum(uint8)(uint256)", "args": [3], "is": "58380000000000000"}
    found: 58380000000000000
- [ok] s4: yearly jackpot pool, from players' tickets
    {"call": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "fn": "sum(uint8)(uint256)", "args": [4], "is": "382320000000000000"}
    found: 382320000000000000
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
