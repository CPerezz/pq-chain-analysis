# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hooksensor oracle refuses its validator's signals once that key takes real code

Contract: Oracle 0x205aaf0bc851b230d6d47f008be265ac08bbd017 · project hooksensor
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x205aaf0bc851b230d6d47f008be265ac08bbd017#code)

Why this severity: Works until the validator moves its account to real code; the owner can add a new validator key first.

What happens: This oracle accepts a price and stress signal only when its one validator signs it with ECDSA. It is dormant: no signal has been accepted, and the path is open. If that validator's account takes real code, every signal is refused until the owner adds a new key; an EIP-7702 delegation keeps working.

What the team can do: Add a new validator key with addValidator before the validator's account moves to real code, then remove the old key with removeValidator.

Evidence:
- The [verified source](https://etherscan.io/address/0x205aaf0bc851b230d6d47f008be265ac08bbd017#code) recovers each signature with ECDSA and reverts unless the signer is a stored validator.
- Validator [0xb3a6…c5b6](https://etherscan.io/address/0xb3a607aae20b9ae92c72576dd3ede359d76cc5b6) is the only one, with a threshold of one, and its account has no code.
- The [owner](https://etherscan.io/address/0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74), an account without code, can add and remove validators.

# Sentences of What happens

- what-1: This oracle accepts a price and stress signal only when its one validator signs it with ECDSA. It is dormant: no signal has been accepted, and the path is open.  (checks: ecdsa, is-validator, threshold-check, store, count, threshold, epoch-slot, epoch-zero, open)
- what-2: If that validator's account takes real code, every signal is refused until the owner adds a new key; an EIP-7702 delegation keeps working.  (checks: ecdsa, try-zero, recover-throw, zero-revert, no-1271, add, owner)

# Other parts and their checks

- evidence-1: checks ecdsa, is-validator
- evidence-2: checks validator-on, validator-eoa, count, threshold, added-log
- evidence-3: checks owner, owner-eoa, owner-nonce, add, remove
- justification: checks ecdsa, is-validator, add, owner, owner-eoa, owner-nonce
- action: checks add, remove, owner, owner-eoa, count, threshold
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "hooksensor"}

# The author's checks, as run

- [ok] ecdsa: each signature on a signal is recovered with ECDSA
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "address s = ECDSA.recover(digest, signatures[i]);", "line": 101}
    found: src/Oracle.sol lines 101-101: address s = ECDSA.recover(digest, signatures[i]);
- [ok] is-validator: the recovered address must be a stored validator, else the whole submission reverts
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "if (!isValidator[s]) revert NotValidator(s);", "line": 103}
    found: src/Oracle.sol lines 103-103: if (!isValidator[s]) revert NotValidator(s);
- [ok] threshold-check: a signal needs at least threshold signatures
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "if (signatures.length < threshold) revert BelowThreshold();", "line": 93}
    found: src/Oracle.sol lines 93-93: if (signatures.length < threshold) revert BelowThreshold();
- [ok] store: an accepted signal is stored as the oracle's current price and stress
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "signal.price = price;", "lines": [107, 113]}
    found: src/Oracle.sol lines 107-113: signal.prevPrice = signal.price; signal.epoch = epoch; signal.blockNumber = blockNumber; signal.observedAt = observedAt;
- [ok] add: addValidator lets the owner add a validator key
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "function addValidator(address v) external onlyOwner {", "lines": [144, 150]}
    found: src/Oracle.sol lines 144-150: function addValidator(address v) external onlyOwner { if (v == address(0)) revert ZeroValidator(); if (isValidator[v]) r
- [ok] remove: removeValidator lets the owner remove a key, but not below the threshold
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "if (threshold > validatorCount) revert InvalidThreshold();", "lines": [152, 158]}
    found: src/Oracle.sol lines 152-158: function removeValidator(address v) external onlyOwner { if (!isValidator[v]) revert UnknownValidator(); isValidator[v] 
- [ok] try-zero: a zero recovery from ecrecover is an InvalidSignature error
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "has": "return (address(0), RecoverError.InvalidSignature, bytes32(0));", "lines": [190, 193]}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 190-193: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] recover-throw: ECDSA.recover reverts with ECDSAInvalidSignature on that error
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "has": "revert ECDSAInvalidSignature();", "lines": [273, 277]}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 273-277: function _throwError(RecoverError error, bytes32 errorArg) private pure { if (error == RecoverError.NoError) { return; /
- [ok] team: the verified source names the Hooksensor project
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "Hooksensor (HSENS)", "line": 5}
    found: src/Oracle.sol lines 5-5: // Hooksensor (HSENS) — Connecting Bittensor to Ethereum via Uniswap V4 hooks.
- [ok] zero-revert: a signature that recovers to zero makes submitSignal revert with ECDSAInvalidSignature
    {"call": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "data": "0xf5ed3a4f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0xf645eedf"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf645eedf'})
- [ok] open: a submission for epoch 1 passes the epoch check and stops only at the signature count: no pause
    {"call": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "data": "0xf5ed3a4f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0xae274200"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xae274200'})
- [ok] count: one validator is stored
    {"call": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "fn": "validatorCount()(uint256)", "is": 1}
    found: 1
- [ok] threshold: one signature is required
    {"call": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "fn": "threshold()(uint256)", "is": 1}
    found: 1
- [ok] validator-on: the validator added at deployment is still authorized
    {"call": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "fn": "isValidator(address)(bool)", "args": ["0xb3a607aae20b9ae92c72576dd3ede359d76cc5b6"], "is": true}
    found: True
- [ok] validator-eoa: the validator's account has no code
    {"code": "0xb3a607aae20b9ae92c72576dd3ede359d76cc5b6", "is": "empty"}
    found: empty, 0 bytes
- [ok] epoch-zero: the oracle holds no fresh signal
    {"call": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "fn": "isFresh()(bool)", "is": false}
    found: False
- [ok] epoch-slot: the stored signal's epoch, block and times are 0: no signal has been accepted
    {"storage": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "slot": "0x7", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: the owner that can add and remove validators
    {"call": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "fn": "owner()(address)", "is": "0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74"}
    found: 0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74
- [ok] owner-eoa: the owner is an account without code
    {"code": "0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 24 transactions, so its key is live
    {"nonce": "0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74", "min": 24}
    found: 24
- [ok] no-1271: the oracle never asks a signer through ERC-1271
    {"bytecode": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "has": "1626ba7e", "absent": true}
    found: absent in 4,952 bytes
- [ok] not-yet: the oracle had no code the block before its deployment
    {"code": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "is": "empty", "at": 25387122}
    found: empty, 0 bytes
- [ok] deployed: the oracle was deployed at block 25,387,123
    {"code": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "is": "contract", "at": 25387123}
    found: contract, 4,952 bytes
- [ok] added-log: the constructor added validator 0xb3a6…c5b6 at block 25,387,123
    {"logs": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "topic": "0xe366c1c0452ed8eec96861e9e54141ebff23c9ec89fe27b996b45f5ec3884987", "from": 25387123, "to": 25387123, "has": "b3a607aae20b9ae92c72576dd3ede359d76cc5b6"}
    found: 1 logs in blocks 25,387,123 to 25,387,123, the last in block 25,387,123
- [ok] sorted: recovered signers must be in ascending order
    {"source": "0x205aaf0bc851b230d6d47f008be265ac08bbd017", "file": "src/Oracle.sol", "has": "if (s <= last) revert SignersNotSorted();", "line": 102}
    found: src/Oracle.sol lines 102-102: if (s <= last) revert SignersNotSorted();
- [ok] token-name: the owner's other contract is the Hooksensor token
    {"call": "0x4cf994ea9c3ee0066b4f57026199cabd59148fc3", "fn": "name()(string)", "is": "Hooksensor"}
    found: Hooksensor
- [ok] token-owner: that token has the same owner
    {"call": "0x4cf994ea9c3ee0066b4f57026199cabd59148fc3", "fn": "owner()(address)", "is": "0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74"}
    found: 0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74
- [ok] token-no-ref: that token's code does not hold this oracle's address
    {"bytecode": "0x4cf994ea9c3ee0066b4f57026199cabd59148fc3", "has": "205aaf0bc851b230d6d47f008be265ac08bbd017", "absent": true}
    found: absent in 8,300 bytes
