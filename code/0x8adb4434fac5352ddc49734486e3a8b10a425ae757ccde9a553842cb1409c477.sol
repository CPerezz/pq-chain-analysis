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
    address public manager; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x00
    address store_o; // storage slot: 0x01
    bytes32 store_s; // storage slot: 0x01
    address store_q; // storage slot: 0x02
    bytes32 store_p; // storage slot: 0x02
    bytes32[] store_r; // storage slot: 0x03
    uint256 public unresolved_162045a8; // storage slot: 0x06
    uint8 store_t; // storage slot: 0x06
    bytes32 store_d; // storage slot: 0x07
    uint8 store_a; // storage slot: 0x07
    address store_b; // storage slot: 0x08
    bytes32 store_k; // storage slot: 0x08
    address store_i; // storage slot: 0x09
    bytes32 store_l; // storage slot: 0x09
    bytes32 store_u; // storage slot: arg1 + keccak256(address(arg0), 0x0d)
    
    mapping(uint256 => bytes32) storage_map_v; // storage slot: 0x04
    mapping(address => bytes32) storage_map_f; // storage slot: 0x0a
    mapping(address => uint256) public unresolved_740a3e70; // storage slot: 0x0b
    mapping(address => uint256) public unresolved_783b9d61; // storage slot: 0x0c
    mapping(address => bytes32) storage_map_h; // storage slot: 0x0d
    mapping(address => bytes) storage_map_g; // storage slot: 0x0e
    
    event Event_05e051bf();
    event Event_9d2f1d25();
    event newRandomNumber_uint(uint256);
    
    /// @custom:selector    0x125a1653
    /// @custom:signature   all_stop() public view returns (bool)
    function all_stop() public view returns (bool) {
        return store_a;
    }
    
    /// @custom:selector    0x9750dba9
    /// @custom:signature   dropOut(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function dropOut(uint256 arg0) public {
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a42199fb{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x40);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_cf2da6b8{ value: 0 }(uint16(var_d)); // call
        require(success);
        require(ret0.length >= 0x20);
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(address(var_d)).Unresolved_941cfc8f{ value: 0 }(uint16(var_e)); // call
        require(success);
        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
        require(ret0.length >= 0x20);
        require(var_d <= 0x0100000000);
        require(var_c + var_d + 0x20 <= var_c + ret0.length);
        require(!(var_f > 0x0100000000 | var_c + var_d + 0x20 + var_f * 0x20 > var_c + ret0.length));
        require(0 < var_f);
        if (0 < var_f) {
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).Unresolved_49757e1c{ value: 0 }(msg.sender); // call
            require(success);
            require(ret0.length >= 0x60);
            require(!var_d);
            require(unresolved_740a3e70[msg.sender] == arg0);
            require(0x02 > 0);
            unresolved_740a3e70[msg.sender] = arg0 / 0x02;
            emit Event_9d2f1d25(msg.sender, unresolved_740a3e70[msg.sender].field_0.field_0, unresolved_740a3e70[msg.sender]);
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).inquire_location{ value: 0 }(msg.sender); // call
            require(success);
            require(ret0.length >= 0x40);
            uint16 var_l = uint16(var_e);
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).Unresolved_4c0c15c4{ value: 0 }(uint16(var_d), var_l); // call
            require(success);
            require(ret0.length >= 0x20);
            require(address(store_d / 0x0100).code.length);
            (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_70a08231{ value: 0 }(address(this), var_l); // call
            require(success);
            require(ret0.length >= 0x20);
            if (unresolved_783b9d61[msg.sender] < var_d) {
                if (unresolved_783b9d61[msg.sender] <= unresolved_783b9d61[msg.sender]) {
                    var_l = unresolved_783b9d61[msg.sender];
                    require(address(store_d / 0x0100).code.length);
                    (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_a9059cbb{ value: 0 }(msg.sender, var_l); // call
                    require(success);
                    require(ret0.length >= 0x20);
                } else {
                    require(0x05 > 0);
                }
            } else {
                require(address(store_d / 0x0100).code.length);
                (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_70a08231{ value: 0 }(address(this), var_l); // call
                require(success);
                require(ret0.length >= 0x20);
                if (var_d <= unresolved_783b9d61[msg.sender]) {
                    require(address(store_d / 0x0100).code.length);
                    (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_a9059cbb{ value: 0 }(msg.sender, var_d); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    if (!(unresolved_783b9d61[msg.sender] - var_d)) {
                        if (0 >= 0x19) {
                            storage_map_f[msg.sender] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[msg.sender];
                            unresolved_740a3e70[msg.sender] = 0;
                            unresolved_783b9d61[msg.sender] = 0;
                            storage_map_g[msg.sender] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[msg.sender];
                        } else {
                            if (0 < 0x19 && 0 < 0x19) {
                                require(store_i.code.length);
                                (bool success, bytes memory ret0) = address(store_i).Unresolved_bf88d346{ value: 0 }(0, msg.sender); // call
                                require(success);
                            }
                        }
                    } else {
                        require(0x02 > 0);
                        uint256 var_l = (unresolved_783b9d61[msg.sender] - var_d) / 0x02;
                        require(address(store_d / 0x0100).code.length);
                        (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_a9059cbb{ value: 0 }(address(var_d), var_l); // call
                        require(success);
                        require(ret0.length >= 0x20);
                    }
                } else {
                    require(0x05 > 0);
                    if (!(var_d / 0x05)) {
                        require(!(var_d / 0x05));
                        require(address(store_d / 0x0100).code.length);
                        (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_a9059cbb{ value: 0 }(msg.sender, 0x04 * (var_d / 0x05)); // call
                        require(success);
                        require(ret0.length >= 0x20);
                    } else {
                        if (var_d / 0x05) {
                            require(0x04 * (var_d / 0x05) / (var_d / 0x05) == 0x04);
                        }
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xc51baec4
    /// @custom:signature   playerStatus(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function playerStatus(address arg0) public view returns (bool) {
        return storage_map_g[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x0a1811a1
    /// @custom:signature   set_arina_contract(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function set_arina_contract(address arg0) public {
        require(msg.sender == manager);
        store_d = store_d & 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff | 0x0100 * arg0;
    }
    
    /// @custom:selector    0xe28e9d52
    /// @custom:signature   set_master_address(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function set_master_address(address arg0) public {
        require(msg.sender == manager);
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
    }
    
    /// @custom:selector    0x9c2aa3d4
    /// @custom:signature   set_treasure_contract(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function set_treasure_contract(address arg0) public {
        require(msg.sender == manager);
        store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
    }
    
    /// @custom:selector    0xe8b5b796
    /// @custom:signature   transferownership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferownership(address arg0) public {
        require(msg.sender == manager);
        store_m = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_e = this.code[this.code.length:this.code.length];
        if (store_o) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_o.code.length);
                (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_o.code.length);
                (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_p = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_g));
                if (0 < var_g && (0x01 < var_g && (0x02 < var_g && 0x45 < var_g))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_g >= 0x20);
                    if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                        bytes var_g = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_g < 0x20 && keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) && !0) {
                            uint256 var_a = var_g + (0x20 + var_a);
                            unresolved_162045a8 = keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % 0x0100000000000000;
                            emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % 0x0100000000000000);
                        }
                    }
                }
            } else {
                store_s = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
                store_r = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_r[0] = var_e;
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
        if (store_o) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_o.code.length);
                (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_o.code.length);
                (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_p = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                require(store_q.code.length);
                (bool success, bytes memory ret0) = address(store_q).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    if (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x20 >= 0x20 + (0x66 + 0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_f < 0x20 && keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) != keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]) && !0) {
                            uint256 var_a = var_f + (0x20 + var_a);
                            unresolved_162045a8 = keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x0100000000000000;
                            emit newRandomNumber_uint(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) % 0x0100000000000000);
                        }
                    }
                }
            } else {
                store_s = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
                store_r = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_r[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x3b4d2911
    /// @custom:signature   Unresolved_3b4d2911(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3b4d2911(address arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_g[arg0].field_0.field_0, storage_map_g[arg0], storage_map_g[arg0].field_0.field_0);
    }
    
    /// @custom:selector    0x4ed900d4
    /// @custom:signature   Unresolved_4ed900d4(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4ed900d4(uint256 arg0) public {
        require(!store_a);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_a42199fb{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x40);
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_cf2da6b8{ value: 0 }(uint16(var_d)); // call
        require(success);
        require(ret0.length >= 0x20);
        require(address(var_d).code.length);
        (bool success, bytes memory ret0) = address(address(var_d)).Unresolved_941cfc8f{ value: 0 }(uint16(var_e)); // call
        require(success);
        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
        require(ret0.length >= 0x20);
        require(var_d <= 0x0100000000);
        require(var_c + var_d + 0x20 <= var_c + ret0.length);
        require(!(var_f > 0x0100000000 | var_c + var_d + 0x20 + var_f * 0x20 > var_c + ret0.length));
        require(0 < var_f);
        if (0 < var_f) {
            require(store_b.code.length);
            (bool success, bytes memory ret0) = address(store_b).Unresolved_49757e1c{ value: 0 }(msg.sender); // call
            require(success);
            require(ret0.length >= 0x60);
            require(!var_d);
            require(storage_map_f[msg.sender].field_0 < 0x0a);
            require(uint8(0x01 + storage_map_f[msg.sender].field_0) >= storage_map_f[msg.sender].field_0.field_0);
            storage_map_f[msg.sender] = uint8(0x01 + storage_map_f[msg.sender].field_0) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[msg.sender];
            if (0x01 == storage_map_g[msg.sender].field_0) {
                if (0x01 != storage_map_f[msg.sender].field_0) {
                    require(arg0 == unresolved_740a3e70[msg.sender]);
                    require(0x01 + unresolved_162045a8 >= unresolved_162045a8);
                    unresolved_162045a8 += 0x01;
                    uint256 var_c = 0x01 + (0x20 + (0x20 + var_c));
                    if (var_d < 0x20) {
                        if (0x01 != uint8(0x01 + uint8(keccak256(memory[var_c:var_c + (var_d + var_c - var_c)])) % 0x0a)) {
                            if (0x02 != uint8(0x01 + uint8(keccak256(memory[var_c:var_c + (var_d + var_c - var_c)])) % 0x0a)) {
                                if (0x09 == uint8(0x01 + uint8(keccak256(memory[var_c:var_c + (var_d + var_c - var_c)])) % 0x0a) && 0 >= 0x19) {
                                    require(store_b.code.length);
                                    (bool success, bytes memory ret0) = address(store_b).Unresolved_a42199fb{ value: 0 }(msg.sender); // call
                                    require(success);
                                    require(ret0.length >= 0x40);
                                    require(store_b.code.length);
                                    (bool success, bytes memory ret0) = address(store_b).Unresolved_4c0c15c4{ value: 0 }(uint16(var_d)); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    require(0x02 > 0);
                                    require(address(store_d / 0x0100).code.length);
                                    (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_a9059cbb{ value: 0 }(address(var_d)); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (0 >= 0x19) {
                                        storage_map_f[msg.sender] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[msg.sender];
                                        unresolved_740a3e70[msg.sender] = 0;
                                        unresolved_783b9d61[msg.sender] = 0;
                                        storage_map_g[msg.sender] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[msg.sender];
                                        address var_i = var_i;
                                        emit Event_05e051bf(msg.sender, storage_map_f[var_i].field_0.field_0, uint8(0x01 + uint8(keccak256(memory[var_c:var_c + (var_d + var_c - var_c)])) % 0x0a), 0xff, 0);
                                    } else {
                                        if (0 < 0x19 && 0 < 0x19) {
                                            var_s = storage_map_h[msg.sender];
                                            require(store_i.code.length);
                                            (bool success, bytes memory ret0) = address(store_i).callTreasureMin{ value: 0 }(0, msg.sender, var_s); // call
                                            require(success);
                                        }
                                    }
                                }
                            } else {
                                if (!arg0) {
                                    require(!arg0);
                                } else {
                                    if (arg0) {
                                        require(0x02 * arg0 / arg0 == 0x02);
                                        unresolved_740a3e70[msg.sender] = 0x02 * arg0;
                                        storage_map_g[msg.sender] = uint8(0x01 + uint8(keccak256(memory[var_c:var_c + (var_d + var_c - var_c)])) % 0x0a) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[msg.sender];
                                        emit Event_05e051bf(msg.sender, unresolved_740a3e70[msg.sender].field_0.field_0, uint8(0x01 + uint8(keccak256(memory[var_c:var_c + (var_d + var_c - var_c)])) % 0x0a), 0xff, unresolved_740a3e70[msg.sender]);
                                        if (0x0a == storage_map_f[msg.sender].field_0) {
                                            uint256 var_c = 0x41 + var_c;
                                        }
                                    }
                                }
                            }
                        } else {
                            if (!arg0) {
                                require(!arg0);
                            } else {
                                if (arg0) {
                                    require(0x02 * arg0 / arg0 == 0x02);
                                    unresolved_740a3e70[msg.sender] = 0x02 * arg0;
                                    require(store_b.code.length);
                                    (bool success, bytes memory ret0) = address(store_b).owner_slave{ value: 0 }(uint16(var_d)); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    require(address(var_d).code.length);
                                    (bool success, bytes memory ret0) = address(address(var_d)).inquire_domain_level_star{ value: 0 }(uint16(var_e)); // call
                                    require(success);
                                    require(ret0.length >= 0x40);
                                    require(uint16(var_e) + unresolved_162045a8 >= unresolved_162045a8);
                                }
                            }
                        }
                    }
                } else {
                    require(unresolved_783b9d61[msg.sender] >= 0x02540be400);
                    require(arg0 == unresolved_783b9d61[msg.sender]);
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x882bb16c
    /// @custom:signature   Unresolved_882bb16c() public returns (uint256)
    function Unresolved_882bb16c() public returns (uint256) {
        require(address(store_d / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_70a08231{ value: 0 }(address(this)); // call
        require(success);
        require(ret0.length >= 0x20);
        return var_d;
    }
    
    /// @custom:selector    0x8f4ffcb1
    /// @custom:signature   Unresolved_8f4ffcb1(address arg0, uint256 arg1, address arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8f4ffcb1(address arg0, uint256 arg1, address arg2, uint256 arg3) public {
        require(arg1 >= 0x02540be400);
        require(!unresolved_783b9d61[arg0]);
        require(address(store_d / 0x0100) == arg2);
        require(address(store_d / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_23b872dd{ value: 0 }(arg0); // call
        require(success);
        require(ret0.length >= 0x20);
        require(var_j, "交易失敗");
        unresolved_783b9d61[arg0] = arg1;
        storage_map_g[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[arg0];
    }
    
    /// @custom:selector    0xcabc91bd
    /// @custom:signature   Unresolved_cabc91bd(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cabc91bd(uint256 arg0) public {
        require(msg.sender == manager);
        store_d = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
    }
    
    /// @custom:selector    0xe7d6a04e
    /// @custom:signature   Unresolved_e7d6a04e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e7d6a04e(address arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0xf7dbcd74
    /// @custom:signature   Unresolved_f7dbcd74(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f7dbcd74(address arg0, uint256 arg1) public view returns (uint256) {
        if (arg1 < 0x19) {
            return store_u;
        }
    }
    
    /// @custom:selector    0xa2e62045
    /// @custom:signature   update() public payable
    function update() public payable {
        if (0 < var_d && store_o) {
            require(store_o.code.length);
            (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(store_o.code.length);
            (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            store_p = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
            require(store_q.code.length);
            (bool success, bytes memory ret0) = address(store_q).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_d >= 0x08);
            if (0x38 >= 0x40) {
                uint256 var_a = var_a + 0x80;
                if (store_o) {
                    require(store_o.code.length);
                    (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(store_o.code.length);
                    (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    store_p = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                    uint256 var_a = var_a + 0xa0;
                    if (!0x04 && (0 < var_d && (0x01 < var_d && (0x02 < var_d && (0x03 < var_d && store_o))))) {
                        if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                            require(store_o.code.length);
                            (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            require(store_o.code.length);
                            (bool success, bytes memory ret0) = address(store_o).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            store_p = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                            uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                            if (0 >= var_d) {
                                if (!(0x1f & var_d)) {
                                    require(store_q.code.length);
                                    (bool success, bytes memory ret0) = address(store_q).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    if (var_d <= 0x030d40 * tx.gasprice + 0x0de0b6b3a7640000) {
                                        uint256 var_a = var_a + 0x40;
                                        uint256 var_d = this.code[this.code.length:this.code.length + (memory.length - var_a)];
                                    } else {
                                        uint256 var_a = 0x20 + (var_a + 0x20);
                                        if (var_am < 0x20) {
                                            bytes var_d = sha256(var_ao & ~(0x0100 ** (0x20 - var_am) - 0x01) | var_d & 0x0100 ** (0x20 - var_am) - 0x01);
                                            require(memory[memory[0x40]]);
                                            require(ret0.length >= 0x20);
                                            storage_map_v[0] = keccak256(memory[var_a:var_a + (var_ay + (0x20 + (var_av + (var_d + var_a))) - var_a)]);
                                        }
                                    }
                                } else {
                                    require(store_q.code.length);
                                }
                            }
                        } else {
                            store_s = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
                            store_r = 0x01 + (var_d + var_d);
                            if (var_d) {
                                store_r[0] = var_v;
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xed7ca9bc
    /// @custom:signature   withdraw_all_arina() public
    function withdraw_all_arina() public {
        require(msg.sender == manager);
        require(address(store_d / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_70a08231{ value: 0 }(address(this)); // call
        require(success);
        require(ret0.length >= 0x20);
        require(address(store_d / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_d / 0x0100)).Unresolved_a9059cbb{ value: 0 }(manager); // call
        require(success);
        require(ret0.length >= 0x20);
    }
}