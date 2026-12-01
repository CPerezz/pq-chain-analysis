# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
A lottery game's fixed 3,000-gas recovery stops its pending draw for good

Contract: Game 0x7409a88f44ac96cfae981f444d377b025002906a
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2, users' and the operator's
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code)

Why this severity: A literal 3,000-gas call, no proxy, no setter: nothing live restores the proof check.

What happens: A lottery round is open and waiting on a 3,000-gas proof check; EIP-8151 fails it, so the pending draw can never complete and bets only refund. Its sender 0x00004242bda3…7af2e, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.

What the team can do: Call getFund to pay out and settle owed prizes; give the signature check all gas in new games.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code#L1230) calls address 1 with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code#L1951) requires the lottery proof to pass before it can pick a winner.

# Sentences of What happens

- what-1: A lottery round is open and waiting on a 3,000-gas proof check; EIP-8151 fails it, so the pending draw can never complete and bets only refund.  (checks: gascall, code2, refundbranch, isethlot, lotproof)
- what-2: Its sender 0x00004242bda3…7af2e, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.  (checks: answered, unreg3, n3a, n3b, n1a, n1b, n2a, n2b, unreg, s2unreg, resolver, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gascall
- evidence-2: checks lotproof
- justification: checks gascall, lotproof
- action: checks getfundok, owner, wp1
- whose (mixed): checks bal, wp1, benfund, owner
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] gascall: safer_ecrecover forwards a constant 3,000 gas to the ecrecover precompile
    {"source": "0x7409a88f44ac96cfae981f444d377b025002906a", "file": "Game.sol", "line": 1230, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: Game.sol lines 1230-1230: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] code2: a failed proof returns code 2, it does not revert
    {"source": "0x7409a88f44ac96cfae981f444d377b025002906a", "file": "Game.sol", "line": 1126, "has": "if (proofVerified == false) return 2;"}
    found: Game.sol lines 1126-1126: if (proofVerified == false) return 2;
- [ok] callback: only the Provable callback sender settles bets and the lottery
    {"source": "0x7409a88f44ac96cfae981f444d377b025002906a", "file": "Game.sol", "lines": [1917, 1918], "has": "require((msg.sender == oraclize_cbAddress()), 'Sender must be Oraclize');"}
    found: Game.sol lines 1917-1918: function __callback(bytes32 myId, string result, bytes proof) public { require((msg.sender == oraclize_cbAddress()), 'Se
- [ok] refundbranch: when a bet's proof check fails the callback pays the stake back and draws nothing
    {"source": "0x7409a88f44ac96cfae981f444d377b025002906a", "file": "Game.sol", "lines": [1924, 1925], "has": "sendWin(query.gamer, query.amount);"}
    found: Game.sol lines 1924-1925: if (oraclize_randomDS_proofVerify__returnCode(myId, result, proof) != 0) { sendWin(query.gamer, query.amount);
- [ok] lotproof: the lottery branch requires the proof to pass before drawing a winner
    {"source": "0x7409a88f44ac96cfae981f444d377b025002906a", "file": "Game.sol", "line": 1951, "has": "require(oraclize_randomDS_proofVerify__returnCode(myId, result, proof) == 0);"}
    found: Game.sol lines 1951-1951: require(oraclize_randomDS_proofVerify__returnCode(myId, result, proof) == 0);
- [ok] tokgame: this game is the BonusToken's own gameAddress
    {"call": "0xc6d63303fa5613c4db63836bed55f8e52d264289", "fn": "gameAddress()(address)", "is": "0x7409a88f44ac96cfae981f444d377b025002906a"}
    found: 0x7409a88f44ac96cfae981f444d377b025002906a
- [ok] isethlot: an ETH lottery round is open
    {"call": "0xc6d63303fa5613c4db63836bed55f8e52d264289", "fn": "isEthLottery()(bool)", "is": "true"}
    found: True
- [ok] lotstage: the open round is on its fifth stage
    {"call": "0x7409a88f44ac96cfae981f444d377b025002906a", "fn": "lotteryStage()(uint256)", "is": "4"}
    found: 4
- [ok] owner: the owner, also the beneficiar, at the block
    {"call": "0x7409a88f44ac96cfae981f444d377b025002906a", "fn": "owner()(address)", "is": "0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b"}
    found: 0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b
- [ok] ownercode: the owner is an account with no code
    {"code": "0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b", "is": "empty"}
    found: empty, 0 bytes
- [ok] getfundok: getFund of the whole balance succeeds when the owner calls it
    {"call": "0x7409a88f44ac96cfae981f444d377b025002906a", "data": "0x52c8df6400000000000000000000000000000000000000000000000000042333027eede7", "from": "0x435eb95f11bc6f8c27bd9e21a8d50ee5a085643b", "is": "0x"}
    found: 0x
- [ok] bal: the contract holds 0.00116 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7409a88f44ac96cfae981f444d377b025002906a"], "is": "1164601899019751"}
    found: 1164601899019751
- [ok] benfund: the beneficiar's recorded fee fund, 70.7 ETH, exceeds the balance
    {"call": "0x7409a88f44ac96cfae981f444d377b025002906a", "fn": "beneficiarFund()(uint256)", "is": "70725719999999999995"}
    found: 70725719999999999995
- [ok] wp1: the smallest recorded owed prize, 0.635 ETH
    {"call": "0x7409a88f44ac96cfae981f444d377b025002906a", "fn": "waitingPrizes(address)(uint256)", "args": ["0x8edf84863b50a98b66b9af3cb3c3f17ffa91767b"], "is": "634857615502776792"}
    found: 634857615502776792
- [ok] refundrev: even the smallest owed prize cannot be drawn through refund() at the block's balance
    {"call": "0x7409a88f44ac96cfae981f444d377b025002906a", "data": "0x590e1ae3", "from": "0x8edf84863b50a98b66b9af3cb3c3f17ffa91767b", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] answered: a Provable callback to this game, sent by 0x00004242bda3c90e971ebc0a809d488f26e7af2e
    {"tx": "0x8bff8043188cca726df16a83730b671f6d3a9550ad4e3539bad57d63a5d0d753", "to": "0x7409a88f44ac96cfae981f444d377b025002906a", "ok": true}
    found: block 7,145,599, to 0x7409a88f44ac96cfae981f444d377b025002906a, succeeded
- [ok] unreg3: the sender that answered this game is not a registered callback address at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x00004242bda3c90e971ebc0a809d488f26e7af2e", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] n3a: that sender's transaction count at block 13,000,000
    {"nonce": "0x00004242bda3c90e971ebc0a809d488f26e7af2e", "is": 21660, "at": 13000000}
    found: 21660
- [ok] n3b: unchanged at the block: silent since block 13,000,000
    {"nonce": "0x00004242bda3c90e971ebc0a809d488f26e7af2e", "is": 21660}
    found: 21660
- [ok] n1a: the first known sender's count at block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] n1b: unchanged at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] n2a: the second known sender's count at block 14,000,000 (January 2022)
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
- [ok] n2b: unchanged at the block
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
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
