# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kernel owner with real code loses signing but still acts by direct call

Contract: ECDSAValidator 0xd9ab5096a832b9ce79914329daee236f8eea0390
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 12,702 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code)

Why this severity: An owner whose account has real code still calls its Kernel account directly: nothing locks.

What happens: This module approves a Kernel account's user operations and signatures only when ECDSA recovers the owner stored for that account. An owner whose account takes real code loses those (an EIP-7702 delegation keeps them), but can still call its account directly.

What the team can do: Kernel owners moving to real code: act by direct calls, or have the account set a new owner with enable first.

Evidence:
- [validateUserOp and validateSignature](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) accept only when ECDSA recovers the account's stored owner.
- [validCaller](https://etherscan.io/address/0xd9ab5096a832b9ce79914329daee236f8eea0390#code) accepts a call from the stored owner; a Kernel account using it runs its owner's direct call and refuses others.

# Sentences of What happens

- what-1: This module approves a Kernel account's user operations and signatures only when ECDSA recovers the owner stored for that account.  (checks: store, rec-op, rec-sig)
- what-2: An owner whose account takes real code loses those (an EIP-7702 delegation keeps them), but can still call its account directly.  (checks: validcaller, direct-owner, direct-other)

# Other parts and their checks

- evidence-1: checks store, rec-op, rec-sig
- evidence-2: checks validcaller, default, owner, direct-owner, direct-other
- justification: checks validcaller, direct-owner, direct-other
- action: checks validcaller, direct-owner, enable
- whose (users): checks store, enable
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] store: validateUserOp reads the owner stored for the operation's account
    {"source": "0xd9ab5096a832b9ce79914329daee236f8eea0390", "file": "src/validator/ECDSAValidator.sol", "line": 36, "has": "address owner = ecdsaValidatorStorage[_userOp.sender].owner;"}
    found: src/validator/ECDSAValidator.sol lines 36-36: address owner = ecdsaValidatorStorage[_userOp.sender].owner;
- [ok] rec-op: validateUserOp accepts only when ECDSA recovers that owner
    {"source": "0xd9ab5096a832b9ce79914329daee236f8eea0390", "file": "src/validator/ECDSAValidator.sol", "lines": [38, 42], "has": "if (owner == ECDSA.recover(hash, _userOp.signature)) {"}
    found: src/validator/ECDSAValidator.sol lines 38-42: if (owner == ECDSA.recover(hash, _userOp.signature)) { return ValidationData.wrap(0); } if (owner != ECDSA.recover(_user
- [ok] rec-sig: validateSignature accepts only when ECDSA recovers the calling account's owner
    {"source": "0xd9ab5096a832b9ce79914329daee236f8eea0390", "file": "src/validator/ECDSAValidator.sol", "lines": [47, 54], "has": "if (owner == ECDSA.recover(hash, signature)) {"}
    found: src/validator/ECDSAValidator.sol lines 47-54: address owner = ecdsaValidatorStorage[msg.sender].owner; if (owner == ECDSA.recover(hash, signature)) { return Validatio
- [ok] enable: each account sets its own owner by calling enable
    {"source": "0xd9ab5096a832b9ce79914329daee236f8eea0390", "file": "src/validator/ECDSAValidator.sol", "lines": [23, 28], "has": "ecdsaValidatorStorage[msg.sender].owner = owner;"}
    found: src/validator/ECDSAValidator.sol lines 23-28: function enable(bytes calldata _data) external payable override { address owner = address(bytes20(_data[0:20])); address
- [ok] validcaller: validCaller approves a direct caller that is the account's stored owner, with no signature
    {"source": "0xd9ab5096a832b9ce79914329daee236f8eea0390", "file": "src/validator/ECDSAValidator.sol", "line": 60, "has": "return ecdsaValidatorStorage[msg.sender].owner == _caller;"}
    found: src/validator/ECDSAValidator.sol lines 60-60: return ecdsaValidatorStorage[msg.sender].owner == _caller;
- [ok] default: a Kernel account in use has this module as its default validator
    {"call": "0x99f1065f0a9b0900e0d27b100b49418028fc420e", "fn": "getDefaultValidator()(address)", "is": "0xd9ab5096a832b9ce79914329daee236f8eea0390"}
    found: 0xd9ab5096a832b9ce79914329daee236f8eea0390
- [ok] owner: the owner stored for that account
    {"call": "0xd9ab5096a832b9ce79914329daee236f8eea0390", "fn": "ecdsaValidatorStorage(address)(address)", "args": ["0x99f1065f0a9b0900e0d27b100b49418028fc420e"], "is": "0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1"}
    found: 0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1
- [ok] owner-at-replay: the account's owner just before the replayed transaction is not the replay's signer
    {"call": "0xd9ab5096a832b9ce79914329daee236f8eea0390", "fn": "ecdsaValidatorStorage(address)(address)", "args": ["0x99f1065f0a9b0900e0d27b100b49418028fc420e"], "at": 26436297, "is": "0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1"}
    found: 0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1
- [ok] direct-owner: the account runs execute when its stored owner calls it directly, with no signature
    {"call": "0x99f1065f0a9b0900e0d27b100b49418028fc420e", "data": "0x5194544700000000000000000000000099f1065f0a9b0900e0d27b100b49418028fc420e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0xe7f1e3ff0a19d66b76001fb3fd2e238634a213a1", "is": "0x"}
    found: 0x
- [ok] direct-other: the same direct call from another sender reverts NotAuthorizedCaller
    {"call": "0x99f1065f0a9b0900e0d27b100b49418028fc420e", "data": "0x5194544700000000000000000000000099f1065f0a9b0900e0d27b100b49418028fc420e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000beef", "reverts_with": "0x7046c88d"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x7046c88d'})
