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
    uint256 public constant unresolved_bf654aac = 10;
    uint256 public constant unresolved_d80cc340 = 10000000000000000;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_r; // storage slot: 0x00
    address store_e; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    address store_x; // storage slot: 0x02
    bytes32 store_f; // storage slot: 0x02
    bytes32[] store_i; // storage slot: 0x03
    address public unresolved_38af3eed; // storage slot: 0x06
    bytes32[] store_n; // storage slot: 0x07
    bytes32 store_w; // storage slot: 0x08
    uint8 store_d; // storage slot: 0x08
    bytes32 store_v; // storage slot: 0x09
    bytes32 store_s; // storage slot: 0x0a
    bytes32 store_k; // storage slot: 0x0b
    bytes32 store_j; // storage slot: 0x0c
    bytes32 store_p; // storage slot: 0x0d
    bytes32 store_t; // storage slot: 0x0e
    uint256 public unresolved_dff0259f; // storage slot: 0x0f
    uint256 public unresolved_8f7d79da; // storage slot: 0x10
    uint256 public unresolved_d30cad77; // storage slot: 0x11
    uint256 public nextRoundDonation; // storage slot: 0x12
    uint256 public unresolved_cdcb8788; // storage slot: 0x13
    uint256 public unresolved_4f0eaf96; // storage slot: 0x14
    
    mapping(bytes32 => bytes32) storage_map_g; // storage slot: 0x04
    
    event ContractOwnershipTransferred(address);
    event NewDonor(address, uint256, uint256);
    event RoundEnded(address, uint256);
    
    /// @custom:selector    0xedc65c83
    /// @custom:signature   setOraclizeCallbackGas(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setOraclizeCallbackGas(uint256 arg0) public {
        require(unresolved_8da5cb5b == msg.sender);
        require(arg0 > 0x030d40);
        unresolved_4f0eaf96 = arg0;
    }
    
    /// @custom:selector    0x3c3ccc44
    /// @custom:signature   startNextRound() public payable
    function startNextRound() public payable {
        require(unresolved_8da5cb5b == msg.sender);
        if (store_d <= 0x01) {
            if (store_d == 0) {
                uint256 var_a = var_a + 0x20;
                if (0 < var_h) {
                    uint256 var_a = var_a + 0x0420;
                    if (memory.length >= var_a && store_e) {
                        require(store_e.code.length);
                        (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        store_f = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                        require(address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f).code.length);
                        (bool success, bytes memory ret0) = address(address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f)).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        uint256 var_a = var_a + 0x60;
                        uint256 var_a = var_a + 0x20;
                        if (store_e) {
                            require(store_e.code.length);
                            (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            store_f = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                            if (memory.length < var_a) {
                                if (!0x03) {
                                    if (0 < var_h && (0x01 < var_h && 0x02 < var_h)) {
                                        uint256 var_a = var_a + 0x20;
                                        if (store_e) {
                                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                require(store_e.code.length);
                                                (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                store_f = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                                                uint256 var_ad = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                if (0 >= var_h) {
                                                    require(address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f).code.length);
                                                    (bool success, bytes memory ret0) = address(address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f)).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_ad, unresolved_4f0eaf96); // call
                                                    require(success);
                                                    if (var_af < 0x20) {
                                                        bytes var_h = sha256(var_ag & ~(0x0100 ** (0x20 - var_af) - 0x01) | var_h & 0x0100 ** (0x20 - var_af) - 0x01);
                                                        require(memory[memory[0x40]]);
                                                        storage_map_g[0] = keccak256(memory[var_a:var_a + (var_ao + (0x20 + (var_al + (var_a + 0x08))) - var_a)]);
                                                    }
                                                }
                                            } else {
                                                store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                                store_i = 0x01 + (var_h + var_h);
                                                if (var_h) {
                                                    store_i[0] = var_w;
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    uint256 var_a = var_a + 0x20;
                                }
                            }
                        }
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x0fb5a6b4
    /// @custom:signature   Unresolved_0fb5a6b4() public view returns (uint256)
    function Unresolved_0fb5a6b4() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0x1e912334
    /// @custom:signature   Unresolved_1e912334() public view returns (uint256)
    function Unresolved_1e912334() public view returns (uint256) {
        return store_k;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg1] + 0x1f) / 0x20) + 0x20);
        if (memory.length < var_a && store_e) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_f = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                require(address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f).code.length);
                (bool success, bytes memory ret0) = address(address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f)).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                if (store_d <= 0x01) {
                    require(store_d == 0);
                    if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                        require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
                        if (0x45 < var_g) {
                            require(var_q >= 0x20);
                        }
                    }
                }
            } else {
                store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_i = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_i[0] = var_u;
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
        if (store_e) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_f = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                require(address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f).code.length);
                (bool success, bytes memory ret0) = address(address(address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f)).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                if (store_d <= 0x01) {
                    require(store_d == 0);
                    if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                        require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
                        if (0x45 < var_g) {
                            require(var_g >= 0x20);
                        }
                    }
                }
            } else {
                store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                store_i = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_i[0] = var_t;
                }
            }
        }
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   Unresolved_3ccfd60b() public
    function Unresolved_3ccfd60b() public {
        require(unresolved_8da5cb5b == msg.sender);
        require(address(this).balance > 0x2386f26fc10000);
        payable(address(unresolved_8da5cb5b)).transfer(0xffffffffffffffffffffffffffffffffffffffffffffffffffdc790d903f0000 + address(this).balance);
        require(success);
    }
    
    /// @custom:selector    0x491cfc1c
    /// @custom:signature   Unresolved_491cfc1c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_491cfc1c(uint256 arg0) public {
        require(unresolved_8da5cb5b == msg.sender);
        unresolved_d30cad77 = arg0;
    }
    
    /// @custom:selector    0x4abfa163
    /// @custom:signature   Unresolved_4abfa163(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4abfa163(uint256 arg0) public view returns (address) {
        if (arg0 < store_n) {
            return store_n[arg0].field_0.field_0;
        }
    }
    
    /// @custom:selector    0x87801cc3
    /// @custom:signature   Unresolved_87801cc3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_87801cc3(uint256 arg0) public {
        require(unresolved_8da5cb5b == msg.sender);
        nextRoundDonation = arg0;
        if (unresolved_cdcb8788 > arg0 / 0x0a) {
            unresolved_cdcb8788 = nextRoundDonation / 0x0a;
        }
    }
    
    /// @custom:selector    0x8edeb15d
    /// @custom:signature   Unresolved_8edeb15d() public view returns (uint256)
    function Unresolved_8edeb15d() public view returns (uint256) {
        return store_p;
    }
    
    /// @custom:selector    0xa34d42b8
    /// @custom:signature   Unresolved_a34d42b8(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a34d42b8(address arg0) public {
        require(unresolved_8da5cb5b == msg.sender);
        store_r = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
        emit ContractOwnershipTransferred(arg0);
    }
    
    /// @custom:selector    0xa85adeab
    /// @custom:signature   Unresolved_a85adeab() public view returns (uint256)
    function Unresolved_a85adeab() public view returns (uint256) {
        return store_s;
    }
    
    /// @custom:selector    0xc19d93fb
    /// @custom:signature   Unresolved_c19d93fb() public view returns (bool)
    function Unresolved_c19d93fb() public view returns (bool) {
        if (store_d <= 0x01) {
            return store_d;
        }
    }
    
    /// @custom:selector    0xddca3f43
    /// @custom:signature   Unresolved_ddca3f43() public view returns (uint256)
    function Unresolved_ddca3f43() public view returns (uint256) {
        return store_t;
    }
    
    /// @custom:selector    0xe6fd48bc
    /// @custom:signature   Unresolved_e6fd48bc() public view returns (uint256)
    function Unresolved_e6fd48bc() public view returns (uint256) {
        return store_v;
    }
    
    /// @custom:selector    0xe93d3e5f
    /// @custom:signature   Unresolved_e93d3e5f(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e93d3e5f(uint256 arg0) public {
        require(unresolved_8da5cb5b == msg.sender);
        require(arg0 <= nextRoundDonation / 0x0a);
        unresolved_cdcb8788 = arg0;
    }
    
    /// @custom:selector    0xed88c68e
    /// @custom:signature   Unresolved_ed88c68e() public payable
    function Unresolved_ed88c68e() public payable {
        if (store_d <= 0x01) {
            require(store_d == 0x01);
            require(msg.value == store_p);
            unresolved_dff0259f += msg.value - store_t;
            store_n += 0x01;
            store_n[store_n] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n[store_n];
            emit NewDonor(msg.sender, msg.value - store_t, store_t);
            if (store_n < store_k) {
                payable(address(unresolved_38af3eed)).transfer(msg.value - store_t);
                require(success);
            } else {
                store_w = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_w;
                emit RoundEnded(unresolved_38af3eed, unresolved_dff0259f);
                uint256 var_e = var_e + 0x20;
                if (0 < var_i) {
                    uint256 var_e = var_e + 0x0420;
                    if (memory.length >= var_e && store_e) {
                        require(store_e.code.length);
                        (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        store_f = address(var_i) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                        require(address(address(var_i) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f).code.length);
                        (bool success, bytes memory ret0) = address(address(address(var_i) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f)).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        uint256 var_e = var_e + 0x60;
                        uint256 var_e = var_e + 0x20;
                        if (store_e) {
                            require(store_e.code.length);
                            (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            store_f = address(var_i) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                            if (memory.length < var_e) {
                                if (!0x03) {
                                    if (0 < var_i && (0x01 < var_i && 0x02 < var_i)) {
                                        uint256 var_e = var_e + 0x20;
                                        if (store_e) {
                                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                require(store_e.code.length);
                                                (bool success, bytes memory ret0) = address(store_e).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                store_f = address(var_i) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                                                uint256 var_ae = 0x20 + (0x20 + (0x04 + var_e)) - (0x04 + var_e);
                                                if (0 >= var_i) {
                                                    require(address(address(var_i) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f).code.length);
                                                    (bool success, bytes memory ret0) = address(address(address(var_i) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f)).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_ae, unresolved_4f0eaf96); // call
                                                    require(success);
                                                    uint256 var_e = var_e + 0x20;
                                                    if (memory.length < var_e) {
                                                        uint256 var_e = var_e + (0x20 + 0x20 * var_i);
                                                        if (!var_i) {
                                                            if (memory.length >= var_e) {
                                                                uint256 var_e = memory.length + 0x40;
                                                                if (0x01 <= 0 && 0 >= var_i) {
                                                                    uint256 var_an = 0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_e)))) - (0x04 + var_e);
                                                                    if (0 >= var_i) {
                                                                        if (!(0x1f & var_i)) {
                                                                            if (0 >= var_ar) {
                                                                                if (!(0x1f & var_ar)) {
                                                                                    require(store_x.code.length);
                                                                                    (bool success, bytes memory ret0) = address(store_x).Unresolved_c55c1cb6{ gas: gasleft() - 0x25ee, value: var_i }(0, var_an); // call
                                                                                    require(success);
                                                                                    if (var_as < 0x20) {
                                                                                        bytes var_i = sha256(var_at & ~(0x0100 ** (0x20 - var_as) - 0x01) | var_i & 0x0100 ** (0x20 - var_as) - 0x01);
                                                                                        require(memory[memory[0x40]]);
                                                                                        if (var_bb < 0x20) {
                                                                                            storage_map_g[var_i] = keccak256(memory[var_e:var_e + (var_bb + (0x20 + (var_ay + (var_e + 0x08))) - var_e)]);
                                                                                            payable(address(unresolved_38af3eed)).transfer(msg.value - store_t);
                                                                                            require(success);
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    require(store_x.code.length);
                                                                                    (bool success, bytes memory ret0) = address(store_x).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_i }(0, var_an); // call
                                                                                    require(success);
                                                                                }
                                                                            }
                                                                        } else {
                                                                            if (0 < var_ar) {
                                                                                require(store_x.code.length);
                                                                                (bool success, bytes memory ret0) = address(store_x).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_i }(0, var_an); // call
                                                                                require(success);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            uint256 var_e = var_e + 0x20;
                                                        }
                                                    }
                                                }
                                            } else {
                                                store_h = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                                store_i = 0x01 + (var_i + var_i);
                                                if (var_i) {
                                                    store_i[0] = var_x;
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    uint256 var_e = var_e + 0x20;
                                }
                            }
                        }
                    }
                }
                revert();
            }
        }
    }
    
    /// @custom:selector    0xfa9f117f
    /// @custom:signature   Unresolved_fa9f117f(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fa9f117f(uint256 arg0) public {
        require(unresolved_8da5cb5b == msg.sender);
        unresolved_8f7d79da = arg0;
    }
}