# The author proposes: not-affected

This address is not a user vault but the implementation of the Unforgettable vault family: the vault factory stores it as the implementation its vaults run. Its constructor disabled initialization, its master key and factory fields are unset, its initializer reverts and its key rotation needs the signature of the very key it would replace, so no key can ever be stored here and no signature path ever succeeds. It is not enabled, takes no deposits and holds no ether. Its code is in use at the user vaults the factory creates as EIP-1967 proxies of this address, for example 0x92fff1905ec9379d3211a748059ac40d3187dce4 and 0xe16f4204a022b8bab2beb68de85ff0997dd8be4a, each holding a master key of its own. The row's notice about a replaceable signing key belongs to those vaults, which the reader files as rows of their own. Even in this code the change to ecrecover alters no path: the signature library asks a signer that has code only through ERC-1271 and never tries ECDSA on it.

Questions:
- The factory's 14 deployment transactions created 14 user vaults, and every one I read at the block runs this code with its master key set; whether a vault runs this implementation through a proxy deployed outside this factory (anyone can deploy one) is not established.

# The author's checks, as run

- [ok] code-impl: this address holds the vault code, 7,412 bytes
    {"code": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "is": "contract", "bytes": 7412}
    found: contract, 7,412 bytes
- [ok] slot-const: the verified source names the Unforgettable vault in its storage constant
    {"source": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "file": "contracts/vaults/Vault.sol", "line": 26, "has": "bytes32 public constant VAULT_STORAGE_SLOT = keccak256(\"unforgettable.contract.vault.storage\");"}
    found: contracts/vaults/Vault.sol lines 26-26: bytes32 public constant VAULT_STORAGE_SLOT = keccak256("unforgettable.contract.vault.storage");
- [skip] team-ref: Rarimo's unforgettable-contracts repository names the VaultFactory 0x54c239e71af51fc141a2bdf5469dc992b7256ad8 and the VaultSubscriptionManager 0xdc8838478f49c212e68fd8b538b90c81d0f47621 on Ethereum mainnet
    {"ref": "https://github.com/rarimo/unforgettable-contracts/blob/56ba5c34e3df568d434ea16eb38c0b44476380fb/README.md"}
    found: a written record, not re-run
- [ok] factory-impl: the vault factory's stored implementation is this address
    {"call": "0x54c239e71af51fc141a2bdf5469dc992b7256ad8", "fn": "getVaultImplementation()(address)", "is": "0x032c562b3fc67b94c67955ac89e19dd238d6c724"}
    found: 0x032c562b3fc67b94c67955ac89e19dd238d6c724
- [ok] constructor: the constructor disabled the initializer when this address was deployed
    {"source": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "file": "contracts/vaults/Vault.sol", "lines": [34, 36], "has": "constructor() { _disableInitializers(); }"}
    found: contracts/vaults/Vault.sol lines 34-36: constructor() { _disableInitializers(); }
- [ok] init-slot-max: the initializer-disabled marker is in this address's storage at the block
    {"storage": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0xffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] owner-zero: the master key is unset at the block
    {"call": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] factory-zero: the vault factory link is unset
    {"call": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "fn": "getVaultFactory()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] key-check-line: key rotation checks the signature against the stored master key, which is unset, and its other signature paths check the same way
    {"source": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "file": "contracts/vaults/Vault.sol", "lines": [62, 64], "has": "owner().checkSignature(updateMasterKeyHash_, signature_);"}
    found: contracts/vaults/Vault.sol lines 62-64: function updateMasterKey(address newMasterKey_, bytes memory signature_) external { bytes32 updateMasterKeyHash_ = hashU
- [ok] init-reverts: initializing reverts with the InvalidInitialization error, so no master key can ever be stored here
    {"call": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "fn": "initialize(address)", "args": ["0x0000000000000000000000000000000000000001"], "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] enabled-false: the vault is not enabled at the block
    {"call": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "fn": "isVaultEnabled()(bool)", "is": false}
    found: False
- [ok] deposit-require: deposits, which the receive fallback also goes through, require the vault to be enabled
    {"source": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "file": "contracts/vaults/Vault.sol", "lines": [110, 111], "has": "require(isVaultEnabled(), VaultIsNotEnabled());"}
    found: contracts/vaults/Vault.sol lines 110-111: function deposit(address tokenAddr_, uint256 amountToDeposit_) public payable nonReentrant { require(isVaultEnabled(), V
- [ok] eth-zero: this address holds no ether
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x032c562b3fc67b94c67955ac89e19dd238d6c724"], "is": 0}
    found: 0
- [ok] v1-impl: the user vault 0x92fff1905ec9379d3211a748059ac40d3187dce4 runs this address as its implementation
    {"storage": "0x92fff1905ec9379d3211a748059ac40d3187dce4", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x032c562b3fc67b94c67955ac89e19dd238d6c724"}
    found: 0x000000000000000000000000032c562b3fc67b94c67955ac89e19dd238d6c724
- [ok] v1-owner: that vault holds a master key of its own
    {"call": "0x92fff1905ec9379d3211a748059ac40d3187dce4", "fn": "owner()(address)", "is": "0xa018de3b9842cce8cab64d3a61589b8ff32fde42"}
    found: 0xa018de3b9842cce8cab64d3a61589b8ff32fde42
- [ok] v1-name: the factory registers that vault under its user's chosen name
    {"call": "0x54c239e71af51fc141a2bdf5469dc992b7256ad8", "fn": "getVaultName(address)(string)", "args": ["0x92fff1905ec9379d3211a748059ac40d3187dce4"], "is": "koteyka13"}
    found: koteyka13
- [ok] v2-impl: the user vault 0xe16f4204a022b8bab2beb68de85ff0997dd8be4a runs this address as its implementation
    {"storage": "0xe16f4204a022b8bab2beb68de85ff0997dd8be4a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x032c562b3fc67b94c67955ac89e19dd238d6c724"}
    found: 0x000000000000000000000000032c562b3fc67b94c67955ac89e19dd238d6c724
- [ok] v2-owner: that vault holds a master key of its own
    {"call": "0xe16f4204a022b8bab2beb68de85ff0997dd8be4a", "fn": "owner()(address)", "is": "0x99d249134ac6646d67fe3ba06d7b6cc6ce8a8a14"}
    found: 0x99d249134ac6646d67fe3ba06d7b6cc6ce8a8a14
- [ok] v2-name: the factory registers that vault under its user's chosen name
    {"call": "0x54c239e71af51fc141a2bdf5469dc992b7256ad8", "fn": "getVaultName(address)(string)", "args": ["0xe16f4204a022b8bab2beb68de85ff0997dd8be4a"], "is": "acercan"}
    found: acercan
- [ok] erc1271: the signature library recovers with ECDSA only when the signer has no code and asks a signer that has code through ERC-1271, so the change to ecrecover alters no path of this code
    {"source": "0x032c562b3fc67b94c67955ac89e19dd238d6c724", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [22, 28], "has": "if (signer.code.length == 0)"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 22-28: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { if (si
