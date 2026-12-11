# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
A signer key stops working here once its account takes real code

Contract: RoleBasedECDSAValidator 0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 370 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code)

Why this severity: Nothing breaks unless a key holder moves its account to real code, and each key can be replaced first.

What happens: Each smart account stores its admin, cosigner and session keys here, and a user operation is approved only by signatures that recover to those keys. A key whose account takes real code stops recovering, so operations that need it fail. An EIP-7702 delegation still recovers.

What the team can do: Rotate each admin, cosigner and session key to a key that has no real code before moving that signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code) recovers each signature with ECDSA and matches it against the account's stored keys.
- Smart account [0x8c13…8a46](https://etherscan.io/address/0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46) has one key, 0x1001…b30d, as its admin, cosigner and session key at block 26,438,999.
- The [code](https://etherscan.io/address/0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa#code) writes a new key with rotateAdmin or rotateCosignerWithCosigner and answers ERC-1271 as invalid.

# Sentences of What happens

- what-1: Each smart account stores its admin, cosigner and session keys here, and a user operation is approved only by signatures that recover to those keys.  (checks: install, recover, compare, needs)
- what-2: A key whose account takes real code stops recovering, so operations that need it fail.  (checks: eip, zero, revert)
- what-3: An EIP-7702 delegation still recovers.  (checks: eip)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks initialized, admin, keys, sessionkey
- evidence-3: checks rotateadmin, rotate, no1271
- justification: checks eip, rotate, rotateadmin
- action: checks rotate, rotateadmin, adminrot, perm
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: each signature is recovered with ECDSA
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "line": 232, "has": "address signer = ECDSA.recover("}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 232-232: address signer = ECDSA.recover(
- [ok] compare: each recovered address is compared with the account's stored admin, cosigner and session keys
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [325, 337], "has": "if (signer == validatorStorage[_smartAccount].cosigner) {"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 325-337: for (uint256 i = 0; i < signers.length; i++) { address signer = signers[i]; if (signer == validatorStorage[_smartAccount
- [ok] needs: a normal user operation passes only with the cosigner and a session key among the recovered addresses
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "line": 364, "has": "return signedByCoSigner && signedBySessionKey;"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 364-364: return signedByCoSigner && signedBySessionKey;
- [ok] install: each installing account sets its own admin, cosigner and session keys
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [124, 135], "has": "validatorStorage[msg.sender].userAdmin = _signers[i];"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 124-135: if (_signerRoles[i] == SignerRole.UserAdmin) { validatorStorage[msg.sender].userAdmin = _signers[i]; userAdminSet = true
- [ok] perm: the rotate and session-key calls are allowed by the admin or the cosigner
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [340, 360], "has": "selector == this.rotateCosignerWithCosigner.selector"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 340-360: if (target == address(this) && callData.length >= 4) { bytes4 selector = bytes4(callData[0:4]); if (selector == this.rot
- [ok] zero: a recovery that yields no address is turned into an error
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 147], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-147: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] revert: ECDSA.recover reverts on that error, so the validation that called it reverts
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 167, "has": "revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 167-167: revert ECDSAInvalidSignature();
- [ok] no1271: the validator answers every ERC-1271 request as invalid
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "line": 526, "has": "return ERC1271_INVALID;"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 526-526: return ERC1271_INVALID;
- [ok] rotate: rotateCosignerWithCosigner writes a new cosigner
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [435, 458], "has": "validatorStorage[msg.sender].cosigner = _newCosigner;"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 435-458: function rotateCosignerWithCosigner( address _newCosigner ) external onlyInitialized { require(_newCosigner != address(0
- [ok] adminrot: the admin starts a cosigner rotation that takes 24 hours
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [418, 433], "has": "function rotateCosignerWithAdmin("}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 418-433: function rotateCosignerWithAdmin( address _newCosigner ) external onlyInitialized { require(_newCosigner != address(0), 
- [ok] rotateadmin: rotateAdmin writes a new admin
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [509, 518], "has": "validatorStorage[msg.sender].userAdmin = _newAdmin;"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 509-518: function rotateAdmin(address _newAdmin) external onlyInitialized { require(_newAdmin != address(0), "Signer cannot be 0"
- [ok] guard: the setters require the caller to be an initialized smart account
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [99, 103], "has": "if (!validatorStorage[msg.sender]._isInitialized)"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 99-103: modifier onlyInitialized() { if (!validatorStorage[msg.sender]._isInitialized) revert NotInitialized(msg.sender); _;
- [ok] rage: the rage-quit flag blocks a re-install and nothing else
    {"source": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "file": "contracts/validator/RoleBasedECDSAValidator.sol", "lines": [111, 115], "has": "revert AlreadyRageQuit(msg.sender);"}
    found: contracts/validator/RoleBasedECDSAValidator.sol lines 111-115: if (validatorStorage[msg.sender]._isInitialized) revert AlreadyInitialized(msg.sender); if (validatorStorage[msg.sender]
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] initialized: the account has this validator installed at the block
    {"call": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "fn": "isInitialized(address)(bool)", "args": ["0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46"], "is": true}
    found: True
- [ok] admin: the account's stored admin at the block
    {"call": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "fn": "getUserAdmin(address)(address)", "args": ["0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46"], "is": "0x1001c7495039614e42e889b9bca9ad857d1fb30d"}
    found: 0x1001c7495039614e42e889b9bca9ad857d1fb30d
- [ok] keys: the account's stored cosigner at the block
    {"call": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "fn": "getCosigner(address)(address)", "args": ["0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46"], "is": "0x1001c7495039614e42e889b9bca9ad857d1fb30d"}
    found: 0x1001c7495039614e42e889b9bca9ad857d1fb30d
- [ok] sessionkey: the account's stored session keys at the block
    {"call": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "fn": "getSessionKeys(address)(address[])", "args": ["0x8c138c6f5fb546fc933fe30ed32ebd90c3378a46"], "is": ["0x1001c7495039614e42e889b9bca9ad857d1fb30d"]}
    found: ('0x1001c7495039614e42e889b9bca9ad857d1fb30d',)
- [ok] keycode: the stored key is a plain address, not a contract, at the block
    {"code": "0x1001c7495039614e42e889b9bca9ad857d1fb30d", "is": "empty", "bytes": 0}
    found: empty, 0 bytes
- [ok] other-init: the other account in the replay transaction never installed this validator
    {"call": "0xa24bd06230f3f54e5bf266ae7a41750ee3b789fa", "fn": "isInitialized(address)(bool)", "args": ["0x1f9c99f13a6c765b9b0e1867ac3499d28819090b"], "at": 26362289, "is": false}
    found: False
