# The author proposes: not-affected

AtomicSwapUpgradeable at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no owner is set at this address. Nothing is held here. Its code runs at 0x837e5a6e45f5f16c7306b591994dbd2adf09a932 with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 21, "has": "function initiali"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 21-21: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d", "is": "contract"}
    found: contract, 12,392 bytes
- [ok] no-owner: no owner is set at this address
    {"call": "0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the proxy 0x837e5a6e45f5f16c7306b591994dbd2adf09a932 runs this code with its own state
    {"storage": "0x837e5a6e45f5f16c7306b591994dbd2adf09a932", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000202bdae6ea5cb576c916cf2d2a83d5a21ea2624d"}
    found: 0x000000000000000000000000202bdae6ea5cb576c916cf2d2a83d5a21ea2624d
