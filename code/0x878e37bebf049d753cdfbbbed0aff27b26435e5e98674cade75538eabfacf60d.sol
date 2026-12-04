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
    bytes32 store_g; // storage slot: 0x00
    address store_h; // storage slot: 0x01
    bytes32 store_f; // storage slot: 0x01
    address public unresolved_b97a2319; // storage slot: 0x02
    bytes32 store_d; // storage slot: 0x03
    
    mapping(address => bytes32) storage_map_c; // storage slot: 0x04
    mapping(address => bytes32) storage_map_a; // storage slot: 0x05
    
    event Event_8be0079c();
    event OwnershipTransferStarted(address, address);
    
    /// @custom:selector    0xff08e07b
    /// @custom:signature   batchCall(address[] arg0, bytes[] arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function batchCall(address[] arg0, bytes[] arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xdf7f453b
    /// @custom:signature   isSuperAdmin(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isSuperAdmin(address arg0) public view returns (bool) {
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0xd3b86141
    /// @custom:signature   toggleAdmin(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function toggleAdmin(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        storage_map_c[arg0] = !storage_map_c[arg0].field_0 | storage_map_c[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0xd7fbbe61
    /// @custom:signature   toggleSuperAdmin(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function toggleSuperAdmin(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        storage_map_a[arg0] = !storage_map_a[arg0].field_0 | storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
    }
    
    /// @custom:selector    0x09b1fa4b
    /// @custom:signature   Unresolved_09b1fa4b(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_09b1fa4b(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 >= msg.data[0x04 + arg0]) {
            uint256 var_i = 0x20 + var_i + (msg.data[0x04 + arg0] << 0x05) + 0xe0;
            return keccak256(memory[0x20 + var_i:0x20 + var_i + var_k]);
        } else {
            require(msg.data[0x04 + arg0 + 0x20] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1 + (msg.data.length - (0x04 + arg0 + 0x20)));
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
        }
    }
    
    /// @custom:selector    0x0dfa683e
    /// @custom:signature   Unresolved_0dfa683e(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_0dfa683e(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x24d7806c
    /// @custom:signature   Unresolved_24d7806c(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_24d7806c(address arg0) public view returns (bool) {
        require(true);
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x6caefdc2
    /// @custom:signature   Unresolved_6caefdc2(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6caefdc2(uint256 arg0) public view returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (!msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_f);
            } else {
                if (msg.data[0x04 + arg0] && (type(uint256).max + msg.data[0x04 + arg0] < msg.data[0x04 + arg0] && (type(uint256).max + msg.data[0x04 + arg0] < var_f && !(type(uint256).max + msg.data[0x04 + arg0])))) {
                    return abi.encodePacked(0x20, var_f);
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        store_g = store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == store_h, "Ownable2Step: caller is not the new owner");
        store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        store_g = msg.sender | store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0xa21bd3a7
    /// @custom:signature   Unresolved_a21bd3a7(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a21bd3a7(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_h;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_f = arg0 | store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xb8a4e151
    /// @custom:signature   withdrawNonce() public view returns (uint256)
    function withdrawNonce() public view returns (uint256) {
        return store_d;
    }
}