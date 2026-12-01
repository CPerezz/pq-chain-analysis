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
    address store_j; // storage slot: 0x00
    bytes32 store_p; // storage slot: 0x00
    address store_l; // storage slot: 0x01
    bytes32 store_k; // storage slot: 0x01
    uint256[] store_q; // storage slot: 0x02
    address public unresolved_8da5cb5b; // storage slot: 0x05
    address public mainContractAddress; // storage slot: 0x06
    bytes32 store_u; // storage slot: 0x06
    bytes32 store_t; // storage slot: 0x08
    uint256 public arrayCounter; // storage slot: 0x09
    uint256 public unresolved_3f1be4d4; // storage slot: 0x0c
    bytes32 store_c; // storage slot: 0x0d
    uint8 store_g; // storage slot: 0x0d
    uint256 public nBytes; // storage slot: 0x0e
    uint256 public delay; // storage slot: 0x0f
    uint256 public unresolved_1687fe8e; // storage slot: 0x10
    bytes32 store_s; // storage slot: arg0 + 0x07
    uint256 store_d; // storage slot: arrayCounter + 0x07
    
    mapping(uint256 => bytes32) storage_map_m; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_e; // storage slot: 0x0a
    mapping(bytes32 => bytes32) storage_map_o; // storage slot: 0x0b
    
    event Event_55faaca9();
    event Event_6e207c8e();
    
    /// @custom:selector    0xf644c4b0
    /// @custom:signature   clearMapping() public
    function clearMapping() public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        require(uint8(store_c / 0x0100), "Clear mapping is NOT unlocked");
        if (arrayCounter < 0x01) {
            storage_map_e[store_d] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[store_d];
            if (arrayCounter < 0x01) {
                store_d = 0;
                arrayCounter += 0x01;
                if (arrayCounter >= 0x01) {
                    emit Event_6e207c8e(0x20 + (0x20 + var_e) - var_e, 0, 0x15, 0x52616e646f6d20417272617920697320636c6561720000000000000000000000);
                    store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
                    store_c = 0 * 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_c;
                    arrayCounter = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0xdbdff2c1
    /// @custom:signature   getRandomNumber() public payable
    function getRandomNumber() public payable {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        require(store_g, "Random number getter is NOT unlocked");
        unresolved_1687fe8e += 0x01;
        if (nBytes <= 0) {
            require(nBytes > 0);
        } else {
            require(nBytes <= 0x20);
            if (0 < var_d && store_j != 0) {
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_k = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                require(store_l.code.length);
                (bool success, bytes memory ret0) = address(store_l).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(var_d >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_a = var_a + 0x80;
                    if (store_j != 0) {
                        require(store_j.code.length);
                        (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_j.code.length);
                        (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_k = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                        uint256 var_a = var_a + 0xa0;
                        if (!0x04 && (0 < 0x04 && (0 < var_d && (0x01 < 0x04 && (0x01 < var_d && (0x02 < 0x04 && (0x02 < var_d && (0x03 < 0x04 && (0x03 < var_d && store_j != 0))))))))) {
                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                require(store_j.code.length);
                                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_j.code.length);
                                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_k = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                                uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                if (0 >= var_d) {
                                    if (!(0x1f & var_d)) {
                                        require(store_l.code.length);
                                        (bool success, bytes memory ret0) = address(store_l).Unresolved_2ef3accc{ value: 0 }(var_ac); // call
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
                                                    storage_map_m[0] = keccak256(memory[var_a:var_a + (var_ay + (0x20 + (var_av + (var_d + var_a))) - var_a)]);
                                                    unresolved_3f1be4d4 = 0;
                                                    storage_map_o[unresolved_3f1be4d4] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_o[unresolved_3f1be4d4];
                                                }
                                            }
                                        }
                                    } else {
                                        require(store_l.code.length);
                                    }
                                }
                            } else {
                                store_p = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                                uint256 var_a = var_a + 0x40;
                                store_q = 0x01 + (var_d + var_d);
                                if (var_d) {
                                    store_q[0] = var_v;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9bad2b95
    /// @custom:signature   getRandomNumberArray(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRandomNumberArray(uint256 arg0) public view returns (uint256) {
        require(msg.sender == mainContractAddress, "sender is not Bonfire main contract address");
        require(uint8(store_c / 0x010000), "deliver not ready");
        if (arg0 < 0x01) {
            return store_s;
        }
    }
    
    /// @custom:selector    0x7a2cb2c9
    /// @custom:signature   randomArray(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function randomArray(uint256 arg0) public view returns (uint256) {
        if (arg0 < 0x01) {
            return store_s;
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_c = this.code[this.code.length:this.code.length];
        if (store_j != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_k = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                require(store_l.code.length);
                (bool success, bytes memory ret0) = address(store_l).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "sender is not oraclize");
                require(store_g, "Random number getter is NOT unlocked");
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
                store_p = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                store_q = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_q[0] = var_c;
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
        if (store_j != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_j.code.length);
                (bool success, bytes memory ret0) = address(store_j).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_k = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                require(store_l.code.length);
                (bool success, bytes memory ret0) = address(store_l).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "sender is not oraclize");
                require(store_g, "Random number getter is NOT unlocked");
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
                store_p = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
                store_q = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_q[0] = var_c;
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
        emit Event_55faaca9(0, 0x20 + (0x20 + (0x20 + var_d)) - var_d, address(this).balance, 0x09, 0x57697468647261776e0000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x40a08d34
    /// @custom:signature   Unresolved_40a08d34(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_40a08d34(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        store_u = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
    }
    
    /// @custom:selector    0x41c0e1b5
    /// @custom:signature   Unresolved_41c0e1b5() public
    function Unresolved_41c0e1b5() public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        emit Event_55faaca9(0, 0x20 + (0x20 + (0x20 + var_d)) - var_d, 0, 0x13, 0x5365667464657374727563742063616c6c656400000000000000000000000000);
        selfdestruct(unresolved_8da5cb5b);
    }
    
    /// @custom:selector    0x5d25a81b
    /// @custom:signature   Unresolved_5d25a81b(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5d25a81b(uint256 arg0) public view returns (bool) {
        return storage_map_e[arg0].field_0;
    }
    
    /// @custom:selector    0x89ce16cc
    /// @custom:signature   Unresolved_89ce16cc() public view returns (uint256)
    function Unresolved_89ce16cc() public view returns (uint256) {
        return store_t;
    }
    
    /// @custom:selector    0xa052068f
    /// @custom:signature   Unresolved_a052068f() public view returns (bool)
    function Unresolved_a052068f() public view returns (bool) {
        return uint8(store_c / 0x010000);
    }
    
    /// @custom:selector    0xaa44ea00
    /// @custom:signature   Unresolved_aa44ea00() public
    function Unresolved_aa44ea00() public {
        require(msg.sender == mainContractAddress, "sender is not Bonfire main contract address");
        store_c = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_c;
        emit Event_6e207c8e(0x20 + (0x20 + var_c) - var_c, msg.sender, 0x3b, 0x436c656172204d617070696e6720686173206265656e20756e6c6f636b65642e, 0x20506c6561736520436c65617220746865204d617070696e672e200000000000);
    }
    
    /// @custom:selector    0xd7ff0c9d
    /// @custom:signature   Unresolved_d7ff0c9d() public view returns (bool)
    function Unresolved_d7ff0c9d() public view returns (bool) {
        return uint8(store_c / 0x0100);
    }
    
    /// @custom:selector    0xe6810798
    /// @custom:signature   Unresolved_e6810798() public view returns (bool)
    function Unresolved_e6810798() public view returns (bool) {
        return store_g;
    }
    
    /// @custom:selector    0xfd7b7076
    /// @custom:signature   Unresolved_fd7b7076(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_fd7b7076(uint256 arg0, uint256 arg1) public {
        require(msg.sender == unresolved_8da5cb5b, "sender is not the owner");
        delay = arg0;
        nBytes = arg1;
    }
    
    /// @custom:selector    0x91503c76
    /// @custom:signature   validIds(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function validIds(bytes32 arg0) public view returns (bool) {
        return storage_map_o[arg0].field_0;
    }
}