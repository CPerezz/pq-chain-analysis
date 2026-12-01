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
    bytes32 unresolved_85847f29j; // storage slot: 0x00
    address store_h; // storage slot: 0x01
    address store_g; // storage slot: 0x02
    bytes32 store_k; // storage slot: 0x02
    bytes32[] store_l; // storage slot: 0x03
    bytes32 unresolved_85847f29d; // storage slot: 0x08
    bytes32 unresolved_85847f29u; // storage slot: 0x09
    uint256 public unresolved_1209b1f6; // storage slot: 0x0a
    uint256 public unresolved_8cb3ab2e; // storage slot: 0x0b
    bytes32 store_d; // storage slot: 0x0c
    bytes32 unresolved_85847f29a; // storage slot: 0x0e
    address store_b; // storage slot: 0x10
    bytes32 unresolved_85847f29l; // storage slot: 0x11
    bytes32 unresolved_85847f29k; // storage slot: 0x13
    address unresolved_85847f29n; // storage slot: 0x14
    bytes32 store_e; // storage slot: 0x15
    bytes32 store_n; // storage slot: 0x16
    bytes32 store_q; // storage slot: 0x17
    bytes32 store_z; // storage slot: 0x18
    bytes32 store_r; // storage slot: 0x19
    bytes32 unresolved_85847f29e; // storage slot: 0x1a
    bytes32 store_ba; // storage slot: 0x1b
    bytes32 unresolved_85847f29o; // storage slot: 0x1c
    uint256 public unresolved_85847f29; // storage slot: 0x1d
    bytes32 unresolved_85847f29m; // storage slot: 0x1e
    bytes32 store_s; // storage slot: 0x1f
    bytes32 unresolved_85847f29v; // storage slot: 0x20
    bytes32 store_t; // storage slot: 0x21
    bytes32 store_o; // storage slot: 0x26
    bytes32 store_j; // storage slot: 0x27
    bytes32 store_i; // storage slot: 0x2a
    address store_c; // storage slot: 0x2b
    bytes store_m; // storage slot: 0x2c
    bytes store_p; // storage slot: 0x2d
    bytes store_u; // storage slot: 0x2e
    address unresolved_85847f29h; // storage slot: arg0 * 0x05 + keccak256(0x2b) + 0x03
    address unresolved_85847f29i; // storage slot: arg0 * 0x05 + keccak256(0x2b) + 0x04
    address unresolved_85847f29r; // storage slot: arg0 * 0x05 + keccak256(0x2c) + 0x03
    address unresolved_85847f29s; // storage slot: arg0 * 0x05 + keccak256(0x2c) + 0x04
    address unresolved_85847f29y; // storage slot: arg0 * 0x05 + keccak256(0x2d) + 0x03
    address unresolved_85847f29z; // storage slot: arg0 * 0x05 + keccak256(0x2d) + 0x04
    address store_x; // storage slot: arg0 * 0x05 + keccak256(0x2e) + 0x03
    address store_y; // storage slot: arg0 * 0x05 + keccak256(0x2e) + 0x04
    bytes unresolved_85847f29f; // storage slot: arg0 * 0x05 + keccak256(0x2b) + 0x01
    bytes unresolved_85847f29g; // storage slot: arg0 * 0x05 + keccak256(0x2b) + 0x02
    bytes unresolved_85847f29p; // storage slot: arg0 * 0x05 + keccak256(0x2c) + 0x01
    bytes unresolved_85847f29q; // storage slot: arg0 * 0x05 + keccak256(0x2c) + 0x02
    bytes unresolved_85847f29w; // storage slot: arg0 * 0x05 + keccak256(0x2d) + 0x01
    bytes unresolved_85847f29x; // storage slot: arg0 * 0x05 + keccak256(0x2d) + 0x02
    bytes store_v; // storage slot: arg0 * 0x05 + keccak256(0x2e) + 0x01
    bytes store_w; // storage slot: arg0 * 0x05 + keccak256(0x2e) + 0x02
    
    mapping(address => bytes32) storage_map_at; // storage slot: 0x07
    
    event Event_8be0079c();
    
    /// @custom:selector    0x7636b4a1
    /// @custom:signature   distributeToHex2() public
    function distributeToHex2() public {
        require(store_b.code.length);
        (bool success, bytes memory ret0) = address(store_b).Unresolved_91c05b0b{ value: 0 }(unresolved_85847f29); // call
        require(success);
        uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
        require(var_c + ret0.length - var_c >= 0x20);
        unresolved_85847f29 = 0;
    }
    
    /// @custom:selector    0xf375e4e0
    /// @custom:signature   finishHourly() public
    function finishHourly() public {
        require(store_c >= store_d, "Needs to meet minimum participants");
        require(store_e > unresolved_8cb3ab2e, "Hourly pot needs to be higher before game can finish");
        if (0x01 != 0) {
            if (0x02 == 0) {
                require(0x07 > 0);
            }
        } else {
            require(0x07 > 0);
            if (0 < var_c && store_g) {
                if (store_g.code.length) {
                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                    if (success) {
                        uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                        if (var_b + ret0.length - var_b >= 0x20 && var_c == address(var_c)) {
                            if (address(var_c) == store_h) {
                                if (store_h.code.length) {
                                    (bool success, bytes memory ret0) = address(store_h).randomDS_getSessionPubKeyHash(); // staticcall
                                    if (success) {
                                        uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                        if (var_b + ret0.length - var_b >= 0x20) {
                                            require(var_c >= 0x08);
                                            if (0x38 >= 0x40) {
                                                uint256 var_b = 0x80 + var_b;
                                                if (store_g) {
                                                    require(store_g.code.length);
                                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                    require(success);
                                                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                    require(var_b + ret0.length - var_b >= 0x20);
                                                    require(var_c == address(var_c));
                                                    if (address(var_c) == store_h) {
                                                        if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_g))))) {
                                                            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                                                require(store_g.code.length);
                                                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                                require(success);
                                                                uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                                require(var_b + ret0.length - var_b >= 0x20);
                                                                require(var_c == address(var_c));
                                                                if (address(var_c) == store_h) {
                                                                    if (0 >= var_c) {
                                                                        if (store_h.code.length) {
                                                                            (bool success, bytes memory ret0) = address(store_h).Unresolved_2ef3accc{ value: 0 }(0x40); // call
                                                                            if (success) {
                                                                                uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                                                if (var_b + ret0.length - var_b >= 0x20 && var_c <= 0x0de0b6b3a7640000 + tx.gasprice * store_j) {
                                                                                    uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                                                                }
                                                                            }
                                                                        }
                                                                        revert();
                                                                    }
                                                                } else {
                                                                    if (store_g.code.length) {
                                                                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                                    }
                                                                    revert();
                                                                }
                                                            } else {
                                                                store_k = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                                                                store_l = 0x01 + (var_c + var_c);
                                                                if (var_c) {
                                                                    store_l[0] = var_y;
                                                                }
                                                            }
                                                        }
                                                    } else {
                                                        if (store_g.code.length) {
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                        }
                                                        revert();
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            } else {
                                if (store_g.code.length) {
                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                }
                            }
                        }
                    }
                }
                revert();
            }
        }
    }
    
    /// @custom:selector    0x9bec58e5
    /// @custom:signature   finishMonthly() public
    function finishMonthly() public {
        require(store_m >= store_d, "Needs to meet minimum participants");
        require(store_n > unresolved_8cb3ab2e, "Monthly pot needs to be higher before game can finish");
        if (0x02 == 0x01) {
            require(0x07 > 0);
        }
        require(0x07 > 0);
        if (0 < var_c && store_g) {
            if (store_g.code.length) {
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                if (success) {
                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    if (var_b + ret0.length - var_b >= 0x20 && var_c == address(var_c)) {
                        if (address(var_c) == store_h) {
                            if (store_h.code.length) {
                                (bool success, bytes memory ret0) = address(store_h).randomDS_getSessionPubKeyHash(); // staticcall
                                if (success) {
                                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                    if (var_b + ret0.length - var_b >= 0x20) {
                                        require(var_c >= 0x08);
                                        if (0x38 >= 0x40) {
                                            uint256 var_b = 0x80 + var_b;
                                            if (store_g) {
                                                require(store_g.code.length);
                                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                require(success);
                                                uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                require(var_b + ret0.length - var_b >= 0x20);
                                                require(var_c == address(var_c));
                                                if (address(var_c) == store_h) {
                                                    if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_g))))) {
                                                        if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                                            require(store_g.code.length);
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                            require(var_b + ret0.length - var_b >= 0x20);
                                                            require(var_c == address(var_c));
                                                            if (address(var_c) == store_h) {
                                                                if (0 >= var_c) {
                                                                    if (store_h.code.length) {
                                                                        (bool success, bytes memory ret0) = address(store_h).Unresolved_2ef3accc{ value: 0 }(0x40); // call
                                                                        if (success) {
                                                                            uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                                            if (var_b + ret0.length - var_b >= 0x20 && var_c <= 0x0de0b6b3a7640000 + tx.gasprice * store_o) {
                                                                                uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                                                            }
                                                                        }
                                                                    }
                                                                    revert();
                                                                }
                                                            } else {
                                                                if (store_g.code.length) {
                                                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                                }
                                                                revert();
                                                            }
                                                        } else {
                                                            store_k = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                                                            store_l = 0x01 + (var_c + var_c);
                                                            if (var_c) {
                                                                store_l[0] = var_y;
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    if (store_g.code.length) {
                                                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                    }
                                                    revert();
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (store_g.code.length) {
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                            }
                        }
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xc209d500
    /// @custom:signature   finishYearly() public
    function finishYearly() public {
        require(store_p >= store_d, "Needs to meet minimum participants");
        require(store_q > unresolved_8cb3ab2e, "Yearly pot needs to be higher before game can finish");
        if (0x01 == 0x02) {
            require(0x07 > 0);
        }
        require(0x07 > 0);
        if (0 < var_c && store_g) {
            if (store_g.code.length) {
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                if (success) {
                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    if (var_b + ret0.length - var_b >= 0x20 && var_c == address(var_c)) {
                        if (address(var_c) == store_h) {
                            if (store_h.code.length) {
                                (bool success, bytes memory ret0) = address(store_h).randomDS_getSessionPubKeyHash(); // staticcall
                                if (success) {
                                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                    if (var_b + ret0.length - var_b >= 0x20) {
                                        require(var_c >= 0x08);
                                        if (0x38 >= 0x40) {
                                            uint256 var_b = 0x80 + var_b;
                                            if (store_g) {
                                                require(store_g.code.length);
                                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                require(success);
                                                uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                require(var_b + ret0.length - var_b >= 0x20);
                                                require(var_c == address(var_c));
                                                if (address(var_c) == store_h) {
                                                    if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_g))))) {
                                                        if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                                            require(store_g.code.length);
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                            require(var_b + ret0.length - var_b >= 0x20);
                                                            require(var_c == address(var_c));
                                                            if (address(var_c) == store_h) {
                                                                if (0 >= var_c) {
                                                                    if (store_h.code.length) {
                                                                        (bool success, bytes memory ret0) = address(store_h).Unresolved_2ef3accc{ value: 0 }(0x40); // call
                                                                        if (success) {
                                                                            uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                                            if (var_b + ret0.length - var_b >= 0x20 && var_c <= 0x0de0b6b3a7640000 + tx.gasprice * store_o) {
                                                                                uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                                                            }
                                                                        }
                                                                    }
                                                                    revert();
                                                                }
                                                            } else {
                                                                if (store_g.code.length) {
                                                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                                }
                                                                revert();
                                                            }
                                                        } else {
                                                            store_k = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                                                            store_l = 0x01 + (var_c + var_c);
                                                            if (var_c) {
                                                                store_l[0] = var_y;
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    if (store_g.code.length) {
                                                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                    }
                                                    revert();
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (store_g.code.length) {
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                            }
                        }
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xa89dd9f1
    /// @custom:signature   getYearlyParticipants() public view returns (bytes memory)
    function getYearlyParticipants() public view returns (bytes memory) {
        uint256 var_a = var_a + 0xa0;
        return abi.encodePacked(0x20, var_k);
    }
    
    /// @custom:selector    0x35cc2ee8
    /// @custom:signature   hourlyTickets() public view returns (uint256)
    function hourlyTickets() public view returns (uint256) {
        return store_r;
    }
    
    /// @custom:selector    0xc9cdac7f
    /// @custom:signature   lastMonthly() public view returns (uint256)
    function lastMonthly() public view returns (uint256) {
        return store_s;
    }
    
    /// @custom:selector    0xe2fabef0
    /// @custom:signature   lastThreeYearly() public view returns (uint256)
    function lastThreeYearly() public view returns (uint256) {
        return store_t;
    }
    
    /// @custom:selector    0xaa1a0423
    /// @custom:signature   monthlyPot() public view returns (uint256)
    function monthlyPot() public view returns (uint256) {
        return store_n;
    }
    
    /// @custom:selector    0x7959d857
    /// @custom:signature   threeYearlyParticipants(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function threeYearlyParticipants(uint256 arg0) public view returns (bytes memory) {
        if (arg0 < store_u) {
            return abi.encodePacked(store_u[arg0 * 0x05], store_v, store_w, store_x, store_y);
        }
    }
    
    /// @custom:selector    0x53bbfbd6
    /// @custom:signature   threeYearlyPot() public view returns (uint256)
    function threeYearlyPot() public view returns (uint256) {
        return store_z;
    }
    
    /// @custom:selector    0x11f6ad2b
    /// @custom:signature   Unresolved_11f6ad2b() public view returns (uint256)
    function Unresolved_11f6ad2b() public view returns (uint256) {
        return unresolved_85847f29a;
    }
    
    /// @custom:selector    0x15981650
    /// @custom:signature   Unresolved_15981650(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_15981650(uint256 arg0) public {
        require(msg.sender == unresolved_85847f29c, "Ownable: caller is not the owner");
        require(arg0 > 0, "amount must be greater than 0");
        unresolved_1209b1f6 = arg0;
    }
    
    /// @custom:selector    0x1a39d8ef
    /// @custom:signature   Unresolved_1a39d8ef() public view returns (uint256)
    function Unresolved_1a39d8ef() public view returns (uint256) {
        return unresolved_85847f29d;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        if (!msg.value) {
            require(arg1 <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            require(!(var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x20) > 0xffffffffffffffff | var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x20) < var_a));
            if (store_g) {
                if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                    if (store_g.code.length) {
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        if (success) {
                            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                            if (var_a + ret0.length - var_a >= 0x20 && var_f == address(var_f)) {
                                if (address(var_f) == store_h) {
                                    if (store_h.code.length) {
                                        (bool success, bytes memory ret0) = address(store_h).cbAddress(); // staticcall
                                    }
                                } else {
                                    if (store_g.code.length) {
                                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                    }
                                }
                            }
                        }
                    }
                    revert();
                } else {
                    store_k = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                    store_l = 0x01 + (var_f + var_f);
                    if (var_f) {
                        store_l[0] = var_i;
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        if (!msg.value) {
            require(arg1 <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            require(!(var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x20) > 0xffffffffffffffff | var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x20) < var_a));
            require(arg2 <= 0xffffffffffffffff);
        }
        revert();
    }
    
    /// @custom:selector    0x41e24127
    /// @custom:signature   Unresolved_41e24127(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_41e24127(uint256 arg0) public {
        require(msg.sender == unresolved_85847f29c, "Ownable: caller is not the owner");
        require(arg0 > 0, "amount must be greater than 0");
        unresolved_8cb3ab2e = arg0;
    }
    
    /// @custom:selector    0x4a44f1db
    /// @custom:signature   Unresolved_4a44f1db() public view returns (uint256)
    function Unresolved_4a44f1db() public view returns (uint256) {
        return unresolved_85847f29e;
    }
    
    /// @custom:selector    0x4c597060
    /// @custom:signature   Unresolved_4c597060() public view returns (uint256)
    function Unresolved_4c597060() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x5c26e4e7
    /// @custom:signature   Unresolved_5c26e4e7(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5c26e4e7(uint256 arg0) public view returns (bytes memory) {
        if (arg0 < store_c) {
            return abi.encodePacked(store_c[arg0 * 0x05], unresolved_85847f29f, unresolved_85847f29g, unresolved_85847f29h, unresolved_85847f29i);
        }
    }
    
    /// @custom:selector    0x6c1bf5d3
    /// @custom:signature   Unresolved_6c1bf5d3() public view returns (uint256)
    function Unresolved_6c1bf5d3() public view returns (uint256) {
        return store_q;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_85847f29c, "Ownable: caller is not the owner");
        emit Event_8be0079c(unresolved_85847f29c, 0);
        unresolved_85847f29j = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_85847f29j;
    }
    
    /// @custom:selector    0x7a341bc7
    /// @custom:signature   Unresolved_7a341bc7(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7a341bc7(address arg0) public {
        require(true);
        require(msg.sender == unresolved_85847f29c, "Ownable: caller is not the owner");
        require(!uint8(unresolved_85847f29k / 0x010000000000000000000000000000000000000000), "Cannot set the original founder address again");
        require(arg0, "Ownable: new owner is the zero address");
        unresolved_85847f29l = unresolved_85847f29l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        unresolved_85847f29k = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & unresolved_85847f29k;
    }
    
    /// @custom:selector    0x83a28894
    /// @custom:signature   Unresolved_83a28894(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_83a28894(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x89e62773
    /// @custom:signature   Unresolved_89e62773() public view returns (uint256)
    function Unresolved_89e62773() public view returns (uint256) {
        return unresolved_85847f29m;
    }
    
    /// @custom:selector    0x8b5b9ccc
    /// @custom:signature   Unresolved_8b5b9ccc() public view returns (bytes memory)
    function Unresolved_8b5b9ccc() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x8f32d59b
    /// @custom:signature   Unresolved_8f32d59b() public view returns (bool)
    function Unresolved_8f32d59b() public view returns (bool) {
        return msg.sender == unresolved_85847f29c;
    }
    
    /// @custom:selector    0x925f37ac
    /// @custom:signature   Unresolved_925f37ac() public view returns (bytes memory)
    function Unresolved_925f37ac() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_e);
    }
    
    /// @custom:selector    0xa5aeda29
    /// @custom:signature   Unresolved_a5aeda29() public view returns (bytes memory)
    function Unresolved_a5aeda29() public view returns (bytes memory) {
        uint256 var_a = var_a + 0xa0;
        return abi.encodePacked(0x20, var_k);
    }
    
    /// @custom:selector    0xa6687e5c
    /// @custom:signature   Unresolved_a6687e5c() public view returns (uint256)
    function Unresolved_a6687e5c() public view returns (uint256) {
        return unresolved_85847f29o;
    }
    
    /// @custom:selector    0xb8144baa
    /// @custom:signature   Unresolved_b8144baa(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8144baa(uint256 arg0) public view returns (bytes memory) {
        if (arg0 < store_m) {
            return abi.encodePacked(store_m[arg0 * 0x05], unresolved_85847f29p, unresolved_85847f29q, unresolved_85847f29r, unresolved_85847f29s);
        }
    }
    
    /// @custom:selector    0xc52f1aab
    /// @custom:signature   Unresolved_c52f1aab() public view returns (uint256)
    function Unresolved_c52f1aab() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0xca2cbcec
    /// @custom:signature   Unresolved_ca2cbcec(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca2cbcec(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0xcdafbbb6
    /// @custom:signature   Unresolved_cdafbbb6(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cdafbbb6(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(storage_map_at[arg0], storage_map_at[arg0].field_1, storage_map_at[arg0].field_2);
    }
    
    /// @custom:selector    0xdd11247e
    /// @custom:signature   Unresolved_dd11247e() public view returns (uint256)
    function Unresolved_dd11247e() public view returns (uint256) {
        return unresolved_85847f29u;
    }
    
    /// @custom:selector    0xe8c5bd81
    /// @custom:signature   Unresolved_e8c5bd81() public
    function Unresolved_e8c5bd81() public {
        require(store_u >= store_d, "Needs to meet minimum participants");
        require(store_z > unresolved_8cb3ab2e, "3 yearly pot needs to be higher before game can finish");
        if (0x01 == 0x03) {
            require(0x07 > 0);
        }
        require(0x07 > 0);
        if (0 < var_c && store_g) {
            if (store_g.code.length) {
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                if (success) {
                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    if (var_b + ret0.length - var_b >= 0x20 && var_c == address(var_c)) {
                        if (address(var_c) == store_h) {
                            if (store_h.code.length) {
                                (bool success, bytes memory ret0) = address(store_h).randomDS_getSessionPubKeyHash(); // staticcall
                                if (success) {
                                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                    if (var_b + ret0.length - var_b >= 0x20) {
                                        require(var_c >= 0x08);
                                        if (0x38 >= 0x40) {
                                            uint256 var_b = 0x80 + var_b;
                                            if (store_g) {
                                                require(store_g.code.length);
                                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                require(success);
                                                uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                require(var_b + ret0.length - var_b >= 0x20);
                                                require(var_c == address(var_c));
                                                if (address(var_c) == store_h) {
                                                    if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_g))))) {
                                                        if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                                            require(store_g.code.length);
                                                            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                            require(var_b + ret0.length - var_b >= 0x20);
                                                            require(var_c == address(var_c));
                                                            if (address(var_c) == store_h) {
                                                                if (0 >= var_c) {
                                                                    if (store_h.code.length) {
                                                                        (bool success, bytes memory ret0) = address(store_h).Unresolved_2ef3accc{ value: 0 }(0x40); // call
                                                                        if (success) {
                                                                            uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                                                                            if (var_b + ret0.length - var_b >= 0x20 && var_c <= 0x0de0b6b3a7640000 + tx.gasprice * store_o) {
                                                                                uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                                                            }
                                                                        }
                                                                    }
                                                                    revert();
                                                                }
                                                            } else {
                                                                if (store_g.code.length) {
                                                                    (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                                }
                                                                revert();
                                                            }
                                                        } else {
                                                            store_k = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                                                            store_l = 0x01 + (var_c + var_c);
                                                            if (var_c) {
                                                                store_l[0] = var_y;
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    if (store_g.code.length) {
                                                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                                    }
                                                    revert();
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (store_g.code.length) {
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                            }
                        }
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_85847f29c, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        emit Event_8be0079c(unresolved_85847f29c, arg0);
        unresolved_85847f29j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_85847f29j;
    }
    
    /// @custom:selector    0xf71d96cb
    /// @custom:signature   Unresolved_f71d96cb(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f71d96cb(uint256 arg0) public view returns (address) {
        if (arg0 < unresolved_85847f29n) {
            return unresolved_85847f29n[arg0].field_0.field_0;
        }
    }
    
    /// @custom:selector    0xf7578e08
    /// @custom:signature   Unresolved_f7578e08() public view returns (uint256)
    function Unresolved_f7578e08() public view returns (uint256) {
        return unresolved_85847f29v;
    }
    
    /// @custom:selector    0xfa58d943
    /// @custom:signature   Unresolved_fa58d943() public view returns (bytes memory)
    function Unresolved_fa58d943() public view returns (bytes memory) {
        uint256 var_a = var_a + 0xa0;
        return abi.encodePacked(0x20, var_k);
    }
    
    /// @custom:selector    0x4307afde
    /// @custom:signature   yearlyParticipants(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function yearlyParticipants(uint256 arg0) public view returns (bytes memory) {
        if (arg0 < store_p) {
            return abi.encodePacked(store_p[arg0 * 0x05], unresolved_85847f29w, unresolved_85847f29x, unresolved_85847f29y, unresolved_85847f29z);
        }
    }
    
    /// @custom:selector    0xdaaac54a
    /// @custom:signature   yearlyTickets() public view returns (uint256)
    function yearlyTickets() public view returns (uint256) {
        return store_ba;
    }
}