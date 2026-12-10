# The author proposes: not-affected

ZkSync at this address is a retired implementation in exodus mode, which the code only ever turns on, so commitBlocks (which requires exodus mode off) can never run and no signed ChangePubKey is ever checked here; its governance is also unset and its initializer reverts. Users did deposit here directly (about 1.47 ETH), but the ways out need no signature. Anyone can open the security-council signature path here with upgrade(), but it only shortens this address's own notice period, which protects nothing. The live zkSync Lite proxy runs other code, at 0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff. Not affected.

# The author's checks, as run

- [ok] no-governance: the governance slot (Storage.sol line 34, fourth slot) is empty at this address
    {"storage": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "slot": 3, "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] validator-gate: commitBlocks, where ChangePubKey signatures are checked, first asks the governance contract, which is unset here
    {"source": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "file": "cache/solpp-generated-contracts/ZkSync.sol", "line": 427, "has": "governance.requireActiveValidator(msg.sender);"}
    found: cache/solpp-generated-contracts/ZkSync.sol lines 427-427: governance.requireActiveValidator(msg.sender);
- [ok] lock-set: the reentrancy slot was set by the constructor
    {"storage": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "slot": "0x8e94fed44239eb2314ab7a406345e6c5a8f0ccedf3b600de3d004e672c33abf4", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] init-guard: initialization requires the reentrancy slot to be empty
    {"source": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "file": "cache/solpp-generated-contracts/ReentrancyGuard.sol", "line": 52, "has": "require(lockSlotOldValue == 0, \"1B\");"}
    found: cache/solpp-generated-contracts/ReentrancyGuard.sol lines 52-52: require(lockSlotOldValue == 0, "1B");
- [ok] init-reverts: initialize cannot be called at this address
    {"call": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "fn": "initialize(bytes)()", "args": ["0x"], "reverts_with": "1B"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: 1B', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000)
- [ok] proxy-target: the zkSync Lite proxy runs the code at 0x803b96fa..., not this address
    {"call": "0xabea9132b05a70803a4e85094fd0e1800777fbef", "fn": "getTarget()(address)", "is": "0x803B96fA3cE086A722CB6C1e2C79D304c8a263Ff"}
    found: 0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff
- [ok] other-code: the proxy's implementation is different code (23,642 bytes; this address holds 23,203)
    {"code": "0x803b96fa3ce086a722cb6c1e2c79d304c8a263ff", "is": "contract", "bytes": 23642}
    found: contract, 23,642 bytes
- [ok] exodus: the contract is in exodus mode at the block
    {"call": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "fn": "exodusMode()(bool)", "is": "true"}
    found: True
- [ok] require-active: requireActive reverts while exodus mode is on
    {"source": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "file": "cache/solpp-generated-contracts/Storage.sol", "lines": [184, 185], "has": "require(!exodusMode, \"L\");"}
    found: cache/solpp-generated-contracts/Storage.sol lines 184-185: function requireActive() internal view { require(!exodusMode, "L"); // exodus mode activated
- [ok] commit-guards: commitBlocks first requires exodus mode off and an active validator from governance
    {"source": "0x8e972b354e6933275513c355ee14d44a832ad2d9", "file": "cache/solpp-generated-contracts/ZkSync.sol", "lines": [422, 427], "has": "requireActive();"}
    found: cache/solpp-generated-contracts/ZkSync.sol lines 422-427: function commitBlocks(StoredBlockInfo memory _lastCommittedBlockData, CommitBlockInfo[] calldata _newBlocksData) externa
