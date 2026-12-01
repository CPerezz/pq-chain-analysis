# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
A dice game's fixed 3,000-gas recovery turns every bet into a refund for good

Contract: Game 0x47ff79b11cb1470329567360a9e065587d956ba3
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $3, users' and the operator's
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code)

Why this severity: A literal 3,000-gas call, no proxy, no setter: nothing live restores the proof check.

What happens: Bets settle when a 3,000-gas ecrecover checks Provable's proof; under EIP-8151 it fails, so every bet only refunds its stake. Its sender 0x00004242712d…69ab, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.

What the team can do: Call getFund to pay out and settle owed prizes; give the signature check all gas in new games.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code#L1230) calls address 1 with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code#L1941) pays the stake back when the proof check fails, instead of drawing.

# Sentences of What happens

- what-1: Bets settle when a 3,000-gas ecrecover checks Provable's proof; under EIP-8151 it fails, so every bet only refunds its stake.  (checks: gascall, code2, refundbranch)
- what-2: Its sender 0x00004242712d…69ab, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.  (checks: answered, unreg3, n3a, n3b, n1a, n1b, n2a, n2b, unreg, s2unreg, resolver, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gascall
- evidence-2: checks refundbranch, code2
- justification: checks gascall, callback, lotproof
- action: checks getfundok, owner, wp1
- whose (mixed): checks bal, wp1, benfund, owner
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] gascall: safer_ecrecover forwards a constant 3,000 gas to the ecrecover precompile
    {"source": "0x47ff79b11cb1470329567360a9e065587d956ba3", "file": "Game.sol", "line": 1230, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: Game.sol lines 1230-1230: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] code2: a failed proof returns code 2, it does not revert
    {"source": "0x47ff79b11cb1470329567360a9e065587d956ba3", "file": "Game.sol", "line": 1126, "has": "if (proofVerified == false) return 2;"}
    found: Game.sol lines 1126-1126: if (proofVerified == false) return 2;
- [ok] callback: only the Provable callback sender settles bets
    {"source": "0x47ff79b11cb1470329567360a9e065587d956ba3", "file": "Game.sol", "lines": [1934, 1935], "has": "require((msg.sender == oraclize_cbAddress()), 'Sender must be Oraclize');"}
    found: Game.sol lines 1934-1935: function __callback(bytes32 myId, string result, bytes proof) public { require((msg.sender == oraclize_cbAddress()), 'Se
- [ok] refundbranch: when the proof check fails the callback pays the bet's amount back and draws nothing
    {"source": "0x47ff79b11cb1470329567360a9e065587d956ba3", "file": "Game.sol", "lines": [1941, 1942], "has": "sendWin(query.gamer, query.amount);"}
    found: Game.sol lines 1941-1942: if (oraclize_randomDS_proofVerify__returnCode(myId, result, proof) != 0) { sendWin(query.gamer, query.amount);
- [ok] lotproof: the lottery branch requires the proof to pass
    {"source": "0x47ff79b11cb1470329567360a9e065587d956ba3", "file": "Game.sol", "line": 1968, "has": "require(oraclize_randomDS_proofVerify__returnCode(myId, result, proof) == 0);"}
    found: Game.sol lines 1968-1968: require(oraclize_randomDS_proofVerify__returnCode(myId, result, proof) == 0);
- [ok] tokgame: the BonusToken's game is another address, so this game cannot start a lottery
    {"call": "0x31c643c416368c988f2b8894684e419e260b174a", "fn": "gameAddress()(address)", "is": "0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975"}
    found: 0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975
- [ok] isethlot: no ETH lottery round is running
    {"call": "0x31c643c416368c988f2b8894684e419e260b174a", "fn": "isEthLottery()(bool)", "is": "false"}
    found: False
- [ok] owner: the owner, also the beneficiar, at the block
    {"call": "0x47ff79b11cb1470329567360a9e065587d956ba3", "fn": "owner()(address)", "is": "0x81c83721d1e95b10adfd373ab241d995871f4eed"}
    found: 0x81c83721d1e95b10adfd373ab241d995871f4eed
- [ok] ownercode: the owner is an account with no code
    {"code": "0x81c83721d1e95b10adfd373ab241d995871f4eed", "is": "empty"}
    found: empty, 0 bytes
- [ok] getfundok: getFund of the whole balance succeeds when the owner calls it
    {"call": "0x47ff79b11cb1470329567360a9e065587d956ba3", "data": "0x52c8df6400000000000000000000000000000000000000000000000000069f3081bef35d", "from": "0x81c83721d1e95b10adfd373ab241d995871f4eed", "is": "0x"}
    found: 0x
- [ok] bal: the contract holds 0.00186 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x47ff79b11cb1470329567360a9e065587d956ba3"], "is": "1863880544285533"}
    found: 1863880544285533
- [ok] benfund: the beneficiar's recorded fee fund, 176.9 ETH, exceeds the balance
    {"call": "0x47ff79b11cb1470329567360a9e065587d956ba3", "fn": "beneficiarFund()(uint256)", "is": "176935039999999999715"}
    found: 176935039999999999715
- [ok] wp1: a player is owed 117.4 ETH of unpaid prize
    {"call": "0x47ff79b11cb1470329567360a9e065587d956ba3", "fn": "waitingPrizes(address)(uint256)", "args": ["0x4c0b0d9486e32c26b572024657097527772364ac"], "is": "117400000000000000000"}
    found: 117400000000000000000
- [ok] refundrev: even the smallest owed prize (0.048 ETH) cannot be drawn through refund() at the block's balance
    {"call": "0x47ff79b11cb1470329567360a9e065587d956ba3", "data": "0x590e1ae3", "from": "0xf968be8faff044680e3db038d98638ae796ac51a", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] answered: a Provable callback to this game, sent by 0x00004242712d0fa9e44533f7c836b2024bcb69ab
    {"tx": "0xbb10a4de78e64b294650be6c7c99ff13a267b18e31981634bacbc6d31104cc17", "to": "0x47ff79b11cb1470329567360a9e065587d956ba3", "ok": true}
    found: block 7,252,793, to 0x47ff79b11cb1470329567360a9e065587d956ba3, succeeded
- [ok] unreg3: the sender that answered this game is not a registered callback address at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x00004242712d0fa9e44533f7c836b2024bcb69ab", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] n3a: that sender's transaction count at block 13,000,000
    {"nonce": "0x00004242712d0fa9e44533f7c836b2024bcb69ab", "is": 22237, "at": 13000000}
    found: 22237
- [ok] n3b: unchanged at the block: silent since block 13,000,000
    {"nonce": "0x00004242712d0fa9e44533f7c836b2024bcb69ab", "is": 22237}
    found: 22237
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
