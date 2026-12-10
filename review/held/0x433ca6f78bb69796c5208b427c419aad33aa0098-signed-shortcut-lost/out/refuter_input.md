# The author proposes: not-affected

ConcreteToken at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists and no owner is set at this address. Nothing is held here. Its code runs at 0x0a092e544da31150b439a1aaa1a3a2214a867f46 with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x433ca6f78bb69796c5208b427c419aad33aa0098", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x433ca6f78bb69796c5208b427c419aad33aa0098", "file": "node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x433ca6f78bb69796c5208b427c419aad33aa0098", "file": "node_modules/@concrete-xyz/concrete-token/src/ConcreteToken.sol", "line": 98, "has": "function initiali"}
    found: node_modules/@concrete-xyz/concrete-token/src/ConcreteToken.sol lines 98-98: function initializeV2(uint256 cap_) public onlyRole(DEFAULT_ADMIN_ROLE) reinitializer(2) {
- [ok] code: the address holds contract code
    {"code": "0x433ca6f78bb69796c5208b427c419aad33aa0098", "is": "contract"}
    found: contract, 10,268 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x433ca6f78bb69796c5208b427c419aad33aa0098", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-owner: no owner is set at this address
    {"call": "0x433ca6f78bb69796c5208b427c419aad33aa0098", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the proxy 0x0a092e544da31150b439a1aaa1a3a2214a867f46 runs this code with its own state
    {"storage": "0x0a092e544da31150b439a1aaa1a3a2214a867f46", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000433ca6f78bb69796c5208b427c419aad33aa0098"}
    found: 0x000000000000000000000000433ca6f78bb69796c5208b427c419aad33aa0098
