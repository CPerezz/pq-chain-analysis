# The author proposes: not-affected

Bids are checked against the stash's owner with a library that uses ECDSA only while the owner's account has no code; once it has code, the owner itself is asked through ERC-1271, so an owner that moves to real code keeps signing through its own code.

# The author's checks, as run

- [ok] call: bids are checked against the stored owner through SignatureCheckerLib
    {"source": "0x3f99c48d8a518de1a5e1c2c850bdfa868ea443f8", "file": "src/ERC721Stash.sol", "line": 443, "has": "SignatureCheckerLib.isValidSignatureNow(owner, hash, signature)"}
    found: src/ERC721Stash.sol lines 443-443: return SignatureCheckerLib.isValidSignatureNow(owner, hash, signature);
- [ok] lib-code: ECDSA is used only when the signer has no code
    {"source": "0x3f99c48d8a518de1a5e1c2c850bdfa868ea443f8", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 42, "has": "if iszero(extcodesize(signer)) {"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 42-42: if iszero(extcodesize(signer)) {
- [ok] lib-1271: otherwise the signer is asked through ERC-1271 isValidSignature
    {"source": "0x3f99c48d8a518de1a5e1c2c850bdfa868ea443f8", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "lines": [62, 71], "has": "isValid := staticcall(gas(), signer, m, add(returndatasize(), 0x44), d, 0x20)"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 62-71: let f := shl(224, 0x1626ba7e) mstore(m, f) // `bytes4(keccak256("isValidSignature(bytes32,bytes)"))`. mstore(add(m, 0x04
- [ok] owner: the stash's owner at the block
    {"call": "0x7275848146be02fd166ad26aace757cef30a82ef", "fn": "owner()(address)", "args": [], "is": "0x516fc698fb46506aa983a14f40b30c908d86dc82"}
    found: 0x516fc698fb46506aa983a14f40b30c908d86dc82
