# The author proposes: not-affected

Releases check the beacon signer's signature with OpenZeppelin SignatureChecker: when ECDSA recovery does not match, it asks the signer through ERC-1271, so a signer that moves to real code that answers ERC-1271 keeps working.

# The author's checks, as run

- [ok] call: the release signature is checked with SignatureChecker against BEACON.signer()
    {"source": "0x98b2a83db1d8fa8800323dfadd6325843eeb204f", "file": "src/deposit-address/DepositAddress.sol", "line": 114, "has": "if (!SignatureChecker.isValidSignatureNow(authority, d, signature)) {"}
    found: src/deposit-address/DepositAddress.sol lines 114-114: if (!SignatureChecker.isValidSignatureNow(authority, d, signature)) {
- [ok] checker: ECDSA recovery is tried first
    {"source": "0x98b2a83db1d8fa8800323dfadd6325843eeb204f", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "line": 24, "has": "ECDSA.tryRecover(hash, signature)"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 24-24: (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(hash, signature);
- [ok] erc1271: otherwise the signer is asked through ERC-1271
    {"source": "0x98b2a83db1d8fa8800323dfadd6325843eeb204f", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol", "line": 27, "has": "return isValidERC1271SignatureNow(signer, hash, signature);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol lines 27-27: return isValidERC1271SignatureNow(signer, hash, signature);
