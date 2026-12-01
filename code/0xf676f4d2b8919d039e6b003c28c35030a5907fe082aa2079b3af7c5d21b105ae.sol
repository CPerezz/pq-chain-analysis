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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x00
    
    mapping(address => mapping(uint256 => bytes32)) storage_map_b; // storage slot: 0x02
    
    event Event_8be0079c();
    event Redeemed(address, uint256);
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(address(this).balance >= arg0);
        payable(address(msg.sender)).transfer(arg0);
        require(success);
    }
    
    /// @custom:selector    0x41c0e1b5
    /// @custom:signature   Unresolved_41c0e1b5() public
    function Unresolved_41c0e1b5() public {
        require(msg.sender == unresolved_8da5cb5b);
        selfdestruct(msg.sender);
    }
    
    /// @custom:selector    0xa90ae887
    /// @custom:signature   Unresolved_a90ae887(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a90ae887(uint256 arg0, uint256 arg1, uint256 arg2) public {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg2]) / 0x20 * 0x20);
        require(address(this).balance >= arg0);
        require(!storage_map_b[msg.sender][arg1].field_0);
        require(var_k == 0x41);
        uint256 var_a = 0x20 + var_a;
        address var_s = ecrecover(keccak256(memory[var_a:var_a + (0x20 + (0x1c + var_a) - var_a)]), uint8(var_n), var_p, var_r);
        require(memory[(memory[0x40] - 0x20)]);
        require(address(var_s) == 0x1b5722b86f72293b3d4baf81fcdb9f4342846fb2);
        storage_map_b[msg.sender][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[msg.sender][arg1];
        payable(address(msg.sender)).transfer(arg0);
        require(success);
        emit Redeemed(msg.sender, arg0);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0 != 0);
        store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}