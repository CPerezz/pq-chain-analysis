# The card, as a reader sees it

[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
MEV block log: a producer moving to real code voids its signed payment

Contract: LogOfClaimedMEVBlocks 0x61eccc35812487311a3102a8c2d88138171050f2
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $180, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x61eccc35812487311a3102a8c2d88138171050f2#code)

Why this severity: No update path; a pool operator who mined on a producer's signed commitment is not paid.

What happens: A producer locks ETH here; a pool operator mines its block on the producer's signed commitment and claims payment later. If the producer's account takes real code first, the claim is skipped and the producer withdraws after the lock. Dormant: one 0.1 ETH deposit, its lock over since 2021.

What the team can do: (left empty)

Evidence:
- [submitClaim](https://etherscan.io/address/0x61eccc35812487311a3102a8c2d88138171050f2#code) moves the payment only if the signature recovers the producer; otherwise it does nothing.
- [The only deposit](https://etherscan.io/tx/0xb1a511fd35a20a103911044bfe6f236476d8166d9a6cf3e6e409d258855d3299), 0.1 ETH, is still credited in full.

# Sentences of What happens

- what-1: A producer locks ETH here; a pool operator mines its block on the producer's signed commitment and claims payment later.  (checks: lock, ecr, pay)
- what-2: If the producer's account takes real code first, the claim is skipped and the producer withdraws after the lock.  (checks: ecr, wd)
- what-3: Dormant: one 0.1 ETH deposit, its lock over since 2021.  (checks: deplog, dep, exit, now, bal)

# Other parts and their checks

- evidence-1: checks ecr, pay
- evidence-2: checks deptx, deplog, dep, bal
- justification: checks ecr, pay, noadmin
- whose (users): checks ecr, pay
- pattern PQ-15, severity CRITICAL, impact funds-loss, evidence level source

# The author's checks, as run

- [ok] ecr: the claim proceeds only when the producer's ECDSA signature recovers
    {"source": "0x61eccc35812487311a3102a8c2d88138171050f2", "file": "LogOfClaimedMEVBlocks.sol", "line": 61, "has": "== mevProducer) {"}
    found: LogOfClaimedMEVBlocks.sol lines 61-61: if (ecrecover(keccak256(abi.encode("\x19Ethereum Signed Message:\n32", hash)),v,r,s) == mevProducer) {
- [ok] pay: a valid claim moves the payment from the producer's deposit to the operator
    {"source": "0x61eccc35812487311a3102a8c2d88138171050f2", "file": "LogOfClaimedMEVBlocks.sol", "lines": [62, 66], "has": "depositedEther[poolOperator] += blockPayment;"}
    found: LogOfClaimedMEVBlocks.sol lines 62-66: require(depositedEther[mevProducer] >= blockPayment); claimedBlockCost[hash] = blockPayment; claimedBlockNonce[hash] = b
- [ok] wd: a depositor withdraws without signature once its lock has passed
    {"source": "0x61eccc35812487311a3102a8c2d88138171050f2", "file": "LogOfClaimedMEVBlocks.sol", "line": 36, "has": "require(block.timestamp > timestampOfPossibleExit[msg.sender]);"}
    found: LogOfClaimedMEVBlocks.sol lines 36-36: require(block.timestamp > timestampOfPossibleExit[msg.sender]);
- [ok] lock: a deposit is locked for at least one day
    {"source": "0x61eccc35812487311a3102a8c2d88138171050f2", "file": "LogOfClaimedMEVBlocks.sol", "lines": [24, 25], "has": "timestampOfPossibleExit[msg.sender] = block.timestamp + depositDuration;"}
    found: LogOfClaimedMEVBlocks.sol lines 24-25: require(depositDuration >= 24 * 60 * 60 && depositDuration < 365 * 24 * 60 * 60); timestampOfPossibleExit[msg.sender] = 
- [ok] noadmin: no owner function
    {"selector": "0x61eccc35812487311a3102a8c2d88138171050f2", "fn": "owner()", "absent": true}
    found: 0x8da5cb5b absent
- [ok] bal: the contract holds 0.1 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x61eccc35812487311a3102a8c2d88138171050f2"], "is": "100000000000000000"}
    found: 100000000000000000
- [ok] dep: the depositor's 0.1 ETH is still credited in full
    {"call": "0x61eccc35812487311a3102a8c2d88138171050f2", "fn": "depositedEther(address)(uint256)", "args": ["0xd4df27d68b53b52e8ebb40081b1d773325748d64"], "is": "100000000000000000"}
    found: 100000000000000000
- [ok] exit: that lock ended in March 2021
    {"call": "0x61eccc35812487311a3102a8c2d88138171050f2", "fn": "timestampOfPossibleExit(address)(uint256)", "args": ["0xd4df27d68b53b52e8ebb40081b1d773325748d64"], "is": "1614959363"}
    found: 1614959363
- [ok] now: the block's timestamp, after the lock's end
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getCurrentBlockTimestamp()(uint256)", "is": "1794969479"}
    found: 1794969479
- [ok] deptx: the deposit transaction
    {"tx": "0xb1a511fd35a20a103911044bfe6f236476d8166d9a6cf3e6e409d258855d3299", "to": "0x61eccc35812487311a3102a8c2d88138171050f2", "ok": true}
    found: block 11,972,692, to 0x61eccc35812487311a3102a8c2d88138171050f2, succeeded
- [ok] deplog: one Deposit in the contract's first 2,000 blocks
    {"logs": "0x61eccc35812487311a3102a8c2d88138171050f2", "topic": "0xe1fffcc4923d04b559f4d29a8bfc6cda04eb5b0d3c460751c2402c5c5cc9109c", "from": 11972677, "to": 11974676, "count": 1}
    found: 1 logs in blocks 11,972,677 to 11,974,676, the last in block 11,972,692
