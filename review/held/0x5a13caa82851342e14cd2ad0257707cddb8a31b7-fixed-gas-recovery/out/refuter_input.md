# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EthereumPot's draws cannot settle once EIP-8151 raises the signature cost

Contract: EthereumPot 0x5a13caa82851342e14cd2ad0257707cddb8a31b7
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code)

Why this severity: No update path: the fixed gas makes the proof check fail for good, whatever the pot holds then.

What happens: EthereumPot pays its winner only in a callback checking a proof signature with a fixed 3,000 gas. Under EIP-8151 the check fails and the callback reverts, so a pending draw never settles. Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.

What the team can do: Tell players not to join new pots: nothing can change the proof check; winnings already credited stay withdrawable.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code) gives the proof's signature check a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code) only credits the winner and fee inside the proof-gated block; nothing else pays a pending pot.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither of its two known callback senders, both unregistered at the block.

# Sentences of What happens

- what-1: EthereumPot pays its winner only in a callback checking a proof signature with a fixed 3,000 gas.  (checks: cb, step5, gas, sigcmp)
- what-2: Under EIP-8151 the check fails and the callback reverts, so a pending draw never settles.  (checks: gas, revert, players, slots)
- what-3: Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb, snonce, snonce12m, s2nonce, s2nonce13m, s2nonce14m)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks credit, withdraw
- evidence-3: checks resolver, unreg, s2unreg
- justification: checks gas, noproxy, noupgrade
- action: checks noproxy, noupgrade, joinpot, withdraw, credit
- whose (users): checks joinpot, withdraw, credit
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: safer_ecrecover calls the precompile with a fixed 3,000 gas
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 973, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: EthereumPot.sol lines 973-973: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] sigcmp: verifySig accepts only when the recovered address matches the expected public key
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 814, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: EthereumPot.sol lines 814-814: if (address(sha3(pubkey)) == signer) return true;
- [ok] step5: the proof check recovers the session key's signature on every callback
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 914, "has": "checkok = verifySig(sha256(tosign1), sig1, sessionPubkey);"}
    found: EthereumPot.sol lines 914-914: checkok = verifySig(sha256(tosign1), sig1, sessionPubkey);
- [ok] revert: a failed proof makes the callback's modifier revert
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 861, "has": "if (proofVerified == false) throw;"}
    found: EthereumPot.sol lines 861-861: if (proofVerified == false) throw;
- [ok] cb: __callback, gated by the proof-verify modifier, is the only function that announces and credits a winner
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 1075, "has": "function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId, _result, _proof)"}
    found: EthereumPot.sol lines 1075-1075: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId, _result, _pr
- [ok] credit: the winner's balance is credited only inside __callback
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 1091, "has": "balances[winnerAddress] += amountWon;"}
    found: EthereumPot.sol lines 1091-1091: balances[winnerAddress] += amountWon;
- [ok] withdraw: withdrawBalance pays only an address's own already-credited balance
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 1065, "has": "if(balances[msg.sender] > 0) {"}
    found: EthereumPot.sol lines 1065-1065: if(balances[msg.sender] > 0) {
- [ok] joinpot: joinPot is what players use to enter a pot, closed once endTime passes
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 1122, "has": "if(now > endTime) throw;"}
    found: EthereumPot.sol lines 1122-1122: if(now > endTime) throw;
- [ok] update: rewardWinner starts a new draw once two or more players have joined
    {"source": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "file": "EthereumPot.sol", "line": 1178, "has": "update();"}
    found: EthereumPot.sol lines 1178-1178: update();
- [ok] players: two addresses are in the open pot
    {"call": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "fn": "getPlayers()(address[])", "is": ["0x2A3Ce3854762e057BA8296f4Ec18697D69140e1E", "0x746F78f593A70ff1aF9a5e3Cfd8ecA5938E60a27"]}
    found: ('0x2a3ce3854762e057ba8296f4ec18697d69140e1e', '0x746f78f593a70ff1af9a5e3cfd8eca5938e60a27')
- [ok] slots: the open pot has 3 tickets, matching potSize
    {"call": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "fn": "potSize()(uint256)", "is": 3}
    found: 3
- [ok] endtime: the open pot's end time has already passed at the block
    {"call": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "fn": "getEndTime()(uint256)", "is": 1752311543}
    found: 1752311543
- [ok] noproxy: the EIP-1967 implementation slot is empty
    {"storage": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] noupgrade: the code has no upgrade function
    {"selector": "0x5a13caa82851342e14cd2ad0257707cddb8a31b7", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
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
- [ok] snonce: the first known sender's transaction count at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] snonce12m: the same count at block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] s2nonce: the second known sender's transaction count at the block
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
- [ok] s2nonce13m: the second sender's count at block 13,000,000 (2021-08-10)
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] s2nonce14m: unchanged since block 14,000,000 (2022-01-13): silent since early 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
