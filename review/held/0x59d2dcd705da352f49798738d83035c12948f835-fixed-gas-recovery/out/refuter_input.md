# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
A dice and lottery game's fixed 3,000-gas recovery stops every draw for good

Contract: Game 0x59d2dcd705da352f49798738d83035c12948f835
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $4, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code)

Why this severity: The gas is a literal in code, with no proxy and no setter; no live path restores the proof check itself.

What happens: A bet or lottery round here settles only once a 3,000-gas ecrecover checks Provable's randomDS proof; EIP-8151 breaks that, though the owner can still pull the ETH out. Provable's senders are unregistered, silent since 2022; a third answered here, also unregistered; the admin can re-register one.

What the team can do: Call getFund to refund the 0.002 ETH; deploy new games on code that gives the signature check all gas.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code#L1230) calls address 1 with a constant 3,000 gas.
- [getFund](https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code#L1921) lets the owner transfer any amount out, no proof involved.

# Sentences of What happens

- what-1: A bet or lottery round here settles only once a 3,000-gas ecrecover checks Provable's randomDS proof; EIP-8151 breaks that, though the owner can still pull the ETH out.  (checks: gascall, callback, getfund)
- what-2: Provable's senders are unregistered, silent since 2022; a third answered here, also unregistered; the admin can re-register one.  (checks: answered, unreg3, nonce3a, nonce3b, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gascall
- evidence-2: checks getfund, ownercode
- justification: checks gascall, ownercode
- action: checks getfund, bal
- whose (operator): checks bal, owner
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] gascall: safer_ecrecover forwards a constant 3,000 gas to the ecrecover precompile
    {"source": "0x59d2dcd705da352f49798738d83035c12948f835", "file": "Game.sol", "line": 1230, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: Game.sol lines 1230-1230: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] callback: the Provable callback checks the randomDS proof before settling a bet
    {"source": "0x59d2dcd705da352f49798738d83035c12948f835", "file": "Game.sol", "lines": [1932, 1939], "has": "function __callback(bytes32 myId, string result, bytes proof) public {"}
    found: Game.sol lines 1932-1939: function __callback(bytes32 myId, string result, bytes proof) public { require((msg.sender == oraclize_cbAddress()), 'Se
- [ok] getfund: the owner can transfer any amount of ETH out directly, with no proof check
    {"source": "0x59d2dcd705da352f49798738d83035c12948f835", "file": "Game.sol", "lines": [1921, 1923], "has": "function getFund(uint weiAmount) external onlyOwner {"}
    found: Game.sol lines 1921-1923: function getFund(uint weiAmount) external onlyOwner { msg.sender.transfer(weiAmount); }
- [ok] owner: the owner at the block
    {"call": "0x59d2dcd705da352f49798738d83035c12948f835", "fn": "owner()(address)", "is": "0x81c83721d1e95b10adfd373ab241d995871f4eed"}
    found: 0x81c83721d1e95b10adfd373ab241d995871f4eed
- [ok] ownercode: the owner is a live account with no code
    {"code": "0x81c83721d1e95b10adfd373ab241d995871f4eed", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the contract holds 0.002 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x59d2dcd705da352f49798738d83035c12948f835"], "is": "2000000000000000"}
    found: 2000000000000000
- [ok] answered: this game's recorded Provable callback was sent by 0x00004242712d0fa9e44533f7c836b2024bcb69ab
    {"tx": "0xfc328be4a3ea4f30c0da85d44971d75f0add726665d8ed124803c50cf6712b3d", "to": "0x59d2dcd705da352f49798738d83035c12948f835", "ok": true}
    found: block 7,249,189, to 0x59d2dcd705da352f49798738d83035c12948f835, succeeded
- [ok] unreg3: the sender that answered this game's callbacks is not a registered callback address at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x00004242712d0fa9e44533f7c836b2024bcb69ab", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] nonce3a: that sender's transaction count at block 13,000,000
    {"nonce": "0x00004242712d0fa9e44533f7c836b2024bcb69ab", "is": 22237, "at": 13000000}
    found: 22237
- [ok] nonce3b: unchanged at the block: silent since block 13,000,000
    {"nonce": "0x00004242712d0fa9e44533f7c836b2024bcb69ab", "is": 22237}
    found: 22237
- [ok] connadmin: the connector's admin is 0xa35f...61cb
    {"storage": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "slot": "0x3", "is": "0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb"}
    found: 0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb
- [ok] admincode: the admin is a live account with no code, which can still register a callback sender
    {"code": "0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] addcb: the connector has addCbAddress, the admin's way to register a callback sender
    {"selector": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "addCbAddress(address,bytes1)"}
    found: 0x627fd3bb present
