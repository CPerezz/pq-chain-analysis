# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig owners must be replaced before their accounts take real code

Contract: MultiSigWallet 0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code)

Why this severity: Breaks only if owners move their accounts to real code; two owners can replace an owner first.

What happens: This 2-of-3 multisig moves funds only through execute, which counts ECDSA signatures from its three owner keys. An owner whose account takes real code no longer counts; an EIP-7702 delegation keeps working. If two owners move unprepared, nothing can leave the wallet. It holds no ETH.

What the team can do: Replace an owner through execute with removeOwner and addOwner before that owner's account takes real code.

Evidence:
- [execute](https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code) recovers each signature with ECDSA and counts it only if the address is a stored owner.
- [addOwner and removeOwner](https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code) can only be called by the wallet itself, through execute with two owners' signatures.

# Sentences of What happens

- what-1: This 2-of-3 multisig moves funds only through execute, which counts ECDSA signatures from its three owner keys.  (checks: recover, owner-check, threshold, count, o1, o2, o3)
- what-2: An owner whose account takes real code no longer counts; an EIP-7702 delegation keeps working.  (checks: recover, owner-check)
- what-3: If two owners move unprepared, nothing can leave the wallet. It holds no ETH.  (checks: onlywallet, threshold, eth)

# Other parts and their checks

- evidence-1: checks recover, owner-check
- evidence-2: checks add, remove, onlywallet, threshold
- justification: checks recover, owner-check, add, remove, threshold
- action: checks add, remove, onlywallet
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] recover: each signature is recovered with ECDSA
    {"source": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "file": "MultiSigWallet.sol", "line": 73, "has": "address recovered = ecrecover("}
    found: MultiSigWallet.sol lines 73-73: address recovered = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32",txHash)), v, r, s);
- [ok] owner-check: a signature counts only when the recovered address is a stored owner, and the call runs at the threshold
    {"source": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "file": "MultiSigWallet.sol", "lines": [76, 79], "has": "if(isOwner[recovered]) {"}
    found: MultiSigWallet.sol lines 76-79: if(isOwner[recovered]) { valid += 1; if(valid >= threshold) { require(_to.call.value(_value)(_data), "MSW: External call
- [ok] add: addOwner adds an owner, callable only by the wallet
    {"source": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "file": "MultiSigWallet.sol", "line": 94, "has": "function addOwner(address _owner) public onlyWallet {"}
    found: MultiSigWallet.sol lines 94-94: function addOwner(address _owner) public onlyWallet {
- [ok] remove: removeOwner removes an owner, callable only by the wallet
    {"source": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "file": "MultiSigWallet.sol", "line": 107, "has": "function removeOwner(address _owner) public onlyWallet {"}
    found: MultiSigWallet.sol lines 107-107: function removeOwner(address _owner) public onlyWallet {
- [ok] onlywallet: owner changes run only when the wallet calls itself, through execute
    {"source": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "file": "MultiSigWallet.sol", "line": 32, "has": "require(msg.sender == address(this)"}
    found: MultiSigWallet.sol lines 32-32: require(msg.sender == address(this), "MSW: Calling account is not wallet");
- [ok] threshold: two owner signatures are needed
    {"call": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "fn": "threshold()(uint256)", "is": "2"}
    found: 2
- [ok] count: the wallet has three owners
    {"call": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "fn": "ownersCount()(uint256)", "is": "3"}
    found: 3
- [ok] o1: 0x1c38...d25d is an owner
    {"call": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "fn": "isOwner(address)(bool)", "args": ["0x1c385bbb6bd2edb66fb5b752532b3e9ef705d25d"], "is": "true"}
    found: True
- [ok] o2: 0x36b3...b916 is an owner
    {"call": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "fn": "isOwner(address)(bool)", "args": ["0x36b300079b70822dfcd73911fc7d932f45cfb916"], "is": "true"}
    found: True
- [ok] o3: 0x4a80...ff24 is an owner
    {"call": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "fn": "isOwner(address)(bool)", "args": ["0x4a804ddb1a75de64d0101d8c53f75cdcf654ff24"], "is": "true"}
    found: True
- [ok] added: the constructor added three owners at deployment
    {"logs": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "topic": "0x994a936646fe87ffe4f1e469d3d6aa417d6b855598397f323de5b449f765f0c3", "from": 7087710, "to": 7087710, "count": 3}
    found: 3 logs in blocks 7,087,710 to 7,087,710, the last in block 7,087,710
- [ok] c1: owner 0x1c38...d25d has no code
    {"code": "0x1c385bbb6bd2edb66fb5b752532b3e9ef705d25d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 0x36b3...b916 has no code
    {"code": "0x36b300079b70822dfcd73911fc7d932f45cfb916", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: owner 0x4a80...ff24 has no code
    {"code": "0x4a804ddb1a75de64d0101d8c53f75cdcf654ff24", "is": "empty"}
    found: empty, 0 bytes
- [ok] wnonce: the wallet has executed nine calls
    {"call": "0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78", "fn": "nonce()(uint256)", "is": "9"}
    found: 9
- [ok] eth: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78"], "is": "0"}
    found: 0
