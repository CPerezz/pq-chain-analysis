# The author proposes: not-affected

The factory checks the guardian's consent with a library that, when ECDSA recovery does not return the guardian, asks the guardian through ERC-1271 with the full signature, so a guardian whose account takes real code can still consent through its new code.

# The author's checks, as run

- [ok] consent: the guardian's consent goes through SignatureCheckerLib
    {"source": "0x353d28177bab012a569f51e2b737b82bf1c373bc", "file": "src/RecoverySignerFactory.sol", "line": 65, "has": "if (!SignatureCheckerLib.isValidSignatureNowCalldata(guardian, hash, guardianSignature)) {"}
    found: src/RecoverySignerFactory.sol lines 65-65: if (!SignatureCheckerLib.isValidSignatureNowCalldata(guardian, hash, guardianSignature)) {
- [ok] ecdsa: ECDSA is accepted only when the recovered address is the guardian
    {"source": "0x353d28177bab012a569f51e2b737b82bf1c373bc", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 146, "has": "if iszero(or(iszero(returndatasize()), xor(signer, mload(t)))) {"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 146-146: if iszero(or(iszero(returndatasize()), xor(signer, mload(t)))) {
- [ok] fallback: otherwise the guardian is asked through ERC-1271
    {"source": "0x353d28177bab012a569f51e2b737b82bf1c373bc", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 176, "has": "let f := shl(224, 0x1626ba7e)"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 176-176: let f := shl(224, 0x1626ba7e)
- [ok] fullsig: the whole signature is passed to ERC-1271
    {"source": "0x353d28177bab012a569f51e2b737b82bf1c373bc", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 183, "has": "calldatacopy(add(m, 0x64), signature.offset, signature.length)"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 183-183: calldatacopy(add(m, 0x64), signature.offset, signature.length)
- [ok] call1271: the ERC-1271 call goes to the guardian
    {"source": "0x353d28177bab012a569f51e2b737b82bf1c373bc", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 193, "has": "signer, // The `signer` address."}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 193-193: signer, // The `signer` address.
