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
    uint256 public constant getRequired = 2;
    uint256 public constant MAX_OWNER_COUNT = 9;
    
    address store_a; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x02
    
    
    /// @custom:selector    0x736a2684
    /// @custom:signature   Unresolved_736a2684(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_736a2684(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0xc6a2a9f1
    /// @custom:signature   Unresolved_c6a2a9f1() public view returns (uint256)
    function Unresolved_c6a2a9f1() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0xef6ddaaf
    /// @custom:signature   Unresolved_ef6ddaaf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ef6ddaaf(address arg0) public pure {
        require(true);
    }
}