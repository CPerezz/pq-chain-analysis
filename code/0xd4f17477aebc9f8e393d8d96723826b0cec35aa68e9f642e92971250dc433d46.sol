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
    address public unresolved_8da5cb5b; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x01
    
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x00
    
    
    /// @custom:selector    0x19ab453c
    /// @custom:signature   Unresolved_19ab453c(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19ab453c(address arg0) public {
        require(true);
        require(!unresolved_8da5cb5b, "Signer is already set");
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
    }
    
    /// @custom:selector    0x45a50ea2
    /// @custom:signature   Unresolved_45a50ea2(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_45a50ea2(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f)) < var_a | 0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f)) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (msg.data[0x04 + arg2] + (0x04 + arg2)));
        require(arg3 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x53937279
    /// @custom:signature   Unresolved_53937279(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_53937279(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) < var_a | 0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x564b81ef
    /// @custom:signature   Unresolved_564b81ef() public view returns (uint256)
    function Unresolved_564b81ef() public view returns (uint256) {
        return block.chainid;
    }
    
    /// @custom:selector    0x95b52456
    /// @custom:signature   Unresolved_95b52456(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_95b52456(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) < var_a | 0x20 + (var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f)) > 0xffffffffffffffff));
        require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb8d1fbf0
    /// @custom:signature   Unresolved_b8d1fbf0(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8d1fbf0(uint256 arg0) public view returns (uint256) {
        return storage_map_c[arg0];
    }
}