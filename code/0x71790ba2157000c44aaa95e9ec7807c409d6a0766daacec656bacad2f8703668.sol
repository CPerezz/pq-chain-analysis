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
    mapping(uint256 => bytes32) storage_map_a; // storage slot: 0x00
    
    error DMF();
    
    /// @custom:selector    0x96fc3511
    /// @custom:signature   sigs(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function sigs(bytes32 arg0) public view returns (uint256) {
        return storage_map_a[arg0];
    }
    
    /// @custom:selector    0x29451959
    /// @custom:signature   Unresolved_29451959(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_29451959(uint256 arg0) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(0x938097d831678e93f3a1608b74d08b5a434e5d83).Unresolved_00000000(var_j); // delegatecall
        require(success, CustomError_074c5f7b());
    }
}