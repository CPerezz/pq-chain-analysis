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
    uint256 public constant CLAIM_TYPEHASH = 51064720087637547588108052228182585128050587129600220436954351477890651182658;
    uint256 public constant MAX_MEMO_BYTES = 640;
    
    bytes32[] store_i; // storage slot: 0x00
    uint256 store_a; // storage slot: 0x02
    bytes32 store_e; // storage slot: 0x03
    address store_d; // storage slot: 0x9e7b61f58c47dc699ac88507c4f5bb9f121c03808c5676a8078fe583e4649701
    address store_h; // storage slot: 0x9e7b61f58c47dc699ac88507c4f5bb9f121c03808c5676a8078fe583e4649702
    address store_c; // storage slot: var_a
    address store_g; // storage slot: var_a + 0x01
    
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x04
    mapping(address => bytes) storage_map_f; // storage slot: 0x05
    mapping(address => uint8) storage_map_j; // storage slot: 0x06
    
    error CustomError_00000000();
    event LinkCancelled(uint256);
    event LinkClaimed(uint256, address);
    
    /// @custom:selector    0x40e58ee5
    /// @custom:signature   cancel(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancel(uint256 arg0) public payable {
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
            require(uint8(storage_map_b[arg0] / 0x0100), CustomError_b718c7d1());
            require(msg.sender == address(storage_map_b[arg0] / 0x0100000000000000000000), CustomError_618f8668());
            if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
                require(uint8(storage_map_b[arg0] / 0x0100) == 0x01, CustomError_341b372a());
                storage_map_b[arg0] = storage_map_b[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff | 0x0500;
                if (storage_map_b[arg0].field_0 <= 0x01) {
                    if (storage_map_b[arg0].field_0 - 0x01) {
                        emit LinkCancelled(arg0);
                        store_a = 0x01;
                    } else {
                        if (storage_map_b[arg0].field_4) {
                            var_d = storage_map_b[arg0].field_4;
                            require(store_c.code.length);
                            (bool success, bytes memory ret0) = address(store_c).Unresolved_3e395cec(var_d); // call
                            require(success);
                            address var_d = address(storage_map_b[arg0] / 0x0100000000000000000000);
                            (bool success, bytes memory ret0) = address(storage_map_b[arg0].field_1.field_0).Unresolved_5bebed7e(var_d); // call
                            require(success);
                            uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_f + ret0.length - var_f >= 0x20);
                            emit LinkCancelled(arg0);
                            store_a = 0x01;
                        } else {
                            if (0x05 < 0x54) {
                                (bool success, bytes memory ret0) = address(store_d).Unresolved_9cd07acb(0); // call
                                if (success) {
                                    uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    if (var_f + ret0.length - var_f >= 0x20 && store_c.code.length) {
                                        (bool success, bytes memory ret0) = address(store_c).Unresolved_3e395cec(var_h); // call
                                        if (success) {
                                            address var_e = address(storage_map_b[arg0] / 0x0100000000000000000000);
                                            (bool success, bytes memory ret0) = address(storage_map_b[arg0].field_1.field_0).Unresolved_5bebed7e(var_e); // call
                                        }
                                    }
                                }
                                revert();
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x619a6b89
    /// @custom:signature   claimDigest(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function claimDigest(uint256 arg0, address arg1) public view returns (uint256) {
        require(true);
        uint256 var_e = 0x80 + var_e;
        if (0x1f53de95888a82aaae1d90741009a559c107dce6 != address(this)) {
            if (0x1f53de95888a82aaae1d90741009a559c107dce6 != address(this)) {
                uint256 var_e = 0xc0 + var_e;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_e = 0xc0 + var_e;
            }
        }
        return keccak256(memory[var_e:var_e + 0x42]);
    }
    
    /// @custom:selector    0x8927b030
    /// @custom:signature   confidentialProtocolId() public view returns (uint256)
    function confidentialProtocolId() public view returns (uint256) {
        if (0x01 - block.chainid) {
            if (0xaa36a7 - block.chainid) {
                if (0x7a69 - block.chainid) {
                    return 0;
                } else {
                    return type(uint256).max;
                }
            } else {
                return 0x2711;
            }
        } else {
            return 0x01;
        }
    }
    
    /// @custom:selector    0x393b6df3
    /// @custom:signature   getLink(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getLink(uint256 arg0) public view returns (bytes memory) {
        if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
            require(uint8(storage_map_b[arg0] / 0x0100), CustomError_b718c7d1());
            if (storage_map_b[arg0].field_0 <= 0x01 && (storage_map_b[arg0].field_0 <= 0x01 && (uint8(storage_map_b[arg0] / 0x0100) <= 0x05 && (uint8(storage_map_b[arg0] / 0x0100) <= 0x05 && (storage_map_b[arg0].field_6 & 0x01) - (storage_map_b[arg0].field_6 >> 0x01 < 0x20))))) {
                uint256 var_a = var_a + (0x20 + (0x1f + (storage_map_b[arg0].field_6 >> 0x01)) / 0x20 * 0x20);
                if ((storage_map_b[arg0].field_6 & 0x01) - (storage_map_b[arg0].field_6 >> 0x01 < 0x20) && (var_z < 0x02 && var_ab < 0x06)) {
                    return abi.encodePacked(0x20, var_z, var_ab, uint64(var_ae), address(var_ag), address(var_ai), address(var_ak), address(var_am), var_ao, var_aq, 0x0140, var_au);
                }
            }
        }
    }
    
    /// @custom:selector    0xaac47679
    /// @custom:signature   linkCount() public view returns (uint256)
    function linkCount() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x55e2e49e
    /// @custom:signature   linksOf(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function linksOf(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_g);
    }
    
    /// @custom:selector    0xc290d691
    /// @custom:signature   pay(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pay(uint256 arg0) public payable {
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
            require(uint8(storage_map_b[arg0] / 0x0100), CustomError_b718c7d1());
            if (0 <= 0x01 && storage_map_b[arg0].field_0 <= 0x01) {
                require(storage_map_b[arg0].field_0 == 0, CustomError_6a41e0a6());
                if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
                    require(uint8(storage_map_b[arg0] / 0x0100) == 0x01, CustomError_341b372a());
                    require(uint64(storage_map_b[arg0] / 0x010000), CustomError_f80dbaea());
                    require(block.timestamp < uint64(storage_map_b[arg0] / 0x010000), CustomError_f80dbaea());
                    storage_map_b[arg0] = 0x0200 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_b[arg0];
                    storage_map_b[arg0].field_3 = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_b[arg0].field_3;
                    var_d = storage_map_b[arg0].field_4;
                    require(store_c.code.length);
                    (bool success, bytes memory ret0) = address(store_c).Unresolved_3e395cec(var_d); // call
                    require(success);
                    (bool success, bytes memory ret0) = address(storage_map_b[arg0].field_1.field_0).Unresolved_eb3155b5(msg.sender); // call
                    require(success);
                    uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_g + ret0.length - var_g >= 0x20);
                    if (var_h) {
                        if (storage_map_b[arg0].field_4) {
                            (bool success, bytes memory ret0) = address(store_g).Unresolved_f77f3f1d(var_h); // call
                            revert();
                        } else {
                            if (0x05 < 0x54) {
                                (bool success, bytes memory ret0) = address(store_d).Unresolved_9cd07acb(0); // call
                                revert();
                            }
                        }
                    } else {
                        if (0x05 < 0x54) {
                            (bool success, bytes memory ret0) = address(store_d).Unresolved_9cd07acb(0); // call
                            require(success);
                            uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_g + ret0.length - var_g >= 0x20);
                            if (storage_map_b[arg0].field_4) {
                                (bool success, bytes memory ret0) = address(store_g).Unresolved_f77f3f1d(var_h); // call
                                revert();
                            } else {
                                if (0x05 < 0x54) {
                                    (bool success, bytes memory ret0) = address(store_d).Unresolved_9cd07acb(0); // call
                                    revert();
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x5b44650a
    /// @custom:signature   Unresolved_5b44650a(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_5b44650a(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        if (msg.data.length - 0x04 >= 0x60) {
            require(arg2 <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
                require(uint8(storage_map_b[arg0] / 0x0100), CustomError_b718c7d1());
                if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
                    require(uint8(storage_map_b[arg0] / 0x0100) == 0x02, CustomError_4af96ba4());
                    uint256 var_d = 0x40 + var_d;
                    uint256 var_e = msg.data[msg.data.length:msg.data.length + 0x20];
                    if (0 < var_f) {
                        uint256 var_d = 0x20 + (0x20 + (0x20 + var_d) + 0x20 * ((msg.data[0x04 + arg2] + 0x1f) / 0x20));
                        if (0 >= var_f) {
                            (bool success, bytes memory ret0) = address(store_h).Unresolved_78542ead(0x60); // call
                            require(success);
                            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_d + ret0.length - var_d < 0x20, CustomError_cf6c44e9());
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_i & 0x01) - (store_i >> 0x01 < 0x20) && (store_i & 0x01) - (store_i >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x9e4f299b
    /// @custom:signature   Unresolved_9e4f299b(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9e4f299b(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xb7275c47
    /// @custom:signature   Unresolved_b7275c47(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b7275c47(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xecbd45af
    /// @custom:signature   Unresolved_ecbd45af(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_ecbd45af(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
            require(uint8(storage_map_b[arg0] / 0x0100), CustomError_b718c7d1());
            if (0x01 <= 0x01 && storage_map_b[arg0].field_0 <= 0x01) {
                require(storage_map_b[arg0].field_0 == 0x01, CustomError_6a41e0a6());
                if (uint8(storage_map_b[arg0] / 0x0100) <= 0x05) {
                    require(uint8(storage_map_b[arg0] / 0x0100) == 0x01, CustomError_341b372a());
                    require(uint64(storage_map_b[arg0] / 0x010000), CustomError_f80dbaea());
                    require(block.timestamp < uint64(storage_map_b[arg0] / 0x010000), CustomError_f80dbaea());
                    require(arg1, CustomError_9c8d2cd2());
                    uint256 var_h = 0x80 + var_h;
                    if (0x1f53de95888a82aaae1d90741009a559c107dce6 == address(this)) {
                        uint256 var_h = 0xc0 + var_h;
                        if (var_u <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                            uint256 var_h = var_h + 0x20;
                            require(memory[0x20]);
                        } else {
                            if (0x03 <= 0x03) {
                                require(0x03 == 0, CustomError_3cde8928());
                                require(storage_map_b[arg0].field_2.field_0 == 0, CustomError_3cde8928());
                                storage_map_b[arg0] = 0x0400 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_b[arg0];
                                if (storage_map_b[arg0].field_4) {
                                    var_ac = storage_map_b[arg0].field_4;
                                    var_ad = storage_map_b[arg0].field_1.field_0.field_0;
                                    require(store_c.code.length);
                                    (bool success, bytes memory ret0) = address(store_c).allowTransient(var_ac, var_ad); // call
                                    require(success);
                                    var_ad = storage_map_b[arg0].field_4;
                                    (bool success, bytes memory ret0) = address(storage_map_b[arg0].field_1.field_0).confidentialTransfer(arg1, var_ad); // call
                                    require(success);
                                    uint256 var_h = var_h + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    require(var_h + ret0.length - var_h >= 0x20);
                                    emit LinkClaimed(arg0, arg1);
                                    store_a = 0x01;
                                } else {
                                    if (0x05 < 0x54) {
                                        (bool success, bytes memory ret0) = address(store_d).trivialEncrypt(0, 0x05); // call
                                        if (success) {
                                            uint256 var_h = var_h + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            if (var_h + ret0.length - var_h >= 0x20) {
                                                var_ae = storage_map_b[arg0].field_1.field_0.field_0;
                                                if (store_c.code.length) {
                                                    (bool success, bytes memory ret0) = address(store_c).allowTransient(var_q, var_ae); // call
                                                    if (success) {
                                                        var_ae = storage_map_b[arg0].field_4;
                                                        (bool success, bytes memory ret0) = address(storage_map_b[arg0].field_1.field_0).confidentialTransfer(arg1, var_ae); // call
                                                    }
                                                }
                                            }
                                        }
                                        revert();
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf3ed2f39
    /// @custom:signature   Unresolved_f3ed2f39(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f3ed2f39(address arg0) public view returns (bool) {
        require(true);
        return storage_map_j[arg0].field_0;
    }
}