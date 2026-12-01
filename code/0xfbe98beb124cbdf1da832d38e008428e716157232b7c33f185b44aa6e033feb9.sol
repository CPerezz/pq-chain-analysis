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
    bytes32 store_c; // storage slot: 0x00
    bytes32 store_a; // storage slot: 0x01
    address[] public unresolved_aa5df9e2; // storage slot: 0x03
    address store_d; // storage slot: 0x04
    
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0xeb8295da
    /// @custom:signature   Unresolved_eb8295da(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, address arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_eb8295da(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, address arg5, uint256 arg6) public {
        uint256 var_a = 0x20 + (0x20 * msg.data[0x04 + arg2] + var_a);
        (bool success, bytes memory ret0) = address(store_d).Unresolved_56b16cd5(var_v); // delegatecall
        require(success);
    }
}