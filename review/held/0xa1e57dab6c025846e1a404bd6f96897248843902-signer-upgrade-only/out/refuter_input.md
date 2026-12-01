# The author proposes: not-affected

This address is implementation code used only behind the proxy 0x8e73625b88c136376afd62a40c33987d648437c9 (already carded). Its constructor disabled initializers and its own owner and verifying signer are unset, so nothing here reaches the signature check with a signer.

# The author's checks, as run

- [ok] impl: the proxy runs this address's code
    {"storage": "0x8e73625b88c136376afd62a40c33987d648437c9", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000a1e57dab6c025846e1a404bd6f96897248843902"}
    found: 0x000000000000000000000000a1e57dab6c025846e1a404bd6f96897248843902
- [ok] disable: the implementation cannot be initialized itself
    {"source": "0xa1e57dab6c025846e1a404bd6f96897248843902", "file": "contracts/paymaster/TalentSmartPaymaster.sol", "line": 125, "has": "_disableInitializers();"}
    found: contracts/paymaster/TalentSmartPaymaster.sol lines 125-125: _disableInitializers();
- [ok] owner: no owner is set at this address
    {"call": "0xa1e57dab6c025846e1a404bd6f96897248843902", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] signer: no verifying signer is set at this address
    {"call": "0xa1e57dab6c025846e1a404bd6f96897248843902", "fn": "verifyingSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] recover: the recovered address is compared with the stored verifying signer
    {"source": "0xa1e57dab6c025846e1a404bd6f96897248843902", "file": "contracts/paymaster/TalentSmartPaymaster.sol", "line": 312, "has": "require(hash.recover(signature) == verifyingSigner"}
    found: contracts/paymaster/TalentSmartPaymaster.sol lines 312-312: require(hash.recover(signature) == verifyingSigner, "Invalid signature");
