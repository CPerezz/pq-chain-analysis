// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    address[] public unresolved_025e7c27; // storage slot: 0x00
    bytes32 store_a; // storage slot: 0x02
    bytes32 store_d; // storage slot: 0x03
    bytes32 store_e; // storage slot: 0x04
    
    mapping(address => uint8) storage_map_c; // storage slot: 0x01
    
    
    /// @custom:selector    0x0db02622
    /// @custom:signature   ownerCount() public view returns (uint256)
    function ownerCount() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        require(true);
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xa67dd509
    /// @custom:signature   Unresolved_a67dd509(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a67dd509(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure returns (uint256) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_a = var_a + 0xc0;
            return keccak256(memory[var_a + 0x20:var_a + 0x20 + var_h]);
        }
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0xd01aa318
    /// @custom:signature   Unresolved_d01aa318(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d01aa318(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(arg3 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0xed516d51
    /// @custom:signature   Unresolved_ed516d51(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ed516d51(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(store_d, "WTF5005");
            if (store_d == store_d * 0x41 / 0x41 | !0x41) {
                require(var_e >= store_d * 0x41, "WTF5006");
                if (0 < store_d) {
                    uint256 var_a = 0x5c + var_a + 0x20;
                    address var_o = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_e]), uint8(var_k), var_c, var_n);
                    require(memory[0x20]);
                    require(storage_map_c[address(var_o)].field_0, "WTF5007");
                }
            }
        }
    }
}