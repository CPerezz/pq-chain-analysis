# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
thirdweb Account admin key to rotate before its account takes real code

Contract: Account 0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a · project thirdweb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code)

Why this severity: Breaks only if the admin moves its account to real code; it can sign in another admin first.

What happens: This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature. The admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

What the team can do: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a) holds 0.0007 ETH; its balance was 0.00073 ETH at block 24,000,000 and 0.00019 ETH at block 25,000,000, so it has moved.

# Sentences of What happens

- what-1: This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature.  (checks: thirdweb, uo-recover, uo-admin, perm-recover, perm-set, admins)
- what-2: The admin, a plain address, can also call execute directly.  (checks: exec-direct, exec-admin, admin-code)
- what-3: If the admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.  (checks: admin-code, perm-recover, perm-set, eip)

# Other parts and their checks

- evidence-1: checks uo-recover, uo-admin
- evidence-2: checks perm-recover, perm-set
- evidence-3: checks eth, eth-24m, eth-25m
- justification: checks uo-recover, perm-recover, perm-set, admins, admin-code
- action: checks perm-recover, perm-set, admins, admin-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "thirdweb"}

# The author's checks, as run

- [ok] thirdweb: the verified source names thirdweb as its author
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "line": 4, "has": "/// @author thirdweb"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 4-4: /// @author thirdweb
- [ok] uo-recover: a user operation's signer is recovered with ECDSA and must pass isValidSigner
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "has": "address signer = hash.recover(userOp.signature);", "lines": [214, 217]}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 214-217: bytes32 hash = userOpHash.toEthSignedMessageHash(); address signer = hash.recover(userOp.signature); if (!isValidSigner(
- [ok] uo-admin: a recovered signer that is a stored admin is accepted
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "has": "if (_accountPermissionsStorage().isAdmin[_signer]) {", "lines": [92, 94]}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 92-94: if (_accountPermissionsStorage().isAdmin[_signer]) { return true; }
- [ok] perm-recover: a permission request counts only if its recovered signer is an admin
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "has": "success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);", "lines": [145, 146]}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 145-146: signer = _recoverAddress(_encodeRequest(req), signature); success = !_accountPermissionsStorage().executed[req.uid] && i
- [ok] perm-set: setPermissionsForSigner adds or removes an admin once the signature check passes
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "has": "_setAdmin(targetSigner, _isAdmin);", "lines": [65, 77]}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 65-77: (bool success, address signer) = verifySignerPermissionRequest(_req, _signature); require(success, "!sig"); _accountPerm
- [ok] exec-direct: execute and executeBatch accept the EntryPoint or a direct call from an admin
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/prebuilts/account/non-upgradeable/Account.sol", "has": "require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), \"Account: not admin or EntryPoint.\");", "line": 46}
    found: contracts/prebuilts/account/non-upgradeable/Account.sol lines 46-46: require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");
- [ok] exec-admin: the admin can call execute directly and move the wallet's ETH
    {"call": "0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a", "data": "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000", "from": "0x1f87c3907dfdbf3f1947c7f7acffa5f69ae7a912", "is": "0x"}
    found: 0x
- [ok] admins: the wallet has one admin
    {"call": "0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a", "fn": "getAllAdmins()(address[])", "is": ["0x1f87c3907dfdbf3f1947c7f7acffa5f69ae7a912"]}
    found: ('0x1f87c3907dfdbf3f1947c7f7acffa5f69ae7a912',)
- [ok] admin-code: the admin is a plain address
    {"code": "0x1f87c3907dfdbf3f1947c7f7acffa5f69ae7a912", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the wallet holds 0.0007 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a"], "is": "706984152890888"}
    found: 706984152890888
- [ok] eth-24m: its balance at block 24,000,000
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a"], "at": 24000000, "is": "731673776688831"}
    found: 731673776688831
- [ok] eth-25m: its balance at block 25,000,000
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a"], "at": 25000000, "is": "189173385128189"}
    found: 189173385128189
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
