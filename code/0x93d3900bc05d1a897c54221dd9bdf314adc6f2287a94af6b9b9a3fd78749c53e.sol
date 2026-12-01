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
    address store_f; // storage slot: 0x00
    bytes32 store_m; // storage slot: 0x00
    address store_h; // storage slot: 0x01
    bytes32 store_g; // storage slot: 0x01
    uint256[] store_n; // storage slot: 0x02
    address public fp; // storage slot: 0x05
    bytes32 store_t; // storage slot: 0x05
    uint256 public unresolved_ccbac9f5; // storage slot: 0x06
    address public unresolved_8da5cb5b; // storage slot: 0x07
    address public mainContractAddress; // storage slot: 0x08
    bytes32 store_s; // storage slot: 0x08
    bytes32 store_p; // storage slot: 0x09
    bytes32 store_a; // storage slot: 0x0a
    uint256 public unresolved_3f1be4d4; // storage slot: 0x0c
    uint256 public nBytes; // storage slot: 0x0d
    uint256 public delay; // storage slot: 0x0e
    uint256 public gasAmount; // storage slot: 0x0f
    uint256 public unresolved_1687fe8e; // storage slot: 0x10
    
    mapping(uint256 => bytes32) storage_map_j; // storage slot: 0x03
    mapping(bytes32 => bytes32) storage_map_l; // storage slot: 0x0b
    
    event Event_bec96ddb();
    event Event_e88c8a62();
    
    /// @custom:selector    0xc0d2037e
    /// @custom:signature   arrayCounter() public view returns (uint256)
    function arrayCounter() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xa8babdd5
    /// @custom:signature   choose(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function choose(address arg0) public payable returns (uint256) {
        require(msg.sender == mainContractAddress, "sender is not correct");
        require(gasleft() >= gasAmount);
        unresolved_1687fe8e += 0x01;
        if (nBytes <= 0) {
            require(nBytes > 0);
        } else {
            require(nBytes <= 0x20);
            if (0 < var_d && store_f != 0) {
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_g = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(var_d >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_a = var_a + 0x80;
                    if (store_f != 0) {
                        require(store_f.code.length);
                        (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_f.code.length);
                        (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_g = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                        uint256 var_a = var_a + 0xa0;
                        if (!0x04 && (0 < 0x04 && (0 < var_d && (0x01 < 0x04 && (0x01 < var_d && (0x02 < 0x04 && (0x02 < var_d && (0x03 < 0x04 && (0x03 < var_d && store_f != 0))))))))) {
                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                require(store_f.code.length);
                                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_f.code.length);
                                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_g = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                                uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                if (0 >= var_d) {
                                    if (!(0x1f & var_d)) {
                                        require(store_h.code.length);
                                        (bool success, bytes memory ret0) = address(store_h).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        if (var_d <= 0x0de0b6b3a7640000 + tx.gasprice * gasleft()) {
                                            uint256 var_a = var_a + 0x40;
                                            uint256 var_d = this.code[this.code.length:this.code.length + (memory.length - var_a)];
                                        } else {
                                            uint256 var_a = var_a + 0x40;
                                            if (0x01 < 0x04 && (0 < 0x04 && var_am < 0x20)) {
                                                bytes var_d = sha256(var_ao & ~(0x0100 ** (0x20 - var_am) - 0x01) | var_d & 0x0100 ** (0x20 - var_am) - 0x01);
                                                require(memory[memory[0x40]]);
                                                require(ret0.length >= 0x20);
                                                if (0x02 < 0x04) {
                                                    storage_map_j[0] = keccak256(memory[var_a:var_a + (var_ay + (0x20 + (var_av + (var_d + var_a))) - var_a)]);
                                                    unresolved_3f1be4d4 = 0;
                                                    storage_map_l[unresolved_3f1be4d4] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[unresolved_3f1be4d4];
                                                    emit Event_bec96ddb(0x20 + (0x20 + (0x20 + var_a)) - var_a, arg0, unresolved_3f1be4d4, 0x1c, 0x52616e646f6d206e756d626572207265717565737465642062793a2000000000);
                                                    return unresolved_3f1be4d4;
                                                }
                                            }
                                        }
                                    } else {
                                        require(store_h.code.length);
                                    }
                                }
                            } else {
                                store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                                uint256 var_a = var_a + 0x40;
                                store_n = 0x01 + (var_d + var_d);
                                if (var_d) {
                                    store_n[0] = var_v;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_c = this.code[this.code.length:this.code.length];
        if (store_f != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_g = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "sender is not oraclize");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) >= 0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_f < 0x20) {
                            require(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) == keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]), "Proof NOT satisfied");
                        }
                    }
                }
            } else {
                store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                store_n = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_n[0] = var_c;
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
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (store_f != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_g = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
                require(store_h.code.length);
                (bool success, bytes memory ret0) = address(store_h).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "sender is not oraclize");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) >= 0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                        if (var_f < 0x20) {
                            require(keccak256(memory[var_a:var_a + (var_f + var_a - var_a)]) == keccak256(memory[var_a:var_a + (0x20 + var_a - var_a)]), "Proof NOT satisfied");
                        }
                    }
                }
            } else {
                store_m = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
                store_n = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_n[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public
    function Unresolved_3ccfd60b() public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        payable(address(unresolved_8da5cb5b)).transfer(address(this).balance);
        require(success);
        emit Event_e88c8a62(0x20 + (0x20 + var_c) - var_c, address(this).balance, 0x09, 0x57697468647261776e0000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x41c0e1b5
    /// @custom:signature   Unresolved_41c0e1b5() public
    function Unresolved_41c0e1b5() public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        emit Event_e88c8a62(0x20 + (0x20 + var_c) - var_c, 0, 0x13, 0x5365667464657374727563742063616c6c656400000000000000000000000000);
        selfdestruct(unresolved_8da5cb5b);
    }
    
    /// @custom:selector    0x89ce16cc
    /// @custom:signature   Unresolved_89ce16cc() public view returns (uint256)
    function Unresolved_89ce16cc() public view returns (uint256) {
        return store_p;
    }
    
    /// @custom:selector    0xcc14bb48
    /// @custom:signature   Unresolved_cc14bb48(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_cc14bb48(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        delay = arg0;
        nBytes = arg1;
        gasAmount = arg2;
    }
    
    /// @custom:selector    0xdf468c1e
    /// @custom:signature   Unresolved_df468c1e(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_df468c1e(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        store_s = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
        store_t = mainContractAddress | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
    }
    
    /// @custom:selector    0x91503c76
    /// @custom:signature   validIds(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function validIds(bytes32 arg0) public view returns (bool) {
        return storage_map_l[arg0].field_0;
    }
}