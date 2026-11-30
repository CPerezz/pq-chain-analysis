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
    bytes32 store_c; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x02
    address store_a; // storage slot: 0x04
    
    
    /// @custom:selector    0x025e7c27
    /// @custom:signature   Unresolved_025e7c27(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_025e7c27(uint256 arg0) public view returns (address) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 < store_a);
        return store_a[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0xa0ab9653
    /// @custom:signature   Unresolved_a0ab9653(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a0ab9653(uint256 arg0, uint256 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x0100);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            if (0x04 + arg0 + 0x20 >= 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                require(arg1 <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
            } else {
                require(msg.data[0x04 + arg0 + 0x20] == uint8(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_a);
        return abi.encodePacked(var_a + 0x20 - var_a, var_f);
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        return store_c;
    }
}