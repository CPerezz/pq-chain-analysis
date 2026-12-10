# The author proposes: not-affected

PYUSDX at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists at this address. Nothing is held here. Its code runs at 0xebdb0942ce16386ab90718c7bd10c91cdb66b14d with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x0568d0a74145fd557b3541897bc6878f5c6e9c8c", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x0568d0a74145fd557b3541897bc6878f5c6e9c8c", "file": "lib/evm-m-extensions/lib/common/lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: lib/evm-m-extensions/lib/common/lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x0568d0a74145fd557b3541897bc6878f5c6e9c8c", "file": "lib/evm-m-extensions/lib/common/lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol", "line": 21, "has": "function initiali"}
    found: lib/evm-m-extensions/lib/common/lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/Initializable.sol lines 21-21: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x0568d0a74145fd557b3541897bc6878f5c6e9c8c", "is": "contract"}
    found: contract, 24,485 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x0568d0a74145fd557b3541897bc6878f5c6e9c8c", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] copy: the proxy 0xebdb0942ce16386ab90718c7bd10c91cdb66b14d runs this code with its own state
    {"storage": "0xebdb0942ce16386ab90718c7bd10c91cdb66b14d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000568d0a74145fd557b3541897bc6878f5c6e9c8c"}
    found: 0x0000000000000000000000000568d0a74145fd557b3541897bc6878f5c6e9c8c
