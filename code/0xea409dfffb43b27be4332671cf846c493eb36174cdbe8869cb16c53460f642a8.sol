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
    uint256 public constant builder = 1435553891402956834732042913875823717121448302363;
    uint256 public constant builderRewardBps = 9000;
    bytes public constant settle = 82b42900;
    uint256 public constant unresolved_38af3eed = 410212253362389375182809478478788954434127032647;
    uint256 public constant unresolved_60a81c8c = 922355399190717713510527910395473311469605021610;
    uint256 public constant unresolved_7debef82 = 177841111238949276629599420660636615573941389232;
    uint256 public constant unresolved_9c4447e2 = 0;
    uint256 public constant unresolved_a6138118 = 150000;
    
    address store_a; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x01
    bytes32 tstore_b; // storage slot: unknown
    bytes32 tstore_c; // storage slot: unknown
    bytes32 tstore_d; // storage slot: unknown
    bytes32 tstore_e; // storage slot: unknown
    bytes32 tstore_f; // storage slot: unknown
    bytes32 tstore_g; // storage slot: unknown
    uint256 tstore_a; // storage slot: unknown
    uint256 tstore_h; // storage slot: unknown
    
    error CallbackUnauthorized();
    
    /// @custom:selector    0xb3ab15fb
    /// @custom:signature   setOperator(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOperator(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_82b42900());
        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        return ;
    }
    
    /// @custom:selector    0x10d1e85c
    /// @custom:signature   Unresolved_10d1e85c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_10d1e85c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(tstore_a >> 0xa8 == 0x01, CustomError_d6e488e3());
        require(msg.sender == address(tstore_a), CustomError_d6e488e3());
        tstore_a = 0;
        if (!(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff)) {
            uint256 var_c = var_c + 0xc0;
            if (0 != (uint8(var_j) == 0x01)) {
                require(!arg1, CustomError_d6e488e3());
                if (!(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff)) {
                    uint256 var_c = var_c + 0xc0;
                    if (0 != ((var_j & 0x01) == 0x01)) {
                        if (0x01 < tstore_a) {
                            if (!(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff)) {
                                uint256 var_c = var_c + 0xc0;
                                if (!0x01 | true) {
                                    uint256 var_a = var_a;
                                    if (var_a <= var_a + 0x03) {
                                        uint256 var_a = var_a;
                                        if (var_a + 0x03 <= 0x03 + var_a) {
                                            uint256 var_a = var_a;
                                            if (var_a + 0x03 <= 0x03 + var_a) {
                                                uint256 var_a = var_a;
                                                if (address(var_w) == var_a) {
                                                    if (address(var_x)) {
                                                        require(address(var_w), CustomError_84e505d2());
                                                        require(!address(var_w), CustomError_84e505d2());
                                                        require(address(var_a).code.length);
                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: tstore_a }(var_z); // call
                                                        require(success);
                                                        if (0x01 <= 0x02 && (0x01 <= 0x02 && !0x02 | true)) {
                                                            uint256 var_a = var_a;
                                                            if (var_a <= var_a + 0x06 && uint8(tstore_d >> 0xa0) >= 0x02) {
                                                                if (uint8(tstore_d >> 0xa0) < 0x02) {
                                                                    if (0 != (uint8(var_j) < 0x02)) {
                                                                        (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_0902f1ac(var_z); // staticcall
                                                                        require(success);
                                                                    }
                                                                } else {
                                                                    if (0 == (uint8(var_j) < 0x02)) {
                                                                        if (0x04 <= uint8(var_j)) {
                                                                            require(!tstore_a, CustomError_d6e488e3());
                                                                            tstore_a = 0x0102;
                                                                            tstore_a = tstore_a;
                                                                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_48c89491(0x20); // call
                                                                            require(success);
                                                                            if (success) {
                                                                                if (!(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f) > 0xffffffffffffffff)) {
                                                                                    uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                                                    require(var_c + ret0.length - var_c >= 0x20);
                                                                                    require(var_aa <= 0xffffffffffffffff);
                                                                                    require(var_c + var_aa + 0x1f < var_c + ret0.length);
                                                                                    if (var_ac <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_ac) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_ac) + 0x1f) > 0xffffffffffffffff)) {
                                                                                        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_ac) + 0x1f);
                                                                                        require(var_c + var_aa + var_ac + 0x20 <= var_c + ret0.length);
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                require(0x4e487b7100000000000000000000000000000000000000000000000000000000 == 0x20, CustomError_d6e488e3());
                                                                                require(0x4e487b7100000000000000000000000000000000000000000000000000000000 < 0x20);
                                                                            }
                                                                        } else {
                                                                            require(!tstore_a, CustomError_d6e488e3());
                                                                            tstore_a = 0x03000000000000000000000000000000000000000000 | (address(var_aa) | 0x010000000000000000000000000000000000000000);
                                                                            tstore_a = tstore_a;
                                                                            require(tstore_a, CustomError_84e505d2());
                                                                            require(tstore_a <= 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_84e505d2());
                                                                            (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_128acb08(address(this), uint8(var_j) == 0x03, tstore_a); // call
                                                                            require(success);
                                                                            if (!success) {
                                                                                require(!tstore_a, CustomError_d6e488e3());
                                                                                require(0 < 0, CustomError_0b4cb199());
                                                                            }
                                                                        }
                                                                    } else {
                                                                        (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_0902f1ac(address(this)); // staticcall
                                                                        require(success);
                                                                        if (success) {
                                                                            if (!(var_c + 0x60 < var_c | var_c + 0x60 > 0xffffffffffffffff)) {
                                                                                uint256 var_c = var_c + 0x60;
                                                                                require(var_c + 0x60 - var_c >= 0x60);
                                                                                require(!(var_aa - uint112(var_aa)));
                                                                                require(!(var_j - uint112(var_j)));
                                                                                require(uint32(var_aj) - var_aj);
                                                                            }
                                                                        } else {
                                                                            if (0xffffffffffffffffffffffffffff <= 0xffffffffffffffffffffffffffff && tstore_a > 0xffffffffffffffffffffffffffff) {
                                                                                require(0, CustomError_0b4cb199());
                                                                                if (!0) {
                                                                                    (bool success, bytes memory ret0) = address(address(var_x)).Unresolved_a9059cbb(address(var_aa), tstore_a, tstore_a); // call
                                                                                    revert CustomError_90b8ec18();
                                                                                } else {
                                                                                    require(address(var_aa).code.length);
                                                                                    (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_022c0d9f(0, 0, address(this)); // call
                                                                                    require(success);
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        require(address(0x4e487b7100000000000000000000000000000000000000000000000000000000).code.length);
                                                        (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_2e1a7d4d(tstore_a, 0); // call
                                                        require(success);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (!address(var_w)) {
                                uint256 var_a = var_a;
                                require(address(var_a).code.length);
                                (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: tstore_a }(var_ak); // call
                                require(success);
                            } else {
                                require(tstore_a > tstore_a, CustomError_0b4cb199());
                                uint256 var_a = var_a;
                                (bool success, bytes memory ret0) = address(var_a).Unresolved_a9059cbb(msg.sender, tstore_a, var_am); // call
                                require((!ret0.length | ret0.length > 0x1f & var_aa == 0x01) & success, CustomError_90b8ec18());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x84800812
    /// @custom:signature   Unresolved_84800812(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_84800812(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(tstore_a >> 0xa8 == 0x01, CustomError_d6e488e3());
        require(msg.sender == address(tstore_a), CustomError_d6e488e3());
        tstore_a = 0;
        if (!(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff)) {
            uint256 var_c = var_c + 0xc0;
            if (0 != (uint8(var_j) == 0x01)) {
                require(!arg1, CustomError_d6e488e3());
                if (!(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff)) {
                    uint256 var_c = var_c + 0xc0;
                    if (0 != ((var_j & 0x01) == 0x01)) {
                        if (0x01 < tstore_a) {
                            if (!(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff)) {
                                uint256 var_c = var_c + 0xc0;
                                if (!0x01 | true) {
                                    uint256 var_a = var_a;
                                    if (var_a <= var_a + 0x03) {
                                        uint256 var_a = var_a;
                                        if (var_a + 0x03 <= 0x03 + var_a) {
                                            uint256 var_a = var_a;
                                            if (var_a + 0x03 <= 0x03 + var_a) {
                                                uint256 var_a = var_a;
                                                if (address(var_w) == var_a) {
                                                    if (address(var_x)) {
                                                        require(address(var_w), CustomError_84e505d2());
                                                        require(!address(var_w), CustomError_84e505d2());
                                                        require(address(var_a).code.length);
                                                        (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: tstore_a }(var_z); // call
                                                        require(success);
                                                        if (0x01 <= 0x02 && (0x01 <= 0x02 && !0x02 | true)) {
                                                            uint256 var_a = var_a;
                                                            if (var_a <= var_a + 0x06 && uint8(tstore_d >> 0xa0) >= 0x02) {
                                                                if (uint8(tstore_d >> 0xa0) < 0x02) {
                                                                    if (0 != (uint8(var_j) < 0x02)) {
                                                                        (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_0902f1ac(var_z); // staticcall
                                                                        require(success);
                                                                    }
                                                                } else {
                                                                    if (0 == (uint8(var_j) < 0x02)) {
                                                                        if (0x04 <= uint8(var_j)) {
                                                                            require(!tstore_a, CustomError_d6e488e3());
                                                                            tstore_a = 0x0102;
                                                                            tstore_a = tstore_a;
                                                                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_48c89491(0x20); // call
                                                                            require(success);
                                                                            if (success) {
                                                                                if (!(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f) > 0xffffffffffffffff)) {
                                                                                    uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                                                    require(var_c + ret0.length - var_c >= 0x20);
                                                                                    require(var_aa <= 0xffffffffffffffff);
                                                                                    require(var_c + var_aa + 0x1f < var_c + ret0.length);
                                                                                    if (var_ac <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_ac) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_ac) + 0x1f) > 0xffffffffffffffff)) {
                                                                                        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_ac) + 0x1f);
                                                                                        require(var_c + var_aa + var_ac + 0x20 <= var_c + ret0.length);
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                require(0x4e487b7100000000000000000000000000000000000000000000000000000000 == 0x20, CustomError_d6e488e3());
                                                                                require(0x4e487b7100000000000000000000000000000000000000000000000000000000 < 0x20);
                                                                            }
                                                                        } else {
                                                                            require(!tstore_a, CustomError_d6e488e3());
                                                                            tstore_a = 0x03000000000000000000000000000000000000000000 | (address(var_aa) | 0x010000000000000000000000000000000000000000);
                                                                            tstore_a = tstore_a;
                                                                            require(tstore_a, CustomError_84e505d2());
                                                                            require(tstore_a <= 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_84e505d2());
                                                                            (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_128acb08(address(this), uint8(var_j) == 0x03, tstore_a); // call
                                                                            require(success);
                                                                            if (!success) {
                                                                                require(!tstore_a, CustomError_d6e488e3());
                                                                                require(0 < 0, CustomError_0b4cb199());
                                                                            }
                                                                        }
                                                                    } else {
                                                                        (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_0902f1ac(address(this)); // staticcall
                                                                        require(success);
                                                                        if (success) {
                                                                            if (!(var_c + 0x60 < var_c | var_c + 0x60 > 0xffffffffffffffff)) {
                                                                                uint256 var_c = var_c + 0x60;
                                                                                require(var_c + 0x60 - var_c >= 0x60);
                                                                                require(!(var_aa - uint112(var_aa)));
                                                                                require(!(var_j - uint112(var_j)));
                                                                                require(uint32(var_aj) - var_aj);
                                                                            }
                                                                        } else {
                                                                            if (0xffffffffffffffffffffffffffff <= 0xffffffffffffffffffffffffffff && tstore_a > 0xffffffffffffffffffffffffffff) {
                                                                                require(0, CustomError_0b4cb199());
                                                                                if (!0) {
                                                                                    (bool success, bytes memory ret0) = address(address(var_x)).Unresolved_a9059cbb(address(var_aa), tstore_a, tstore_a); // call
                                                                                    revert CustomError_90b8ec18();
                                                                                } else {
                                                                                    require(address(var_aa).code.length);
                                                                                    (bool success, bytes memory ret0) = address(address(var_aa)).Unresolved_022c0d9f(0, 0, address(this)); // call
                                                                                    require(success);
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        require(address(0x4e487b7100000000000000000000000000000000000000000000000000000000).code.length);
                                                        (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_2e1a7d4d(tstore_a, 0); // call
                                                        require(success);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (!address(var_w)) {
                                uint256 var_a = var_a;
                                require(address(var_a).code.length);
                                (bool success, bytes memory ret0) = address(var_a).Unresolved_d0e30db0{ value: tstore_a }(var_ak); // call
                                require(success);
                            } else {
                                require(tstore_a > tstore_a, CustomError_0b4cb199());
                                uint256 var_a = var_a;
                                (bool success, bytes memory ret0) = address(var_a).Unresolved_a9059cbb(msg.sender, tstore_a, var_am); // call
                                require((!ret0.length | ret0.length > 0x1f & var_aa == 0x01) & success, CustomError_90b8ec18());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(tstore_a, CustomError_d6e488e3());
        tstore_a = 0;
        if (!(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff)) {
            uint256 var_c = var_c + 0xc0;
            if (!(tstore_a >> 0x08) | 0x03 == (tstore_a >> 0x08) * 0x03 / (tstore_a >> 0x08)) {
                uint256 var_a = var_a;
                if (var_a <= var_a + (tstore_a >> 0x08) * 0x03) {
                    var_g = 11;
                    uint256 var_a = var_a;
                    if (var_a + (tstore_a >> 0x08) * 0x03 <= (tstore_a >> 0x08) * 0x03 + var_a) {
                        uint256 var_a = var_a;
                        if (var_a + (tstore_a >> 0x08) * 0x03 <= (tstore_a >> 0x08) * 0x03 + var_a) {
                            require(uint8(tstore_a) == 0x02, CustomError_d6e488e3());
                            if (tstore_a >> 0x08 <= (tstore_a >> 0x08) + 0x01 && (tstore_a >> 0x08 <= (tstore_a >> 0x08) + 0x01 && !((tstore_a >> 0x08) + 0x01) | 0x03 == ((tstore_a >> 0x08) + 0x01) * 0x03 / ((tstore_a >> 0x08) + 0x01))) {
                                uint256 var_a = var_a;
                                if (var_a <= var_a + ((tstore_a >> 0x08) + 0x01) * 0x03 && uint8(tstore_g >> 0xa0) >= 0x02) {
                                    require(tstore_a, CustomError_84e505d2());
                                    require(tstore_a <= 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_84e505d2());
                                    if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                        uint256 var_c = var_c + 0xa0;
                                        if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                            uint256 var_c = var_c + 0xa0;
                                            if (tstore_a != 0x8000000000000000000000000000000000000000000000000000000000000000 && (uint8(var_w) == 0x05 && !(var_c + 0x60 < var_c | var_c + 0x60 > 0xffffffffffffffff))) {
                                                uint256 var_c = var_c + 0x60;
                                                (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_f3cd914c(address(var_ac)); // call
                                                require(success);
                                                if (!success && uint8(var_w) == 0x05) {
                                                    require(11 > 0, CustomError_0b4cb199());
                                                    if (11 != 0xffffffffffffffffffffffffffffffff80000000000000000000000000000000) {
                                                        require(uint128(0 - 11) <= tstore_a, CustomError_0b4cb199());
                                                        if (0 == ((var_w & 0x01) == 0x01)) {
                                                            require(address(0x04444c5dc75cb358380d2e3de08a90).code.length);
                                                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_a5841194(address(var_ao)); // call
                                                            require(success);
                                                        } else {
                                                            require(address(0x04444c5dc75cb358380d2e3de08a90).code.length);
                                                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_a5841194(address(var_ah)); // call
                                                            require(success);
                                                            if (!success) {
                                                                if (address(var_ah)) {
                                                                    (bool success, bytes memory ret0) = address(address(var_ah)).Unresolved_a9059cbb(0x04444c5dc75cb358380d2e3de08a90); // call
                                                                    require((!ret0.length | ret0.length > 0x1f & var_ac == 0x01) & success, CustomError_90b8ec18());
                                                                    (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).settle(); // call
                                                                    require(success);
                                                                    if (success) {
                                                                        if (!(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                                                                            uint256 var_c = var_c + 0x20;
                                                                            require(var_c + 0x20 - var_c < 0x20);
                                                                        }
                                                                    } else {
                                                                        require(0 >= uint128(0 - 11), CustomError_90b8ec18());
                                                                        if (0 - uint128(0 - 11) <= 0) {
                                                                            require(address(0x04444c5dc75cb358380d2e3de08a90).code.length);
                                                                            (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_0b0d9c09(address(var_ah)); // call
                                                                            require(success);
                                                                            require(var_c > 0xffffffffffffffff);
                                                                        }
                                                                    }
                                                                } else {
                                                                    (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).settle{ value: uint128(0 - var_g) }(); // call
                                                                    require(success);
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xdf7bed60
    /// @custom:signature   Unresolved_df7bed60(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_df7bed60(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(arg1 - arg1));
        require(!(msg.sender - address(this)), CustomError_82b42900());
        if (arg2 >= 0x038d7ea4c68000) {
            require(arg2 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_7c6953f9());
            require(arg2 <= 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_7c6953f9());
            require(msg.data[0x04 + arg0] == 0x88, CustomError_84e505d2());
            require(!tstore_h, CustomError_84e505d2());
            if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                uint256 var_c = var_c + 0x60;
                uint256 var_e = msg.data[msg.data.length:msg.data.length + 0x60];
                require(0 < msg.data[0x04 + arg0] / 0x44, CustomError_84e505d2());
                if (arg1 && (msg.data[0x04 + arg0] / 0x44 + type(uint256).max <= msg.data[0x04 + arg0] / 0x44 && (msg.data[0x04 + arg0] / 0x44 + type(uint256).max <= msg.data[0x04 + arg0] / 0x44 + type(uint256).max && (!(msg.data[0x04 + arg0] / 0x44 + type(uint256).max) | 0x44 == (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) * 0x44 / (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) && !(var_c + 0xc0 < var_c | var_c + 0xc0 > 0xffffffffffffffff))))) {
                    uint256 var_c = var_c + 0xc0;
                    require(msg.data[0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) * 0x44] <= 0x05, CustomError_84e505d2());
                    if (msg.data[0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) * 0x44] >= 0x04) {
                        require(11 > 0, CustomError_84e505d2());
                        require(uint24(var_m) < 0x0f4240, CustomError_84e505d2());
                        if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                            uint256 var_c = var_c + 0xa0;
                            if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                uint256 var_c = var_c + 0xa0;
                                if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
                                    uint256 var_c = var_c + 0xc0;
                                    if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                                        uint256 var_c = var_c + 0x60;
                                        if (0 < 0x03 && 0 == ((var_aa & 0x01) == 0x01)) {
                                            require(address(var_aj), CustomError_84e505d2());
                                            uint256 var_b = var_b;
                                            require(address(var_aj) == var_b, CustomError_84e505d2());
                                            if (0 == 0x03 | !0) {
                                                uint256 var_b = var_b;
                                                if (var_b <= var_b) {
                                                    tstore_h = var_al << 0xc0 & 0xffffff000000000000000000000000000000000000000000000000 | (var_aa << 0xa0 & 0xff0000000000000000000000000000000000000000 | address(var_e) | var_m << 0xa8 & 0xffffff000000000000000000000000000000000000000000);
                                                    uint256 var_b = var_b;
                                                    if (var_b <= var_b) {
                                                        tstore_h = address(var_s);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (msg.data[0x16 + (0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) * 0x44)] >> 0x60) {
                            if (!(msg.data[0x16 + (0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) * 0x44)] >> 0x60)) {
                                require(0 != (msg.data[0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) * 0x44] < 0x02), CustomError_84e505d2());
                            } else {
                                require(!(msg.data[0x16 + (0x04 + arg0 + 0x20 + (msg.data[0x04 + arg0] / 0x44 + type(uint256).max) * 0x44)] >> 0x60), CustomError_84e505d2());
                                (bool success, bytes memory ret0) = address(address(var_e)).Unresolved_0dfe1681(var_am); // staticcall
                                require(success);
                                if (!success) {
                                    (bool success, bytes memory ret0) = address(address(var_e)).token1(); // staticcall
                                    require(success);
                                    if (success && !(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                                        uint256 var_c = var_c + 0x20;
                                        require(var_c + 0x20 - var_c >= 0x20);
                                        require(var_e - address(var_e));
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xebe43c8e
    /// @custom:signature   Unresolved_ebe43c8e(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint32 arg4) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint32", "bytes4", "int32"]
    function Unresolved_ebe43c8e(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint32 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 <= 0xffffffffffffffff);
        require(arg3 + 0x23 < msg.data.length);
        require(msg.data[arg3 + 0x04] <= 0xffffffffffffffff);
        require(arg3 + (msg.data[0x04 + arg3] << 0x05) + 0x24 <= msg.data.length);
        require(0xfb74767c1ce1aada0a0e114441173b57f8c1571b == block.coinbase, CustomError_82b42900());
        if (block.number == arg0) {
            require(msg.data.length > 0x6000, CustomError_7c6953f9());
            require(msg.data.length <= 0x6000, CustomError_7c6953f9());
            tstore_h = 0x01;
            require(!tstore_h, CustomError_82b42900());
            require(!(0x41 - msg.data[0x04 + arg2]), CustomError_82b42900());
            require(msg.data[0x04 + arg2 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_82b42900());
            require(msg.data[0x04 + arg2 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_82b42900());
            if (!(var_h + 0xc0 > 0xffffffffffffffff | var_h + 0xc0 < var_h)) {
                uint256 var_h = var_h + 0xc0;
                if (!(var_h + 0x60 > 0xffffffffffffffff | var_h + 0x60 < var_h)) {
                    uint256 var_h = var_h + 0x60;
                    address var_b = ecrecover(keccak256(memory[var_h + 0x20:var_h + 0x20 + var_l]), msg.data[0x04 + arg2 + 0x20 + 0x40], msg.data[0x04 + arg2 + 0x20], msg.data[0x04 + arg2 + 0x20 + 0x20]);
                    require(memory[0x20]);
                    require(!(address(var_b) - 0x47da8dba29f6ed62fcd95acdaaeda07d6a947147), CustomError_82b42900());
                    uint256 var_b = var_b;
                    (bool success, bytes memory ret0) = address(var_b).Unresolved_70a08231(address(this), var_s); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_h + 0x20 < var_h | var_h + 0x20 > 0xffffffffffffffff)) {
                            uint256 var_h = var_h + 0x20;
                            require(var_h + 0x20 - var_h >= 0x20);
                            tstore_h = var_l;
                            if (0 < msg.data[0x04 + arg3]) {
                                require(msg.data[arg3 + 0x24] >= msg.data.length - arg3 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffefd);
                            }
                        }
                    } else {
                        tstore_h = 0;
                        require(msg.data[arg3 + 0x24] < msg.data.length - arg3 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffefd);
                        require(!(msg.data[arg3 + msg.data[arg3 + 0x24] + 0x84] - uint32(msg.data[arg3 + msg.data[arg3 + 0x24] + 0x84])));
                        require(uint32(msg.data[arg3 + msg.data[arg3 + 0x24] + 0x84]) >= 0x0186a0, CustomError_7c6953f9());
                        require(tstore_h > 0, CustomError_0b4cb199());
                        require(address(this).balance >= address(this).balance, CustomError_0b4cb199());
                        if (tstore_h <= tstore_h) {
                            uint256 var_b = var_b;
                            require(address(var_b).code.length);
                            uint256 var_b = var_b;
                            (bool success, bytes memory ret0) = address(var_b).Unresolved_2e1a7d4d(tstore_h, var_s); // call
                            require(success);
                            require(var_h > 0xffffffffffffffff);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4782f779
    /// @custom:signature   withdrawETH(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawETH(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_a), CustomError_82b42900());
        payable(address(arg0)).transfer(arg1);
        if (!ret0.length) {
            require(success, CustomError_90b8ec18());
        }
    }
    
    /// @custom:selector    0x01e33667
    /// @custom:signature   withdrawToken(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function withdrawToken(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_a), CustomError_82b42900());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1); // call
        require((!ret0.length | ret0.length > 0x1f & var_e == 0x01) & success, CustomError_90b8ec18());
    }
}