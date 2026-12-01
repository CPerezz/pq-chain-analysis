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
    uint256 public constant unresolved_4325fa47 = 1;
    uint256 public constant unresolved_7ae4b2b5 = 0;
    
    address public unresolved_8da5cb5b; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x01
    
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x00
    
    
    /// @custom:selector    0x19ab453c
    /// @custom:signature   Unresolved_19ab453c(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19ab453c(address arg0) public {
        require(true);
        require(!unresolved_8da5cb5b, "Owner is already set");
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
    }
    
    /// @custom:selector    0x412ae033
    /// @custom:signature   Unresolved_412ae033(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_412ae033(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(!(var_a + 0x80 < var_a | var_a + 0x80 > 0xffffffffffffffff));
        uint256 var_a = var_a + 0x80;
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(msg.data[0x04 + arg0 + 0x40] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]])) < var_a | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]])) > 0xffffffffffffffff));
        uint256 var_a = var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]));
        require(msg.data[0x04 + arg0 + 0x60] < 0x03);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x564b81ef
    /// @custom:signature   Unresolved_564b81ef() public view returns (uint256)
    function Unresolved_564b81ef() public view returns (uint256) {
        return block.chainid;
    }
    
    /// @custom:selector    0x617f32e3
    /// @custom:signature   Unresolved_617f32e3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_617f32e3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg0] + 0x20) > 0xffffffffffffffff));
        uint256 var_a = var_a + (0x20 * msg.data[0x04 + arg0] + 0x20);
        if (0 >= msg.data[0x04 + arg0]) {
            require(arg1 <= 0xffffffffffffffff);
        } else {
            if (!(var_a + 0xa0 < var_a | var_a + 0xa0 > 0xffffffffffffffff)) {
                uint256 var_a = var_a + 0xa0;
                if (msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20] == address(msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20]) && (msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x40] <= 0xffffffffffffffff && (msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x40]] <= 0xffffffffffffffff && !(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x40]])) < var_a | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x40]])) > 0xffffffffffffffff)))) {
                    uint256 var_a = var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x40]]));
                    if (0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x40] + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x40]] + 0x20 <= msg.data.length) {
                        require(msg.data[0x04 + arg0 + msg.data[0x20 + (0x04 + arg0)] + 0x20 + 0x80] < 0x03);
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xb8d1fbf0
    /// @custom:signature   Unresolved_b8d1fbf0(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8d1fbf0(uint256 arg0) public view returns (uint256) {
        return storage_map_c[arg0];
    }
}