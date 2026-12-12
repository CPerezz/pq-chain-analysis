# The author proposes: not-affected

At block 26,438,999 the pool had never been set up: its initialize has never run, so the owner, the operator, the trusted notary key, the bond contract and both token addresses read zero, no pending staker or claimer exists and no ETH is held. A token-fee unstake must carry the notary's signature, recovered with ECDSA and compared with that unset key; the recovery library reverts when the precompile returns zero, so the comparison cannot pass, today or under the change. Run at the block: a valid signature by a working account returns false, and the signed unstake reverts with the fee-signature error. The branch that takes no signature never recovers one, and it too cannot complete here. No live owner can set a new key, because the setter is owner-only and the owner slot is zero; only the unconsumed public initializer could start the pool fresh, setting an owner and a key together, so no key holder exists to migrate. The study's reads give this address no call in the 90 days to the block and 14 calls across the three addresses running this code, so the used copies are the family's other addresses, each a row of its own; the change reaches nothing here.

# The author's checks, as run

- [ok] code: the address runs the 15,167-byte verified pool contract itself, not a proxy, clone or delegation
    {"code": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "is": "contract", "bytes": 15167}
    found: contract, 15,167 bytes
- [ok] uninit: the initializer flag is at its default: the pool's initialize has never run, so every setting below is a default value
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0x0", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: no owner: nobody can call the owner-only setter of the notary key
    {"call": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] notary: the trusted notary key the signature is compared with is unset
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0x7", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] operator: the operator is unset as well
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0x6", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] bond: the bond contract the unstake paths call is unset
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0xa", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] tokpol: the staking token the pool would move is unset
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0xf", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] tokankr: the fee token the signed path would transfer is unset
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0x10", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] stakes: the pending-staker list is empty: no user's stake sits in this pool
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0x5", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] claims: the pending-claimer list is empty: no user waits on this pool to pay out
    {"storage": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "slot": "0xd", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] ethbalance: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd"], "is": 0}
    found: 0
- [ok] unstakefn: the unstake entry points take a fee, a use-before block and one signature, and hand all three to the fee collector in the same call
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "contracts/upgrades/PolygonPool_R8.sol", "lines": [269, 270], "has": "_collectFee(msg.sender, fee, useBeforeBlock, signature);"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 269-270: function unstake(uint256 amount, uint256 fee, uint256 useBeforeBlock, bytes memory signature) override external payable 
- [ok] sigcollect: a token-fee unstake must pass the fee-signature check before the token fee moves
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "contracts/upgrades/PolygonPool_R8.sol", "lines": [333, 339], "has": "PolygonPool: invalid unstake fee signature"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 333-339: } else { require(block.number < useBeforeBlock, "PolygonPool: fee approval expired"); require( _checkUnstakeAnkrFeeSigna
- [ok] nosigpath: the unstake branch that takes no signature collects an ETH fee and never recovers a signature
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "contracts/upgrades/PolygonPool_R8.sol", "line": 328, "has": "if (fee == 0 && useBeforeBlock == 0) {"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 328-328: if (fee == 0 && useBeforeBlock == 0) {
- [ok] sigcheck: the signature check recovers with ECDSA and compares the result with the stored notary key
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "contracts/upgrades/PolygonPool_R8.sol", "line": 488, "has": "ECDSAUpgradeable.recover(payloadHash, signature) == _notary"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 488-488: return ECDSAUpgradeable.recover(payloadHash, signature) == _notary;
- [ok] recoverzero: the recovery library reverts when the precompile returns zero, so a comparison against a zero key can never be true
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [170, 172], "has": "if (signer == address(0))"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 170-172: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] setnotary: the trusted key is replaceable by the owner alone
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "contracts/upgrades/PolygonPool_R8.sol", "lines": [451, 452], "has": "function setNotary(address notary) public onlyOwner"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 451-452: function setNotary(address notary) public onlyOwner { _notary = notary;
- [ok] initpublic: initialize is public and the initializer is unconsumed, so anyone could start the pool fresh
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "contracts/upgrades/PolygonPool_R8.sol", "line": 70, "has": "public initializer {"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 70-70: function initialize(address operator, address polygonToken, address ankrToken, address feeCollector) public initializer 
- [ok] initnotary: initialize sets the notary from its operator argument; the owner it creates is its caller
    {"source": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "file": "contracts/upgrades/PolygonPool_R8.sol", "line": 75, "has": "_notary = operator;"}
    found: /contracts/upgrades/PolygonPool_R8.sol lines 75-75: _notary = operator;
- [ok] execfalse: a valid signature over this pool by a working account returns false: the comparison target is unset (run at the block)
    {"call": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "fn": "_checkUnstakeAnkrFeeSignature(uint256,uint256,address,bytes)(bool)", "args": [1, 26439000, "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x69350a79d1469423fe08b5db85c9a7e55410e445d91a1e72144523df7dce91f8682c84fd4a8aa8966502bc784ecd7dcad68c8d59f25d15f246c863115532873f1b"], "is": false}
    found: False
- [ok] execunstake: the signed unstake path fails end to end as it stands (run at the block)
    {"call": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "fn": "unstake(uint256,uint256,uint256,bytes)", "args": [1000000000000000000, 1, 26439000, "0x69350a79d1469423fe08b5db85c9a7e55410e445d91a1e72144523df7dce91f8682c84fd4a8aa8966502bc784ecd7dcad68c8d59f25d15f246c863115532873f1b"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "reverts_with": "PolygonPool: invalid unstake fee signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: PolygonPool: invalid unstake fee signature', 'data': '0x08c379a0000000000000000000000000000000000000000000)
- [ok] execnosig: even the branch without a signature cannot complete here: with the bond contract unset the call reverts (run at the block)
    {"call": "0x8121a7c1946558cca0c4fd1ec15f455ef03cd0cd", "fn": "unstake(uint256,uint256,uint256,bytes)", "args": [1000000000000000000, 0, 0, "0x"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
