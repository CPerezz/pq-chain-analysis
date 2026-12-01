# The author proposes: not-affected

The paymaster accepts the fixed relayer through ERC-1271 as well as ECDSA: the signature's last byte picks the mode, and in the smart-wallet mode the library asks the named wallet isValidSignature and returns that wallet's address, which the paymaster compares with the relayer. A relayer whose account takes real code answering ERC-1271 keeps sponsoring operations.

# The author's checks, as run

- [ok] relayer: the fixed relayer
    {"call": "0x364e984c82ea307020ca8f605b10ddc24f32322d", "fn": "relayer()(address)", "is": "0xf5404d690ec0cccacc85d082412a9c2fbd383869"}
    found: 0xf5404d690ec0cccacc85d082412a9c2fbd383869
- [ok] cmp: the signer returned by the library must be the relayer
    {"source": "0x364e984c82ea307020ca8f605b10ddc24f32322d", "file": "src/AmbirePaymaster.sol", "lines": [89, 90], "has": "bool isValidSig = recovered == relayer;"}
    found: src/AmbirePaymaster.sol lines 89-90: (address recovered, ) = SignatureValidator.recoverAddrAllowUnprotected(hash, signature, true); bool isValidSig = recover
- [ok] mode: the signature picks its mode
    {"source": "0x364e984c82ea307020ca8f605b10ddc24f32322d", "file": "src/libs/SignatureValidator.sol", "line": 61, "has": "modeRaw = uint8(sig[sig.length - 1]);"}
    found: src/libs/SignatureValidator.sol lines 61-61: modeRaw = uint8(sig[sig.length - 1]);
- [ok] ask1271: smart-wallet mode asks the wallet through ERC-1271
    {"source": "0x364e984c82ea307020ca8f605b10ddc24f32322d", "file": "src/libs/SignatureValidator.sol", "line": 148, "has": "wallet.isValidSignature(hash, sig)"}
    found: src/libs/SignatureValidator.sol lines 148-148: require(ERC1271_MAGICVALUE_BYTES32 == wallet.isValidSignature(hash, sig), 'SV_WALLET_INVALID');
- [ok] key1271: and returns the wallet's address as the signer
    {"source": "0x364e984c82ea307020ca8f605b10ddc24f32322d", "file": "src/libs/SignatureValidator.sol", "line": 149, "has": "signerKey = address(wallet);"}
    found: src/libs/SignatureValidator.sol lines 149-149: signerKey = address(wallet);
