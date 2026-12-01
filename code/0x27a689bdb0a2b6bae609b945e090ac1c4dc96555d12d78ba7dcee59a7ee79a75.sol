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
    uint256 public constant PRECISION = 1000000000000000000;
    uint256 public constant unresolved_313ce567 = 18;
    
    bytes32 store_b; // storage slot: 0x00
    bytes store_a; // storage slot: 0x01
    
    mapping(address => bytes) storage_map_c; // storage slot: 0x0102
    mapping(address => bytes) storage_map_e; // storage slot: 0x0103
    mapping(bytes32 => bytes) storage_map_d; // storage slot: 0x0105
    
    
    /// @custom:selector    0x472d71d1
    /// @custom:signature   ecrecoverDecode(bytes32 arg0, bytes32 arg1, bytes32 arg2, bytes1 arg3) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function ecrecoverDecode(bytes32 arg0, bytes32 arg1, bytes32 arg2, bytes1 arg3) public returns (address) {
        if (uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000) != 0) {
            if (uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000) != 0x01) {
                address var_g = ecrecover(arg0, uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000), arg1, arg2);
            } else {
                address var_g = ecrecover(arg0, uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x1b), arg1, arg2);
            }
            require(memory[(memory[0x40] - 0x20)]);
            return address(var_g);
        }
    }
    
    /// @custom:selector    0x4123cb6b
    /// @custom:signature   m_numOwners() public view returns (uint256)
    function m_numOwners() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x746c9171
    /// @custom:signature   m_required() public view returns (uint256)
    function m_required() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x86435354
    /// @custom:signature   Unresolved_86435354(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_86435354(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3) public returns (address) {
        if (uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000) != 0) {
            if (uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000) != 0x01) {
                address var_g = ecrecover(arg0, uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000), arg1, arg2);
            } else {
                address var_g = ecrecover(arg0, uint8((0xff00000000000000000000000000000000000000000000000000000000000000 & arg3) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x1b), arg1, arg2);
            }
            require(memory[(memory[0x40] - 0x20)]);
            return address(var_g);
        }
    }
    
    /// @custom:selector    0x88671ad4
    /// @custom:signature   Unresolved_88671ad4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_88671ad4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6) public returns (bytes memory) {
        require(storage_map_c[msg.sender] > 0);
        require(msg.data[0x04 + arg1] == msg.data[0x04 + arg2]);
        uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg2]);
        uint256 var_e = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + 0x20 * msg.data[0x04 + arg2]];
        if (var_k < 0x20) {
            uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg5]);
            require(storage_map_d[keccak256(memory[var_c:var_c + (var_k + var_c - var_c)])].field_0 == 0);
            if (0 >= var_k) {
                uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg2]);
                uint256 var_e = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + 0x20 * msg.data[0x04 + arg2]];
                require(storage_map_d[keccak256(memory[var_c:var_c + (var_k + var_c - var_c)])].field_0 == 0);
                require(0 < store_a);
            } else {
                if (0 < var_k && (0 < var_k && (0 < var_k && uint8(var_e / 0x0100000000000000000000000000000000000000000000000000000000000000) != 0))) {
                    uint256 var_c = 0x20 + var_c;
                    address var_aa = ecrecover(keccak256(memory[var_c:var_c + (var_k + var_c - var_c)]), uint8(var_e / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x1b), var_e, var_e);
                    require(memory[(memory[0x40] - 0x20)]);
                    require(storage_map_e[address(var_aa)].field_0 != 0x01);
                    storage_map_e[address(var_aa)] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[address(var_aa)];
                    require(storage_map_c[address(var_aa)] > 0 != 0);
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xbfe370d9
    /// @custom:signature   Unresolved_bfe370d9(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bfe370d9(uint256 arg0) public pure returns (uint256) {
        return var_e;
    }
}