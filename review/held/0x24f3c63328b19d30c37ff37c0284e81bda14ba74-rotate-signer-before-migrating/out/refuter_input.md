# The author proposes: not-affected

GORJSAccessPass at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists and no owner is set at this address. Nothing is held here. Its code runs at 0xdb9d073439e5064312c60de43083071835d64998 with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled
    {"storage": "0x24f3c63328b19d30c37ff37c0284e81bda14ba74", "slot": "0x0", "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] lock-slot: Initializable's version is the first field of the storage
    {"source": "0x24f3c63328b19d30c37ff37c0284e81bda14ba74", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 62, "has": "_initialized"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 62-62: uint8 private _initialized;
- [ok] disable: the code disables its initializers
    {"source": "0x24f3c63328b19d30c37ff37c0284e81bda14ba74", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 52, "has": "_disableInitializers"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 52-52: * _disableInitializers();
- [ok] initializer: the code is set up through an initializer
    {"source": "0x24f3c63328b19d30c37ff37c0284e81bda14ba74", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 23, "has": "function initiali"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 23-23: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x24f3c63328b19d30c37ff37c0284e81bda14ba74", "is": "contract"}
    found: contract, 17,559 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x24f3c63328b19d30c37ff37c0284e81bda14ba74", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-owner: no owner is set at this address
    {"call": "0x24f3c63328b19d30c37ff37c0284e81bda14ba74", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the proxy 0xdb9d073439e5064312c60de43083071835d64998 runs this code with its own state
    {"storage": "0xdb9d073439e5064312c60de43083071835d64998", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000024f3c63328b19d30c37ff37c0284e81bda14ba74"}
    found: 0x00000000000000000000000024f3c63328b19d30c37ff37c0284e81bda14ba74
