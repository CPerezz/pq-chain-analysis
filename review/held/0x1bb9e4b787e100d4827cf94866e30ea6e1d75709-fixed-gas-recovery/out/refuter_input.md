# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EthLottery's fixed 3,000-gas recovery stops every draw for good

Contract: EthLottery 0x1bb9e4b787e100d4827cf94866e30ea6e1d75709
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $42, the operator's own
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: EthLottery credits the prize only from an Oraclize callback whose proof is checked by signature recovery. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and lottery 1's 0.023 ETH stays locked. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x1bb9e4b787e100d4827cf94866e30ea6e1d75709#code) reverts on a failed proof; withdraw pays only credited amounts.

# Sentences of What happens

- what-1: EthLottery credits the prize only from an Oraclize callback whose proof is checked by signature recovery.  (checks: cb, ver, prize)
- what-2: That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and lottery 1's 0.023 ETH stays locked.  (checks: gas, revert, bal, lottery)
- what-3: The oracle's known senders have sent nothing since January 2022.  (checks: o1a, o1b, o2a, o2b, o2c)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert, withdraw
- justification: checks gas, no-proxy
- whose (operator): checks lottery, oldowner, handover, bal
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "file": "EthLottery.sol", "line": 983, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: EthLottery.sol lines 983-983: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "file": "EthLottery.sol", "line": 814, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: EthLottery.sol lines 814-814: if (address(sha3(pubkey)) == signer) return true;
- [ok] cb: the oracle callback runs the draw
    {"source": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "file": "EthLottery.sol", "line": 1190, "has": "function __callback(bytes32 queryId, string result, bytes proof) public {"}
    found: EthLottery.sol lines 1190-1190: function __callback(bytes32 queryId, string result, bytes proof) public {
- [ok] revert: a failed proof reverts the whole callback
    {"source": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "file": "EthLottery.sol", "line": 1193, "has": "require(oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) == 0);"}
    found: EthLottery.sol lines 1193-1193: require(oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) == 0);
- [ok] prize: the prize is credited only in the callback
    {"source": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "file": "EthLottery.sol", "line": 1211, "has": "pendingWithdrawals[winner] +="}
    found: EthLottery.sol lines 1211-1211: pendingWithdrawals[winner] += (lotteries[lotteryId].numTickets * lotteries[lotteryId].ticketPrice * (100 - lotteries[lot
- [ok] withdraw: withdraw pays only credited amounts
    {"source": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "file": "EthLottery.sol", "line": 1056, "has": "uint amount = pendingWithdrawals[msg.sender];"}
    found: EthLottery.sol lines 1056-1056: uint amount = pendingWithdrawals[msg.sender];
- [ok] lottery: lottery 1: 5 of 100 tickets sold at 0.005 ETH, all to 0x8ddc...4b25, no winner
    {"call": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "fn": "getLotteryDetails(uint16)(uint8,uint256,uint16,uint16,address,address,uint16[],address[])", "args": [1], "is": [8, "5000000000000000", 100, 0, "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", [16, 41, 99, 95, 47], ["0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25", "0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25", "0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25", "0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25", "0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25"]]}
    found: 8, 5000000000000000, 100, 0, 0x0000000000000000000000000000000000000000, 0x0000000000000000000000000000000000000000, (16, 41, 99, 95, 47), ('0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25', '0x8ddc6dc29f7
- [ok] oldowner: the ticket buyer was the contract's owner until block 25,869,460
    {"call": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "fn": "owner()(address)", "is": "0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25", "at": 25869459}
    found: 0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25
- [ok] handover: the old owner's account called changeOwner to hand the contract to 0x1553...452d
    {"tx": "0xe6bc9776b7909d6e615f90b3a80ea58ca5442664ddb053da4ecb8987b9dc7ad8", "to": "0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25", "ok": true}
    found: block 25,869,460, to 0x8ddc6dc29f7283abe6cf7dd7825de49b30914b25, succeeded
- [ok] bal: the contract holds 0.023 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1bb9e4b787e100d4827cf94866e30ea6e1d75709"], "is": "23000000000000000"}
    found: 23000000000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x1bb9e4b787e100d4827cf94866e30ea6e1d75709", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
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
