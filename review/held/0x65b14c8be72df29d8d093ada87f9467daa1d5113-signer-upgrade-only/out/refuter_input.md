# The author proposes: not-affected

This address is the NIULAI token-bound account implementation that account clones delegate to. Its signature check asks an owner that has code through ERC-1271 and recovers only owners without code, so an owner moving to real code keeps signing through its own code. The implementation itself has no owner and holds nothing.

# The author's checks, as run

- [ok] signer: signatures are checked for the account's owner, the NFT holder
    {"source": "0x65b14c8be72df29d8d093ada87f9467daa1d5113", "file": "lib/solady/src/accounts/ERC6551.sol", "lines": [371, 373], "has": "return owner();"}
    found: lib/solady/src/accounts/ERC6551.sol lines 371-373: function _erc1271Signer() internal view virtual override(ERC1271) returns (address) { return owner(); }
- [ok] lib: the check uses SignatureCheckerLib on that owner
    {"source": "0x65b14c8be72df29d8d093ada87f9467daa1d5113", "file": "lib/solady/src/accounts/ERC1271.sol", "line": 71, "has": "SignatureCheckerLib.isValidSignatureNowCalldata(_erc1271Signer(), hash, signature)"}
    found: lib/solady/src/accounts/ERC1271.sol lines 71-71: return SignatureCheckerLib.isValidSignatureNowCalldata(_erc1271Signer(), hash, signature);
- [ok] nocode: ecrecover runs only when the owner has no code
    {"source": "0x65b14c8be72df29d8d093ada87f9467daa1d5113", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 90, "has": "if iszero(extcodesize(signer)) {"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 90-90: if iszero(extcodesize(signer)) {
- [ok] erc1271: an owner with code is asked through ERC-1271 isValidSignature
    {"source": "0x65b14c8be72df29d8d093ada87f9467daa1d5113", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 118, "has": "isValid := staticcall(gas(), signer, m, add(signature.length, 0x64), d, 0x20)"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 118-118: isValid := staticcall(gas(), signer, m, add(signature.length, 0x64), d, 0x20)
- [ok] owner: the implementation itself has no owner
    {"call": "0x65b14c8be72df29d8d093ada87f9467daa1d5113", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] funds: the implementation holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x65b14c8be72df29d8d093ada87f9467daa1d5113"], "is": "0"}
    found: 0
