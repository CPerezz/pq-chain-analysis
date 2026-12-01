# The author proposes: not-affected

This address is the implementation code behind the bridge proxy 0x36a0e44c73e5a6a7727817377c0127f320a9456e and is not in use on its own. Its initializers were disabled at deployment, its oracle list is empty and its large oracle is unset, so a withdrawal here checks no signature and no update can install oracles. The proxy holds the live oracle set (3 oracles) and has its own card.

# The author's checks, as run

- [ok] proxyimpl: the proxy runs this address as its implementation
    {"storage": "0x36a0e44c73e5a6a7727817377c0127f320a9456e", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000085d652629635032732df136c4b593099ada33e8"}
    found: 0x000000000000000000000000085d652629635032732df136c4b593099ada33e8
- [ok] initoff: the initialized counter is 255: initialize can never run here
    {"storage": "0x085d652629635032732df136c4b593099ada33e8", "slot": "0xa", "is": "0x00000000000000000000000000000000000000000000000000000000000000ff"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] disable: the constructor disables the initializers
    {"source": "0x085d652629635032732df136c4b593099ada33e8", "file": "WithdrawAndDepositErc20Pbc.sol", "lines": [2697, 2699], "has": "_disableInitializers();"}
    found: WithdrawAndDepositErc20Pbc.sol lines 2697-2699: constructor() { _disableInitializers(); }
- [ok] oraclesnone: no oracle is stored at this address
    {"call": "0x085d652629635032732df136c4b593099ada33e8", "fn": "getOracleSize()(uint256)", "is": "0"}
    found: 0
- [ok] largenone: no large oracle is set, so update calls an address without code and reverts
    {"call": "0x085d652629635032732df136c4b593099ada33e8", "fn": "largeOracle()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] needslarge: installing oracles needs the large oracle's approval
    {"source": "0x085d652629635032732df136c4b593099ada33e8", "file": "WithdrawAndDepositErc20Pbc.sol", "line": 1558, "has": "require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),"}
    found: WithdrawAndDepositErc20Pbc.sol lines 1558-1558: require(largeOracle.verifyUpdate(newLargeOracleNonce, digest, signature),
- [ok] recover: a withdrawal recovers signatures only against stored oracles
    {"source": "0x085d652629635032732df136c4b593099ada33e8", "file": "WithdrawAndDepositErc20Pbc.sol", "line": 1620, "has": "require(oracles[offset] == ECDSA.recover(digest, signature),"}
    found: WithdrawAndDepositErc20Pbc.sol lines 1620-1620: require(oracles[offset] == ECDSA.recover(digest, signature),
- [ok] proxyoracles: the proxy in use holds three oracles
    {"call": "0x36a0e44c73e5a6a7727817377c0127f320a9456e", "fn": "getOracleSize()(uint256)", "is": "3"}
    found: 3
