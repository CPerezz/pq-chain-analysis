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
    bytes public constant accountId = 0xBytes([72, 101, 114, 109, 101, 115, 46, 68, 101, 108, 101, 103, 97, 116, 101, 46, 118, 49, 46, 48, 46, 48]);
    uint256 public constant manager = 362470304940277514260958680481704861327177958710;
    
    bytes store_a; // storage slot: 0xc473de86d0138e06e4d4918a106463a7cc005258d2e21915272bcb4594c18900
    
    error OnlyEntryPoint();
    event BatchInterrupted(uint256);
    event CallFailed(uint256);
    
    /// @custom:selector    0x8626e88b
    /// @custom:signature   accountStorageBases() public view returns (bytes memory)
    function accountStorageBases() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_c + 0x20 - var_c + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_c + 0x20 - var_c + 0x1f) > 0xffffffffffffffff)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x52f9dee1
    /// @custom:signature   isSupportedEntryPoint(address arg0) public pure returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isSupportedEntryPoint(address arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (arg0 != 0x4337084d9e255ff0702461cf8895ce9e3b5ff108) {
            return arg0 == 0x433709009b8330fda32311df1c2afa402ed8d009;
        } else {
            return arg0 == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108;
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x19822f7c00000000000000000000000000000000000000000000000000000000) {
            if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x4e2312e000000000000000000000000000000000000000000000000000000000) {
                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x4e2312e000000000000000000000000000000000000000000000000000000000;
            }
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x19822f7c00000000000000000000000000000000000000000000000000000000;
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
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, bool arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, bool arg2) public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe <= msg.data[0x04 + arg1]);
        require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
        if (msg.data[0x04 + arg1] < 0x42 + ((0xffff000000000000000000000000000000000000000000000000000000000000 << (0x02 - (msg.data[0x04 + arg1] - (msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe)) << 0x03) & msg.data[msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + (0x04 + arg1 + 0x20)] & 0xffff000000000000000000000000000000000000000000000000000000000000) >> 0xf0)) {
            if (arg0 == keccak256(memory[var_d:var_d + 0x42])) {
                uint256 var_e = var_e;
                uint256 var_e = var_e;
                if (!(var_d + 0xc0 < var_d | var_d + 0xc0 > 0xffffffffffffffff)) {
                    uint256 var_d = var_d + 0xc0;
                }
            } else {
                if (arg0 == keccak256(memory[var_d:var_d + 0x42])) {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                } else {
                    return 0x7739000100000000000000000000000000000000000000000000000000000000;
                }
            }
        } else {
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbe + (msg.data[0x04 + arg1] - ((0xffff000000000000000000000000000000000000000000000000000000000000 << (0x02 - (msg.data[0x04 + arg1] - (msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe)) << 0x03) & msg.data[msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + (0x04 + arg1 + 0x20)] & 0xffff000000000000000000000000000000000000000000000000000000000000) >> 0xf0)) <= msg.data[0x04 + arg1]);
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbe + (msg.data[0x04 + arg1] - ((0xffff000000000000000000000000000000000000000000000000000000000000 << (0x02 - (msg.data[0x04 + arg1] - (msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe)) << 0x03) & msg.data[msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + (0x04 + arg1 + 0x20)] & 0xffff000000000000000000000000000000000000000000000000000000000000) >> 0xf0)) <= msg.data[0x04 + arg1] - ((0xffff000000000000000000000000000000000000000000000000000000000000 << (0x02 - (msg.data[0x04 + arg1] - (msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe)) << 0x03) & msg.data[msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + (0x04 + arg1 + 0x20)] & 0xffff000000000000000000000000000000000000000000000000000000000000) >> 0xf0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffde);
            require(msg.data[0x04 + arg1] - ((0xffff000000000000000000000000000000000000000000000000000000000000 << (0x02 - (msg.data[0x04 + arg1] - (msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe)) << 0x03) & msg.data[msg.data[0x04 + arg1] + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + (0x04 + arg1 + 0x20)] & 0xffff000000000000000000000000000000000000000000000000000000000000) >> 0xf0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffde <= msg.data[0x04 + arg1]);
        }
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0120);
        require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, CustomError_bd07c551());
        require(msg.data[arg0 + 0x64] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x64]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x64]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x64]]);
        require(0x04 <= msg.data[0x04 + arg0 + msg.data[arg0 + 0x64]]);
        require(!((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x64])]) + 0x1651a3ad00000000000000000000000000000000000000000000000000000000), CustomError_568becaf());
        require(msg.data[arg0 + 0x0104] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x0104]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]]);
        if (msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_d = msg.data[0x04 + arg0 + msg.data[arg0 + 0x0104]];
            uint256 var_e = msg.data[0x20 + (0x04 + arg0 + msg.data[arg0 + 0x0104]):0x20 + (0x04 + arg0 + msg.data[arg0 + 0x0104]) + var_d];
            if (0x41 == var_g) {
                if (var_h > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    if (0x03 < 0x04 && !0x03) {
                        if (address(this) != 0) {
                            if (arg2) {
                                payable(address(msg.sender)).transfer(arg2);
                            }
                            return 0x01;
                        } else {
                            if (arg2) {
                                payable(address(msg.sender)).transfer(arg2);
                            }
                            return 0;
                        }
                    }
                } else {
                    require(memory[0x20]);
                }
            }
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_a + 0x40 < var_a | var_a + 0x40 > 0xffffffffffffffff)) {
            uint256 var_a = var_a + 0x40;
            if (!(var_a + 0x40 < var_a | var_a + 0x40 > 0xffffffffffffffff)) {
                uint256 var_a = var_a + 0x40;
                if (!(var_a + 0x20 < var_a | var_a + 0x20 > 0xffffffffffffffff)) {
                    uint256 var_a = var_a + 0x20;
                    return abi.encodePacked(0x1f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_m) + (var_a + 0xe0) + 0x20 - var_a, block.chainid, address(this), 0xd1c44e466b70002ac54fb727ed7cbe8f92c782f1, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_m) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_m) + (var_a + 0xe0) + 0x20) + 0x20 - var_a, var_m, var_m, var_m);
                }
            }
        }
    }
    
    /// @custom:selector    0xa4c0ed36
    /// @custom:signature   Unresolved_a4c0ed36(address arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a4c0ed36(address arg0, uint256 arg1) public pure returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        return 0x01;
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
    
    /// @custom:selector    0xd03c7914
    /// @custom:signature   Unresolved_d03c7914(uint176 arg0) public pure returns (bool)
    /// @param              arg0 ["uint176", "bytes22", "int176"]
    function Unresolved_d03c7914(uint176 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000 && 0x02 < 0x03) {
            return 0x02;
        }
    }
    
    /// @custom:selector    0xdb0b9983
    /// @custom:signature   Unresolved_db0b9983(uint176 arg0, uint256 arg1) public pure returns (bytes memory)
    /// @param              arg0 ["uint176", "bytes22", "int176"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_db0b9983(uint176 arg0, uint256 arg1) public pure returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000 && 0x03 > 0x02) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xe9ae5c53
    /// @custom:signature   Unresolved_e9ae5c53(uint176 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint176", "bytes22", "int176"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e9ae5c53(uint176 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08 & 0xff00000000000000000000000000000000000000000000000000000000000000 && 0x03 > 0x02) {
            require(0x02, CustomError_7f181275());
            if (0x03 > 0x02) {
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x40);
                require(msg.data[0x04 + arg1 + 0x20] <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                if (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f);
                    require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x20 <= 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                    if (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x20) {
                        require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] <= 0xffffffffffffffff);
                        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20])) >= 0x60);
                        if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                            uint256 var_c = var_c + 0x60;
                            require(!(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x20] - address(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x20])));
                            require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x60] <= 0xffffffffffffffff);
                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x60] + 0x20 + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                        }
                    } else {
                        require(msg.data[0x04 + arg1 + 0x20 + 0x20] > 0xffffffffffffffff);
                    }
                }
                require(msg.sender != address(this), CustomError_83906042());
                require(msg.sender == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, CustomError_83906042());
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg1 + 0x20] <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                if (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x1f);
                    require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x20 <= 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                    if (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + (msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] << 0x05) + 0x20) {
                        require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] <= 0xffffffffffffffff);
                        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20])) >= 0x60);
                        if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                            require(!(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x20] - address(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x20])));
                            require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x60] <= 0xffffffffffffffff);
                            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20] + 0x60] + 0x20 + 0x1f < 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]);
                        }
                    } else {
                        require(var_g <= 0x58, CustomError_0b7d62e2());
                        if (0 < var_g && 0 < var_g && (0 < var_g && (0 < var_g && 0 < var_g))) {
                            payable(address(address(var_i))).transfer(var_j);
                            require(0x0100000000000000000000000000000000000000000000000000000000000000 == (0xff00000000000000000000000000000000000000000000000000000000000000 & (0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0x08)));
                            require((arg0 & 0x03) != 0x01);
                            emit CallFailed(0);
                            emit BatchInterrupted(0);
                        }
                    }
                }
            }
        }
    }
}