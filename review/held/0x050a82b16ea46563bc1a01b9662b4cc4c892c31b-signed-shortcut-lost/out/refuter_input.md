# The author proposes: not-affected

CollectionToken at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here: no token exists and no owner is set at this address. Nothing is held here. Its code runs at 0xf043c9ee276336482a14c553296f5f52e64f8607 with that account's own state, which is a row of its own. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] locked: OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled
    {"storage": "0x050a82b16ea46563bc1a01b9662b4cc4c892c31b", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 18446744073709551615}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] lock-slot: Initializable keeps its version in that slot
    {"source": "0x050a82b16ea46563bc1a01b9662b4cc4c892c31b", "file": "lib/v4-hooks-public/lib/openzeppelin-contracts/contracts/proxy/utils/Initializable.sol", "line": 77, "has": "f0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"}
    found: lib/v4-hooks-public/lib/openzeppelin-contracts/contracts/proxy/utils/Initializable.sol lines 77-77: bytes32 private constant INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00;
- [ok] initializer: the code is set up through an initializer
    {"source": "0x050a82b16ea46563bc1a01b9662b4cc4c892c31b", "file": "lib/v4-hooks-public/lib/openzeppelin-contracts/contracts/proxy/utils/Initializable.sol", "line": 21, "has": "function initiali"}
    found: lib/v4-hooks-public/lib/openzeppelin-contracts/contracts/proxy/utils/Initializable.sol lines 21-21: * function initialize() initializer public {
- [ok] code: the address holds contract code
    {"code": "0x050a82b16ea46563bc1a01b9662b4cc4c892c31b", "is": "contract"}
    found: contract, 6,830 bytes
- [ok] no-supply: no token exists at this address
    {"call": "0x050a82b16ea46563bc1a01b9662b4cc4c892c31b", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] no-owner: no owner is set at this address
    {"call": "0x050a82b16ea46563bc1a01b9662b4cc4c892c31b", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] copy: the code at 0xf043c9ee276336482a14c553296f5f52e64f8607 delegates to this address: it runs this code with its own state
    {"bytecode": "0xf043c9ee276336482a14c553296f5f52e64f8607", "has": "050a82b16ea46563bc1a01b9662b4cc4c892c31b"}
    found: present in 44 bytes
