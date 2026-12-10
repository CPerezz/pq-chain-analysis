# The author proposes: not-affected

StakedCap at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists at this address. Nothing is held here. Its code runs at 0x88887be419578051ff9f4eb6c858a951921d8888 with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31", "file": "node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31", "file": "contracts/interfaces/IAccessControl.sol", "line": 13, "has": "function initiali"}
    found: contracts/interfaces/IAccessControl.sol lines 13-13: function initialize(address _admin) external;
- [ok] code: the address holds contract code
    {"code": "0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31", "is": "contract"}
    found: contract, 11,056 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x42c0e0ef7c2f35de073f4d6f9c0e4483429c3d31", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] copy: the proxy 0x88887be419578051ff9f4eb6c858a951921d8888 runs this code with its own state
    {"storage": "0x88887be419578051ff9f4eb6c858a951921d8888", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000042c0e0ef7c2f35de073f4d6f9c0e4483429c3d31"}
    found: 0x00000000000000000000000042c0e0ef7c2f35de073f4d6f9c0e4483429c3d31
