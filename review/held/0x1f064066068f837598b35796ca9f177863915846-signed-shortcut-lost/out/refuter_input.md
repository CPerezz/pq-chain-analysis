# The author proposes: not-affected

CustomTokenFinal at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists at this address. Nothing is held here. Its code runs at 0xd0ec028a3d21533fdd200838f39c85b03679285d with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x1f064066068f837598b35796ca9f177863915846", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x1f064066068f837598b35796ca9f177863915846", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x1f064066068f837598b35796ca9f177863915846", "file": "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 21, "has": "function initiali"}
    found: @openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 21-21: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x1f064066068f837598b35796ca9f177863915846", "is": "contract"}
    found: contract, 15,661 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x1f064066068f837598b35796ca9f177863915846", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] copy: the proxy 0xd0ec028a3d21533fdd200838f39c85b03679285d runs this code with its own state
    {"storage": "0xd0ec028a3d21533fdd200838f39c85b03679285d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001f064066068f837598b35796ca9f177863915846"}
    found: 0x0000000000000000000000001f064066068f837598b35796ca9f177863915846
