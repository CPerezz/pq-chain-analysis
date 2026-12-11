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
    uint256 public constant REPUTATION_REGISTRY = 730856279482158997689538746427723757030016457571;
    uint256 public constant unresolved_5f8196f6 = 25121118270207549954472903514683335313167412462834013237054096199189029453824;
    uint256 public constant unresolved_ffa1ad74 = 4;
    
    mapping(uint256 => bytes32) storage_map_a; // storage slot: var_b
    mapping(uint256 => uint8) storage_map_b; // storage slot: var_a
    mapping(uint256 => uint8) storage_map_c; // storage slot: var_i
    
    error NotAccountOwner();
    event Event_3f955a68();
    
    /// @custom:selector    0xa1220d75
    /// @custom:signature   cancelDigest(bytes32 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function cancelDigest(bytes32 arg0, uint256 arg1) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
    }
    
    /// @custom:selector    0x4029b92b
    /// @custom:signature   cancelNonce(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancelNonce(bytes32 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - address(this)), CustomError_29c3b7ee());
        uint256 var_b = var_b;
        storage_map_a[var_b] = storage_map_a[var_b] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_3f955a68(arg0);
    }
    
    /// @custom:selector    0x61a4422b
    /// @custom:signature   nonceUsed(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function nonceUsed(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = storage_map_b[var_a].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x378a0c9000000000000000000000000000000000000000000000000000000000) {
            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x378a0c9000000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg1];
            uint256 var_e = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_d];
            if (var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                if (0x03 < 0x04) {
                    if (!0x03) {
                        if (address(this) == 0) {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        if (!0x03) {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        }
                    }
                }
            } else {
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0x2e5d7922
    /// @custom:signature   Unresolved_2e5d7922(uint256 arg0, uint256 arg1, uint64 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_2e5d7922(uint256 arg0, uint256 arg1, uint64 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(0xa0 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(!(arg0 - address(arg0)));
        require(!(arg2 - arg2));
        if (!(var_h + (var_h + 0x20 + 0xc0 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x20 + 0xc0 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
            uint256 var_h = var_h + (var_h + 0x20 + 0xc0 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(!(arg0 - address(arg0)));
            require(!(address(arg0) - 0x8004baa17c55a88189ae136b182e5fda19de9b63), CustomError_f167fad1());
            require(block.timestamp <= arg3, CustomError_0819bdcd());
            uint256 var_i = var_i;
            require(!storage_map_c[var_i].field_0, CustomError_8c242285());
            if (!(var_h + 0xc0 > 0xffffffffffffffff | var_h + 0xc0 < var_h)) {
                uint256 var_h = var_h + 0xc0;
                if (!(var_h + 0x80 > 0xffffffffffffffff | var_h + 0x80 < var_h)) {
                    uint256 var_h = var_h + 0x80;
                    if (msg.data[0x04 + arg5] <= 0xffffffffffffffff && !(var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg5]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg5]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                        uint256 var_h = var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_x) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_x = msg.data[0x04 + arg5];
                        uint256 var_y = msg.data[0x04 + arg5 + 0x20:0x04 + arg5 + 0x20 + var_x];
                        if (var_aa > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                            require(0x03 >= 0x04, CustomError_d78bce0c());
                        } else {
                            var_z = keccak256(memory[var_h + 0x20:var_h + 0x20 + var_u]);
                            require(memory[0x20]);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x802b2246
    /// @custom:signature   Unresolved_802b2246(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_802b2246(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0160);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(msg.data[arg0 + 0x04] - address(msg.data[arg0 + 0x04])));
        require(!(msg.data[arg0 + 0x44] - 11));
        require(!(msg.data[arg0 + 0x64] - uint8(msg.data[arg0 + 0x64])));
        require(msg.data[arg0 + 0x84] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x84]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]);
        if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]];
            require(msg.data[0xa4 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0xa4 + arg0]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0xa4 + arg0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0xa4 + arg0]]);
            if (msg.data[0x04 + arg0 + msg.data[0xa4 + arg0]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xa4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xa4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xa4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_f = msg.data[0x04 + arg0 + msg.data[0xa4 + arg0]];
                require(msg.data[0xc4 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0xc4 + arg0]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0xc4 + arg0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0xc4 + arg0]]);
                if (msg.data[0x04 + arg0 + msg.data[0xc4 + arg0]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xc4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xc4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xc4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    uint256 var_g = msg.data[0x04 + arg0 + msg.data[0xc4 + arg0]];
                    require(msg.data[0xe4 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[0xe4 + arg0]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[0xe4 + arg0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0xe4 + arg0]]);
                    if (msg.data[0x04 + arg0 + msg.data[0xe4 + arg0]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xe4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0xe4 + arg0]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        require(0x20 + (0x04 + arg0 + msg.data[0xe4 + arg0]) + msg.data[0x04 + arg0 + msg.data[0xe4 + arg0]] > msg.data.length);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x8f1f09bc
    /// @custom:signature   Unresolved_8f1f09bc(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8f1f09bc(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(block.timestamp <= arg1, CustomError_0819bdcd());
        uint256 var_b = var_b;
        require(!storage_map_a[var_b].field_0, CustomError_8c242285());
    }
    
    /// @custom:selector    0x99fc57f4
    /// @custom:signature   Unresolved_99fc57f4(uint256 arg0, uint256 arg1, address arg2, uint64 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_99fc57f4(uint256 arg0, uint256 arg1, address arg2, uint64 arg3, uint256 arg4) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0])));
        require(!(msg.data[arg0 + 0x44] - address(msg.data[arg0 + 0x44])));
        require(!(msg.data[arg0 + 0x64] - uint64(msg.data[arg0 + 0x64])));
        require(msg.data[arg0 + 0x84] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x84]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]);
        if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x84]) + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] > msg.data.length);
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xc147cefd
    /// @custom:signature   Unresolved_c147cefd(uint256 arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_c147cefd(uint256 arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0160);
        require(!(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0])));
        require(!(msg.data[arg0 + 0x44] - 11));
        require(!(msg.data[arg0 + 0x64] - uint8(msg.data[arg0 + 0x64])));
        require(msg.data[arg0 + 0x84] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x84]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]);
        if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]];
            require(msg.data[arg0 + 0xa4] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0xa4]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]);
            if (msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_f = msg.data[0x04 + arg0 + msg.data[arg0 + 0xa4]];
                require(msg.data[arg0 + 0xc4] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[arg0 + 0xc4]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0xc4]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0xc4]]);
                if (msg.data[0x04 + arg0 + msg.data[arg0 + 0xc4]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xc4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0xc4]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0xc4]) + msg.data[0x04 + arg0 + msg.data[arg0 + 0xc4]] > msg.data.length);
                }
            }
        }
    }
    
    /// @custom:selector    0xcbdd40a0
    /// @custom:signature   Unresolved_cbdd40a0(address arg0, uint256 arg1, uint64 arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_cbdd40a0(address arg0, uint256 arg1, uint64 arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        if (!(var_h + (var_h + 0x20 + 0xc0 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (var_h + 0x20 + 0xc0 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
            uint256 var_h = var_h + (var_h + 0x20 + 0xc0 - var_h + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (!(var_h + 0xc0 > 0xffffffffffffffff | var_h + 0xc0 < var_h)) {
                uint256 var_h = var_h + 0xc0;
                if (!(var_h + 0x80 > 0xffffffffffffffff | var_h + 0x80 < var_h)) {
                    uint256 var_h = var_h + 0x80;
                    var_v = keccak256(memory[var_h + 0x20:var_h + 0x20 + var_s]);
                    return var_v;
                }
            }
        }
    }
    
    /// @custom:selector    0xceda9a12
    /// @custom:signature   Unresolved_ceda9a12(uint256 arg0, address arg1, uint64 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_ceda9a12(uint256 arg0, address arg1, uint64 arg2, uint256 arg3) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(!(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0])));
        require(!(msg.data[arg0 + 0x44] - address(msg.data[arg0 + 0x44])));
        require(!(msg.data[arg0 + 0x64] - uint64(msg.data[arg0 + 0x64])));
        require(msg.data[arg0 + 0x84] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x84]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]);
        if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x84]) + msg.data[0x04 + arg0 + msg.data[arg0 + 0x84]] > msg.data.length);
        }
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
            uint256 var_g = var_g + 0xc0;
            var_j = keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
            return var_j;
        }
    }
}