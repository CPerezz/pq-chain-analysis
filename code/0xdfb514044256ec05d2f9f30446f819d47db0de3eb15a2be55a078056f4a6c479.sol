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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_s; // storage slot: 0x00
    address public timekeeper; // storage slot: 0x01
    address store_q; // storage slot: 0x01
    address store_e; // storage slot: 0x02
    bytes32 store_d; // storage slot: 0x02
    address store_c; // storage slot: 0x03
    bytes32 store_h; // storage slot: 0x03
    bytes32[] store_f; // storage slot: 0x04
    address store_g; // storage slot: 0x07
    bytes32 store_p; // storage slot: 0x07
    address public unresolved_3da2722b; // storage slot: 0x08
    bytes32 store_o; // storage slot: 0x08
    bytes public unresolved_d23bf33a; // storage slot: 0x09
    bytes store_m; // storage slot: 0x0a
    bytes store_k; // storage slot: 0x0b
    bytes store_l; // storage slot: 0x0c
    bytes store_n; // storage slot: 0x0d
    
    mapping(uint256 => bytes32) storage_map_r; // storage slot: 0x05
    
    event Event_1826d636();
    event Event_734b235e();
    event Event_8be0079c();
    
    /// @custom:selector    0x8d702122
    /// @custom:signature   ownerKill() public
    function ownerKill() public {
        require(msg.sender == unresolved_8da5cb5b);
        selfdestruct(unresolved_8da5cb5b);
    }
    
    /// @custom:selector    0x07ad9ecb
    /// @custom:signature   safeSend(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function safeSend(address arg0, uint256 arg1) public {
        require(msg.sender == timekeeper);
        require(arg1 > 0, "amt_zero");
        require(arg1 <= address(this).balance, "no_funds");
        payable(address(arg0)).transfer(arg1);
        require(success);
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        if (store_c) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_d = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "caller_err");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000))) + 0x20 >= 0x20 + (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000)))) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            if (!(0x1f & var_f)) {
                                require(store_g.code.length);
                            } else {
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).Unresolved_bec9f2f2{ value: 0 }(arg0); // call
                                require(success);
                                if (!(0x1f & var_f)) {
                                    emit Event_734b235e(arg0, !0, 0x80, 0x20 + (var_f + (0x20 + (var_a + 0x80)) - (0x1f & var_f)) - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_aa, var_f);
                                } else {
                                    emit Event_734b235e(arg0, !0, 0x80, 0x20 + (var_f + (0x20 + (var_a + 0x80)) - (0x1f & var_f)) - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_aa, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_ae);
                                }
                            }
                        }
                    }
                }
            } else {
                store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_f = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_f[0] = var_k;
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
        if (store_c) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_d = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "caller_err");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000))) + 0x20 >= 0x20 + (0x20 + (0x44 + (0x02 + uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000)))) + 0x20) {
                        uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                        if (var_f < 0x20) {
                            bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            uint256 var_a = 0x20 + (0x20 + var_a);
                            if (!(0x1f & var_f)) {
                                require(store_g.code.length);
                            } else {
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).Unresolved_bec9f2f2{ value: 0 }(arg0); // call
                                require(success);
                                if (!(0x1f & var_f)) {
                                    emit Event_734b235e(arg0, !0, 0x80, 0x20 + (var_f + (0x20 + (var_a + 0x80)) - (0x1f & var_f)) - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_aa, var_f);
                                } else {
                                    emit Event_734b235e(arg0, !0, 0x80, 0x20 + (var_f + (0x20 + (var_a + 0x80)) - (0x1f & var_f)) - var_a, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_aa, var_f, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_ae);
                                }
                            }
                        }
                    }
                }
            } else {
                store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_f = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_f[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x64acf644
    /// @custom:signature   Unresolved_64acf644(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_64acf644(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(msg.sender == timekeeper);
        if (arg0 == unresolved_d23bf33a) {
            store_k = arg2;
            store_l = arg3;
        } else {
            unresolved_d23bf33a = arg0;
            store_m = arg1;
            if (store_c) {
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_c.code.length);
                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_d = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).Unresolved_ca6ad1e4{ value: 0 }(arg1); // call
                require(success);
                uint256 var_b = var_b + 0x40;
                if (store_c) {
                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                        require(store_c.code.length);
                        (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_c.code.length);
                        (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_d = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                        uint256 var_h = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                        if (0 >= var_c) {
                            if (!(0x1f & var_c)) {
                                require(store_e.code.length);
                                (bool success, bytes memory ret0) = address(store_e).Unresolved_2ef3accc{ value: 0 }(var_h); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_n = var_c;
                                store_k = arg2;
                                store_l = arg3;
                            } else {
                                require(store_e.code.length);
                            }
                        }
                    } else {
                        store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                        store_f = 0x01 + (var_c + var_c);
                        if (var_c) {
                            store_f[0] = var_l;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x7330ef5a
    /// @custom:signature   Unresolved_7330ef5a() public view returns (bool)
    function Unresolved_7330ef5a() public view returns (bool) {
        return msg.sender == timekeeper;
    }
    
    /// @custom:selector    0x8d3246fc
    /// @custom:signature   Unresolved_8d3246fc(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8d3246fc(address arg0) public {
        require(msg.sender == timekeeper);
        store_o = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
        store_p = store_p & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o);
    }
    
    /// @custom:selector    0x8f32d59b
    /// @custom:signature   Unresolved_8f32d59b() public view returns (bool)
    function Unresolved_8f32d59b() public view returns (bool) {
        return msg.sender == unresolved_8da5cb5b;
    }
    
    /// @custom:selector    0x9b64a72b
    /// @custom:signature   Unresolved_9b64a72b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9b64a72b(address arg0) public {
        require(msg.sender == timekeeper);
        require(arg0);
        emit Event_1826d636(timekeeper, arg0);
        store_q = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
    }
    
    /// @custom:selector    0xc68353c4
    /// @custom:signature   Unresolved_c68353c4() public payable returns (uint256)
    function Unresolved_c68353c4() public payable returns (uint256) {
        require(msg.sender == unresolved_3da2722b, "caller_err");
        if (address(this).balance < store_n) {
            return 0;
        } else {
            if (store_k <= 0) {
                require(store_k > 0);
            } else {
                require(store_k <= 0x20);
                if (0 < var_c) {
                    uint256 var_d = var_d;
                    if (store_c) {
                        require(store_c.code.length);
                        (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_c.code.length);
                        (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_d = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                        require(store_e.code.length);
                        (bool success, bytes memory ret0) = address(store_e).randomDS_getSessionPubKeyHash(); // staticcall
                        require(success);
                        require(ret0.length >= 0x20);
                        require(var_c >= 0x08);
                        if (0x38 >= 0x40) {
                            uint256 var_b = var_b + 0x80;
                            if (store_c) {
                                require(store_c.code.length);
                                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_c.code.length);
                                (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_d = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                                uint256 var_b = var_b + 0xa0;
                                if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_c))))) {
                                    if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                        require(store_c.code.length);
                                        (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        require(store_c.code.length);
                                        (bool success, bytes memory ret0) = address(store_c).getAddress{ value: 0 }(); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        store_d = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                                        uint256 var_ad = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                                        if (0 >= var_c) {
                                            if (!(0x1f & var_c)) {
                                                require(store_e.code.length);
                                                (bool success, bytes memory ret0) = address(store_e).Unresolved_2ef3accc{ value: 0 }(var_ad); // call
                                                require(success);
                                                require(ret0.length >= 0x20);
                                                if (var_c <= unresolved_d23bf33a * tx.gasprice + 0x0de0b6b3a7640000) {
                                                    uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                                } else {
                                                    uint256 var_b = 0x20 + (var_b + 0x20);
                                                    if (var_an < 0x20) {
                                                        bytes var_c = sha256(var_ap & ~(0x0100 ** (0x20 - var_an) - 0x01) | var_c & 0x0100 ** (0x20 - var_an) - 0x01);
                                                        require(memory[0x20]);
                                                        require(ret0.length >= 0x20);
                                                        uint256 var_b = var_ba + (0x20 + (var_ax + (var_c + (0x20 + var_b))));
                                                        storage_map_r[0] = keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]);
                                                        return 0;
                                                    }
                                                }
                                            } else {
                                                require(store_e.code.length);
                                            }
                                        }
                                    } else {
                                        store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                        store_f = 0x01 + (var_c + var_c);
                                        if (var_c) {
                                            store_f[0] = var_w;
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
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0);
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_s = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
    }
    
    /// @custom:selector    0xfcb60721
    /// @custom:signature   Unresolved_fcb60721() public view returns (uint256)
    function Unresolved_fcb60721() public view returns (uint256) {
        return store_n;
    }
}