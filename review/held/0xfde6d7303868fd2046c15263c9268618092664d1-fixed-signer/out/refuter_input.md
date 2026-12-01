# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ambire account keys that take real code lose signing but keep direct calls

Contract: AmbireAccount 0xfde6d7303868fd2046c15263c9268618092664d1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $604,303, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code)

Why this severity: Breaks only for a key that moves its own account to real code; it still acts by direct call.

What happens: This Ambire account runs calls signed with ECDSA by any key it has privileged. A key whose account takes real code stops signing; an EIP-7702 delegation keeps working. That key can still call executeBySender directly, and the account can grant other keys; nothing locks.

What the team can do: Before a key of this account moves to real code, act through executeBySender from it, or grant another key first.

Evidence:
- [execute](https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code) recovers the signer and requires a privilege; executeBySender needs only a privileged caller.

# Sentences of What happens

- what-1: This Ambire account runs calls signed with ECDSA by any key it has privileged.  (checks: recover, ecdsa)
- what-2: A key whose account takes real code stops signing; an EIP-7702 delegation keeps working.  (checks: recover, ecdsa)
- what-3: That key can still call executeBySender directly, and the account can grant other keys; nothing locks.  (checks: by-sender, set-priv)

# Other parts and their checks

- evidence-1: checks recover, by-sender
- justification: checks recover, by-sender
- action: checks by-sender, set-priv
- whose (users): checks priv-key, balance
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: execute recovers the signer and requires it to hold a privilege
    {"source": "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828", "file": "src/AmbireAccount.sol", "lines": [159, 165], "has": "require(privileges[signerKey] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');"}
    found: src/AmbireAccount.sol lines 159-165: } else { signerKey = SignatureValidator.recoverAddr( keccak256(abi.encode(address(this), block.chainid, currentNonce, ca
- [ok] ecdsa: standard signatures are recovered with ecrecover
    {"source": "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828", "file": "src/libs/SignatureValidator.sol", "line": 103, "has": "signerKey = ecrecover(hash, v, r, s);"}
    found: src/libs/SignatureValidator.sol lines 103-103: signerKey = ecrecover(hash, v, r, s);
- [ok] by-sender: a privileged key can execute by calling directly, with no signature
    {"source": "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828", "file": "src/AmbireAccount.sol", "lines": [187, 189], "has": "require(privileges[msg.sender] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');"}
    found: src/AmbireAccount.sol lines 187-189: function executeBySender(Transaction[] calldata calls) external payable { require(privileges[msg.sender] != bytes32(0), 
- [ok] set-priv: the account can change its keys' privileges by a self-call
    {"source": "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828", "file": "src/AmbireAccount.sol", "lines": [101, 104], "has": "privileges[addr] = priv;"}
    found: src/AmbireAccount.sol lines 101-104: function setAddrPrivilege(address addr, bytes32 priv) external payable { require(msg.sender == address(this), 'ONLY_ACCO
- [ok] clone: the address is a contract (a clone of the AmbireAccount code)
    {"code": "0xfde6d7303868fd2046c15263c9268618092664d1", "is": "contract"}
    found: contract, 45 bytes
- [ok] priv-key: key 0x62ebaa4d holds a privilege on this account
    {"call": "0xfde6d7303868fd2046c15263c9268618092664d1", "fn": "privileges(address)(bytes32)", "args": ["0x62ebaa4dcbebad5b74d55193cbdd16902fa06148"], "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] key-code: that key has no code at the block
    {"code": "0x62ebaa4dcbebad5b74d55193cbdd16902fa06148", "is": "empty"}
    found: empty, 0 bytes
- [ok] balance: the account holds about 215.7 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xfde6d7303868fd2046c15263c9268618092664d1"], "is": "215666779206073995422"}
    found: 215666779206073995422
