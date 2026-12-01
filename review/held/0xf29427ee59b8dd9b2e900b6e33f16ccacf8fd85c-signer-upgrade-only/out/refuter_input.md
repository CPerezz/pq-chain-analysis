# The author proposes: not-affected

This address is uninitialized implementation code: its constructor disabled the initializers, its verifying signer, owner and entry point are unset, and it holds nothing. The signature check compares with the zero signer, and with no owner nobody can set one, so no signer key is trusted here.

# The author's checks, as run

- [ok] disable: the constructor disables the initializers
    {"source": "0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c", "file": "contracts/paymaster/TalentSmartPaymaster.sol", "lines": [124, 125], "has": "_disableInitializers();"}
    found: contracts/paymaster/TalentSmartPaymaster.sol lines 124-125: constructor() { _disableInitializers();
- [ok] initoff: the initialized counter is 255: initialize can never run here
    {"storage": "0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c", "slot": "0x0", "is": "0x00000000000000000000000000000000000000000000000000000000000000ff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] signer: no verifying signer is stored
    {"call": "0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c", "fn": "verifyingSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner: no owner is set
    {"call": "0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] ep: no entry point is set
    {"call": "0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c", "fn": "entryPoint()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] recover: the recovered address must equal the stored verifying signer
    {"source": "0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c", "file": "contracts/paymaster/TalentSmartPaymaster.sol", "line": 312, "has": "require(hash.recover(signature) == verifyingSigner, \"Invalid signature\");"}
    found: contracts/paymaster/TalentSmartPaymaster.sol lines 312-312: require(hash.recover(signature) == verifyingSigner, "Invalid signature");
- [ok] setter: only the owner can set the signer
    {"source": "0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c", "file": "contracts/paymaster/TalentSmartPaymaster.sol", "line": 510, "has": "function setVerifyingSigner(address _newSigner) external onlyOwner {"}
    found: contracts/paymaster/TalentSmartPaymaster.sol lines 510-510: function setVerifyingSigner(address _newSigner) external onlyOwner {
- [ok] bal: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf29427ee59b8dd9b2e900b6e33f16ccacf8fd85c"], "is": "0"}
    found: 0
