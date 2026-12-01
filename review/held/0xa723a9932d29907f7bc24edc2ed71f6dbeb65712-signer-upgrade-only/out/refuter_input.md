# The author proposes: not-affected

This address is implementation code that 83 proxies use; its own only owner is the zero address, set by the constructor, and initialize refuses once an owner exists, so nobody can sign for it. Wallet owners are checked through a library that asks an owner with real code through ERC-1271.

# The author's checks, as run

- [ok] ctor: the constructor sets the zero address as the only owner
    {"source": "0xa723a9932d29907f7bc24edc2ed71f6dbeb65712", "file": "src/PulseSmartWallet.sol", "line": 140, "has": "owners[0] = abi.encode(address(0));"}
    found: src/PulseSmartWallet.sol lines 140-140: owners[0] = abi.encode(address(0));
- [ok] owner0: owner 0 is the zero address
    {"call": "0xa723a9932d29907f7bc24edc2ed71f6dbeb65712", "fn": "ownerAtIndex(uint256)(bytes)", "args": [0], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] next: exactly one owner was ever added
    {"call": "0xa723a9932d29907f7bc24edc2ed71f6dbeb65712", "fn": "nextOwnerIndex()(uint256)", "is": "1"}
    found: 1
- [ok] initonce: initialize refuses once an owner exists
    {"source": "0xa723a9932d29907f7bc24edc2ed71f6dbeb65712", "file": "src/PulseSmartWallet.sol", "line": 152, "has": "if (nextOwnerIndex() != 0) {"}
    found: src/PulseSmartWallet.sol lines 152-152: if (nextOwnerIndex() != 0) {
- [ok] slib: address owners are checked with SignatureCheckerLib
    {"source": "0xa723a9932d29907f7bc24edc2ed71f6dbeb65712", "file": "src/PulseSmartWallet.sol", "line": 394, "has": "SignatureCheckerLib.isValidSignatureNow("}
    found: src/PulseSmartWallet.sol lines 394-394: SignatureCheckerLib.isValidSignatureNow(
- [ok] fallback: the library falls back to ERC-1271 on the owner
    {"source": "0xa723a9932d29907f7bc24edc2ed71f6dbeb65712", "file": "lib/solady/src/utils/SignatureCheckerLib.sol", "line": 88, "has": "let f := shl(224, 0x1626ba7e)"}
    found: lib/solady/src/utils/SignatureCheckerLib.sol lines 88-88: let f := shl(224, 0x1626ba7e)
