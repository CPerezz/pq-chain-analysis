# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Lottery's fixed 3,000-gas recovery means no draw can ever pay a winner

Contract: Lottery 0x880928e59a4ef3e3bb22e596f17081fd19e494c1
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $35, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: Lottery pays its balance to a winner only from an Oraclize callback whose proof check recovers a signature. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no draw pays. Two players' bets await a draw; the oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) pays the balance only when the proof passes; a failed proof closes the round unpaid.

# Sentences of What happens

- what-1: Lottery pays its balance to a winner only from an Oraclize callback whose proof check recovers a signature.  (checks: cb, ver, pay)
- what-2: That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no draw pays.  (checks: gas, fail)
- what-3: Two players' bets await a draw; the oracle's known senders have sent nothing since January 2022.  (checks: stage, n, t1, t2, bal, o1a, o1b, o2a, o2b, o2c)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks pay, fail
- justification: checks gas, no-proxy
- whose (users): checks n, t1, t2, amt, bal
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "ret := call(3000, 1, 0, size, 128, size, 32)", "line": 1004}
    found: Lottery.sol lines 1004-1004: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "if (address(sha3(pubkey)) == signer) return true;", "line": 840}
    found: Lottery.sol lines 840-840: if (address(sha3(pubkey)) == signer) return true;
- [ok] cb: the oracle callback draws the winner
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "function __callback(bytes32 _queryId, string _result, bytes _proof)", "line": 1080}
    found: Lottery.sol lines 1080-1080: function __callback(bytes32 _queryId, string _result, bytes _proof)
- [ok] fail: a failed proof closes the round without paying
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "stage = 3;", "lines": [1084, 1085]}
    found: Lottery.sol lines 1084-1085: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) { stage = 3;
- [ok] pay: only the success branch pays the balance to the winner
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "winningaddr.transfer(this.balance);", "line": 1091}
    found: Lottery.sol lines 1091-1091: winningaddr.transfer(this.balance);
- [ok] fee: payout sends the owner 1/150 of the balance, only at stage 1
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "owner.transfer(this.balance/150);", "line": 1139}
    found: Lottery.sol lines 1139-1139: owner.transfer(this.balance/150);
- [ok] stage1: payout runs only at stage 1
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "if(stage == 1){", "line": 1129}
    found: Lottery.sol lines 1129-1129: if(stage == 1){
- [ok] timer: only the oracle's timer callback sets stage 1
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "if(_queryId == queryId1) {stage = 1; return;}", "line": 1083}
    found: Lottery.sol lines 1083-1083: if(_queryId == queryId1) {stage = 1; return;}
- [ok] tostage2: payout leaves the round waiting on the random callback
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "stage = 2;", "line": 1140}
    found: Lottery.sol lines 1140-1140: stage = 2;
- [ok] newgame: a new round starts only from stage 3 and keeps the balance
    {"source": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "file": "Lottery.sol", "has": "if((stage == 3)&&(msg.sender == owner)){", "line": 1098}
    found: Lottery.sol lines 1098-1098: if((stage == 3)&&(msg.sender == owner)){
- [ok] stage: the round waits on the random callback
    {"call": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "fn": "stage()(uint256)", "is": "2"}
    found: 2
- [ok] n: two tickets were sold
    {"call": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "fn": "numTickets()(uint256)", "is": "3"}
    found: 3
- [ok] t1: first player
    {"call": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "fn": "tickets(uint256)(address)", "args": [1], "is": "0x8c9bb9c5632309dc9bcc60e2e5a21cc6da7a1079"}
    found: 0x8c9bb9c5632309dc9bcc60e2e5a21cc6da7a1079
- [ok] t2: second player
    {"call": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "fn": "tickets(uint256)(address)", "args": [2], "is": "0x947b1b1b9a458f7e7e247ccd363f85a53d829a9d"}
    found: 0x947b1b1b9a458f7e7e247ccd363f85a53d829a9d
- [ok] amt: each ticket cost 0.01 ETH
    {"call": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "fn": "bet_amount()(uint256)", "is": "10000000000000000"}
    found: 10000000000000000
- [ok] bal: the contract holds 0.0192 ETH, the players' bets less fees
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x880928e59a4ef3e3bb22e596f17081fd19e494c1"], "is": "19212060000000000"}
    found: 19212060000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x880928e59a4ef3e3bb22e596f17081fd19e494c1", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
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
