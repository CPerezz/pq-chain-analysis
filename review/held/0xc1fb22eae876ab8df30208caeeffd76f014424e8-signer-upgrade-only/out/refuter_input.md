# The author proposes: not-affected

This address is the implementation code behind the proxy 0x0000198c940d8cd70cb9acec5e3af8216ac57d2f and is not in use on its own: its constructor disabled the initializers, its owner is unset and it holds nothing. The proxy runs the cosigner check with its own state and has its own card.

# The author's checks, as run

- [ok] proxyimpl: the proxy runs this address as its implementation
    {"storage": "0x0000198c940d8cd70cb9acec5e3af8216ac57d2f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000c1fb22eae876ab8df30208caeeffd76f014424e8"}
    found: 0x000000000000000000000000c1fb22eae876ab8df30208caeeffd76f014424e8
- [ok] disable: the constructor disables the initializers
    {"source": "0xc1fb22eae876ab8df30208caeeffd76f014424e8", "file": "src/strategies/BaseStrategy.sol", "lines": [150, 151], "has": "_disableInitializers();"}
    found: src/strategies/BaseStrategy.sol lines 150-151: constructor() { _disableInitializers();
- [ok] owner: no owner is set here, so no owner-only function or upgrade can run
    {"call": "0xc1fb22eae876ab8df30208caeeffd76f014424e8", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] supply: no tokens exist at this address
    {"call": "0xc1fb22eae876ab8df30208caeeffd76f014424e8", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] bal: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc1fb22eae876ab8df30208caeeffd76f014424e8"], "is": "0"}
    found: 0
