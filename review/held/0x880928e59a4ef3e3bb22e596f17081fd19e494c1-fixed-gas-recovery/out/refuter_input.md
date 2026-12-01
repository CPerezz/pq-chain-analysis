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

What happens: Lottery's payout callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every proof fails; two players' bets await a draw. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x880928e59a4ef3e3bb22e596f17081fd19e494c1#code) pays the balance only when the proof passes; a failed proof closes the round unpaid.

# Sentences of What happens

- what-1: Lottery's payout callback checks its Oraclize proof with a 3,000-gas recovery.  (checks: cb, ver, pay)
- what-2: Under EIP-8151 every proof fails; two players' bets await a draw.  (checks: gas, fail, stage, n, t1, t2, bal)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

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
