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
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant unresolved_015dd9e8 = 44975881561467165039043649491228386415489861469425869735286617849217064894464;
    uint256 public constant unresolved_58505cb0 = 383468241366021443125642019390655621611786136078253768950011796960206167491;
    bytes public constant unresolved_715018a6 = 89051165;
    bytes public constant unresolved_79ba5097 = a24e573d;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    bytes public constant unresolved_e90da69b = 00000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000078;
    uint256 public constant unresolved_eabcc829 = 31472157883645582614356701635619993063493312230334079848076542606074069939327;
    uint256 public constant unresolved_f2698aea = 19328515566090477921708725423759876767560597976834027494224798771446741855245;
    uint256 public constant verifierHash = 30546370904680473875067577674965662137788987274687066514743313469042194310806;
    
    address store_p; // storage slot: 0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148125
    bytes32 store_l; // storage slot: 0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c3614812c
    bytes32 store_k; // storage slot: 0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148137
    address store_c; // storage slot: var_a
    address store_e; // storage slot: var_b
    address store_n; // storage slot: var_e
    bytes32 storage_map_d; // storage slot: var_a
    uint256 tstore_a; // storage slot: unknown
    uint64 store_g; // storage slot: var_a
    uint64 store_q; // storage slot: var_a
    uint8 store_b; // storage slot: var_a
    uint8 store_m; // storage slot: var_e
    
    mapping(address => bytes32) storage_map_i; // storage slot: 0x0eea528b0fcc6d84670bd7c15f1f685ca1affd416785e83aa0c64f46e0b1cd00
    mapping(uint256 => uint64) storage_map_h; // storage slot: 0xd5bc517d852319380748d3095c930b30540e2c0ffd431df4a2857b0b0f2bdd01
    mapping(address => bytes32) storage_map_a; // storage slot: 0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148118
    mapping(address => bytes32) storage_map_j; // storage slot: 0xeb1f1b60e16579ebdde9a2c178b84952f9c0b0169ba3259a0f1eff5c36148127
    mapping(uint256 => bytes32) storage_map_f; // storage slot: var_b
    mapping(uint256 => bytes32) storage_map_o; // storage slot: var_e
    
    error CustomError_00000000();
    event DepositsOpenSet(bool);
    event Event_7efce796();
    event Event_8be0079c();
    event Event_bc7cd75a();
    event RoleSet(uint8, address);
    event Whitelisted(address, bool);
    
    /// @custom:selector    0x2f4f21e2
    /// @custom:signature   depositFor(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function depositFor(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(storage_map_a[msg.sender].field_0, CustomError_584a7938());
        if (!store_b) {
            require(address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).code.length);
            uint256 var_a = var_a;
            uint256 var_d = var_a;
            (bool success, bytes memory ret0) = address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).Unresolved_99866567(var_d); // delegatecall
            require(success);
            tstore_a = 0;
            return ;
        } else {
            require(arg0 != store_c, CustomError_cc70c64b());
            require(address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).code.length);
            uint256 var_a = var_a;
            uint256 var_d = var_a;
            (bool success, bytes memory ret0) = address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).Unresolved_c244d544(var_d); // delegatecall
            require(success);
            if (success) {
                if (var_g <= 0xffffffffffffffff) {
                    tstore_a = 0;
                    return ;
                }
            } else {
                tstore_a = 0;
                return ;
            }
        }
    }
    
    /// @custom:selector    0x7784c685
    /// @custom:signature   extSloads(bytes32[] arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function extSloads(bytes32[] arg0) public pure returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_d = msg.data[0x04 + arg0];
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
                return abi.encodePacked(0x20, var_h);
            }
        }
    }
    
    /// @custom:selector    0x8ddc0f57
    /// @custom:signature   roleHolder(uint8 arg0) public view returns (address)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function roleHolder(uint8 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - uint8(arg0)));
        uint8 var_a = var_a;
        var_c = storage_map_d[var_a].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xf2e12a39
    /// @custom:signature   setRole(uint8 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setRole(uint8 arg0, address arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        if (uint8(arg0) != 0x05) {
            require(uint8(arg0) == 0x03, CustomError_d5c84cfb());
            uint256 var_b = var_b;
            require(!(msg.sender - store_e), CustomError_587a7345());
            require(address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).code.length);
            address var_d = var_e;
            (bool success, bytes memory ret0) = address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).Unresolved_d5630732(var_d); // delegatecall
            require(success);
            if (success) {
                if (var_f <= 0xffffffffffffffff) {
                    var_f = var_f;
                    uint256 var_b = var_b;
                    storage_map_f[var_b] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[var_b];
                    emit RoleSet(var_d, 0);
                    return ;
                }
            } else {
                uint256 var_b = var_b;
                storage_map_f[var_b] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[var_b];
                emit RoleSet(var_d, 0);
                return ;
            }
        } else {
            if (store_e == msg.sender) {
                uint256 var_b = var_b;
            } else {
                uint256 var_b = var_b;
                require(!(msg.sender - store_e), CustomError_587a7345());
                require(address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).code.length);
                (bool success, bytes memory ret0) = address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).Unresolved_51770621(uint8(arg0)); // delegatecall
                require(success);
                if (success) {
                    if (var_f <= 0xffffffffffffffff) {
                        return ;
                    }
                } else {
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x02d8e9ef
    /// @custom:signature   Unresolved_02d8e9ef(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_02d8e9ef(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0180);
        require(store_g, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        storage_map_d = 0x01 | storage_map_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
        require(arg0 - arg0, CustomError_40d50bf7());
    }
    
    /// @custom:selector    0x26b0f308
    /// @custom:signature   Unresolved_26b0f308(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_26b0f308(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        if (!storage_map_d[var_a].field_0) {
            return storage_map_h[var_a].field_0;
        } else {
            var_c = storage_map_d[var_a].field_0;
            return var_c;
        }
    }
    
    /// @custom:selector    0x2d17fcd6
    /// @custom:signature   Unresolved_2d17fcd6(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2d17fcd6(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(arg0, CustomError_8938277c());
        require(msg.sender, CustomError_587a7345());
        uint256 var_b = var_b;
        require(msg.sender == storage_map_f[0x07].field_0, CustomError_587a7345());
        require(address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).code.length);
        uint256 var_b = var_b;
        uint256 var_d = var_b;
        (bool success, bytes memory ret0) = address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).Unresolved_9ca9fb37(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_f <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x38ab1b53
    /// @custom:signature   Unresolved_38ab1b53(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_38ab1b53(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        require(address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        (bool success, bytes memory ret0) = address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).Unresolved_b2abad0d(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_f <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x4f1c0001
    /// @custom:signature   Unresolved_4f1c0001(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4f1c0001(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_i[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f);
            uint256 var_d = msg.data[0x04 + arg1];
            require(arg1 + msg.data[0x04 + arg1] + 0x24 <= msg.data.length);
            require(0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4 == address(this), CustomError_e07c8dba());
            require(0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4 != address(this), CustomError_e07c8dba());
            uint256 var_a = var_a;
            require(!(msg.sender - store_c), CustomError_587a7345());
            (bool success, bytes memory ret0) = address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).Unresolved_fe060733(arg0); // delegatecall
            require(success);
            if (!success) {
                require(address(0x87cb48a53c90cfb36abea336f4a39b099dfcbc1c).code.length);
                uint256 var_a = var_a;
                uint256 var_h = var_a;
                (bool success, bytes memory ret0) = address(0x87cb48a53c90cfb36abea336f4a39b099dfcbc1c).Unresolved_90928677(var_h); // delegatecall
                require(success);
                if (success) {
                    if (var_c <= 0xffffffffffffffff) {
                        uint256 var_c = var_c;
                        revert();
                    }
                } else {
                    (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
                    if (success) {
                        if (!(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                            uint256 var_c = var_c + 0x20;
                            require(var_c + 0x20 - var_c < 0x20, CustomError_4c9c8ce3());
                        }
                    } else {
                        require(success, CustomError_4c9c8ce3());
                        uint256 var_a = var_a;
                        require(!(0 - var_a), CustomError_aa1d49a4());
                        require(arg0.code.length, CustomError_4c9c8ce3());
                        storage_map_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d;
                        emit Event_bc7cd75a(arg0);
                        if (!var_k) {
                            return ;
                        } else {
                            (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_k]); // delegatecall
                            if (!success) {
                                if (!success) {
                                    require(!success, CustomError_9996b315());
                                    require(ret0.length, CustomError_d6bda275());
                                } else {
                                    return ;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4fb3f8da
    /// @custom:signature   Unresolved_4fb3f8da() public payable returns (uint256)
    function Unresolved_4fb3f8da() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        uint256 var_a = var_a;
        require(address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).code.length);
        (bool success, bytes memory ret0) = address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).Unresolved_cdddc032(store_c); // delegatecall
        require(success);
        require(success, CustomError_5a5cb7b4());
        require(var_e > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x52a9674b
    /// @custom:signature   Unresolved_52a9674b() public view returns (uint256)
    function Unresolved_52a9674b() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return storage_map_d;
    }
    
    /// @custom:selector    0x53d6fd59
    /// @custom:signature   Unresolved_53d6fd59(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_53d6fd59(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (!arg1) {
            uint256 var_a = var_a;
        } else {
            require(!store_b, CustomError_cc70c64b());
            uint256 var_a = var_a;
            if (!storage_map_d[var_a].field_0) {
                uint256 var_a = var_a;
                revert CustomError_587a7345();
            } else {
                uint256 var_a = var_a;
                require(!(msg.sender - store_c), CustomError_8dc9a374());
                storage_map_d[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0];
                require(arg0, CustomError_d92e233d());
                require(arg1, CustomError_9c1499e2());
                require(storage_map_j[arg0], CustomError_9c1499e2());
                storage_map_a[arg0] = uint8(arg1) | storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                emit Whitelisted(arg0, arg1);
                require(address(0x9068e569e93fcc1a8e265da48a5c47ccad5758e5).code.length);
                uint256 var_a = var_a;
                uint256 var_d = var_a;
                (bool success, bytes memory ret0) = address(0x9068e569e93fcc1a8e265da48a5c47ccad5758e5).Unresolved_57f743be(var_d); // delegatecall
                require(success);
                if (success) {
                    if (var_g <= 0xffffffffffffffff) {
                        return ;
                    }
                } else {
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x58e87b23
    /// @custom:signature   Unresolved_58e87b23(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_58e87b23(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        store_k = uint8(arg0) | store_k & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit DepositsOpenSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x5de955e6
    /// @custom:signature   Unresolved_5de955e6(bool arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5de955e6(bool arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!store_b, CustomError_cc70c64b());
        require(address(0x1b00d8fe01037b00dc133d3e501e56826244266c).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        uint256 var_f = msg.data[0x04 + arg1];
        (bool success, bytes memory ret0) = address(0x1b00d8fe01037b00dc133d3e501e56826244266c).Unresolved_ff52893b(var_c); // delegatecall
        require(success);
        if (success) {
            if (var_g <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x62d49379
    /// @custom:signature   Unresolved_62d49379(bool arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_62d49379(bool arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!store_b, CustomError_cc70c64b());
        require(!(msg.sender - store_c), CustomError_84850a0a());
        require(address(0x1b00d8fe01037b00dc133d3e501e56826244266c).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        uint256 var_f = msg.data[0x04 + arg1];
        (bool success, bytes memory ret0) = address(0x1b00d8fe01037b00dc133d3e501e56826244266c).Unresolved_1fc2bd8c(var_c); // delegatecall
        require(success);
        if (success) {
            if (var_g <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x664fa39a
    /// @custom:signature   Unresolved_664fa39a(bool arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_664fa39a(bool arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - uint8(arg0)));
        uint256 var_a = var_a;
        if (!(var_g + 0x80 < var_g | var_g + 0x80 > 0xffffffffffffffff)) {
            uint256 var_g = var_g + 0x80;
            (bool success, bytes memory ret0) = address(store_c).Unresolved_91d14854(0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1); // staticcall
            if (!ret0.length && !success) {
                if (success) {
                    require(0x60 + var_i - 0x60 < 0x20, CustomError_587a7345());
                } else {
                    require(success, CustomError_587a7345());
                    require(!store_b, CustomError_cc70c64b());
                    if (!(var_g + 0x60 > 0xffffffffffffffff | var_g + 0x60 < var_g)) {
                        uint256 var_g = var_g + 0x60;
                        uint256 var_a = var_a;
                        require(storage_map_d[var_a].field_0, CustomError_01bd39cd());
                        require(storage_map_d[var_a].field_8, CustomError_c801150e());
                        uint256 var_a = var_a;
                        require(!storage_map_d[0xffffffffffffffff][0xffffffffffffffff].field_0, CustomError_93bd437d());
                        require(address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).code.length);
                        uint256 var_a = var_a;
                        uint256 var_o = var_a;
                        (bool success, bytes memory ret0) = address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).Unresolved_973f2557(var_o); // delegatecall
                        require(success);
                        if (success) {
                            if (var_g <= 0xffffffffffffffff) {
                                uint256 var_g = var_g;
                                revert();
                            }
                        } else {
                            uint256 var_a = var_a;
                            storage_map_d[0xfffffffffffffffe][0xfffffffffffffffe] = storage_map_d[0xfffffffffffffffe][0xfffffffffffffffe] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                            storage_map_d[0xfffffffffffffffe][0xfffffffffffffffe] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_d[0xfffffffffffffffe][0xfffffffffffffffe];
                            require(address(0x9068e569e93fcc1a8e265da48a5c47ccad5758e5).code.length);
                            (bool success, bytes memory ret0) = address(0x9068e569e93fcc1a8e265da48a5c47ccad5758e5).Unresolved_53fab8c5(0xfffffffffffffffe); // delegatecall
                            require(success);
                            if (success) {
                                if (var_g <= 0xffffffffffffffff) {
                                    uint256 var_g = var_g;
                                    return ;
                                }
                            } else {
                                return ;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x68d9c61b
    /// @custom:signature   Unresolved_68d9c61b() public payable returns (uint256)
    function Unresolved_68d9c61b() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).code.length);
        (bool success, bytes memory ret0) = address(0x871479870f5ec2cce76194f2717dcc35fbdc57b0).Unresolved_68d9c61b(var_b); // delegatecall
        require(success);
        if (success) {
            if (var_c <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x6e690998
    /// @custom:signature   Unresolved_6e690998() public view returns (bool)
    function Unresolved_6e690998() public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_b;
    }
    
    /// @custom:selector    0x6ef8dc52
    /// @custom:signature   Unresolved_6ef8dc52(uint256 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_6ef8dc52(uint256 arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!store_b, CustomError_cc70c64b());
        require(address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        (bool success, bytes memory ret0) = address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).Unresolved_99014a37(var_c); // delegatecall
        require(success);
        if (success) {
            if (var_f <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x71cfd794
    /// @custom:signature   Unresolved_71cfd794(bool arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_71cfd794(bool arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!store_b, CustomError_cc70c64b());
        require(address(0x1b00d8fe01037b00dc133d3e501e56826244266c).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        uint256 var_f = msg.data[0x04 + arg1];
        (bool success, bytes memory ret0) = address(0x1b00d8fe01037b00dc133d3e501e56826244266c).Unresolved_d3db81af(var_c); // delegatecall
        require(success);
        if (success) {
            if (var_g <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x84e5a404
    /// @custom:signature   Unresolved_84e5a404(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_84e5a404(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] * 0xe0 + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!(msg.sender - store_c), CustomError_513cbe58());
        require(!store_b, CustomError_cc70c64b());
        require(!storage_map_d, CustomError_eb691903());
        require(store_c.code.length);
        uint256 var_e = msg.data[0x04 + arg1];
        uint256 var_h = msg.data[0x04 + arg0];
        (bool success, bytes memory ret0) = address(store_c).Unresolved_41493c60(0xd9090b983d09874da65ba077a5b6fe8350bfcc4c08c7d56a394fcdb09c9dc3); // staticcall
        require(success);
        if (success) {
            if (var_f <= 0xffffffffffffffff) {
                var_f = var_f;
                revert();
            }
        } else {
            require(address(0x87cb48a53c90cfb36abea336f4a39b099dfcbc1c).code.length);
            uint256 var_a = var_a;
            uint256 var_c = var_a;
            uint256 var_e = msg.data[0x04 + arg1];
            if (0 < msg.data[0x04 + arg2]) {
                require(!(msg.data[0x04 + arg2 + 0x20] - uint32(msg.data[0x04 + arg2 + 0x20])));
                require(!(msg.data[0x04 + arg2 + 0x20 + 0x20] - uint8(msg.data[0x04 + arg2 + 0x20 + 0x20])));
                require(!(msg.data[0x04 + arg2 + 0x20 + 0x40] - address(msg.data[0x04 + arg2 + 0x20 + 0x40])));
                require(msg.data[0x04 + arg2 + 0x20 + 0x60] - address(msg.data[0x04 + arg2 + 0x20 + 0x60]));
            } else {
                (bool success, bytes memory ret0) = address(0x87cb48a53c90cfb36abea336f4a39b099dfcbc1c).Unresolved_75df84c1(var_c); // delegatecall
                require(success);
                if (success) {
                    if (var_f <= 0xffffffffffffffff) {
                        tstore_a = 0;
                        return ;
                    }
                } else {
                    tstore_a = 0;
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x892b4319
    /// @custom:signature   Unresolved_892b4319() public view returns (uint256)
    function Unresolved_892b4319() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_l;
    }
    
    /// @custom:selector    0x8c9c6c7e
    /// @custom:signature   Unresolved_8c9c6c7e(uint64 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8c9c6c7e(uint64 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!store_b, CustomError_cc70c64b());
        require(msg.sender, CustomError_587a7345());
        uint256 var_a = var_a;
        require(msg.sender == storage_map_d[0x06].field_0, CustomError_587a7345());
        require(address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        require(msg.data[0x04 + arg1] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        if (0 < msg.data[0x04 + arg2]) {
            require(msg.data[0x04 + arg2 + 0x20] < msg.data.length - (0x04 + arg2 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 > msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
        } else {
            (bool success, bytes memory ret0) = address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).Unresolved_26835ac0(var_d); // delegatecall
            require(success);
            if (success) {
                if (var_i <= 0xffffffffffffffff) {
                    tstore_a = 0;
                    return ;
                }
            } else {
                tstore_a = 0;
                return ;
            }
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_c;
    }
    
    /// @custom:selector    0x8e9af395
    /// @custom:signature   Unresolved_8e9af395(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8e9af395(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        require(!store_b, CustomError_cc70c64b());
        require(address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        (bool success, bytes memory ret0) = address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).Unresolved_8cb46c76(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_g <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x95e0fd68
    /// @custom:signature   Unresolved_95e0fd68(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_95e0fd68(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg1 - 11));
        require(!(arg2 - 11));
        require(0x0124 <= msg.data.length);
        require(!store_b, CustomError_cc70c64b());
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        require(address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        if (0 < 0x06) {
            require(arg3 - 11);
        } else {
            (bool success, bytes memory ret0) = address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).Unresolved_6d205f57(var_d); // delegatecall
            require(success);
            if (success) {
                if (var_h <= 0xffffffffffffffff) {
                    return ;
                }
            } else {
                return ;
            }
        }
    }
    
    /// @custom:selector    0x986bf291
    /// @custom:signature   Unresolved_986bf291(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_986bf291(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - uint8(arg0)));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
            uint256 var_d = var_d + 0x60;
            uint256 var_e = var_e;
            require(address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).code.length);
            uint256 var_e = var_e;
            uint256 var_j = var_e;
            (bool success, bytes memory ret0) = address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).Unresolved_973f2557(var_j); // delegatecall
            require(success);
            if (success) {
                if (var_d <= 0xffffffffffffffff) {
                    uint256 var_d = var_d;
                    revert();
                }
            } else {
                if (!arg3) {
                    require(!store_m, CustomError_cc70c64b());
                    uint256 var_e = var_e;
                    require(!(msg.sender - store_n), CustomError_587a7345());
                    uint256 var_e = var_e;
                    require(!storage_map_o[0xffffffffffffffff][0xffffffffffffffff].field_0, CustomError_93bd437d());
                    if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                        uint256 var_d = var_d + 0x60;
                        address var_m = address(keccak256(memory[var_d + 0x20:var_d + 0x20 + var_g]));
                        (bool success, bytes memory ret0) = address(store_p).Unresolved_47f71da7(var_m); // staticcall
                        require(success);
                        require(success, CustomError_22ed897d());
                        if (!(var_d + 0x20 < var_d | var_d + 0x20 > 0xffffffffffffffff)) {
                            uint256 var_d = var_d + 0x20;
                            require(var_d + 0x20 - var_d < 0x20);
                        }
                    }
                } else {
                    if (!arg2) {
                        uint256 var_e = var_e;
                        revert CustomError_587a7345();
                    } else {
                        require(msg.sender, CustomError_587a7345());
                        uint256 var_e = var_e;
                        require(msg.sender == storage_map_o[0x05].field_0, CustomError_587a7345());
                        require(storage_map_o[0x05].field_0, CustomError_01bd39cd());
                        require(!arg3, CustomError_0d240815());
                        storage_map_o[0x05] = uint8(arg2) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_o[0x05];
                        if (arg2) {
                            storage_map_o[0x05] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_o[0x05] | arg3 << 0x08 & 0xff00;
                            require(address(0x9068e569e93fcc1a8e265da48a5c47ccad5758e5).code.length);
                            (bool success, bytes memory ret0) = address(0x9068e569e93fcc1a8e265da48a5c47ccad5758e5).Unresolved_53fab8c5(0x05, uint8(arg0), arg1, arg2); // delegatecall
                            require(success);
                            if (success) {
                                if (var_d <= 0xffffffffffffffff) {
                                    return ;
                                }
                            } else {
                                return ;
                            }
                        } else {
                            storage_map_o[0x05] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_o[0x05] | arg2 << 0x08 & 0xff00;
                            require(!address(0x9068e569e93fcc1a8e265da48a5c47ccad5758e5).code.length);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9d9c4d80
    /// @custom:signature   Unresolved_9d9c4d80(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9d9c4d80(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        (bool success, bytes memory ret0) = address(var_h).Unresolved_f2f4eb26(var_d); // staticcall
        require(success);
        if (success) {
            if (!(var_e + 0x20 < var_e | var_e + 0x20 > 0xffffffffffffffff)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e >= 0x20);
                require(var_g - address(var_g));
            }
        } else {
            require(address(this) == 0, CustomError_6f257a14());
            require(address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).code.length);
            uint256 var_a = var_a;
            uint256 var_d = var_a;
            (bool success, bytes memory ret0) = address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).Unresolved_2e4f5e25(var_d); // delegatecall
            require(success);
            if (success) {
                if (var_e <= 0xffffffffffffffff) {
                    return ;
                }
            } else {
                return ;
            }
        }
    }
    
    /// @custom:selector    0xa400c58e
    /// @custom:signature   Unresolved_a400c58e(uint32 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a400c58e(uint32 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] * 0xe0 + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!store_b, CustomError_cc70c64b());
        require(!(msg.sender - store_c), CustomError_513cbe58());
        require(address(0x467486616c0817a637f1287b3ac21534b5cc60b3).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        if (0 < msg.data[0x04 + arg1]) {
            require(!(msg.data[0x04 + arg1 + 0x20] - uint32(msg.data[0x04 + arg1 + 0x20])));
            require(!(msg.data[0x04 + arg1 + 0x20 + 0x20] - uint8(msg.data[0x04 + arg1 + 0x20 + 0x20])));
            require(!(msg.data[0x04 + arg1 + 0x20 + 0x40] - address(msg.data[0x04 + arg1 + 0x20 + 0x40])));
            require(msg.data[0x04 + arg1 + 0x20 + 0x60] - address(msg.data[0x04 + arg1 + 0x20 + 0x60]));
        } else {
            uint256 var_g = msg.data[0x04 + arg2];
            if (0 < msg.data[0x04 + arg2]) {
                require(msg.data[0x04 + arg2 + 0x20] < msg.data.length - (0x04 + arg2 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff);
                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 <= msg.data.length - (msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] << 0x05));
                require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            } else {
                (bool success, bytes memory ret0) = address(0x467486616c0817a637f1287b3ac21534b5cc60b3).Unresolved_3eb9d093(var_c); // delegatecall
                require(success);
                if (success) {
                    if (var_k <= 0xffffffffffffffff) {
                        tstore_a = 0;
                        return ;
                    }
                } else {
                    tstore_a = 0;
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0xa76b1adb
    /// @custom:signature   Unresolved_a76b1adb(uint256 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_a76b1adb(uint256 arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        require(address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        (bool success, bytes memory ret0) = address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).Unresolved_54549536(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_g <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xafdf8e2b
    /// @custom:signature   Unresolved_afdf8e2b() public view returns (address)
    function Unresolved_afdf8e2b() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_c;
    }
    
    /// @custom:selector    0xb0c61b1b
    /// @custom:signature   Unresolved_b0c61b1b(uint256 arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_b0c61b1b(uint256 arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).code.length);
        uint256 var_b = var_b;
        uint256 var_c = var_b;
        (bool success, bytes memory ret0) = address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).Unresolved_a1e4b0c6(var_c); // delegatecall
        require(success);
        if (success) {
            if (var_f <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xb4c14656
    /// @custom:signature   Unresolved_b4c14656(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b4c14656(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(storage_map_j[msg.sender], CustomError_584a7938());
        require(store_b, CustomError_155b92b4());
        require(address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        (bool success, bytes memory ret0) = address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).Unresolved_ecda955c(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_f <= 0xffffffffffffffff) {
                tstore_a = 0;
                return ;
            }
        } else {
            tstore_a = 0;
            return ;
        }
    }
    
    /// @custom:selector    0xb6b55f25
    /// @custom:signature   Unresolved_b6b55f25(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b55f25(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(storage_map_a[msg.sender].field_0, CustomError_584a7938());
        if (!store_b) {
            require(address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).code.length);
            uint256 var_a = var_a;
            uint256 var_d = var_a;
            (bool success, bytes memory ret0) = address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).Unresolved_99866567(var_d); // delegatecall
            require(success);
            tstore_a = 0;
            return ;
        } else {
            require(msg.sender != store_c, CustomError_cc70c64b());
            require(address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).code.length);
            uint256 var_a = var_a;
            uint256 var_d = var_a;
            (bool success, bytes memory ret0) = address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).Unresolved_c244d544(var_d); // delegatecall
            require(success);
            if (success) {
                if (var_g <= 0xffffffffffffffff) {
                    tstore_a = 0;
                    return ;
                }
            } else {
                tstore_a = 0;
                return ;
            }
        }
    }
    
    /// @custom:selector    0xc7336d44
    /// @custom:signature   Unresolved_c7336d44(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c7336d44(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == store_c, CustomError_7bfa4b9f());
        require(!store_b, CustomError_cc70c64b());
        require(address(0x1b00d8fe01037b00dc133d3e501e56826244266c).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        (bool success, bytes memory ret0) = address(0x1b00d8fe01037b00dc133d3e501e56826244266c).Unresolved_8115314f(var_c); // delegatecall
        require(success);
        if (success) {
            if (var_e <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xc747cb3e
    /// @custom:signature   Unresolved_c747cb3e(uint64 arg0, bool arg1, uint64 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c747cb3e(uint64 arg0, bool arg1, uint64 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - uint8(arg1)));
        require(!(arg2 - arg2));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!(arg4 - arg4));
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        require(address(0x87cb48a53c90cfb36abea336f4a39b099dfcbc1c).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        uint256 var_i = msg.data[0x04 + arg3];
        (bool success, bytes memory ret0) = address(0x87cb48a53c90cfb36abea336f4a39b099dfcbc1c).Unresolved_45d0eb95(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_j <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xc8efdb33
    /// @custom:signature   Unresolved_c8efdb33(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c8efdb33(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (arg0 - store_c) {
            uint256 var_a = var_a;
            require(!(msg.sender - store_c), CustomError_587a7345());
            require(arg0, CustomError_d92e233d());
            storage_map_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_d;
            emit Event_7efce796(arg0);
            return ;
        } else {
            if (msg.sender) {
                uint256 var_a = var_a;
            }
            revert CustomError_587a7345();
        }
    }
    
    /// @custom:selector    0xcff0ff6a
    /// @custom:signature   Unresolved_cff0ff6a() public view returns (uint256)
    function Unresolved_cff0ff6a() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return storage_map_d;
    }
    
    /// @custom:selector    0xd607e394
    /// @custom:signature   Unresolved_d607e394(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d607e394(uint256 arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0140);
        require(!(arg1 - arg1));
        require(!(arg2 - 11));
        require(!(arg3 - 11));
        require(0x0144 <= msg.data.length);
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        require(!store_b, CustomError_cc70c64b());
        require(address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        if (0 < 0x06) {
            require(arg4 - 11);
        } else {
            (bool success, bytes memory ret0) = address(0x5a7c9d6f365e5a57ab4d1935f4f6531665166bc6).Unresolved_8b039d41(var_d); // delegatecall
            require(success);
            if (success) {
                if (var_i <= 0xffffffffffffffff) {
                    return ;
                }
            } else {
                return ;
            }
        }
    }
    
    /// @custom:selector    0xd950a0e9
    /// @custom:signature   Unresolved_d950a0e9(bool arg0, uint64 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_d950a0e9(bool arg0, uint64 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        require(!(msg.sender - store_c), CustomError_587a7345());
        require(!store_b, CustomError_cc70c64b());
        require(address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        (bool success, bytes memory ret0) = address(0x2f93fcf0b3f841e74a3da97cb60bfff31700bbb3).Unresolved_eee874df(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_g <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_c;
    }
    
    /// @custom:selector    0xe70a0763
    /// @custom:signature   Unresolved_e70a0763(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e70a0763(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!store_b, CustomError_cc70c64b());
        require(address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        (bool success, bytes memory ret0) = address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).Unresolved_37c64770(var_c); // delegatecall
        require(success);
        if (success) {
            if (var_e <= 0xffffffffffffffff) {
                tstore_a = 0;
                return ;
            }
        } else {
            tstore_a = 0;
            return ;
        }
    }
    
    /// @custom:selector    0xef0d5533
    /// @custom:signature   Unresolved_ef0d5533(bool arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ef0d5533(bool arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - uint8(arg0)));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!store_b, CustomError_cc70c64b());
        if (0x0d - uint8(arg0)) {
            require(!address(0x1b00d8fe01037b00dc133d3e501e56826244266c).code.length);
        } else {
            require(address(0x1b00d8fe01037b00dc133d3e501e56826244266c).code.length);
            uint256 var_a = var_a;
            uint256 var_c = var_a;
            uint256 var_f = msg.data[0x04 + arg1];
            (bool success, bytes memory ret0) = address(0x1b00d8fe01037b00dc133d3e501e56826244266c).Unresolved_9c63e637(var_c); // delegatecall
            require(success);
            if (success) {
                if (var_g <= 0xffffffffffffffff) {
                    return ;
                }
            } else {
                return ;
            }
        }
    }
    
    /// @custom:selector    0xf0c78237
    /// @custom:signature   Unresolved_f0c78237() public view returns (uint64)
    function Unresolved_f0c78237() public view returns (uint64) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_q;
    }
    
    /// @custom:selector    0xf0f4228b
    /// @custom:signature   Unresolved_f0f4228b(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f0f4228b(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(!tstore_a, CustomError_3ee5aeb5());
        tstore_a = 0x01;
        require(!(msg.sender - store_c), CustomError_513cbe58());
        require(!store_b, CustomError_cc70c64b());
        require(address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).code.length);
        uint256 var_a = var_a;
        uint256 var_c = var_a;
        if (0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20]));
        } else {
            (bool success, bytes memory ret0) = address(0x22bf6ea74a2cf94163dd6f8b3416c75b1c6331a8).Unresolved_96e071e0(var_c); // delegatecall
            require(success);
            if (success) {
                if (var_f <= 0xffffffffffffffff) {
                    tstore_a = 0;
                    return ;
                }
            } else {
                tstore_a = 0;
                return ;
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 - arg0, CustomError_a24e573d());
    }
    
    /// @custom:selector    0xfcccc6c4
    /// @custom:signature   Unresolved_fcccc6c4(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fcccc6c4(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!store_b, CustomError_cc70c64b());
        uint256 var_a = var_a;
        require(address(0xcca3fd432b2c0368b70ae03a8ef51f56bc386583).code.length);
        uint256 var_a = var_a;
        uint256 var_d = var_a;
        (bool success, bytes memory ret0) = address(0xcca3fd432b2c0368b70ae03a8ef51f56bc386583).Unresolved_fb31e5fc(var_d); // delegatecall
        require(success);
        if (success) {
            if (var_j <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
}