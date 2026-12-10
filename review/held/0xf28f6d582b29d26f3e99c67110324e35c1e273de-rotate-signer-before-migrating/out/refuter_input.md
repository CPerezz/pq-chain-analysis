# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
thirdweb Account admin key to rotate before its account takes real code

Contract: Account 0xf28f6d582b29d26f3e99c67110324e35c1e273de · project thirdweb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8,375, whose funds not established (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code)

Why this severity: Breaks only if the admin moves its account to real code; it can sign in another admin first.

What happens: This thirdweb Account wallet takes user operations and admin changes on an admin's ECDSA signature; its one admin can also call execute directly. If that admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

What the team can do: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins only on a request whose ECDSA signer is an admin.
- The wallet holds 0.031 ETH [at the block](https://etherscan.io/address/0xf28f6d582b29d26f3e99c67110324e35c1e273de).

# Sentences of What happens

- what-1: This thirdweb Account wallet takes user operations and admin changes on an admin's ECDSA signature; its one admin can also call execute directly.  (checks: uo-recover, uo-admin, perm-recover, perm-set, admins, exec-direct, exec-admin)
- what-2: If that admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.  (checks: admin-code, perm-recover, eip)

# Other parts and their checks

- evidence-1: checks uo-recover, uo-admin
- evidence-2: checks perm-recover, perm-set
- evidence-3: checks eth
- justification: checks admins, admin-code, perm-recover, perm-set
- action: checks perm-recover, perm-set, admins, admin-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "thirdweb", "upgradeable": "no"}

# The author's checks, as run

- [ok] thirdweb: the verified source names thirdweb as its author
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "line": 4, "has": "/// @author thirdweb"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 4-4: /// @author thirdweb
- [ok] clone: the address holds 45 bytes of code, an EIP-1167 clone's size
    {"code": "0xf28f6d582b29d26f3e99c67110324e35c1e273de", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] clone-target: the clone's code fixes its implementation, with no way to change it
    {"bytecode": "0xf28f6d582b29d26f3e99c67110324e35c1e273de", "has": "363d3d373d3d3d363d7305de8ecffcdf28304bfe8f1bb418fbfe6da3fe675af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] uo-recover: a user operation's signer is recovered with ECDSA and must pass isValidSigner
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "lines": [215, 217], "has": "address signer = hash.recover(userOp.signature);"}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 215-217: address signer = hash.recover(userOp.signature); if (!isValidSigner(signer, userOp)) return SIG_VALIDATION_FAILED;
- [ok] uo-admin: a recovered signer that is a stored admin is accepted
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "lines": [92, 94], "has": "if (_accountPermissionsStorage().isAdmin[_signer]) {"}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 92-94: if (_accountPermissionsStorage().isAdmin[_signer]) { return true; }
- [ok] perm-recover: a permission request counts only if its recovered signer is an admin
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "lines": [145, 146], "has": "success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 145-146: signer = _recoverAddress(_encodeRequest(req), signature); success = !_accountPermissionsStorage().executed[req.uid] && i
- [ok] perm-set: setPermissionsForSigner adds or removes an admin once the signature check passes
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "lines": [65, 77], "has": "_setAdmin(targetSigner, _isAdmin);"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 65-77: (bool success, address signer) = verifySignerPermissionRequest(_req, _signature); require(success, "!sig"); _accountPerm
- [ok] exec-direct: execute and executeBatch accept the EntryPoint or a direct call from an admin
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/prebuilts/account/non-upgradeable/Account.sol", "line": 46, "has": "require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), \"Account: not admin or EntryPoint.\");"}
    found: contracts/prebuilts/account/non-upgradeable/Account.sol lines 46-46: require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");
- [ok] exec-admin: the admin can call execute directly
    {"call": "0xf28f6d582b29d26f3e99c67110324e35c1e273de", "data": "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000", "from": "0x5abce9f4a6474c0f2709722252baedb3519551d7", "is": "0x"}
    found: 0x
- [ok] admins: the wallet has one admin
    {"call": "0xf28f6d582b29d26f3e99c67110324e35c1e273de", "fn": "getAllAdmins()(address[])", "is": ["0x5abce9f4a6474c0f2709722252baedb3519551d7"]}
    found: ('0x5abce9f4a6474c0f2709722252baedb3519551d7',)
- [ok] admin-code: the admin is a plain address
    {"code": "0x5abce9f4a6474c0f2709722252baedb3519551d7", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the wallet holds 0.031 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf28f6d582b29d26f3e99c67110324e35c1e273de"], "is": "30951060142805351"}
    found: 30951060142805351
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
