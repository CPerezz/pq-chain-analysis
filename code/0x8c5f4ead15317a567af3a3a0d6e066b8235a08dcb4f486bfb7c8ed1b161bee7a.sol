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
    uint256 public constant unresolved_898bb34a = 150;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_z; // storage slot: 0x00
    address store_o; // storage slot: 0x01
    bytes32 store_n; // storage slot: 0x01
    address store_m; // storage slot: 0x02
    bytes32 store_t; // storage slot: 0x02
    bytes32[] store_r; // storage slot: 0x03
    uint256 public unresolved_ccbac9f5; // storage slot: 0x06
    bytes32 store_ab; // storage slot: 0x07
    bytes32 store_y; // storage slot: 0x08
    bytes32[] store_ac; // storage slot: 0x09
    bytes32 store_ae; // storage slot: 0x0a
    bytes32 store_x; // storage slot: 0x0b
    address public unresolved_d49e77cd; // storage slot: 0x0c
    bytes32 store_ad; // storage slot: 0x0c
    bytes store_a; // storage slot: 0x0d
    bytes store_b; // storage slot: arg0 * 0x05 + keccak256(0x0d) + 0x01
    bytes store_d; // storage slot: arg0 * 0x05 + keccak256(0x0d) + 0x02
    bytes store_e; // storage slot: arg0 * 0x05 + keccak256(0x0d) + 0x03
    bytes store_f; // storage slot: arg0 * 0x05 + keccak256(0x0d) + 0x04
    bytes32 store_i; // storage slot: 0x01 + ((store_a + 0x01 - 0x01) * 0x05 + keccak256(0x0d))
    bytes32 store_j; // storage slot: 0x02 + ((store_a + 0x01 - 0x01) * 0x05 + keccak256(0x0d))
    bytes32 store_k; // storage slot: 0x03 + ((store_a + 0x01 - 0x01) * 0x05 + keccak256(0x0d))
    bytes32 store_l; // storage slot: 0x04 + ((store_a + 0x01 - 0x01) * 0x05 + keccak256(0x0d))
    bytes32 store_u; // storage slot: 0x02 + (arg0 * 0x05 + keccak256(0x0d))
    bytes32 store_v; // storage slot: 0x01 + (arg0 * 0x05 + keccak256(0x0d))
    
    mapping(uint256 => uint256) storage_map_w; // storage slot: 0x04
    mapping(address => bytes32) storage_map_c; // storage slot: 0x0e
    mapping(uint256 => bytes32) storage_map_p; // storage slot: 0x0f
    mapping(bytes32 => uint256) storage_map_q; // storage slot: 0x10
    mapping(uint256 => mapping(address => bytes)) storage_map_g; // storage slot: 0x11
    
    event Event_8be0079c();
    event FeePayed(address, uint256);
    event RefBonus(address, address, uint256, uint256);
    event VerificationFailed(address, uint256, uint256, uint256);
    
    /// @custom:selector    0x11305a9d
    /// @custom:signature   CurrentPoolPoints(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function CurrentPoolPoints(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_a) {
            return store_b;
        }
    }
    
    /// @custom:selector    0x7ce6ba10
    /// @custom:signature   CurrentUserReferrerAmount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function CurrentUserReferrerAmount(address arg0) public view returns (uint256) {
        return storage_map_c[arg0].field_4;
    }
    
    /// @custom:selector    0x1526fe27
    /// @custom:signature   poolInfo(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function poolInfo(uint256 arg0) public view returns (bytes memory) {
        if (arg0 < store_a) {
            return abi.encodePacked(store_a[arg0 * 0x05], store_b, store_d, store_e, store_f);
        }
    }
    
    /// @custom:selector    0x06a44366
    /// @custom:signature   Unresolved_06a44366(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_06a44366(uint256 arg0, address arg1) public view returns (uint256) {
        return storage_map_g[arg0][arg1];
    }
    
    /// @custom:selector    0x081e3eda
    /// @custom:signature   Unresolved_081e3eda() public view returns (uint256)
    function Unresolved_081e3eda() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x1003e2d2
    /// @custom:signature   Unresolved_1003e2d2(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1003e2d2(uint256 arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            store_a += 0x01;
            store_a[(store_a + 0x01 - 0x01) * 0x05] = var_h;
            store_i = var_i;
            store_j = var_j;
            store_k = var_k;
            store_l = var_l;
        } else {
            uint256 var_g = var_g;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        var_c = this.code[this.code.length:this.code.length];
        if (store_m) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_m.code.length);
                (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_m.code.length);
                (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_n = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
                require(store_o.code.length);
                (bool success, bytes memory ret0) = address(store_o).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "Callback: Illegal callback function caller");
                require(storage_map_p[arg0].field_1.field_0 != 0, "Callback: query does not exist");
                require(storage_map_p[arg0].field_2 >= 0x01, "Callback: Multiplier error");
                storage_map_q[storage_map_p[arg0].field_1.field_0] = 0;
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_p >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_k);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_p >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_u >> 0xf8);
                                if (0 >= var_u >> 0xf8) {
                                    require(var_f >= 0x29);
                                    uint256 var_a = 0x20 + (var_a + 0x40);
                                    require(var_f >= 0x40);
                                }
                            }
                        }
                        if (!0) {
                            uint256 var_a = var_f + (0x20 + var_a);
                            unresolved_ccbac9f5 = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff;
                            if (storage_map_p[arg0] < store_a && store_a[storage_map_p[arg0] * 0x05]) {
                                require(storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] / store_a[storage_map_p[arg0] * 0x05] == storage_map_p[arg0].field_2, "SafeMath: multiplication overflow");
                                if (storage_map_p[arg0].field_2 <= storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05]) {
                                    uint256 var_a = var_a + 0x40;
                                    if (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2) {
                                        if (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2) {
                                            require(storage_map_p[arg0].field_2 + unresolved_ccbac9f5 % (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2) >= unresolved_ccbac9f5 % (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2), "SafeMath: addition overflow");
                                            unresolved_ccbac9f5 = storage_map_p[arg0].field_2 + unresolved_ccbac9f5 % (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2);
                                            require(storage_map_p[arg0] >= store_a, "SafeMath: addition overflow");
                                        }
                                    } else {
                                        require(var_f, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                    }
                                } else {
                                    require(var_f, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                }
                            }
                        } else {
                            require(storage_map_p[arg0].field_3 <= address(this).balance, "Callback: Wrong quantity to be returned.");
                            payable(address(storage_map_p[arg0].field_1.field_0)).transfer(storage_map_p[arg0].field_3);
                            require(success);
                            emit VerificationFailed(storage_map_p[arg0].field_1.field_0, storage_map_p[arg0], storage_map_p[arg0].field_3, block.timestamp);
                            storage_map_q[storage_map_p[arg0].field_1.field_0] = 0;
                        }
                    }
                }
            } else {
                store_t = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                store_r = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_r[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public view {
        if (arg0 < store_a) {
            require(storage_map_g[arg0][msg.sender], "withdraw: No points in the current pool.");
            if (storage_map_g[arg0][msg.sender]) {
                require(store_u * storage_map_g[arg0][msg.sender] / storage_map_g[arg0][msg.sender] == store_u, "SafeMath: multiplication overflow");
                if (store_v && store_v) {
                    uint256 var_c = var_c + 0x40;
                    require(var_k, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                }
            }
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (store_m) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_m.code.length);
                (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_m.code.length);
                (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_n = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
                require(store_o.code.length);
                (bool success, bytes memory ret0) = address(store_o).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "Callback: Illegal callback function caller");
                require(storage_map_p[arg0].field_1.field_0 != 0, "Callback: query does not exist");
                require(storage_map_p[arg0].field_2 >= 0x01, "Callback: Multiplier error");
                storage_map_q[storage_map_p[arg0].field_1.field_0] = 0;
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_p >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_k);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_p >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_u >> 0xf8);
                                if (0 >= var_u >> 0xf8) {
                                    require(var_f >= 0x29);
                                    uint256 var_a = 0x20 + (var_a + 0x40);
                                    require(var_f >= 0x40);
                                    bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                                    require(memory[0x20]);
                                    require(ret0.length >= 0x20);
                                    if (var_f < 0x20) {
                                        storage_map_w[arg0] = 0;
                                        uint256 var_a = 0x20 + (var_a + 0x60);
                                        require(var_f >= 0x49);
                                    }
                                }
                            }
                        }
                        if (!0) {
                            uint256 var_a = var_f + (0x20 + var_a);
                            unresolved_ccbac9f5 = keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff;
                            if (storage_map_p[arg0] < store_a && store_a[storage_map_p[arg0] * 0x05]) {
                                require(storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] / store_a[storage_map_p[arg0] * 0x05] == storage_map_p[arg0].field_2, "SafeMath: multiplication overflow");
                                if (storage_map_p[arg0].field_2 <= storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05]) {
                                    uint256 var_a = var_a + 0x40;
                                    if (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2) {
                                        if (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2) {
                                            require(storage_map_p[arg0].field_2 + unresolved_ccbac9f5 % (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2) >= unresolved_ccbac9f5 % (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2), "SafeMath: addition overflow");
                                            unresolved_ccbac9f5 = storage_map_p[arg0].field_2 + unresolved_ccbac9f5 % (storage_map_p[arg0].field_2 * store_a[storage_map_p[arg0] * 0x05] - storage_map_p[arg0].field_2);
                                            require(storage_map_p[arg0] >= store_a, "SafeMath: addition overflow");
                                        }
                                    } else {
                                        require(var_f, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                    }
                                } else {
                                    require(var_f, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                }
                            }
                        } else {
                            require(storage_map_p[arg0].field_3 <= address(this).balance, "Callback: Wrong quantity to be returned.");
                            payable(address(storage_map_p[arg0].field_1.field_0)).transfer(storage_map_p[arg0].field_3);
                            require(success);
                            emit VerificationFailed(storage_map_p[arg0].field_1.field_0, storage_map_p[arg0], storage_map_p[arg0].field_3, block.timestamp);
                            storage_map_q[storage_map_p[arg0].field_1.field_0] = 0;
                        }
                    }
                }
            } else {
                store_t = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                store_r = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_r[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x3b668059
    /// @custom:signature   Unresolved_3b668059() public view returns (uint256)
    function Unresolved_3b668059() public view returns (uint256) {
        return address(this).balance;
    }
    
    /// @custom:selector    0x3dab5590
    /// @custom:signature   Unresolved_3dab5590() public view returns (uint256)
    function Unresolved_3dab5590() public view returns (uint256) {
        return store_x;
    }
    
    /// @custom:selector    0x3f1be4d4
    /// @custom:signature   Unresolved_3f1be4d4() public view returns (uint256)
    function Unresolved_3f1be4d4() public view returns (uint256) {
        return store_y;
    }
    
    /// @custom:selector    0x44672119
    /// @custom:signature   Unresolved_44672119(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_44672119(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_a) {
            return store_f;
        }
    }
    
    /// @custom:selector    0x4cc2598e
    /// @custom:signature   Unresolved_4cc2598e(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4cc2598e(address arg0) public view returns (uint256) {
        return storage_map_q[arg0];
    }
    
    /// @custom:selector    0x4e27072a
    /// @custom:signature   Unresolved_4e27072a(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4e27072a(uint256 arg0, address arg1) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_g[arg0][arg1], storage_map_g[arg0][arg1].field_1, storage_map_g[arg0][arg1].field_2, storage_map_g[arg0][arg1].field_3);
    }
    
    /// @custom:selector    0x4e3d3aff
    /// @custom:signature   Unresolved_4e3d3aff(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4e3d3aff(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_a && (arg0 < store_a && arg0 < store_a)) {
            if (store_b < store_a[arg0 * 0x05]) {
                return store_d;
            } else {
                if (store_a[arg0 * 0x05]) {
                    require(store_d * store_a[arg0 * 0x05] / store_a[arg0 * 0x05] == store_d, "SafeMath: multiplication overflow");
                    uint256 var_c = var_c + 0x40;
                    if (store_b) {
                        if (store_b) {
                            return store_d * store_a[arg0 * 0x05] / store_b;
                        }
                    } else {
                        require(0 < var_h, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x5ac64d85
    /// @custom:signature   Unresolved_5ac64d85(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5ac64d85(address arg0) public view returns (uint256) {
        return storage_map_c[arg0].field_3;
    }
    
    /// @custom:selector    0x661e3c52
    /// @custom:signature   Unresolved_661e3c52(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_661e3c52(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_a) {
            return store_d;
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        if (msg.sender == unresolved_8da5cb5b) {
            emit Event_8be0079c(unresolved_8da5cb5b, 0);
            store_z = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
        } else {
            uint256 var_d = var_d;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x884e17d6
    /// @custom:signature   Unresolved_884e17d6(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_884e17d6(uint256 arg0, address arg1) public payable {
        if (msg.value < 0x016345785d8a0000) {
            uint256 var_b = var_ao;
            revert("buychips: ETH quantity should be within range.");
        } else {
            require(msg.value <= 0x3f870857a3e0e3800000, "buychips: ETH quantity should be within range.");
            if (msg.value) {
                require(0x96 * msg.value / msg.value == 0x96, "SafeMath: multiplication overflow");
                payable(address(unresolved_d49e77cd)).transfer(0x96 * msg.value / 0x2710);
                require(success);
                if (msg.value) {
                    require(0x96 * msg.value / msg.value == 0x96, "SafeMath: multiplication overflow");
                    emit FeePayed(msg.sender, 0x96 * msg.value / 0x2710);
                    if (store_m) {
                        require(store_m.code.length);
                        (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_m.code.length);
                        (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_n = address(var_l) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
                        require(store_o.code.length);
                        (bool success, bytes memory ret0) = address(store_o).Unresolved_ca6ad1e4{ value: 0 }(0x04e3b29200); // call
                        require(success);
                        if (store_m) {
                            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                require(store_m.code.length);
                                (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_m.code.length);
                                (bool success, bytes memory ret0) = address(store_m).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_n = address(var_l) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
                                if (0 >= var_l) {
                                    if (!(0x1f & var_l)) {
                                        require(store_o.code.length);
                                        (bool success, bytes memory ret0) = address(store_o).Unresolved_524f3889{ value: 0 }(var_ao); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        store_ab = var_l;
                                        if (arg0 < store_a && msg.value) {
                                            require(0x96 * msg.value / msg.value == 0x96, "SafeMath: multiplication overflow");
                                            if (0x96 * msg.value / 0x2710 <= msg.value && (storage_map_c[msg.sender].field_2.field_0 && (storage_map_c[msg.sender].field_2.field_0 && (0 < store_ac && msg.value)))) {
                                                require(store_ac[0] * msg.value / msg.value == store_ac[0], "SafeMath: multiplication overflow");
                                                if (store_ac[0] * msg.value / 0x2710 <= msg.value - 0x96 * msg.value / 0x2710) {
                                                    require(store_ac[0] * msg.value / 0x2710 + storage_map_c[storage_map_c[msg.sender].field_2.field_0.field_0].field_3 >= storage_map_c[storage_map_c[msg.sender].field_2.field_0.field_0].field_3, "SafeMath: addition overflow");
                                                    storage_map_c[storage_map_c[storage_map_c[msg.sender].field_2.field_0.field_0].field_2.field_0.field_0].field_3 += store_ac[0] * msg.value / 0x2710;
                                                    emit RefBonus(storage_map_c[storage_map_c[storage_map_c[msg.sender].field_2.field_0.field_0].field_2.field_0.field_0].field_2.field_0.field_0, msg.sender, 0, store_ac[0] * msg.value / 0x2710);
                                                    payable(address(storage_map_c[storage_map_c[storage_map_c[msg.sender].field_2.field_0.field_0].field_2.field_0.field_0].field_2.field_0.field_0)).transfer(store_ac[0] * msg.value / 0x2710);
                                                    revert();
                                                }
                                                require(0 < var_l, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                            }
                                            require(0 < var_l, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                        }
                                    } else {
                                        require(store_o.code.length);
                                    }
                                }
                            } else {
                                store_t = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
                                uint256 var_c = var_c + 0x40;
                                store_r = 0x01 + (var_l + var_l);
                                if (var_l) {
                                    store_r[0] = var_ah;
                                }
                            }
                        }
                    }
                }
                require(0 < var_l, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            }
            require(0 < var_l, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0x8f32d59b
    /// @custom:signature   Unresolved_8f32d59b() public view returns (bool)
    function Unresolved_8f32d59b() public view returns (bool) {
        return msg.sender == unresolved_8da5cb5b;
    }
    
    /// @custom:selector    0xb0667cf8
    /// @custom:signature   Unresolved_b0667cf8() public view returns (uint256)
    function Unresolved_b0667cf8() public view returns (uint256) {
        return store_ab;
    }
    
    /// @custom:selector    0xbdece04a
    /// @custom:signature   Unresolved_bdece04a(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bdece04a(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg0, "ReplaceDev: Cannot be the current devaddr,nor can it be the 0x0 address");
            store_ad = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ad;
        } else {
            uint256 var_f = var_f;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xbff1f9e1
    /// @custom:signature   Unresolved_bff1f9e1() public view returns (uint256)
    function Unresolved_bff1f9e1() public view returns (uint256) {
        return store_ae;
    }
    
    /// @custom:selector    0xd2030cdb
    /// @custom:signature   Unresolved_d2030cdb(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d2030cdb(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_a) {
            return store_a[arg0 * 0x05];
        }
    }
    
    /// @custom:selector    0xe0b00695
    /// @custom:signature   Unresolved_e0b00695(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e0b00695(uint256 arg0, address arg1) public view returns (uint256) {
        if (!storage_map_g[arg0][arg1]) {
            return 0;
        } else {
            if (arg0 < store_a && (arg0 < store_a && storage_map_g[arg0][arg1])) {
                require(store_d * storage_map_g[arg0][arg1] / storage_map_g[arg0][arg1] == store_d, "SafeMath: multiplication overflow");
                uint256 var_d = var_d + 0x40;
                if (store_b) {
                    if (store_b) {
                        return store_d * storage_map_g[arg0][arg1] / store_b;
                    }
                } else {
                    require(0 < var_i, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg0, "Ownable: new owner is the zero address");
            emit Event_8be0079c(unresolved_8da5cb5b, arg0);
            store_z = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
        } else {
            uint256 var_f = var_f;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x1959a002
    /// @custom:signature   userInfo(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function userInfo(address arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_c[arg0], storage_map_c[arg0].field_1, storage_map_c[arg0].field_2.field_0.field_0.field_0, storage_map_c[arg0].field_3, storage_map_c[arg0].field_4);
    }
}