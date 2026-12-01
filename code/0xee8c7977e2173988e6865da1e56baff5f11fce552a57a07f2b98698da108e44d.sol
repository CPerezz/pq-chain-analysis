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
    bytes32 store_c; // storage slot: 0x02
    uint8 store_b; // storage slot: 0x02
    
    mapping(address => uint8) storage_map_a; // storage slot: 0x01
    
    error CustomError_00000000();
    event Event_0909e8f7();
    
    /// @custom:selector    0x39125215
    /// @custom:signature   Unresolved_39125215(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_39125215(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg5 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x39cd88a3
    /// @custom:signature   Unresolved_39cd88a3(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_39cd88a3(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x736c0d5b
    /// @custom:signature   Unresolved_736c0d5b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_736c0d5b(address arg0) public view returns (bool) {
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0xa0b7967b
    /// @custom:signature   Unresolved_a0b7967b() public view returns (uint256)
    function Unresolved_a0b7967b() public view returns (uint256) {
        if (0 >= 0x0a && 0x01 <= 0x01) {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xabe3219c
    /// @custom:signature   Unresolved_abe3219c() public view returns (bool)
    function Unresolved_abe3219c() public view returns (bool) {
        return store_b;
    }
    
    /// @custom:selector    0xfc0f392d
    /// @custom:signature   Unresolved_fc0f392d() public
    function Unresolved_fc0f392d() public {
        require(storage_map_a[msg.sender].field_0, CustomError_217a40d3());
        store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
        emit Event_0909e8f7(msg.sender);
    }
}