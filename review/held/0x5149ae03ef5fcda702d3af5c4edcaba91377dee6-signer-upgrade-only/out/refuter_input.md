# The author proposes: not-affected

This address is the IMDReleaseStrategy implementation, not a strategy in use. Its constructor disabled initializers, so it has no owner, no collection and holds nothing; the co-signer key it checks is used by the proxies that run this code, each its own finding.

Questions:
- Which proxies point at implementation 0x5149ae03ef5fcda702d3af5c4edcaba91377dee6? Read Upgraded(address) logs (topic 0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b, topic1 = this address) so each proxy is added as its own row.

# The author's checks, as run

- [ok] disable: the constructor disables initializers on the implementation
    {"source": "0x5149ae03ef5fcda702d3af5c4edcaba91377dee6", "file": "src/strategies/BaseStrategy.sol", "lines": [150, 152], "has": "_disableInitializers();"}
    found: src/strategies/BaseStrategy.sol lines 150-152: constructor() { _disableInitializers(); }
- [ok] initslot: Solady's initializable slot holds the disabled marker: initialize can never run here
    {"storage": "0x5149ae03ef5fcda702d3af5c4edcaba91377dee6", "slot": "0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf601132", "is": "0x000000000000000000000000000000000000000000000001fffffffffffffffe"}
    found: 0x000000000000000000000000000000000000000000000001fffffffffffffffe
- [ok] owner: the implementation has no owner
    {"call": "0x5149ae03ef5fcda702d3af5c4edcaba91377dee6", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] collection: no NFT collection is set: no strategy runs at this address
    {"call": "0x5149ae03ef5fcda702d3af5c4edcaba91377dee6", "fn": "collection()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] funds: the implementation holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x5149ae03ef5fcda702d3af5c4edcaba91377dee6"], "is": "0"}
    found: 0
- [ok] cosigner: the co-signer is an immutable of the code, shared by every proxy that runs it
    {"source": "0x5149ae03ef5fcda702d3af5c4edcaba91377dee6", "file": "src/strategies/IMDReleaseStrategy.sol", "line": 30, "has": "address public immutable COSIGNER;"}
    found: src/strategies/IMDReleaseStrategy.sol lines 30-30: address public immutable COSIGNER;
