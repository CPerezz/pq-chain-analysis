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
    uint256 public constant FEE_BASE = 10000;
    uint256 public constant unresolved_29368b71 = 0;
    uint256 public constant unresolved_48b4b8ae = 4;
    
    uint256 store_p; // storage slot: 0x00
    address public unresolved_0dfe1681; // storage slot: 0x33
    address store_x; // storage slot: 0x34
    bytes32 store_r; // storage slot: 0x34
    bytes store_y; // storage slot: 0x35
    uint112 store_m; // storage slot: 0x35
    uint112 store_n; // storage slot: 0x35
    uint224 store_z; // storage slot: 0x35
    address public unresolved_972598e7; // storage slot: 0x36
    address public quoteToken; // storage slot: 0x37
    bytes32 store_q; // storage slot: 0x37
    bytes store_h; // storage slot: 0x39
    bytes32 store_k; // storage slot: 0x3a
    bytes store_g; // storage slot: 0x3b
    address public referencePair; // storage slot: 0x3c
    uint256 public feeRate; // storage slot: 0x3d
    uint256 public unresolved_78e2a7c6; // storage slot: 0x3e
    uint256 public unresolved_af43516f; // storage slot: 0x3f
    uint256 public unresolved_525407f1; // storage slot: 0x40
    uint256 public unresolved_b05dcfdd; // storage slot: 0x41
    uint256 public unresolved_ff0f871e; // storage slot: 0x42
    address public unresolved_8da5cb5b; // storage slot: 0x43
    bytes32 store_t; // storage slot: 0x43
    uint8 store_w; // storage slot: 0x43
    uint256 store_v; // storage slot: 0x45
    bytes store_f; // storage slot: 0x47
    bytes store_i; // storage slot: 0x48
    bytes store_j; // storage slot: 0x49
    bytes store_b; // storage slot: 0x4a
    
    mapping(address => bytes32) storage_map_s; // storage slot: 0x38
    mapping(address => bytes32) storage_map_af; // storage slot: 0x44
    mapping(address => bytes32) storage_map_u; // storage slot: 0x46
    
    event Deposit(address, uint256);
    event Event_8be0079c();
    event LiquidityProviderChanged(address, bool);
    event Paused();
    event SignerChanged(address, bool);
    event Unpaused();
    event WhitelistChanged(address, bool);
    event Withdraw(address, uint256);
    
    /// @custom:selector    0x1f00ca74
    /// @custom:signature   getAmountsIn(uint256 arg0, address[] arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getAmountsIn(uint256 arg0, address[] arg1) public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + (msg.data[0x04 + arg1] << 0x05) + 0x24 <= msg.data.length);
        require(msg.data[0x04 + arg1] == 0x02, "INVALID_PATH");
        if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
            uint256 var_e = var_e + 0x60;
            uint256 var_h = msg.data[msg.data.length:msg.data.length + 0x40];
            if (0x01 < var_i && msg.data[0x04 + arg1]) {
                require(!(address(msg.data[0x24 + arg1]) - msg.data[0x24 + arg1]));
                if (store_b == 0x03) {
                    if (!store_b) {
                        if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
                            uint256 var_e = var_e + 0x40;
                            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_m); // staticcall
                        }
                    } else {
                        if (store_b == 0x03) {
                            if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
                                uint256 var_e = var_e + 0x40;
                                (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                                if (!ret0.length && !success) {
                                    if (!success) {
                                        if (store_b && (unresolved_972598e7 != unresolved_0dfe1681 && 0) && (!arg0 | 0x2710 == arg0 * 0x2710 / arg0 && (0x2710 - store_f <= 0x2710 && (0x2710 - store_f && address(msg.data[0x24 + arg1]) - unresolved_972598e7)))) {
                                            if (0 == store_b) {
                                                require(0x0de0b6b3a7640000 > arg0 * 0x2710 / (0x2710 - store_f) * 0 % type(uint256).max - arg0 * 0x2710 / (0x2710 - store_f) * 0 - (arg0 * 0x2710 / (0x2710 - store_f) * 0 % type(uint256).max < arg0 * 0x2710 / (0x2710 - store_f) * 0), "MULDIV_OVERFLOW");
                                            } else {
                                                require(arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000 % type(uint256).max - arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000 != (arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000 % type(uint256).max < arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000), "MULDIV_ZERO_DENOM");
                                                require(0 > arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000 % type(uint256).max - arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000 - (arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000 % type(uint256).max < arg0 * 0x2710 / (0x2710 - store_f) * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                if (block.timestamp - store_g <= block.timestamp && (store_h * store_i / store_h == store_i | !store_h && store_j)) {
                                                    if (store_h * store_i / store_j) {
                                                        if (msg.data[0x04 + arg1]) {
                                                            require(address(msg.data[0x24 + arg1]) - msg.data[0x24 + arg1], "MULDIV_ZERO_DENOM");
                                                        }
                                                    } else {
                                                        if (var_i) {
                                                            return abi.encodePacked(0x20, var_i);
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        require(0x60 + var_t + 0x20 - 0x80 >= 0x20);
                                        require(!(address(0x02) - 0x02));
                                    }
                                }
                            }
                        } else {
                            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_u); // staticcall
                            require(success);
                            if (success) {
                                if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                                    uint256 var_e = var_e + 0x60;
                                    require(var_e + 0x60 - var_e >= 0x60);
                                    require(!(var_i - uint112(var_i)));
                                    require(!(var_h - uint112(var_h)));
                                    require(!(var_v - uint32(var_v)));
                                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x11); // staticcall
                                    require(success);
                                }
                            } else {
                                (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_u); // staticcall
                                require(success);
                            }
                        }
                    }
                } else {
                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_u); // staticcall
                    require(success);
                    if (!success) {
                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_u); // staticcall
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x46a0f2ca
    /// @custom:signature   getMessageHash(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function getMessageHash(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
            uint256 var_g = var_g + 0xc0;
            var_j = keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
            return var_j;
        }
    }
    
    /// @custom:selector    0x60246c88
    /// @custom:signature   getPoolInfo() public payable returns (bool)
    function getPoolInfo() public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!(var_a + 0x0180 > 0xffffffffffffffff | var_a + 0x0180 < var_a)) {
            uint256 var_a = var_a + 0x0180;
            if (unresolved_972598e7 - unresolved_0dfe1681 && block.timestamp - store_g <= block.timestamp && (store_h * store_i / store_h == store_i | !store_h && store_j)) {
                if (store_b == 0x03) {
                    if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
                        uint256 var_a = var_a + 0x40;
                        (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                        if (!success) {
                            if (!success) {
                                if (store_b && unresolved_972598e7 != unresolved_0dfe1681) {
                                    if (!store_b) {
                                        if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
                                            uint256 var_a = var_a + 0x40;
                                            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_t); // staticcall
                                        }
                                    } else {
                                        if (0 * store_j / 0 == store_j | !0 && store_i) {
                                            if (!store_k) {
                                                if (!(var_a + 0x0180 > 0xffffffffffffffff | var_a + 0x0180 < var_a)) {
                                                    return abi.encodePacked(address(var_af), address(var_ah), address(var_aj), uint8(var_al), var_an, var_ap, var_ar, var_at, var_av, var_ax, var_az, var_bb);
                                                }
                                            } else {
                                                if (unresolved_972598e7 - unresolved_0dfe1681) {
                                                    require(0 != store_b, "MULDIV_OVERFLOW");
                                                    require(store_n * 0x0de0b6b3a7640000 % type(uint256).max - store_n * 0x0de0b6b3a7640000 == (store_n * 0x0de0b6b3a7640000 % type(uint256).max < store_n * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                    require(store_h * store_i / store_j, "MULDIV_ZERO_DENOM");
                                                }
                                            }
                                        }
                                    }
                                }
                            } else {
                                require(0x60 + var_be + 0x20 - 0x80 >= 0x20);
                                require(!address(0));
                            }
                        }
                    }
                } else {
                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_bf); // staticcall
                    require(success);
                    if (!success) {
                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_bf); // staticcall
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x330227bf
    /// @custom:signature   getPriceInfo() public payable returns (bool)
    function getPriceInfo() public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0 == !store_g) {
            if (block.timestamp - store_g <= block.timestamp) {
                if (!store_b) {
                    if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
                        uint256 var_e = var_e + 0x40;
                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_f); // staticcall
                    }
                } else {
                    if (store_b == 0x03) {
                        if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
                            uint256 var_e = var_e + 0x40;
                            (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                            if (!ret0.length && !success) {
                                if (!success) {
                                    if (store_b && (unresolved_972598e7 != unresolved_0dfe1681 && store_h > 0) && (store_h <= store_h && (store_h == 0 | 0x2710 == store_h * 0x2710 / store_h && (0 && block.timestamp - store_g <= block.timestamp)))) {
                                        if (unresolved_af43516f >= block.timestamp - store_g) {
                                            if (store_h * store_i / store_h == store_i | !store_h && store_j) {
                                                return abi.encodePacked(store_h, block.timestamp - store_g, 0, store_h * 0x2710 / 0, store_h * store_i / store_j);
                                            }
                                        } else {
                                            return abi.encodePacked(store_h, block.timestamp - store_g, 0, store_h * 0x2710 / 0, 0);
                                        }
                                    }
                                } else {
                                    require(0x60 + var_l + 0x20 - 0x80 >= 0x20);
                                    require(!(address(0x04) - 0x04));
                                }
                            }
                        }
                    } else {
                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_m); // staticcall
                        require(success);
                        if (success) {
                            if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                                uint256 var_e = var_e + 0x60;
                                require(var_e + 0x60 - var_e >= 0x60);
                                require(!(var_n - uint112(var_n)));
                                require(!(var_o - uint112(var_o)));
                                require(!(var_p - uint32(var_p)));
                                (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_q); // staticcall
                                require(success);
                            }
                        } else {
                            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_m); // staticcall
                            require(success);
                        }
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_m); // staticcall
            require(success);
            if (!success) {
                (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_m); // staticcall
                require(success);
            }
        }
    }
    
    /// @custom:selector    0xf7013ef6
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, address arg1, address arg2, address arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(0x01 > store_p, "Already initialized");
        store_p = 0x01;
        require(arg1, "ZERO_TOKEN");
        require(arg1 != arg0, "SAME_TOKEN");
        require(arg2, "ZERO_REF");
        require(arg3, "ZERO_SIGNER");
        unresolved_972598e7 = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_972598e7;
        store_q = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
        store_r = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
        unresolved_0dfe1681 = unresolved_0dfe1681 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        storage_map_s[arg3] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_s[arg3];
        store_t = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
        if (!(var_h + 0x40 > 0xffffffffffffffff | var_h + 0x40 < var_h)) {
            (bool success, bytes memory ret0) = address(arg2).Unresolved_0902f1ac(0x0b); // staticcall
            if (!ret0.length && !success) {
                referencePair = arg2 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & referencePair;
                store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x02;
                (bool success, bytes memory ret0) = address(arg2).Unresolved_ddca3f43(0x5a45524f5f5349474e4552000000000000000000000000000000000000000000); // staticcall
                require(success);
                require(success, "BAD_REF_FEE");
            }
        }
    }
    
    /// @custom:selector    0xdbd94267
    /// @custom:signature   liquidityProviders(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function liquidityProviders(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_u[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xb11c4eec
    /// @custom:signature   priceUpdatedAt() public view returns (uint256)
    function priceUpdatedAt() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_g;
    }
    
    /// @custom:selector    0x7be5bdd1
    /// @custom:signature   quoteUnit() public view returns (uint256)
    function quoteUnit() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_j;
    }
    
    /// @custom:selector    0xec2e0ab3
    /// @custom:signature   refFee() public view returns (uint256)
    function refFee() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_f;
    }
    
    /// @custom:selector    0x6d9a640a
    /// @custom:signature   swap(uint256 arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function swap(uint256 arg0, uint256 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg2 - arg2));
        require(store_v == 0x01, "LOCKED");
        store_v = 0x02;
        require(!store_w, "PAUSED");
        if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
            uint256 var_e = var_e + 0x20;
            require(arg0, "ZERO_OUTPUT");
            require(!arg1, "BOTH_OUTPUT");
            require(arg2, "ZERO_TO");
            if (arg1) {
                if (!arg1) {
                    (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                    require(success);
                } else {
                    if (!arg1) {
                        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                    } else {
                        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                        if (!success && 0 - store_m <= 0) {
                            require(0 - store_m, "ZERO_INPUT");
                            if (store_b == 0x03) {
                                if (store_b == 0x03) {
                                    if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
                                        uint256 var_e = var_e + 0x40;
                                        (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                                        if (!success) {
                                            if (!success) {
                                                if (store_b && unresolved_972598e7 != unresolved_0dfe1681) {
                                                    require(0x0de0b6b3a7640000 > (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0), "MULDIV_OVERFLOW");
                                                    if (0x2710 - store_f <= 0x2710 && ((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) == 0x2710 - store_f | !(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669)) {
                                                        require(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710, "REF_ZERO_OUT");
                                                        if (unresolved_0dfe1681 - unresolved_972598e7) {
                                                            require(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710, "MULDIV_ZERO_DENOM");
                                                            if (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710) {
                                                                require(var_e + var_n + 0x20 - (var_e + 0x20) >= 0x80);
                                                                require(var_o <= 0xffffffffffffffff);
                                                                require(var_e + 0x20 + var_o + 0x1f < var_e + var_n + 0x20);
                                                                if (var_p <= 0xffffffffffffffff && !(var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_p) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_p) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                                                                    uint256 var_e = var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_p) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    require(0x20 + (var_e + 0x20 + var_o) + var_p <= var_e + var_n + 0x20);
                                                                    if (0 >= var_p && (!var_s && !0)) {
                                                                        require(0x0de0b6b3a7640000 > (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0), "MULDIV_OVERFLOW");
                                                                        if (0x2710 - feeRate <= 0x2710 && (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) == 0x2710 - feeRate | !(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) && (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / 0x2710 < ((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710 && !feeRate | 0x04 == (feeRate << 0x02) / feeRate))) {
                                                                            if (!store_k) {
                                                                                if (address(this) == arg2) {
                                                                                    (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this)); // staticcall
                                                                                    require(success);
                                                                                }
                                                                                require(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / 0x2710, "ZERO_CALC_OUTPUT");
                                                                                require(store_x, "TransferHelper: zero token address");
                                                                                require(arg2, "TransferHelper: transfer to zero address");
                                                                                if (!(var_e + 0x80 > 0xffffffffffffffff | var_e + 0x80 < var_e)) {
                                                                                    uint256 var_e = var_e + 0x80;
                                                                                    (bool success, bytes memory ret0) = address(store_x).Unresolved_a9059cbb{ value: 0 }(arg2); // call
                                                                                    if (!ret0.length) {
                                                                                        require(0x60 + var_y + 0x20 - 0x80 >= 0x20);
                                                                                        require(!0);
                                                                                        require(0, "TransferHelper: transfer returned false");
                                                                                        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                                                                                        require(success);
                                                                                        if (!success) {
                                                                                            (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this)); // staticcall
                                                                                            require(success);
                                                                                            if (success) {
                                                                                                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                                                                                                    uint256 var_e = var_e + 0x20;
                                                                                                    require(var_e + 0x20 - var_e < 0x20, "OVERFLOW");
                                                                                                }
                                                                                            } else {
                                                                                                require(0 <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                                                                                                store_y = store_y & 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000;
                                                                                                store_y = 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & store_y;
                                                                                                store_y = 0xffffffff00000000000000000000000000000000000000000000000000000000 & block.timestamp << 0xe0 | store_z;
                                                                                                (bool success, bytes memory ret0) = address(address(this)).Unresolved_6169feec{ value: 0 }(0, ((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / 0x2710); // call
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                if (unresolved_972598e7 - unresolved_0dfe1681) {
                                                                                    require(0 != store_b, "MULDIV_OVERFLOW");
                                                                                    if (store_n * 0x0de0b6b3a7640000 % type(uint256).max - store_n * 0x0de0b6b3a7640000 == (store_n * 0x0de0b6b3a7640000 % type(uint256).max < store_n * 0x0de0b6b3a7640000)) {
                                                                                        require(0, "MULDIV_ZERO_DENOM");
                                                                                    } else {
                                                                                        require(0 > store_n * 0x0de0b6b3a7640000 % type(uint256).max - store_n * 0x0de0b6b3a7640000 - (store_n * 0x0de0b6b3a7640000 % type(uint256).max < store_n * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                                                    }
                                                                                }
                                                                            }
                                                                            if (unresolved_0dfe1681 - unresolved_972598e7 && quoteToken - unresolved_0dfe1681) {
                                                                                if (store_m * 0x0de0b6b3a7640000 % type(uint256).max - store_m * 0x0de0b6b3a7640000 == (store_m * 0x0de0b6b3a7640000 % type(uint256).max < store_m * 0x0de0b6b3a7640000)) {
                                                                                    require(0, "MULDIV_ZERO_DENOM");
                                                                                } else {
                                                                                    require(0 > store_m * 0x0de0b6b3a7640000 % type(uint256).max - store_m * 0x0de0b6b3a7640000 - (store_m * 0x0de0b6b3a7640000 % type(uint256).max < store_m * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                require(0x60 + var_y + 0x20 - 0x80 >= 0x20);
                                                require(!address(0));
                                            }
                                        }
                                    }
                                } else {
                                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x20); // staticcall
                                    require(success);
                                    if (!success) {
                                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x20); // staticcall
                                        require(success);
                                    }
                                }
                            } else {
                                (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x20); // staticcall
                                require(success);
                                if (!success) {
                                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x20); // staticcall
                                    require(success);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd21220a7
    /// @custom:signature   token1() public view returns (address)
    function token1() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_x;
    }
    
    /// @custom:selector    0x022c0d9f
    /// @custom:signature   Unresolved_022c0d9f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_022c0d9f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(store_v == 0x01, "LOCKED");
        store_v = 0x02;
        require(!store_w, "PAUSED");
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            uint256 var_g = var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + 0x08c379a000000000000000000000000000000000000000000000000000000000) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_a = msg.data[0x04 + arg3];
            uint256 var_h = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + var_a];
            require(arg0, "ZERO_OUTPUT");
            require(!arg1, "BOTH_OUTPUT");
            require(arg2, "ZERO_TO");
            if (arg1) {
                if (!arg1) {
                    (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                    require(success);
                } else {
                    if (!arg1) {
                        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                    } else {
                        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                        if (!success && 0 - store_m <= 0) {
                            require(0 - store_m, "ZERO_INPUT");
                            if (store_b == 0x03) {
                                if (store_b == 0x03) {
                                    if (!(var_g + 0x40 > 0xffffffffffffffff | var_g + 0x40 < var_g)) {
                                        uint256 var_g = var_g + 0x40;
                                        (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                                        if (!success) {
                                            if (!success) {
                                                if (store_b && unresolved_972598e7 != unresolved_0dfe1681) {
                                                    require(0x0de0b6b3a7640000 > (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0), "MULDIV_OVERFLOW");
                                                    if (0x2710 - store_f <= 0x2710 && ((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) == 0x2710 - store_f | !(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669)) {
                                                        require(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710, "REF_ZERO_OUT");
                                                        if (unresolved_0dfe1681 - unresolved_972598e7) {
                                                            require(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710, "MULDIV_ZERO_DENOM");
                                                            if (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710) {
                                                                require(var_g + var_o + 0x20 - (var_g + 0x20) >= 0x80);
                                                                require(var_p <= 0xffffffffffffffff);
                                                                require(var_g + 0x20 + var_p + 0x1f < var_g + var_o + 0x20);
                                                                if (var_q <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_q) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_q) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                                                                    uint256 var_g = var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_q) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    require(0x20 + (var_g + 0x20 + var_p) + var_q <= var_g + var_o + 0x20);
                                                                    if (0 >= var_q && (!var_h && !0)) {
                                                                        require(0x0de0b6b3a7640000 > (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0), "MULDIV_OVERFLOW");
                                                                        if (0x2710 - feeRate <= 0x2710 && (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) == 0x2710 - feeRate | !(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) && (((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / 0x2710 < ((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / 0x2710 && !feeRate | 0x04 == (feeRate << 0x02) / feeRate))) {
                                                                            if (!store_k) {
                                                                                if (address(this) == arg2) {
                                                                                    (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this)); // staticcall
                                                                                    require(success);
                                                                                }
                                                                                require(((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / 0x2710, "ZERO_CALC_OUTPUT");
                                                                                require(store_x, "TransferHelper: zero token address");
                                                                                require(arg2, "TransferHelper: transfer to zero address");
                                                                                if (!(var_g + 0x80 > 0xffffffffffffffff | var_g + 0x80 < var_g)) {
                                                                                    uint256 var_g = var_g + 0x80;
                                                                                    (bool success, bytes memory ret0) = address(store_x).Unresolved_a9059cbb{ value: 0 }(arg2); // call
                                                                                    if (!ret0.length) {
                                                                                        require(0x60 + var_y + 0x20 - 0x80 >= 0x20);
                                                                                        require(!(var_a - var_a));
                                                                                        require(var_a, "TransferHelper: transfer returned false");
                                                                                        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                                                                                        require(success);
                                                                                        if (!success) {
                                                                                            (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this)); // staticcall
                                                                                            require(success);
                                                                                            if (success) {
                                                                                                if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                                                                                                    uint256 var_g = var_g + 0x20;
                                                                                                    require(var_g + 0x20 - var_g < 0x20, "OVERFLOW");
                                                                                                }
                                                                                            } else {
                                                                                                require(0 <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                                                                                                store_y = store_y & 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000;
                                                                                                store_y = 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & store_y;
                                                                                                store_y = 0xffffffff00000000000000000000000000000000000000000000000000000000 & block.timestamp << 0xe0 | store_z;
                                                                                                (bool success, bytes memory ret0) = address(address(this)).Unresolved_6169feec{ value: 0 }(0, ((0 - store_m) * 0 - (0 - store_m) * 0 % 0x0de0b6b3a7640000 >> 0x12 | (0 - store_m) * 0 % type(uint256).max - (0 - store_m) * 0 - ((0 - store_m) * 0 % type(uint256).max < (0 - store_m) * 0) - ((0 - store_m) * 0 % 0x0de0b6b3a7640000 > (0 - store_m) * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - feeRate) / 0x2710); // call
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                if (unresolved_972598e7 - unresolved_0dfe1681) {
                                                                                    require(0 != store_b, "MULDIV_OVERFLOW");
                                                                                    if (store_n * 0x0de0b6b3a7640000 % type(uint256).max - store_n * 0x0de0b6b3a7640000 == (store_n * 0x0de0b6b3a7640000 % type(uint256).max < store_n * 0x0de0b6b3a7640000)) {
                                                                                        require(0, "MULDIV_ZERO_DENOM");
                                                                                    } else {
                                                                                        require(0 > store_n * 0x0de0b6b3a7640000 % type(uint256).max - store_n * 0x0de0b6b3a7640000 - (store_n * 0x0de0b6b3a7640000 % type(uint256).max < store_n * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                                                    }
                                                                                }
                                                                            }
                                                                            if (unresolved_0dfe1681 - unresolved_972598e7 && quoteToken - unresolved_0dfe1681) {
                                                                                if (store_m * 0x0de0b6b3a7640000 % type(uint256).max - store_m * 0x0de0b6b3a7640000 == (store_m * 0x0de0b6b3a7640000 % type(uint256).max < store_m * 0x0de0b6b3a7640000)) {
                                                                                    require(0, "MULDIV_ZERO_DENOM");
                                                                                } else {
                                                                                    require(0 > store_m * 0x0de0b6b3a7640000 % type(uint256).max - store_m * 0x0de0b6b3a7640000 - (store_m * 0x0de0b6b3a7640000 % type(uint256).max < store_m * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                require(0x60 + var_y + 0x20 - 0x80 >= 0x20);
                                                require(!(address(var_a) - var_a));
                                            }
                                        }
                                    }
                                } else {
                                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x20); // staticcall
                                    require(success);
                                    if (!success) {
                                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x20); // staticcall
                                        require(success);
                                    }
                                }
                            } else {
                                (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x20); // staticcall
                                require(success);
                                if (!success) {
                                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x20); // staticcall
                                    require(success);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x0350969a
    /// @custom:signature   Unresolved_0350969a() public view returns (bool)
    function Unresolved_0350969a() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0x0902f1ac
    /// @custom:signature   Unresolved_0902f1ac() public view returns (bytes memory)
    function Unresolved_0902f1ac() public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return abi.encodePacked(store_y, store_y, store_y >> 0xe0);
    }
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   Unresolved_13af4035(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_13af4035(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(feeRateb == msg.sender, "!owner");
        require(arg0, "ZERO_OWNER");
        emit Event_8be0079c(feeRateb, arg0);
        store_t = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t | arg0;
    }
    
    /// @custom:selector    0x16191ab5
    /// @custom:signature   Unresolved_16191ab5() public view returns (uint256)
    function Unresolved_16191ab5() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_k;
    }
    
    /// @custom:selector    0x23a69e75
    /// @custom:signature   Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - referencePair), "!v3pool");
        require(arg0 > 0, "ZERO_DELTA");
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0x40);
        require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]);
    }
    
    /// @custom:selector    0x33835161
    /// @custom:signature   Unresolved_33835161(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_33835161(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(msg.sender == feeRateb, "!owner");
        require(arg0 <= 0x03e8, "FEE_TOO_HIGH");
        require(arg2, "ZERO_TTL");
        require(arg2 <= 0x012c, "TTL_TOO_LONG");
        require(arg3 >= 0x2710, "MEME_RATIO_LT_1X");
        require(arg4 >= 0x2710, "QUOTE_RATIO_LT_1X");
        feeRate = arg0;
        feeRatec = arg1;
        unresolved_af43516f = arg2;
        feeRatea = arg3;
        feeRated = arg4;
        feeRatee = arg5;
    }
    
    /// @custom:selector    0x3af32abf
    /// @custom:signature   Unresolved_3af32abf(address arg0) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3af32abf(address arg0) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (storage_map_af[arg0].field_0) {
            if (storage_map_af[arg0].field_0) {
                return true;
            } else {
                if (!address(0).code.length) {
                    return false;
                } else {
                    (bool success, bytes memory ret0) = address(0).Unresolved_96d64879(arg0); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                            uint256 var_e = var_e + 0x20;
                            require(var_e + 0x20 - var_e >= 0x20);
                            require(!(var_g - var_g));
                            return var_g;
                        }
                    } else {
                        return false;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(feeRateb == msg.sender, "!owner");
        store_t = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_t;
        emit Unpaused();
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   Unresolved_47e7ef24(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e7ef24(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender != feeRateb, "!liquidity");
        require(storage_map_u[msg.sender].field_0, "!liquidity");
        require(store_v == 0x01, "LOCKED");
        store_v = 0x02;
        if (arg0) {
            if (arg0 != 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                require(arg0 == store_x, "BAD_TOKEN");
                require(arg0, "TransferHelper: zero token address");
                require(msg.sender, "TransferHelper: transfer from zero address");
                require(address(this), "TransferHelper: transfer to zero address");
                uint256 var_c = var_i + 0x84 - var_i + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
                if (!(var_i + (var_i + 0x84 - var_i + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (var_i + 0x84 - var_i + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                    uint256 var_i = var_i + (var_i + 0x84 - var_i + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
                    if (!ret0.length) {
                        require(0x60 + var_k + 0x20 - 0x80 >= 0x20);
                        require(!(var_c - var_c));
                        require(var_c, "TransferHelper: transferFrom returned false");
                        emit Deposit(arg0, arg1);
                        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                        if (!success) {
                            (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this)); // staticcall
                            require(success);
                        }
                    }
                }
            } else {
                require(msg.value, "ZERO_VALUE");
                require(block.chainid == 0x38, "NO_WETH_IN_POOL");
                require(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c == unresolved_0dfe1681, "NO_WETH_IN_POOL");
                require(address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c).code.length);
                (bool success, bytes memory ret0) = address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c).Unresolved_d0e30db0{ value: msg.value }(0x20); // call
                require(success);
                emit Deposit(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, msg.value);
                (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this), 0x0f); // staticcall
                require(success);
                if (!success) {
                    (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this), 0x0f); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_i + 0x20 > 0xffffffffffffffff | var_i + 0x20 < var_i)) {
                            uint256 var_i = var_i + 0x20;
                            require(var_i + 0x20 - var_i >= 0x20);
                            if (0 <= 0xffffffffffffffffffffffffffff) {
                                require(var_q <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                            } else {
                                require(0 <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                            }
                            store_y = store_y & 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000;
                            store_y = 0xffffffffffffffffffffffffffff0000000000000000000000000000 & uint112(var_q) << 0x70 | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & store_y;
                            store_y = 0xffffffff00000000000000000000000000000000000000000000000000000000 & block.timestamp << 0xe0 | store_y;
                            store_v = 0x01;
                        }
                    } else {
                        require(0 <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                        store_y = store_y & 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000;
                        store_y = 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & store_y;
                        store_y = 0xffffffff00000000000000000000000000000000000000000000000000000000 & block.timestamp << 0xe0 | store_y;
                        store_v = 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x53d6fd59
    /// @custom:signature   Unresolved_53d6fd59(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_53d6fd59(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender == feeRateb, "!owner");
        storage_map_af[arg0] = uint8(arg1) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_af[arg0];
        emit WhitelistChanged(arg0, arg1);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_w;
    }
    
    /// @custom:selector    0x6169feec
    /// @custom:signature   Unresolved_6169feec(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6169feec(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - address(this)), "!self");
        if (!arg0) {
            return 0;
        } else {
            if (!store_b) {
                if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
                    uint256 var_f = var_f + 0x40;
                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x05); // staticcall
                }
            } else {
                if (store_b == 0x03) {
                    if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
                        uint256 var_f = var_f + 0x40;
                        (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                        if (!ret0.length && !success) {
                            if (!success) {
                                if (store_b && unresolved_972598e7 != unresolved_0dfe1681) {
                                    if (!0) {
                                        return 0;
                                    } else {
                                        if (arg1 * feeRate / arg1 == feeRate | !arg1 && (!store_f | 0x02 == (store_f << 0x01) / store_f && store_f << 0x01)) {
                                            (bool success, bytes memory ret0) = address(quoteToken).Unresolved_70a08231(referencePair); // staticcall
                                            require(success);
                                            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                                                uint256 var_f = var_f + 0x20;
                                                require(var_f + 0x20 - var_f < 0x20);
                                            }
                                        }
                                    }
                                }
                            } else {
                                require(0x60 + var_j + 0x20 - 0x80 >= 0x20);
                                require(!(address(0x04) - 0x04));
                            }
                        }
                    }
                } else {
                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x20); // staticcall
                    require(success);
                    if (!success) {
                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x20); // staticcall
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x6aeb5c26
    /// @custom:signature   Unresolved_6aeb5c26(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6aeb5c26(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(msg.sender == feeRateb, "!owner");
        require(arg0 <= 0x03e8, "REF_FEE_TOO_HIGH");
        store_f = arg0;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(feeRateb == msg.sender, "!owner");
        store_t = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_t;
        emit Paused();
    }
    
    /// @custom:selector    0x9b1746d8
    /// @custom:signature   Unresolved_9b1746d8(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9b1746d8(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(msg.sender != feeRateb, "!liquidity");
        require(storage_map_u[msg.sender].field_0, "!liquidity");
        require(store_v == 0x01, "LOCKED");
        store_v = 0x02;
        require(arg0, "BAD_RATIO");
        require(arg0 <= 0x2710, "BAD_RATIO");
        require(arg1, "ZERO_TO");
    }
    
    /// @custom:selector    0x9e7cde32
    /// @custom:signature   Unresolved_9e7cde32(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_9e7cde32(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(arg1, "ZERO_PRICE");
        require(block.timestamp <= arg2, "EXPIRED");
        if (block.timestamp <= block.timestamp + unresolved_af43516f) {
            require(arg2 <= block.timestamp + unresolved_af43516f, "DEADLINE_TOO_FAR");
            if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_a = msg.data[0x04 + arg3];
            }
        }
    }
    
    /// @custom:selector    0xa035b1fe
    /// @custom:signature   Unresolved_a035b1fe() public view returns (uint256)
    function Unresolved_a035b1fe() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_h;
    }
    
    /// @custom:selector    0xa85285fb
    /// @custom:signature   Unresolved_a85285fb() public payable returns (uint256)
    function Unresolved_a85285fb() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == feeRateb, "!owner");
        require(store_v == 0x01, "LOCKED");
        store_v = 0x02;
        if (store_b == 0x03) {
            if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
                uint256 var_f = var_f + 0x40;
                (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                if (!ret0.length && !success) {
                    if (!success) {
                        if (store_b && unresolved_972598e7 != unresolved_0dfe1681) {
                            require(0, "NO_REF_PRICE");
                            (bool success, bytes memory ret0) = address(quoteToken).Unresolved_70a08231(referencePair); // staticcall
                            require(success);
                            if (success) {
                                if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                                    uint256 var_f = var_f + 0x20;
                                    require(var_f + 0x20 - var_f < 0x20);
                                }
                            } else {
                                if (feeRate * 0 / feeRate == 0 | !feeRate && (unresolved_0dfe1681 - unresolved_972598e7 && quoteToken - unresolved_0dfe1681)) {
                                    require(0 != store_b, "MULDIV_OVERFLOW");
                                    if (store_y * 0x0de0b6b3a7640000 % type(uint256).max - store_y * 0x0de0b6b3a7640000 == (store_y * 0x0de0b6b3a7640000 % type(uint256).max < store_y * 0x0de0b6b3a7640000)) {
                                        require(0, "MULDIV_ZERO_DENOM");
                                    } else {
                                        require(0 > store_y * 0x0de0b6b3a7640000 % type(uint256).max - store_y * 0x0de0b6b3a7640000 - (store_y * 0x0de0b6b3a7640000 % type(uint256).max < store_y * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                        if (store_y * feeRatea / store_y == feeRatea | !store_y && ((store_y * 0x0de0b6b3a7640000 - store_y * 0x0de0b6b3a7640000 % 0) / 0 | store_y * 0x0de0b6b3a7640000 % type(uint256).max - store_y * 0x0de0b6b3a7640000 - (store_y * 0x0de0b6b3a7640000 % type(uint256).max < store_y * 0x0de0b6b3a7640000) - (store_y * 0x0de0b6b3a7640000 % 0 > store_y * 0x0de0b6b3a7640000)) * 0x80 - store_y <= ((store_y * 0x0de0b6b3a7640000 - store_y * 0x0de0b6b3a7640000 % 0) / 0 | store_y * 0x0de0b6b3a7640000 % type(uint256).max - store_y * 0x0de0b6b3a7640000 - (store_y * 0x0de0b6b3a7640000 % type(uint256).max < store_y * 0x0de0b6b3a7640000) - (store_y * 0x0de0b6b3a7640000 % 0 > store_y * 0x0de0b6b3a7640000)) * 0x80) {
                                            if (!(feeRate * 0 / 0x2710)) {
                                                store_v = 0x01;
                                                return 0;
                                            } else {
                                                require(0x01, "MULDIV_ZERO_DENOM");
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        require(0x60 + var_l + 0x20 - 0x80 >= 0x20);
                        require(!(address(0x04) - 0x04));
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x20); // staticcall
            require(success);
            if (!success) {
                (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x20); // staticcall
                require(success);
            }
        }
    }
    
    /// @custom:selector    0xae47b22e
    /// @custom:signature   Unresolved_ae47b22e() public payable returns (uint256)
    function Unresolved_ae47b22e() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == feeRateb, "!owner");
        if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(0x06); // staticcall
            if (!ret0.length) {
                store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x02;
                return 0x02;
            }
        }
    }
    
    /// @custom:selector    0xbacf9946
    /// @custom:signature   Unresolved_bacf9946(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bacf9946(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender == feeRateb, "!owner");
        require(arg0, "ZERO_SIGNER");
        storage_map_s[arg0] = uint8(arg1) | storage_map_s[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit SignerChanged(arg0, arg1);
    }
    
    /// @custom:selector    0xd06ca61f
    /// @custom:signature   Unresolved_d06ca61f(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d06ca61f(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + (msg.data[0x04 + arg1] << 0x05) + 0x24 <= msg.data.length);
        require(msg.data[0x04 + arg1] == 0x02, "INVALID_PATH");
        if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
            uint256 var_e = var_e + 0x60;
            uint256 var_h = msg.data[msg.data.length:msg.data.length + 0x40];
            if (var_i && msg.data[0x04 + arg1]) {
                require(!(address(msg.data[0x24 + arg1]) - msg.data[0x24 + arg1]));
                if (store_b == 0x03) {
                    if (!store_b) {
                        if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
                            uint256 var_e = var_e + 0x40;
                            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_m); // staticcall
                        }
                    } else {
                        if (store_b == 0x03) {
                            if (!(var_e + 0x40 > 0xffffffffffffffff | var_e + 0x40 < var_e)) {
                                uint256 var_e = var_e + 0x40;
                                (bool success, bytes memory ret0) = address(referencePair).slot0(); // staticcall
                                if (!ret0.length && !success) {
                                    if (!success) {
                                        if (store_b && unresolved_972598e7 != unresolved_0dfe1681) {
                                            if (address(msg.data[0x24 + arg1]) - unresolved_972598e7) {
                                                if (0 == store_b) {
                                                    if (arg0 * 0x0de0b6b3a7640000 % type(uint256).max - arg0 * 0x0de0b6b3a7640000 == (arg0 * 0x0de0b6b3a7640000 % type(uint256).max < arg0 * 0x0de0b6b3a7640000)) {
                                                        require(0, "MULDIV_ZERO_DENOM");
                                                    } else {
                                                        require(0 > arg0 * 0x0de0b6b3a7640000 % type(uint256).max - arg0 * 0x0de0b6b3a7640000 - (arg0 * 0x0de0b6b3a7640000 % type(uint256).max < arg0 * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                    }
                                                } else {
                                                    if (arg0 * 0 % type(uint256).max - arg0 * 0 == (arg0 * 0 % type(uint256).max < arg0 * 0)) {
                                                        require(0x01, "MULDIV_ZERO_DENOM");
                                                    } else {
                                                        require(0x0de0b6b3a7640000 > arg0 * 0 % type(uint256).max - arg0 * 0 - (arg0 * 0 % type(uint256).max < arg0 * 0), "MULDIV_OVERFLOW");
                                                        if (0x2710 - store_f <= 0x2710 && ((arg0 * 0 - arg0 * 0 % 0x0de0b6b3a7640000 >> 0x12 | arg0 * 0 % type(uint256).max - arg0 * 0 - (arg0 * 0 % type(uint256).max < arg0 * 0) - (arg0 * 0 % 0x0de0b6b3a7640000 > arg0 * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669 * (0x2710 - store_f) / ((arg0 * 0 - arg0 * 0 % 0x0de0b6b3a7640000 >> 0x12 | arg0 * 0 % type(uint256).max - arg0 * 0 - (arg0 * 0 % type(uint256).max < arg0 * 0) - (arg0 * 0 % 0x0de0b6b3a7640000 > arg0 * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) == 0x2710 - store_f | !((arg0 * 0 - arg0 * 0 % 0x0de0b6b3a7640000 >> 0x12 | arg0 * 0 % type(uint256).max - arg0 * 0 - (arg0 * 0 % type(uint256).max < arg0 * 0) - (arg0 * 0 % 0x0de0b6b3a7640000 > arg0 * 0) << 0xee) * 0xaccb18165bd6fe31ae1cf318dc5b51eee0e1ba569b88cd74c1773b91fac10669) && (block.timestamp - store_g <= block.timestamp && (store_h * store_i / store_h == store_i | !store_h && store_j)))) {
                                                            if (store_h * store_i / store_j) {
                                                                if (msg.data[0x04 + arg1]) {
                                                                    require(address(msg.data[0x24 + arg1]) - msg.data[0x24 + arg1], "MULDIV_ZERO_DENOM");
                                                                }
                                                            } else {
                                                                if (0x01 < var_i) {
                                                                    return abi.encodePacked(0x20, var_i);
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                require(0 != store_b, "MULDIV_OVERFLOW");
                                                require(arg0 * 0x0de0b6b3a7640000 % type(uint256).max - arg0 * 0x0de0b6b3a7640000 == (arg0 * 0x0de0b6b3a7640000 % type(uint256).max < arg0 * 0x0de0b6b3a7640000), "MULDIV_OVERFLOW");
                                                require(0, "MULDIV_ZERO_DENOM");
                                            }
                                        }
                                    } else {
                                        require(0x60 + var_t + 0x20 - 0x80 >= 0x20);
                                        require(!(address(0x02) - 0x02));
                                    }
                                }
                            }
                        } else {
                            (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_u); // staticcall
                            require(success);
                            if (success) {
                                if (!(var_e + 0x60 > 0xffffffffffffffff | var_e + 0x60 < var_e)) {
                                    uint256 var_e = var_e + 0x60;
                                    require(var_e + 0x60 - var_e >= 0x60);
                                    require(!(var_i - uint112(var_i)));
                                    require(!(var_h - uint112(var_h)));
                                    require(!(var_v - uint32(var_v)));
                                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(0x0f); // staticcall
                                    require(success);
                                }
                            } else {
                                (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_u); // staticcall
                                require(success);
                            }
                        }
                    }
                } else {
                    (bool success, bytes memory ret0) = address(referencePair).Unresolved_0902f1ac(var_u); // staticcall
                    require(success);
                    if (!success) {
                        (bool success, bytes memory ret0) = address(referencePair).Unresolved_0dfe1681(var_u); // staticcall
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd3d92127
    /// @custom:signature   Unresolved_d3d92127(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d3d92127(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_s[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xe8f6ae29
    /// @custom:signature   Unresolved_e8f6ae29(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e8f6ae29(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender == feeRateb, "!owner");
        require(arg0, "ZERO_ACCOUNT");
        storage_map_u[arg0] = uint8(arg1) | storage_map_u[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit LiquidityProviderChanged(arg0, arg1);
    }
    
    /// @custom:selector    0xf3108d78
    /// @custom:signature   Unresolved_f3108d78() public view returns (bool)
    function Unresolved_f3108d78() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender != feeRateb, "!liquidity");
        require(storage_map_u[msg.sender].field_0, "!liquidity");
        if (arg0) {
            if (arg0 != 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                if (!arg0) {
                    revert("TransferHelper: zero token address");
                } else {
                    revert("TransferHelper: transfer to zero address");
                }
            } else {
                require(msg.sender, "TransferHelper: transfer to zero address");
                require(address(this).balance >= arg1, "TransferHelper: insufficient balance");
                payable(address(msg.sender)).transfer(arg1);
                if (!success) {
                    if (!(var_h + 0x60 > 0xffffffffffffffff | var_h + 0x60 < var_h)) {
                        uint256 var_h = var_h + 0x60;
                        if (0x44 <= var_l) {
                            require(0x60 + var_m + 0x24 - 0x84 >= 0x20);
                            require(0x20 <= 0xffffffffffffffff);
                            require(0x84 + 0x20 + 0x1f < 0x60 + var_m + 0x24);
                            if (var_n <= 0xffffffffffffffff && !(var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_n) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_n) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                                require(0x20 + (0x84 + 0x20) + var_n <= 0x60 + var_m + 0x24);
                            }
                        }
                    }
                } else {
                    (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this), 0x24); // staticcall
                    require(success);
                    if (!success) {
                        (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this), 0x24); // staticcall
                        require(success);
                        if (!success) {
                            require(0 <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                            store_y = store_y & 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000;
                            store_y = 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & store_y;
                            store_y = 0xffffffff00000000000000000000000000000000000000000000000000000000 & block.timestamp << 0xe0 | store_y;
                            emit Withdraw(arg0, arg1);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf6326fb3
    /// @custom:signature   Unresolved_f6326fb3() public payable
    function Unresolved_f6326fb3() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender != feeRateb, "!liquidity");
        require(storage_map_u[msg.sender].field_0, "!liquidity");
        require(store_v == 0x01, "LOCKED");
        store_v = 0x02;
        require(msg.value, "ZERO_VALUE");
        require(block.chainid == 0x38, "NO_WETH_IN_POOL");
        require(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c == unresolved_0dfe1681, "NO_WETH_IN_POOL");
        require(address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c).code.length);
        (bool success, bytes memory ret0) = address(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c).Unresolved_d0e30db0{ value: msg.value }(0x20); // call
        require(success);
        (bool success, bytes memory ret0) = address(unresolved_0dfe1681).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (!success) {
            (bool success, bytes memory ret0) = address(store_x).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                    uint256 var_g = var_g + 0x20;
                    require(var_g + 0x20 - var_g >= 0x20);
                    if (0 <= 0xffffffffffffffffffffffffffff) {
                        require(var_i <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                    } else {
                        require(0 <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                    }
                    store_y = store_y & 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000;
                    store_y = 0xffffffffffffffffffffffffffff0000000000000000000000000000 & uint112(var_i) << 0x70 | 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & store_y;
                    store_y = 0xffffffff00000000000000000000000000000000000000000000000000000000 & block.timestamp << 0xe0 | store_y;
                    emit Deposit(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, msg.value);
                    store_v = 0x01;
                }
            } else {
                require(0 <= 0xffffffffffffffffffffffffffff, "OVERFLOW");
                store_y = store_y & 0xffffffffffffffffffffffffffffffffffff0000000000000000000000000000;
                store_y = 0xffffffff0000000000000000000000000000ffffffffffffffffffffffffffff & store_y;
                store_y = 0xffffffff00000000000000000000000000000000000000000000000000000000 & block.timestamp << 0xe0 | store_y;
                emit Deposit(0xbb4cdb9cbd36b01bd1cbaebf2de08d9173bc095c, msg.value);
                store_v = 0x01;
            }
        }
    }
    
    /// @custom:selector    0xf6fffa32
    /// @custom:signature   Unresolved_f6fffa32(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f6fffa32(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender == feeRateb, "!owner");
        require(arg0, "ZERO_REF");
        (bool success, bytes memory ret0) = address(arg0).Unresolved_0dfe1681(0x20); // staticcall
        require(success);
        if (!success) {
            (bool success, bytes memory ret0) = address(arg0).token1(); // staticcall
            require(success);
            if (!success) {
                require(quoteToken == 0, "REF_PAIR_MISMATCH");
                if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_0902f1ac(0x11); // staticcall
                    if (!ret0.length && !success) {
                        referencePair = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & referencePair;
                        store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x02;
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_ddca3f43(0x5245465f504149525f4d49534d41544348000000000000000000000000000000); // staticcall
                        require(success);
                        if (!success) {
                            require(0, "BAD_REF_FEE");
                            store_f = 0;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - referencePair), "!v3pool");
        require(arg0 > 0, "ZERO_DELTA");
        require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0x40);
        require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]);
    }
    
    /// @custom:selector    0xfab3bf03
    /// @custom:signature   Unresolved_fab3bf03() public view returns (uint256)
    function Unresolved_fab3bf03() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_i;
    }
    
    /// @custom:selector    0xfe8db644
    /// @custom:signature   Unresolved_fe8db644(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fe8db644(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == feeRateb, "!owner");
        require(!store_h, "ALREADY_ACTIVE");
        store_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_b | arg0 << 0x08 & 0xff00;
    }
}