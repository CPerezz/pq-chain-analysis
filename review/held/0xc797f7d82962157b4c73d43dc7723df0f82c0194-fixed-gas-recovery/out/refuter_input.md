# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
EthereumPot's fixed 3,000-gas recovery stops every draw, so the pot never pays

Contract: EthereumPot 0xc797f7d82962157b4c73d43dc7723df0f82c0194
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $184, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: EthereumPot pays its pot only from an Oraclize callback that checks a proof by ecrecover. It gets a fixed 3,000 gas, so under EIP-8151 the closed round's 0.10 ETH stays. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xc797f7d82962157b4c73d43dc7723df0f82c0194#code) reverts on a failed proof; only a passing one pays the winner and the owner and reopens the pot.

# Sentences of What happens

- what-1: EthereumPot pays its pot only from an Oraclize callback that checks a proof by ecrecover.  (checks: cb, ver, pay)
- what-2: It gets a fixed 3,000 gas, so under EIP-8151 the closed round's 0.10 ETH stays.  (checks: gas, throw, locked, reward-lock, join-lock, bal)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas, bc-gas
- evidence-2: checks throw, pay, pay-owner
- justification: checks gas, no-proxy, throw
- whose (users): checks players, slots, join, bal
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 973, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: EthereumPot.sol lines 973-973: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] bc-gas: the runtime code calls address 1 with a constant 3,000 gas
    {"bytecode": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "has": "6001610bb8f1"}
    found: present in 11,843 bytes
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 814, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: EthereumPot.sol lines 814-814: if (address(sha3(pubkey)) == signer) return true;
- [ok] throw: a failed proof reverts the callback
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 861, "has": "if (proofVerified == false) throw;"}
    found: EthereumPot.sol lines 861-861: if (proofVerified == false) throw;
- [ok] cb: the oracle callback runs the proof check first
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 1060, "has": "function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId, _result, _proof)"}
    found: EthereumPot.sol lines 1060-1060: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId, _result, _pr
- [ok] pay: the callback sends 98% of the balance to the winner
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "lines": [1072, 1077], "has": "if(winnerAddress.send(amountWon)) {"}
    found: EthereumPot.sol lines 1072-1077: amountWon = this.balance * 98 / 100 ; // announce winner winnerAnnounced(winnerAddress, amountWon); if(winnerAddress.sen
- [ok] pay-owner: then the rest to the owner, and reopens the pot
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "lines": [1079, 1080], "has": "if(owner.send(this.balance)) {"}
    found: EthereumPot.sol lines 1079-1080: if(owner.send(this.balance)) { openPot();
- [ok] reward-lock: rewardWinner cannot start a new draw while locked
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 1153, "has": "if(locked) throw;"}
    found: EthereumPot.sol lines 1153-1153: if(locked) throw;
- [ok] join-lock: joinPot is closed while locked
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 1111, "has": "if(locked) throw;"}
    found: EthereumPot.sol lines 1111-1111: if(locked) throw;
- [ok] join: players buy tickets with their own ETH
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 1119, "has": "addresses.push(msg.sender);"}
    found: EthereumPot.sol lines 1119-1119: addresses.push(msg.sender);
- [ok] locked: the round is closed and waiting for a draw
    {"call": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "fn": "locked()(bool)", "is": true}
    found: True
- [ok] players: two players are in the closed round
    {"call": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "data": "0x8b5b9ccc", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000014ce9458ab56fe70d228dad98a4b9a49a60558df000000000000000000000000fd97b6d9977cb009cdf95fac9dd4878b53233b94"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000014ce9458ab56fe70d228dad98a4b9a49a60558df00000000
- [ok] slots: they hold 11 tickets of 0.01 ETH
    {"call": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "fn": "potSize()(uint256)", "is": 11}
    found: 11
- [ok] bal: the contract holds 0.1018 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc797f7d82962157b4c73d43dc7723df0f82c0194"], "is": "101811236187340800"}
    found: 101811236187340800
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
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
