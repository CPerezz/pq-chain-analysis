# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
thirdweb Account admin key to rotate before its account takes real code

Contract: Account 0x7bc8f2b785d6fac6c96896b5a5209f1c0a6642c7 · project thirdweb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code)

Why this severity: Breaks only if the admin moves its account to real code; it can sign in another admin first.

What happens: This thirdweb Account wallet accepts user operations and admin changes signed by its one admin's ECDSA key. If that admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working. It holds no ETH and has run no user operation.

What the team can do: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts an admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.

# Sentences of What happens

- what-1: This thirdweb Account wallet accepts user operations and admin changes signed by its one admin's ECDSA key.  (checks: uo-recover, uo-admin, perm-recover, admins, admin-code)
- what-2: If that admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.  (checks: perm-set, eip, exec-direct)
- what-3: It holds no ETH and has run no user operation.  (checks: eth, eth-old, ep-nonce)

# Other parts and their checks

- evidence-1: checks uo-recover, uo-admin
- evidence-2: checks perm-recover, perm-set
- justification: checks uo-recover, perm-recover, perm-set, admins, admin-code
- action: checks perm-recover, perm-set, admins
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "thirdweb"}

# The author's checks, as run

- [ok] thirdweb: the verified source names thirdweb as its author
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "line": 4, "has": "/// @author thirdweb"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 4-4: /// @author thirdweb
- [ok] clone: the clone's code fixes its implementation to 0xf221...a346
    {"bytecode": "0x7bc8f2b785d6fac6c96896b5a5209f1c0a6642c7", "has": "363d3d373d3d3d363d73f22175c80c6e074c171811c59c6c0087e2a6a3465af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] uo-recover: a user operation's signer is recovered with ECDSA
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "lines": [214, 217], "has": "address signer = hash.recover(userOp.signature);"}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 214-217: bytes32 hash = userOpHash.toEthSignedMessageHash(); address signer = hash.recover(userOp.signature); if (!isValidSigner(
- [ok] uo-admin: a recovered signer that is a stored admin is accepted
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "lines": [92, 94], "has": "if (_accountPermissionsStorage().isAdmin[_signer]) {"}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 92-94: if (_accountPermissionsStorage().isAdmin[_signer]) { return true; }
- [ok] perm-recover: a permission request counts only if its recovered signer is an admin
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "lines": [145, 146], "has": "success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 145-146: signer = _recoverAddress(_encodeRequest(req), signature); success = !_accountPermissionsStorage().executed[req.uid] && i
- [ok] perm-set: setPermissionsForSigner adds or removes an admin once the signature check passes
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "lines": [65, 77], "has": "_setAdmin(targetSigner, _isAdmin);"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 65-77: (bool success, address signer) = verifySignerPermissionRequest(_req, _signature); require(success, "!sig"); _accountPerm
- [ok] exec-direct: execute accepts the EntryPoint or a direct call from an admin
    {"source": "0xf22175c80c6e074c171811c59c6c0087e2a6a346", "file": "contracts/prebuilts/account/non-upgradeable/Account.sol", "line": 46, "has": "require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), \"Account: not admin or EntryPoint.\");"}
    found: contracts/prebuilts/account/non-upgradeable/Account.sol lines 46-46: require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");
- [ok] admins: the wallet has one admin
    {"call": "0x7bc8f2b785d6fac6c96896b5a5209f1c0a6642c7", "fn": "getAllAdmins()(address[])", "is": ["0x4f7bf173f5af6cfa3657c11827fb9e3c48728776"]}
    found: ('0x4f7bf173f5af6cfa3657c11827fb9e3c48728776',)
- [ok] admin-code: the admin is a plain address
    {"code": "0x4f7bf173f5af6cfa3657c11827fb9e3c48728776", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the wallet holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7bc8f2b785d6fac6c96896b5a5209f1c0a6642c7"], "is": "0"}
    found: 0
- [ok] eth-old: it held no ETH at an earlier block either
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7bc8f2b785d6fac6c96896b5a5209f1c0a6642c7"], "at": 20000000, "is": "0"}
    found: 0
- [ok] ep-nonce: the EntryPoint has run no user operation of this wallet on key 0
    {"call": "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789", "fn": "getNonce(address,uint192)(uint256)", "args": ["0x7bc8f2b785d6fac6c96896b5a5209f1c0a6642c7", "0"], "is": "0"}
    found: 0
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
