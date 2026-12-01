# The author proposes: not-affected

The fixed-signer path (completeUnlock, two signer signatures) belongs to the Custodian contract in the same source file and is absent from this deployment's code. ERC20Impl's only recovery is enableSweep, which sweeps the balance of whoever signed, with no fixed key.

# The author's checks, as run

- [ok] custodian: completeUnlock is defined in contract Custodian
    {"source": "0x0d009397936018a2774a33ca11ed530d80c9ae5d", "file": "ERC20Impl.sol", "line": 104, "has": "contract Custodian {"}
    found: ERC20Impl.sol lines 104-104: contract Custodian {
- [ok] impl: this address runs ERC20Impl, a separate contract
    {"source": "0x0d009397936018a2774a33ca11ed530d80c9ae5d", "file": "ERC20Impl.sol", "line": 911, "has": "contract ERC20Impl is CustodianUpgradeable {"}
    found: ERC20Impl.sol lines 911-911: contract ERC20Impl is CustodianUpgradeable {
- [ok] cuabsent: completeUnlock (0x3b3d5b88) is not in this address's code
    {"selector": "0x0d009397936018a2774a33ca11ed530d80c9ae5d", "fn": "completeUnlock(bytes32,uint8,bytes32,bytes32,uint8,bytes32,bytes32)", "absent": true}
    found: 0x3b3d5b88 absent
- [ok] sweep: enableSweep is this code's function
    {"selector": "0x0d009397936018a2774a33ca11ed530d80c9ae5d", "fn": "enableSweep(uint8[],bytes32[],bytes32[],address)"}
    found: 0xb7279ca6 present
- [ok] sweeprec: enableSweep recovers the account whose own balance is swept, not a fixed signer
    {"source": "0x0d009397936018a2774a33ca11ed530d80c9ae5d", "file": "ERC20Impl.sol", "line": 1254, "has": "address from = ecrecover("}
    found: ERC20Impl.sol lines 1254-1254: address from = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32",sweepMsg)), _vs[i], _rs[i], _ss[i
