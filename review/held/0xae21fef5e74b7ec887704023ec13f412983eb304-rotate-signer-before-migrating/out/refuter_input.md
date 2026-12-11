# The author proposes: not-affected

The contract has no stored signing key. Its one signature check, for adding a linked address, recovers with ecrecover only for an address with no code and asks any address with code through ERC-1271, so an account that moves to real code is not refused by EIP-8151.

# The author's checks, as run

- [ok] call: the only signature check validates the new address's own signature through the library
    {"source": "0xae21fef5e74b7ec887704023ec13f412983eb304", "file": "project/contracts/FLSNaming.sol", "line": 265, "has": "SignatureCheckerLib.isValidSignatureNowCalldata(addr, digest, signature)"}
    found: project/contracts/FLSNaming.sol lines 265-265: if (!SignatureCheckerLib.isValidSignatureNowCalldata(addr, digest, signature)) {
- [ok] srcecr: ecrecover is used only when the signer has no code
    {"source": "0xae21fef5e74b7ec887704023ec13f412983eb304", "file": "npm/solady@0.1.26/src/utils/SignatureCheckerLib.sol", "line": 90, "has": "if iszero(extcodesize(signer)) {"}
    found: npm/solady@0.1.26/src/utils/SignatureCheckerLib.sol lines 90-90: if iszero(extcodesize(signer)) {
- [ok] src1271: otherwise the signer is asked through ERC-1271
    {"source": "0xae21fef5e74b7ec887704023ec13f412983eb304", "file": "npm/solady@0.1.26/src/utils/SignatureCheckerLib.sol", "line": 110, "has": "let f := shl(224, 0x1626ba7e)"}
    found: npm/solady@0.1.26/src/utils/SignatureCheckerLib.sol lines 110-110: let f := shl(224, 0x1626ba7e)
