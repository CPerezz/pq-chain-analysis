# The author proposes: not-affected

This address is the implementation behind a proxy and was never initialized itself: its constructor disables initialization, its signer and owner are unset, and no signature can be accepted here. The code runs in use at the proxy 0xff9701744974d6ae600a97de82de0598c2fd2ad4, which points at this address and has its own signer and owner.

# The author's checks, as run

- [ok] ctor: the constructor disables initialization on this address
    {"source": "0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0", "file": "allowlist.sol", "lines": [151, 153], "has": "_disableInitializers();"}
    found: allowlist.sol lines 151-153: constructor() { _disableInitializers(); }
- [ok] recover: the recovered address is compared with the stored signerAddress
    {"source": "0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0", "file": "allowlist.sol", "line": 214, "has": "signedMessageHash.recover(signature) != signerAddress"}
    found: allowlist.sol lines 214-214: if (signedMessageHash.recover(signature) != signerAddress)
- [ok] init-off: the initialized version is the maximum, so initialize can never run here
    {"storage": "0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] signer-unset: this address has no signer set
    {"call": "0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0", "fn": "signerAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner-unset: this address has no owner
    {"call": "0x816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] proxy-impl: the proxy's implementation slot names this address
    {"storage": "0xff9701744974d6ae600a97de82de0598c2fd2ad4", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0"}
    found: 0x000000000000000000000000816f7eeeb3a0103b6e2e1db7f48f37ffac71bde0
- [ok] proxy-signer: the proxy has its own signer set
    {"call": "0xff9701744974d6ae600a97de82de0598c2fd2ad4", "fn": "signerAddress()(address)", "is": "0x296F16a475f305eAE5949303995AaE8CEe3F56C1"}
    found: 0x296f16a475f305eae5949303995aae8cee3f56c1
