# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
thirdweb Account admin key to rotate before its account takes real code

Contract: Account 0x9bf1fde54be790a5e33815b72987673223468328 · project thirdweb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $183,175, whose funds not established (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code)

Why this severity: Breaks only if the admin moves its account to real code; it can sign in another admin first.

What happens: This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

What the team can do: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet [holds 183,357 USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x9bf1fde54be790a5e33815b72987673223468328), the same at blocks 24,000,000 and 26,000,000: it is idle.

# Sentences of What happens

- what-1: This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a plain address, can also call execute directly.  (checks: thirdweb, uo-recover, uo-admin, perm-recover, perm-set, exec-direct, exec-admin, admins, admin-code)
- what-2: If the admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: uo-recover, perm-recover, eip)

# Other parts and their checks

- evidence-1: checks uo-recover, uo-admin
- evidence-2: checks perm-recover, perm-set
- evidence-3: checks usdt, usdt-24m, usdt-26m
- justification: checks perm-recover, perm-set, admin-code
- action: checks perm-recover, perm-set, admin-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "thirdweb"}

# The author's checks, as run

- [ok] thirdweb: the verified source names thirdweb as its author
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "line": 4, "has": "/// @author thirdweb"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 4-4: /// @author thirdweb
- [ok] uo-recover: a user operation's signer is recovered with ECDSA
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "line": 215, "has": "address signer = hash.recover(userOp.signature);"}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 215-215: address signer = hash.recover(userOp.signature);
- [ok] uo-admin: a recovered signer that is a stored admin is accepted
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/prebuilts/account/utils/AccountCore.sol", "line": 92, "has": "if (_accountPermissionsStorage().isAdmin[_signer]) {"}
    found: contracts/prebuilts/account/utils/AccountCore.sol lines 92-92: if (_accountPermissionsStorage().isAdmin[_signer]) {
- [ok] perm-recover: a permission request counts only if its recovered signer is an admin
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "lines": [145, 146], "has": "success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 145-146: signer = _recoverAddress(_encodeRequest(req), signature); success = !_accountPermissionsStorage().executed[req.uid] && i
- [ok] perm-set: setPermissionsForSigner adds or removes an admin once the signature check passes
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/extension/upgradeable/AccountPermissions.sol", "lines": [65, 77], "has": "_setAdmin(targetSigner, _isAdmin);"}
    found: contracts/extension/upgradeable/AccountPermissions.sol lines 65-77: (bool success, address signer) = verifySignerPermissionRequest(_req, _signature); require(success, "!sig"); _accountPerm
- [ok] exec-direct: execute accepts the EntryPoint or a direct call from an admin
    {"source": "0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67", "file": "contracts/prebuilts/account/non-upgradeable/Account.sol", "line": 46, "has": "isAdmin(msg.sender)"}
    found: contracts/prebuilts/account/non-upgradeable/Account.sol lines 46-46: require(msg.sender == address(entryPoint()) || isAdmin(msg.sender), "Account: not admin or EntryPoint.");
- [ok] exec-admin: the admin can call execute directly
    {"call": "0x9bf1fde54be790a5e33815b72987673223468328", "data": "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000", "from": "0x2e66bc7660d562934072c48d500c743b44cac5e6", "is": "0x"}
    found: 0x
- [ok] admins: the wallet has one admin
    {"call": "0x9bf1fde54be790a5e33815b72987673223468328", "fn": "getAllAdmins()(address[])", "is": ["0x2E66bc7660D562934072c48D500c743b44CaC5e6"]}
    found: ('0x2e66bc7660d562934072c48d500c743b44cac5e6',)
- [ok] admin-code: the admin is a plain address
    {"code": "0x2e66bc7660d562934072c48d500c743b44cac5e6", "is": "empty"}
    found: empty, 0 bytes
- [ok] usdt: the wallet holds 183,357 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x9bf1fde54be790a5e33815b72987673223468328"], "is": "183357000000"}
    found: 183357000000
- [ok] usdt-24m: the same USDT balance at block 24,000,000
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x9bf1fde54be790a5e33815b72987673223468328"], "is": "183357000000", "at": 24000000}
    found: 183357000000
- [ok] usdt-26m: the same USDT balance at block 26,000,000
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x9bf1fde54be790a5e33815b72987673223468328"], "is": "183357000000", "at": 26000000}
    found: 183357000000
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
