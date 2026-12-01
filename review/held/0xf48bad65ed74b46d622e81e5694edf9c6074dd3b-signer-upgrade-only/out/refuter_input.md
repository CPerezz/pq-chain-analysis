# The author proposes: not-affected

This ERC-6551 token-bound account runs Solady's ERC6551Account. Its signer is the current holder of NFT 56 of 0x3dc3…6286, not a key only an upgrade can replace: a transfer of the NFT replaces it. Its only signature check, isValidSignature, tries ECDSA and then asks the holder through ERC-1271, so a holder whose account takes real code is still asked. The holder acts on the account by direct call (execute).

# The author's checks, as run

- [ok] delegate: the account delegates every call to the ERC6551Account code at 0x2823c188
    {"bytecode": "0xf48bad65ed74b46d622e81e5694edf9c6074dd3b", "has": "732823c188d7897f69472f003027b326c0e78ce7f65af4"}
    found: present in 173 bytes
- [ok] owner: the account's signer at the block is the NFT holder 0x6ad45b7c
    {"call": "0xf48bad65ed74b46d622e81e5694edf9c6074dd3b", "fn": "owner()(address)", "is": "0x6ad45b7ccdf884dd49d52a6ec7d768cc0b548c4a"}
    found: 0x6ad45b7ccdf884dd49d52a6ec7d768cc0b548c4a
- [ok] token: the account is bound to token 56 of 0x3dc3b756 on mainnet
    {"call": "0xf48bad65ed74b46d622e81e5694edf9c6074dd3b", "fn": "token()(uint256,address,uint256)", "is": ["1", "0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286", "56"]}
    found: 1, 0x3dc3b756ec5e4ec9a5deba49e2cbf8e21d276286, 56
- [ok] owner-of: owner() is the current ownerOf the bound token
    {"source": "0x2823c188d7897f69472f003027b326c0e78ce7f6", "file": "node_modules/solady/src/accounts/ERC6551.sol", "lines": [100, 120], "has": "mstore(0x20, 0x6352211e) // `ownerOf(uint256)`."}
    found: node_modules/solady/src/accounts/ERC6551.sol lines 100-120: function owner() public view virtual returns (address result) { /// @solidity memory-safe-assembly assembly { let m := m
- [ok] signer-is-owner: the valid signer is the token's owner
    {"source": "0x2823c188d7897f69472f003027b326c0e78ce7f6", "file": "node_modules/solady/src/accounts/ERC6551.sol", "lines": [123, 125], "has": "return signer == owner();"}
    found: node_modules/solady/src/accounts/ERC6551.sol lines 123-125: function _isValidSigner(address signer) internal view virtual returns (bool) { return signer == owner(); }
- [ok] erc1271-signer: isValidSignature checks signatures against the token's owner
    {"source": "0x2823c188d7897f69472f003027b326c0e78ce7f6", "file": "node_modules/solady/src/accounts/ERC6551.sol", "lines": [289, 291], "has": "return owner();"}
    found: node_modules/solady/src/accounts/ERC6551.sol lines 289-291: function _erc1271Signer() internal view virtual override(ERC1271) returns (address) { return owner(); }
- [ok] erc1271-fallback: when ECDSA does not match, the signer is asked through ERC-1271
    {"source": "0x2823c188d7897f69472f003027b326c0e78ce7f6", "file": "node_modules/solady/src/utils/SignatureCheckerLib.sol", "lines": [176, 198], "has": "let f := shl(224, 0x1626ba7e)"}
    found: node_modules/solady/src/utils/SignatureCheckerLib.sol lines 176-198: let f := shl(224, 0x1626ba7e) mstore(m, f) // `bytes4(keccak256("isValidSignature(bytes32,bytes)"))`. mstore(add(m, 0x04
- [ok] execute-direct: execute is a direct call by the token's owner, with no signature
    {"source": "0x2823c188d7897f69472f003027b326c0e78ce7f6", "file": "node_modules/solady/src/accounts/ERC6551.sol", "lines": [192, 197], "has": "onlyValidSigner"}
    found: node_modules/solady/src/accounts/ERC6551.sol lines 192-197: function execute(address target, uint256 value, bytes calldata data, uint8 operation) public payable virtual onlyValidSi
