# The author proposes: not-affected

AllowlistV4_2 at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no owner is set at this address. Nothing is held here. Its code runs at 0xbcbc2b4fb2abe1c598c9ea91e0b03338e4728d1f with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x2151706cb4763c20381a8860e25a713f6e1e3b93", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x2151706cb4763c20381a8860e25a713f6e1e3b93", "file": "protocol/allowlist/src/v4.2/AllowlistV4_2.sol", "line": 412, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: protocol/allowlist/src/v4.2/AllowlistV4_2.sol lines 412-412: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x2151706cb4763c20381a8860e25a713f6e1e3b93", "file": "protocol/allowlist/src/v4.2/AllowlistV4_2.sol", "line": 356, "has": "function initiali"}
    found: protocol/allowlist/src/v4.2/AllowlistV4_2.sol lines 356-356: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x2151706cb4763c20381a8860e25a713f6e1e3b93", "is": "contract"}
    found: contract, 6,691 bytes
- [ok] no-owner: no owner is set at this address
    {"call": "0x2151706cb4763c20381a8860e25a713f6e1e3b93", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the proxy 0xbcbc2b4fb2abe1c598c9ea91e0b03338e4728d1f runs this code with its own state
    {"storage": "0xbcbc2b4fb2abe1c598c9ea91e0b03338e4728d1f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000002151706cb4763c20381a8860e25a713f6e1e3b93"}
    found: 0x0000000000000000000000002151706cb4763c20381a8860e25a713f6e1e3b93
