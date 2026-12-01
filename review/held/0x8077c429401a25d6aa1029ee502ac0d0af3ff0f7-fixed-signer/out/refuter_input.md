# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vault owner loses its signed handover once it takes real code

Contract: HolderOptimized 0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5,414, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7#code)

Why this severity: Breaks only if the owner moves its own account to real code; its withdrawals and rescue stay direct calls.

What happens: This time-lock vault holds 3 ETH for one owner and changes owner only by setNewOwner, which needs the owner's ECDSA signature and a password. Once the owner's account takes real code, the handover is lost; withdrawing after the lock or rescuing with the password still works by direct call.

What the team can do: Hand the vault over with setNewOwner before moving the owner account to real code, if a handover is ever wanted.

Evidence:
- [setNewOwner](https://etherscan.io/address/0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7#code) recovers the signature with ECDSA and requires it to be the current owner.

# Sentences of What happens

- what-1: This time-lock vault holds 3 ETH for one owner and changes owner only by setNewOwner, which needs the owner's ECDSA signature and a password.  (checks: bal, owner, recover, cmp, xfer)
- what-2: Once the owner's account takes real code, the handover is lost; withdrawing after the lock or rescuing with the password still works by direct call.  (checks: cmp, wdeth, rescue, hold)

# Other parts and their checks

- evidence-1: checks recover, cmp
- justification: checks recover, cmp, wdeth, rescue, ownercode
- action: checks recover, cmp, owner
- whose (users): checks owner, bal, wdeth
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: setNewOwner recovers the signature with ECDSA
    {"source": "0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7", "file": "HolderOptimized.sol", "line": 370, "has": "address signer = ECDSA.recover(digest, signature);"}
    found: HolderOptimized.sol lines 370-370: address signer = ECDSA.recover(digest, signature);
- [ok] cmp: the signer must be the current owner
    {"source": "0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7", "file": "HolderOptimized.sol", "line": 371, "has": "require(signer == owner(), \"OTP: invalid signature\");"}
    found: HolderOptimized.sol lines 371-371: require(signer == owner(), "OTP: invalid signature");
- [ok] xfer: setNewOwner then transfers ownership
    {"source": "0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7", "file": "HolderOptimized.sol", "line": 374, "has": "_transferOwnership(newOwner);"}
    found: HolderOptimized.sol lines 374-374: _transferOwnership(newOwner);
- [ok] wdeth: the owner withdraws all ETH by direct call after holdTime
    {"source": "0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7", "file": "HolderOptimized.sol", "lines": [421, 425], "has": "(bool ok,) = payable(owner()).call{value: address(this).balance}(\"\");"}
    found: HolderOptimized.sol lines 421-425: function withdrawETH() external onlyOwner { require(block.timestamp > holdTime, "EARLY"); (bool ok,) = payable(owner()).
- [ok] rescue: the owner rescues ETH at any time with the rescue password
    {"source": "0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7", "file": "HolderOptimized.sol", "lines": [438, 442], "has": "require(keccak256(abi.encodePacked(_password)) == rescuePasswordHash, \"WRONG PASS\");"}
    found: HolderOptimized.sol lines 438-442: function rescueETH(string calldata _password) external onlyOwner { require(keccak256(abi.encodePacked(_password)) == res
- [ok] owner: the owner at the block
    {"call": "0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7", "fn": "owner()(address)", "is": "0x2035d330eec1ccfa06337bbaac43df084165b89b"}
    found: 0x2035d330eec1ccfa06337bbaac43df084165b89b
- [ok] ownercode: the owner has no code at the block
    {"code": "0x2035d330eec1ccfa06337bbaac43df084165b89b", "is": "empty"}
    found: empty, 0 bytes
- [ok] hold: the lock ends at timestamp 1,806,235,175
    {"call": "0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7", "fn": "holdTime()(uint256)", "is": 1806235175}
    found: 1806235175
- [ok] bal: the vault holds 3 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8077c429401a25d6aa1029ee502ac0d0af3ff0f7"], "is": "3000000000000000000"}
    found: 3000000000000000000
