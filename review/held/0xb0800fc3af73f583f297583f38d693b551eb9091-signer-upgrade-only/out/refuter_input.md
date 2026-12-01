# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
A Biconomy-style smart account's owner must act before taking real code

Contract: unnamed 0xb0800fc3af73f583f297583f38d693b551eb9091
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $418, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code)

Why this severity: Breaks only if the owner's account takes real code; before that it can self-call updateImplement to replace the check.

What happens: This ERC-4337 smart account accepts an operation only when its single stored owner signed it, recovered with ECDSA. If the owner's account takes real code every signed op fails; a 7702 delegation still works. Only a prior self-call changes the check.

What the team can do: Before 0xc2be…1fc6 takes real code, self-call updateImplement to a controllable singleton, or move the wallet's funds out.

Evidence:
- [_validateSignature](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) recovers the signer with ECDSA and fails validation unless it equals the stored owner.
- [updateImplement](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) replaces the whole singleton, but only the account itself can call it (a self-call the owner must sign).
- The proxy's own storage names [0xac78…57ba](https://etherscan.io/address/0xac78f1101883a68babcfbaccccaadc7d55e657ba#code) as the code it runs; the [owner](https://etherscan.io/address/0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6) has no code.

# Sentences of What happens

- what-1: This ERC-4337 smart account accepts an operation only when its single stored owner signed it, recovered with ECDSA.  (checks: recover, isowner)
- what-2: If the owner's account takes real code every signed op fails; a 7702 delegation still works. Only a prior self-call changes the check.  (checks: recover, updateimpl, authorized)

# Other parts and their checks

- evidence-1: checks recover, isowner
- evidence-2: checks updateimpl, authorized, selfcall
- evidence-3: checks slot0, owner, ownercode
- justification: checks slot0, recover, updateimpl, authorized, selfcall
- action: checks updateimpl, authorized, selfcall, recover
- whose (users): checks owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0xac78f1101883a68babcfbaccccaadc7d55e657ba", "upgradeable": "yes"}

# The author's checks, as run

- [ok] slot0: the proxy's masterCopy slot names the SmartAccountV2 implementation
    {"storage": "0xb0800fc3af73f583f297583f38d693b551eb9091", "slot": "0x0", "is": "0xac78f1101883a68babcfbaccccaadc7d55e657ba"}
    found: 0x000000000000000000000000ac78f1101883a68babcfbaccccaadc7d55e657ba
- [ok] owner: the stored owner
    {"call": "0xb0800fc3af73f583f297583f38d693b551eb9091", "fn": "getOwner()(address)", "is": "0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6"}
    found: 0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6
- [ok] ownercode: the owner has no code
    {"code": "0xc2beeeda75bbd3fcf7297b76d960d95539da1fc6", "is": "empty"}
    found: empty, 0 bytes
- [ok] recover: the userOp signer is recovered with ECDSA and compared to the stored owner
    {"source": "0xac78f1101883a68babcfbaccccaadc7d55e657ba", "file": "contracts/wallet/base/SignatureManager.sol", "line": 186, "has": "if (ECDSA.recover(userOpHash, userOp.signature[33:]) != owner) {"}
    found: contracts/wallet/base/SignatureManager.sol lines 186-186: if (ECDSA.recover(userOpHash, userOp.signature[33:]) != owner) {
- [ok] isowner: isOwner only compares to the stored owner, no ERC-1271 path
    {"source": "0xac78f1101883a68babcfbaccccaadc7d55e657ba", "file": "contracts/wallet/base/OwnerManager.sol", "lines": [22, 24], "has": "function isOwner(address _owner) public view returns (bool) {\n        return owner == _owner;"}
    found: contracts/wallet/base/OwnerManager.sol lines 22-24: function isOwner(address _owner) public view returns (bool) { return owner == _owner; }
- [ok] updateimpl: updateImplement replaces the delegate code, gated authorized
    {"source": "0xac78f1101883a68babcfbaccccaadc7d55e657ba", "file": "contracts/wallet/common/Singleton.sol", "lines": [11, 14], "has": "function updateImplement(address implement) external authorized {\n        singleton = implement;"}
    found: contracts/wallet/common/Singleton.sol lines 11-14: function updateImplement(address implement) external authorized { singleton = implement; emit ImplementUpdated(implement
- [ok] authorized: authorized requires the caller to be this account itself
    {"source": "0xac78f1101883a68babcfbaccccaadc7d55e657ba", "file": "contracts/wallet/common/SelfAuthorized.sol", "lines": [7, 13], "has": "function requireSelfCall() private view {\n        require(msg.sender == address(this), \"GS031\");"}
    found: contracts/wallet/common/SelfAuthorized.sol lines 7-13: function requireSelfCall() private view { require(msg.sender == address(this), "GS031"); } modifier authorized() { // Th
- [ok] selfcall: execute makes a low-level call to an owner-chosen `to`, which the owner can set to this account itself
    {"source": "0xac78f1101883a68babcfbaccccaadc7d55e657ba", "file": "contracts/wallet/base/Executor.sol", "lines": [30, 33], "has": "(success, result) = payable(params.to).call{\n                gas: txGas,\n                value: params.value\n            }(params.data);"}
    found: contracts/wallet/base/Executor.sol lines 30-33: (success, result) = payable(params.to).call{ gas: txGas, value: params.value }(params.data);
