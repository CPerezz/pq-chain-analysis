# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo-style wallet locks its USDT only once all three signers take real code

Contract: WalletSimple 0xc12f0a46369d29b9514375dbedc96d174030323e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x944fef03af368414f29dc31a72061b8d64f568d2#code)

Why this severity: Breaks only once signers move to real code; a signer with code still calls, so funds lock only when all three do.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 1 USDT locks only once all three signers have real code.

What the team can do: Have two signers move the USDT to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x944fef03af368414f29dc31a72061b8d64f568d2#code) requires a signer as caller, recovers a second signer with ecrecover and requires it to differ from the caller.
- [The setup](https://etherscan.io/tx/0x2147bbe7aa69de822f4c95cc7c02f20445768d692fbe05d60c58e342d1d7c263) stored three signers; none holds code at the block.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: onlysigner, sendms, sendtok, ecdsa, issigner, notself, init3, initonce, setup)
- what-2: A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working.  (checks: onlysigner, ecdsa)
- what-3: Its 1 USDT locks only once all three signers have real code.  (checks: usdt, onlysigner, notself, init3)

# Other parts and their checks

- evidence-1: checks onlysigner, ecdsa, issigner, notself
- evidence-2: checks setup, sg0, sg1, sg2, c0, c1, c2
- justification: checks onlysigner, ecdsa, issigner, notself, init3
- action: checks setup, sg0, sg1, sg2, initonce, init3, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] onlysigner: the caller must be a signer
    {"source": "0x944fef03af368414f29dc31a72061b8d64f568d2", "file": "contracts/WalletSimple.sol", "line": 129, "has": "require(signers[msg.sender], 'Non-signer in onlySigner method');"}
    found: contracts/WalletSimple.sol lines 129-129: require(signers[msg.sender], 'Non-signer in onlySigner method');
- [ok] sendms: sendMultiSig is signer-only
    {"source": "0x944fef03af368414f29dc31a72061b8d64f568d2", "file": "contracts/WalletSimple.sol", "lines": [173, 180], "has": ") external onlySigner {"}
    found: contracts/WalletSimple.sol lines 173-180: function sendMultiSig( address toAddress, uint256 value, bytes calldata data, uint256 expireTime, uint256 sequenceId, by
- [ok] sendtok: sendMultiSigToken checks the second signature the same way
    {"source": "0x944fef03af368414f29dc31a72061b8d64f568d2", "file": "contracts/WalletSimple.sol", "lines": [291, 317], "has": "verifyMultiSig(toAddress, operationHash, signature, expireTime, sequenceId);"}
    found: contracts/WalletSimple.sol lines 291-317: function sendMultiSigToken( address toAddress, uint256 value, address tokenContractAddress, uint256 expireTime, uint256 
- [ok] ecdsa: the second signer is recovered with ecrecover
    {"source": "0x944fef03af368414f29dc31a72061b8d64f568d2", "file": "contracts/WalletSimple.sol", "line": 531, "has": "return ecrecover(operationHash, v, r, s);"}
    found: contracts/WalletSimple.sol lines 531-531: return ecrecover(operationHash, v, r, s);
- [ok] issigner: the recovered address must be a signer
    {"source": "0x944fef03af368414f29dc31a72061b8d64f568d2", "file": "contracts/WalletSimple.sol", "line": 434, "has": "require(signers[otherSigner], 'Invalid signer');"}
    found: contracts/WalletSimple.sol lines 434-434: require(signers[otherSigner], 'Invalid signer');
- [ok] notself: the recovered signer must differ from the caller
    {"source": "0x944fef03af368414f29dc31a72061b8d64f568d2", "file": "contracts/WalletSimple.sol", "line": 436, "has": "require(otherSigner != msg.sender, 'Signers cannot be equal');"}
    found: contracts/WalletSimple.sol lines 436-436: require(otherSigner != msg.sender, 'Signers cannot be equal');
- [ok] init3: init stores exactly three signers
    {"source": "0x944fef03af368414f29dc31a72061b8d64f568d2", "file": "contracts/WalletSimple.sol", "lines": [78, 84], "has": "require(allowedSigners.length == 3, 'Invalid number of signers');"}
    found: contracts/WalletSimple.sol lines 78-84: function init(address[] calldata allowedSigners) external onlyUninitialized { require(allowedSigners.length == 3, 'Inval
- [ok] initonce: init has run and cannot run again
    {"call": "0xc12f0a46369d29b9514375dbedc96d174030323e", "fn": "initialized()(bool)", "is": true}
    found: True
- [ok] setup: the factory call that created and set up this wallet succeeded
    {"tx": "0x2147bbe7aa69de822f4c95cc7c02f20445768d692fbe05d60c58e342d1d7c263", "to": "0x809ee567e413543af1caebcdb247f6a67eafc8dd", "ok": true}
    found: block 22,481,381, to 0x809ee567e413543af1caebcdb247f6a67eafc8dd, succeeded
- [ok] sg0: first stored signer
    {"call": "0xc12f0a46369d29b9514375dbedc96d174030323e", "fn": "signers(address)(bool)", "args": ["0x6add7d2c06f0ec96b46c98c639105a3b6dd0b482"], "is": true}
    found: True
- [ok] sg1: second stored signer
    {"call": "0xc12f0a46369d29b9514375dbedc96d174030323e", "fn": "signers(address)(bool)", "args": ["0x4205c3490e177bc2c1aaaa77ba285eea878b7d7e"], "is": true}
    found: True
- [ok] sg2: third stored signer
    {"call": "0xc12f0a46369d29b9514375dbedc96d174030323e", "fn": "signers(address)(bool)", "args": ["0x1805949fa705053dc2ae09d31c5b32ddd66742d6"], "is": true}
    found: True
- [ok] c0: first signer has no code
    {"code": "0x6add7d2c06f0ec96b46c98c639105a3b6dd0b482", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: second signer has no code
    {"code": "0x4205c3490e177bc2c1aaaa77ba285eea878b7d7e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: third signer has no code
    {"code": "0x1805949fa705053dc2ae09d31c5b32ddd66742d6", "is": "empty"}
    found: empty, 0 bytes
- [ok] usdt: the wallet holds 1 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xc12f0a46369d29b9514375dbedc96d174030323e"], "is": 1000000}
    found: 1000000
