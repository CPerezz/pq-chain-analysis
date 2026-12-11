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
    mapping(uint192 => bytes32) storage_map_b; // storage slot: 0x8c94ca51e486ed4e16f2ff69a786e91a1922569934c9dcc15923250a9a8fc300
    mapping(address => uint256) public nativeAllowance; // storage slot: 0x8c94ca51e486ed4e16f2ff69a786e91a1922569934c9dcc15923250a9a8fc301
    
    error CustomError_00000000();
    event ApproveNative(address, address, uint256);
    event Event_931149d3();
    event NonceConsumed(uint192, uint64);
    
    /// @custom:selector    0x23d57886
    /// @custom:signature   approveNative(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approveNative(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(address(this) == msg.sender, CustomError_82b42900());
        nativeAllowance[arg0] = arg1;
        emit ApproveNative(address(this), arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x6575f6aa
    /// @custom:signature   hashTypedData(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function hashTypedData(bytes32 arg0) public view returns (uint256) {
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0xe0;
        return keccak256(memory[var_a:var_a + 0x42]);
    }
    
    /// @custom:selector    0x6aa61d39
    /// @custom:signature   invalidateNonce(uint192 arg0, uint64 arg1) public
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function invalidateNonce(uint192 arg0, uint64 arg1) public {
        require(true);
        require(true);
        require(address(this) == msg.sender, CustomError_82b42900());
        require(storage_map_b[arg0].field_0 < arg1, CustomError_756688fe());
        if (arg1 - storage_map_b[arg0].field_0.field_0 <= 0xffffffffffffffff) {
            require(uint64(arg1 - storage_map_b[arg0].field_0.field_0) <= 0xffff, CustomError_24d35a26());
            storage_map_b[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_b[arg0];
            emit Event_931149d3(arg0, arg1);
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        }
    }
    
    /// @custom:selector    0x049dbac5
    /// @custom:signature   Unresolved_049dbac5(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_049dbac5(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x80 - (0x04 + arg0 + 0x60) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x60] == address(msg.data[0x04 + arg0 + 0x60]));
        require(msg.sender == address(msg.data[0x04 + arg0 + 0x60]), CustomError_710c9497());
        require(0 - msg.data[0x04 + arg0 + 0x40], CustomError_769d11e4());
        require(block.timestamp <= msg.data[0x04 + arg0 + 0x40], CustomError_0819bdcd());
        require(storage_map_b[msg.data[0x20 + (0x04 + arg0)] >> 0x40].field_0 == uint64(msg.data[0x20 + (0x04 + arg0)]), CustomError_756688fe());
        if (uint64(msg.data[0x20 + (0x04 + arg0)]) + 0x01 <= 0xffffffffffffffff) {
            storage_map_b[uint192(msg.data[0x20 + (0x04 + arg0)] >> 0x40)] = uint64(uint64(msg.data[0x20 + (0x04 + arg0)]) + 0x01) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_b[uint192(msg.data[0x20 + (0x04 + arg0)] >> 0x40)];
            emit NonceConsumed(uint192(msg.data[0x20 + (0x04 + arg0)] >> 0x40), uint64(msg.data[0x20 + (0x04 + arg0)]));
            if (!(var_d + 0x80 < var_d | var_d + 0x80 > 0xffffffffffffffff)) {
                uint256 var_d = var_d + 0x80;
                require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
                if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff && !(var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + 0x20 + 0x1f) < var_d | var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_d = var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + 0x20 + 0x1f);
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x20] <= 0xffffffffffffffff);
                    if (!(var_d + 0x60 < var_d | var_d + 0x60 > 0xffffffffffffffff)) {
                        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x20]] == address(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x20]]));
                        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x04 + arg0] + 0x20] + 0x40] <= 0xffffffffffffffff);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            require(memory[0x20]);
        } else {
            if (address(this) == 0) {
                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
            } else {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x3f707e6b
    /// @custom:signature   Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0] << 0x05) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0] << 0x05) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg0] << 0x05) + 0x20 + 0x1f);
            if (0x04 + arg0 + 0x20 >= 0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] << 0x05)) {
                if (0 < var_c && 0 < var_c) {
                    if (address(var_e) == 0) {
                        payable(address(address(this))).transfer(var_f);
                    } else {
                        payable(address(var_e)).transfer(var_f);
                    }
                    revert();
                }
            } else {
                require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
                    uint256 var_a = var_a + 0x60;
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] <= 0xffffffffffffffff);
                }
            }
        }
    }
    
    /// @custom:selector    0x41095fb4
    /// @custom:signature   Unresolved_41095fb4(uint192 arg0) public view returns (uint64)
    /// @param              arg0 ["uint192", "bytes24", "int192"]
    function Unresolved_41095fb4(uint192 arg0) public view returns (uint64) {
        require(true);
        return storage_map_b[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x789ff701
    /// @custom:signature   Unresolved_789ff701(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_789ff701(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        uint256 var_a = var_a + 0x20;
        return abi.encodePacked(0x1f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0xfbbb7c2977b2798a4e4f27048066f9207672c789, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_j, var_j, var_j);
    }
    
    /// @custom:selector    0xa4c0ed36
    /// @custom:signature   Unresolved_a4c0ed36(address arg0, uint256 arg1, uint256 arg2) public pure returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a4c0ed36(address arg0, uint256 arg1, uint256 arg2) public pure returns (bool) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        return true;
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd03c7914
    /// @custom:signature   Unresolved_d03c7914(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d03c7914(uint256 arg0) public pure returns (bool) {
        return 0x0100000000000000000000000000000000000000000000000000000000000000 == arg0;
    }
    
    /// @custom:selector    0xe9ae5c53
    /// @custom:signature   Unresolved_e9ae5c53(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e9ae5c53(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        require(arg0 == 0x0100000000000000000000000000000000000000000000000000000000000000, CustomError_7f181275());
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg1 + 0x20] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
        if (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x20 + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x20 + 0x1f);
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) <= 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
            if (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 >= 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05)) {
                if (0 < var_c && 0 < var_c) {
                    if (address(var_e) == 0) {
                        payable(address(address(this))).transfer(var_f);
                    } else {
                        payable(address(var_e)).transfer(var_f);
                    }
                    revert();
                }
            } else {
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20]) >= 0x60);
                if (!(var_a + 0x60 < var_a | var_a + 0x60 > 0xffffffffffffffff)) {
                    require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20]] == address(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20]]));
                    require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40] <= 0xffffffffffffffff);
                    require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x40] + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                }
            }
        }
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0xe0;
        return keccak256(memory[var_a + 0x20:var_a + 0x20 + var_n]);
    }
}