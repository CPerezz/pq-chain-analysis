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
    uint256 public constant unresolved_07bd0265 = 98000044157878832781944757495361276626637910055170698760462820323238064070243;
    uint256 public constant unresolved_24ea54f4 = 38565618417199902773051943526088628524471517387241857154768371431684916793409;
    uint256 public constant unresolved_490b48f8 = 92622136182032031136880403336023074698082454034828556384840520679552328077126;
    uint256 public constant unresolved_5c6c9805 = 1;
    uint256 public constant unresolved_75b238fc = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    uint256 public constant unresolved_a217fddf = 0;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant unresolved_c4c6cd41 = 93542136773134696531918783303565272205823596404583741327995492154301136987221;
    uint256 public constant unresolved_e312f9a6 = 2;
    uint256 public constant unresolved_f72c0d8b = 11128870393610018889017711989320518241583568488910388209170242875642230723299;
    
    address public unresolved_110dc1d1; // storage slot: 0x00
    bytes32 store_u; // storage slot: 0x00
    address public unresolved_3e413bee; // storage slot: 0x02
    bytes32 store_i; // storage slot: 0x02
    address public unresolved_bd5d370c; // storage slot: 0x03
    bytes32 circuitBreakerBpsf; // storage slot: 0x03
    address public unresolved_2630c12f; // storage slot: 0x04
    bytes32 store_w; // storage slot: 0x04
    uint256 public circuitBreakerBps; // storage slot: 0x08
    uint32 store_k; // storage slot: 0x09
    uint256 public unresolved_d13531d3; // storage slot: 0x0a
    bytes32 circuitBreakerBpsc; // storage slot: 0x0b
    uint256 public perTxWithdrawalLimit; // storage slot: 0x0c
    address public unresolved_61d027b3; // storage slot: 0x12
    bytes32 circuitBreakerBpse; // storage slot: 0x12
    bytes32 store_x; // storage slot: 0x14
    uint8 circuitBreakerBpsb; // storage slot: 0x14
    uint256 tcircuitBreakerBps; // storage slot: unknown
    uint256 tstore_b; // storage slot: unknown
    uint64 store_b; // storage slot: var_a
    uint8 circuitBreakerBpsh; // storage slot: var_b
    uint8 store_d; // storage slot: var_a
    uint8 store_t; // storage slot: var_a
    
    mapping(address => uint256) public vaultBalances; // storage slot: 0x06
    mapping(bytes32 => uint8) storage_map_y; // storage slot: 0x07
    mapping(bytes32 => uint256) storage_map_q; // storage slot: 0x0d
    mapping(address => uint256) public unresolved_0ba36121; // storage slot: 0x0e
    mapping(address => bytes32) storage_map_m; // storage slot: 0x0f
    mapping(address => bytes32) storage_map_aa; // storage slot: 0x10
    mapping(address => bytes32) storage_map_j; // storage slot: 0x11
    mapping(address => bytes32) storage_map_ad; // storage slot: 0x15
    mapping(address => uint8) storage_map_v; // storage slot: 0x2222dce04fae1e25cd76e9391151ad9e0187ef92144ac6ce9e4e09f2c453b751
    mapping(address => uint8) storage_map_l; // storage slot: 0x5a854e0b4c4d5c16b4b5d1dbeab60bbd3c6428e986d71f3edce15d83afddd466
    mapping(address => uint8) storage_map_p; // storage slot: 0xe473695ee490ca1b4e25475a1a7bb46928ad2ce361a0bb962c85036fc3de6c20
    mapping(uint256 => mapping(address => bytes32)) store_c; // storage slot: var_a
    mapping(uint256 => mapping(address => uint8)) storage_map_ag; // storage slot: var_b
    
    error CustomError_00000000();
    event AllowedRouteSpenderUpdated(address, bool);
    event AllowedRouteTargetUpdated(address, bool);
    event AssetRegistered(string, address, uint8);
    event AssetUnregistered(string, address);
    event CircuitBreakerUpdated(uint256);
    event DailyWithdrawalLimitUpdated(uint256);
    event Deposited(address, uint256, address);
    event Event_2f878811();
    event Event_53796356();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_bc7cd75a();
    event Event_f6391f5c();
    event GmTokenManagerUpdated(address);
    event PerTxWithdrawalLimitUpdated(uint256);
    event PriceOracleUpdated(address);
    event TreasuryUpdated(address);
    event UsdcUpdated(address);
    event UsdonUpdated(address);
    event Withdrawn(address, uint256, address);
    
    /// @custom:selector    0xb33f9527
    /// @custom:signature   initialize(address arg0, address arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, address arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(!(arg4 - arg4));
        require(store_b, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_c;
        if (!arg0) {
            revert CustomError_d92e233d();
        } else {
            revert CustomError_d7e6bcf8();
        }
    }
    
    /// @custom:selector    0x8757b15b
    /// @custom:signature   setApprovals() public payable
    function setApprovals() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            if (!(var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) < var_i | var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_i = var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f);
                (bool success, bytes memory ret0) = address(unresolved_3e413bee).Unresolved_095ea7b3(unresolved_110dc1d1); // call
                if (!success && !(var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) < var_i | var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) > 0xffffffffffffffff)) {
                    (bool success, bytes memory ret0) = address(unresolved_bd5d370c).Unresolved_095ea7b3(unresolved_110dc1d1); // call
                }
            }
        }
    }
    
    /// @custom:selector    0xcb146879
    /// @custom:signature   setUsdc(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setUsdc(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(store_c[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        store_i = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        emit UsdcUpdated(arg0);
    }
    
    /// @custom:selector    0xdf2ab5bb
    /// @custom:signature   sweepToken(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function sweepToken(address arg0, uint256 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(arg2, CustomError_d92e233d());
            require(arg1, CustomError_1f2a2005());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (!success && (storage_map_j[arg0] <= storage_map_j[arg0] + storage_map_j[arg0] && 0 - (storage_map_j[arg0] + storage_map_j[arg0]) <= 0)) {
                require(0 - (storage_map_j[arg0] + storage_map_j[arg0]) >= arg1, CustomError_a343d5e0());
                if (!(var_k + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_k + 0x24) - var_k + 0x1f) < var_k | var_k + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_k + 0x24) - var_k + 0x1f) > 0xffffffffffffffff)) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg2); // call
                    require(success);
                    if (ret0.length) {
                        require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
                    } else {
                        require(arg0.code.length, CustomError_5274afe7());
                    }
                    emit Withdrawn(arg0, arg2, arg1);
                    tcircuitBreakerBps = 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x05483a15
    /// @custom:signature   Unresolved_05483a15(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_05483a15(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            store_k = arg0;
            emit DailyWithdrawalLimitUpdated(arg0);
        }
    }
    
    /// @custom:selector    0x07ff2f48
    /// @custom:signature   Unresolved_07ff2f48(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_07ff2f48(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            if (arg0) {
                uint256 var_a = var_a;
                require(!storage_map_l[arg0].field_0, CustomError_d92e233d());
            } else {
                require(arg0, CustomError_d92e233d());
            }
            storage_map_m[arg0] = uint8(arg1) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_m[arg0];
            emit AllowedRouteTargetUpdated(arg0, arg1);
        }
    }
    
    /// @custom:selector    0x0bb62d65
    /// @custom:signature   Unresolved_0bb62d65(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_0bb62d65(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        uint256 var_a = var_a;
        require(store_c[msg.sender].field_0, CustomError_e2517d3f());
        require(unresolved_61d027b3, CustomError_f2fb16b2());
        require(arg1, CustomError_1f2a2005());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (!success && (storage_map_j[arg0] <= storage_map_j[arg0] + storage_map_j[arg0] && 0 - (storage_map_j[arg0] + storage_map_j[arg0]) <= 0)) {
            require(0 - (storage_map_j[arg0] + storage_map_j[arg0]) >= arg1, CustomError_a343d5e0());
            if (!(var_k + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_k + 0x24) - var_k + 0x1f) < var_k | var_k + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_k + 0x24) - var_k + 0x1f) > 0xffffffffffffffff)) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(unresolved_61d027b3); // call
                require(success);
                if (ret0.length) {
                    require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
                } else {
                    require(arg0.code.length, CustomError_5274afe7());
                }
                emit Withdrawn(arg0, unresolved_61d027b3, arg1);
                tcircuitBreakerBps = 0;
            }
        }
    }
    
    /// @custom:selector    0x0fc05b27
    /// @custom:signature   Unresolved_0fc05b27(uint256 arg0, address arg1, bool arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_0fc05b27(uint256 arg0, address arg1, bool arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(arg1 - arg1));
        require(!(uint8(arg2) - arg2));
        uint256 var_a = var_a;
        if (!storage_map_p[msg.sender].field_0) {
            uint256 var_a = var_a;
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(msg.data[0x04 + arg0], CustomError_198c27f6());
            require(arg1, CustomError_d92e233d());
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f) < var_e | var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_e = var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_f) + 0x1f);
                uint256 var_g = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + var_r];
                require(!storage_map_q[keccak256(memory[var_e + 0x20:var_e + 0x20 + var_i])].field_168, CustomError_6daa6b92());
                require(!unresolved_0ba36121[arg1], CustomError_cb78815c());
                (bool success, bytes memory ret0) = address(0xcb78815c00000000000000000000000000000000000000000000000000000000).Unresolved_313ce567(0x20); // staticcall
                if (!success) {
                    require(!success, CustomError_3c868ec6());
                    if (!(var_e + 0x60 < var_e | var_e + 0x60 > 0xffffffffffffffff)) {
                        uint256 var_e = var_e + 0x60;
                        storage_map_q[unresolved_0ba36121[arg1]] = storage_map_q[unresolved_0ba36121[arg1]] & 0xffffffffffffffffffff00000000000000000000000000000000000000000000 | address(var_i) | var_g << 0xa0 & 0xff0000000000000000000000000000000000000000 | var_p << 0xa8 & 0xff000000000000000000000000000000000000000000;
                        unresolved_0ba36121[arg1] = keccak256(memory[var_e + 0x20:var_e + 0x20 + var_i]);
                        uint256 var_r = msg.data[0x04 + arg0];
                        emit AssetRegistered(arg1, 0x40, uint8(arg2), var_r);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x17e9f1ac
    /// @custom:signature   Unresolved_17e9f1ac(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_17e9f1ac(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        (bool success, bytes memory ret0) = address(var_d).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                return 0;
            }
        } else {
            if (0 <= storage_map_j[arg0]) {
                return 0;
            } else {
                if (0 - storage_map_j[arg0] <= 0) {
                    if (0 - vaultBalances[arg0] >= vaultBalances[arg0]) {
                        return vaultBalances[arg0];
                    } else {
                        uint256 var_a = 0 - vaultBalances[arg0];
                        return var_a;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = store_c[var_a].field_1;
        return var_c;
    }
    
    /// @custom:selector    0x2566a6f3
    /// @custom:signature   Unresolved_2566a6f3(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2566a6f3(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_j[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x2bed62c2
    /// @custom:signature   Unresolved_2bed62c2(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2bed62c2(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_q[arg0].field_0;
        var_d = storage_map_q[arg0].field_160;
        var_e = storage_map_q[arg0].field_168;
        return abi.encodePacked(var_c, var_d, var_e);
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_c[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (!store_c[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_c[arg1][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c[arg1][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(arg1 - msg.sender), CustomError_6697b232());
        uint256 var_a = var_a;
        if (store_c[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_c[arg1][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c[arg1][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(store_t, CustomError_8dfc202b());
            store_c = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
            emit Event_5db9ee0a(msg.sender);
        }
    }
    
    /// @custom:selector    0x42797141
    /// @custom:signature   Unresolved_42797141(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42797141(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(store_c[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        store_u = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
        emit GmTokenManagerUpdated(arg0);
    }
    
    /// @custom:selector    0x45c7e01d
    /// @custom:signature   Unresolved_45c7e01d(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_45c7e01d(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            perTxWithdrawalLimit = arg0;
            emit PerTxWithdrawalLimitUpdated(arg0);
        }
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   Unresolved_47e7ef24(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e7ef24(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        uint256 var_a = var_a;
        require(storage_map_v[msg.sender].field_0, CustomError_8f4450b5());
        require(arg1, CustomError_1f2a2005());
        if (!(var_h + 0xa0 < var_h | var_h + 0xa0 > 0xffffffffffffffff)) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(msg.sender); // call
            require(success);
            require(!ret0.length, CustomError_5274afe7());
            require(arg0.code.length, CustomError_5274afe7());
            if (vaultBalances[arg0] <= vaultBalances[arg0] + arg1) {
                vaultBalances[0x4e487b7100000000000000000000000000000000000000000000000000000000] += arg1;
                emit Deposited(0x4e487b7100000000000000000000000000000000000000000000000000000000, msg.sender, arg1);
                tcircuitBreakerBps = 0;
            }
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f);
            uint256 var_d = msg.data[0x04 + arg1];
            require(arg1 + 0x24 + msg.data[0x04 + arg1] <= msg.data.length);
            require(0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b == address(this), CustomError_e07c8dba());
            require(0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b != address(this), CustomError_e07c8dba());
            uint256 var_a = var_a;
            if (!store_c[msg.sender].field_0) {
                uint256 var_a = var_a;
                revert CustomError_e2517d3f();
            } else {
                (bool success, bytes memory ret0) = address(msg.sender).proxiableUUID(); // staticcall
                if (!success) {
                    require(success, CustomError_4c9c8ce3());
                    uint256 var_a = var_a;
                    require(!(0 - var_a), CustomError_aa1d49a4());
                    require(arg0.code.length, CustomError_4c9c8ce3());
                    store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                    emit Event_bc7cd75a(arg0);
                    if (var_i) {
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_i]); // delegatecall
                        if (!ret0.length) {
                            if (success) {
                                if (!var_j) {
                                    require(arg0.code.length, CustomError_9996b315());
                                } else {
                                    require(var_j, CustomError_9996b315());
                                }
                            } else {
                                require(var_j, CustomError_d6bda275());
                            }
                        } else {
                            if (ret0.length <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                if (success) {
                                    require(arg0.code.length, CustomError_9996b315());
                                } else {
                                    require(var_i, CustomError_d6bda275());
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x530e784f
    /// @custom:signature   Unresolved_530e784f(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_530e784f(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            store_w = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
            emit PriceOracleUpdated(arg0);
        }
    }
    
    /// @custom:selector    0x54ce7d8b
    /// @custom:signature   Unresolved_54ce7d8b(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_54ce7d8b(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            store_x = uint8(arg0) | store_x & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            emit Event_53796356(arg0);
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_t;
    }
    
    /// @custom:selector    0x60c19d36
    /// @custom:signature   Unresolved_60c19d36(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, address arg13, uint256 arg14, uint256 arg15, uint256 arg16, address arg17, address arg18) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg18 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_60c19d36(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, address arg13, uint256 arg14, uint256 arg15, uint256 arg16, address arg17, address arg18) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        require(!store_t, CustomError_d93c0665());
        require(!storage_map_y[msg.data[0x04 + arg0 + 0x0160]].field_0, CustomError_0dc10197());
        require(0x0a > msg.data[0x04 + arg0]);
        if (msg.data[0x04 + arg0] < 0x0a) {
            if (0x04 <= msg.data[0x04 + arg0]) {
                require(0x0a > msg.data[0x04 + arg0]);
                require(msg.data[0x04 + arg0] >= 0x0a, CustomError_f9f6aefc());
            } else {
                require(!(address(msg.data[0x04 + arg0 + 0x0240]) - msg.data[0x04 + arg0 + 0x0240]));
                require(address(msg.data[0x04 + arg0 + 0x0240]), CustomError_9c8d2cd2());
                require(msg.data[0x04 + arg0 + 0x01e0], CustomError_1f2a2005());
                require(msg.data[0x0200 + (0x04 + arg0)] <= msg.data[0x04 + arg0 + 0x01e0], CustomError_1d9359f2());
                require(!(address(msg.data[0x04 + arg0 + 0x80]) - msg.data[0x04 + arg0 + 0x80]));
                require(0x02 > msg.data[0x04 + arg0 + 0x0100]);
                require(msg.data[0x04 + arg0 + 0x0140] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]]);
                if (msg.data[0x04 + arg0 + 0x0100] < 0x02) {
                    uint256 var_o = msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]];
                    if (!(var_p + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]]) + (var_p + 0x20 + 0x0140) + 0x20 - var_p + 0x1f) < var_p | var_p + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]]) + (var_p + 0x20 + 0x0140) + 0x20 - var_p + 0x1f) > 0xffffffffffffffff)) {
                        require(0x0a > msg.data[0x04 + arg0]);
                        require(!(address(msg.data[0x04 + arg0 + 0x01a0]) - msg.data[0x04 + arg0 + 0x01a0]));
                        require(address(msg.data[0x04 + arg0 + 0x0220]) - msg.data[0x04 + arg0 + 0x0220]);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x62af086b
    /// @custom:signature   Unresolved_62af086b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_62af086b(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_m[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x69328dec
    /// @custom:signature   Unresolved_69328dec(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_69328dec(address arg0, uint256 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(arg2, CustomError_d92e233d());
            require(arg1 <= perTxWithdrawalLimit, CustomError_35129bc7());
            if (unresolved_d13531d3 <= unresolved_d13531d3 + arg1) {
                if (unresolved_d13531d3 + arg1 > store_k) {
                    require(store_k - unresolved_d13531d3 > store_k, CustomError_04203075());
                } else {
                    if (unresolved_d13531d3 <= unresolved_d13531d3 + arg1) {
                        unresolved_d13531d3 += arg1;
                        require(arg1, CustomError_1f2a2005());
                        if (!(var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) < var_i | var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) > 0xffffffffffffffff)) {
                            (bool success, bytes memory ret0) = address(address(this)).Unresolved_a3db40c1(arg0); // call
                            if (!ret0.length) {
                                require(success);
                                require(0x60 + var_j + 0x20 - 0x80 < 0x20);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x7620843a
    /// @custom:signature   Unresolved_7620843a() public view returns (uint256)
    function Unresolved_7620843a() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_k;
    }
    
    /// @custom:selector    0x79b309ac
    /// @custom:signature   Unresolved_79b309ac(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_79b309ac(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            if (arg0) {
                uint256 var_a = var_a;
                require(!storage_map_l[arg0].field_0, CustomError_d92e233d());
            } else {
                require(arg0, CustomError_d92e233d());
            }
            storage_map_aa[arg0] = uint8(arg1) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_aa[arg0];
            emit AllowedRouteSpenderUpdated(arg0, arg1);
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(!store_t, CustomError_d93c0665());
            store_c = store_c & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
            emit Event_62e78cea(msg.sender);
        }
    }
    
    /// @custom:selector    0x8fe6d27c
    /// @custom:signature   Unresolved_8fe6d27c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8fe6d27c(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(arg0 >= 0x0a, CustomError_618b08f4());
            require(arg0 <= 0x2710, CustomError_bb975ec0());
            circuitBreakerBps = arg0;
            emit CircuitBreakerUpdated(arg0);
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        var_c = store_c[arg1][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x9ce9ae97
    /// @custom:signature   Unresolved_9ce9ae97(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9ce9ae97(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_aa[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xa659e858
    /// @custom:signature   Unresolved_a659e858() public view returns (bool)
    function Unresolved_a659e858() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return circuitBreakerBpsb;
    }
    
    /// @custom:selector    0xaa2003ea
    /// @custom:signature   Unresolved_aa2003ea(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_aa2003ea(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_y[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xae6db958
    /// @custom:signature   Unresolved_ae6db958(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ae6db958(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        require(!store_t, CustomError_d93c0665());
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(!storage_map_y[msg.data[0x04 + arg0 + 0x0160]].field_0, CustomError_0dc10197());
            require(!(address(msg.data[0x04 + arg0 + 0x0240]) - msg.data[0x04 + arg0 + 0x0240]));
            require(address(msg.data[0x04 + arg0 + 0x0240]), CustomError_9c8d2cd2());
            require(msg.data[0x04 + arg0 + 0x01e0], CustomError_1f2a2005());
            require(msg.data[0x0200 + (0x04 + arg0)] <= msg.data[0x04 + arg0 + 0x01e0], CustomError_1d9359f2());
            require(0x0a > msg.data[0x04 + arg0]);
            if (0x0a > msg.data[0x04 + arg0]) {
                require(0x0a > msg.data[0x04 + arg0]);
                require(0x02 > msg.data[0x04 + arg0 + 0x0100]);
                if (msg.data[0x04 + arg0] < 0x0a) {
                    require(msg.data[0x04 + arg0 + 0x0100] >= 0x02, CustomError_befb6745());
                }
            }
        }
    }
    
    /// @custom:selector    0xba87c2ab
    /// @custom:signature   Unresolved_ba87c2ab() public view returns (uint256)
    function Unresolved_ba87c2ab() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return circuitBreakerBpsc;
    }
    
    /// @custom:selector    0xc27ac23d
    /// @custom:signature   Unresolved_c27ac23d(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c27ac23d(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f) < var_e | var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_e = var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_f) + 0x1f);
                uint256 var_g = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + var_r];
                if (!(var_e + 0x60 < var_e | var_e + 0x60 > 0xffffffffffffffff)) {
                    uint256 var_e = var_e + 0x60;
                    require(var_l, CustomError_1708e67d());
                    unresolved_0ba36121[address(var_i)] = 0;
                    var_a = keccak256(memory[var_e + 0x20:var_e + 0x20 + var_i]);
                    storage_map_q[var_a] = 0;
                    uint256 var_r = msg.data[0x04 + arg0];
                    emit AssetUnregistered(address(var_i), 0x20, var_r);
                }
            }
        }
    }
    
    /// @custom:selector    0xc36468d3
    /// @custom:signature   Unresolved_c36468d3(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c36468d3(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_ad[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_c[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (store_c[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_c[arg1][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c[arg1][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0xe24ae557
    /// @custom:signature   Unresolved_e24ae557(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e24ae557(address arg0, uint256 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(arg2, CustomError_d92e233d());
            require(!(arg2 - msg.sender), CustomError_0cc789d6());
            require(arg1, CustomError_1f2a2005());
            if (!(var_i + 0x80 < var_i | var_i + 0x80 > 0xffffffffffffffff)) {
                uint256 var_i = var_i + 0x80;
                (bool success, bytes memory ret0) = address(address(this)).Unresolved_a3db40c1(arg0); // call
                if (!ret0.length) {
                    require(success);
                    require(0x60 + var_j + 0x20 - 0x80 >= 0x20);
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_i + 0x20 < var_i | var_i + 0x20 > 0xffffffffffffffff)) {
                            uint256 var_i = var_i + 0x20;
                            require(var_i + 0x20 - var_i >= 0x20);
                        }
                    } else {
                        if (0 - vaultBalances[arg0] <= 0) {
                            require(0 - vaultBalances[arg0] >= arg1, CustomError_677171b7());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf05bb6c4
    /// @custom:signature   Unresolved_f05bb6c4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, address arg10) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f05bb6c4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, address arg10) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(arg0 <= 0xffffffffffffffff);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length >= 0xc0);
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        require(!store_t, CustomError_d93c0665());
        require(!storage_map_y[msg.data[0x04 + arg0 + 0x0160]].field_0, CustomError_0dc10197());
        require(!(address(msg.data[0x04 + arg0 + 0x0240]) - msg.data[0x04 + arg0 + 0x0240]));
        require(address(msg.data[0x04 + arg0 + 0x0240]), CustomError_9c8d2cd2());
        require(msg.data[0x04 + arg0 + 0x01e0], CustomError_1f2a2005());
        require(msg.data[0x0200 + (0x04 + arg0)] <= msg.data[0x04 + arg0 + 0x01e0], CustomError_1d9359f2());
        require(arg5, CustomError_872b7986());
        require(arg6, CustomError_80380d58());
        require(block.timestamp <= arg4, CustomError_3e9e7bf1());
        require(0x0a > msg.data[0x04 + arg0]);
        if (0x0a > msg.data[0x04 + arg0]) {
            if (msg.data[0x04 + arg0] < 0x08) {
                require(!(arg2 - arg2));
            } else {
                require(0x0a > msg.data[0x04 + arg0]);
                if (0x0a > msg.data[0x04 + arg0] && ((0x0159 >> msg.data[0x04 + arg0] & 0x01) != 0x01 && msg.data[0x04 + arg0 + 0x01e0] - msg.data[0x04 + arg0 + 0x0200] <= msg.data[0x04 + arg0 + 0x01e0])) {
                    if ((0x0159 >> msg.data[0x04 + arg0] & 0x01) != 0x01) {
                        if (arg5 > msg.data[0x04 + arg0 + 0x01e0] - msg.data[0x04 + arg0 + 0x0200]) {
                            revert CustomError_b9f4f1d1();
                        } else {
                            revert CustomError_1337236d();
                        }
                    } else {
                        require(msg.data[0x04 + arg0 + 0x01e0] > msg.data[0x04 + arg0 + 0x01e0] + msg.data[0x04 + arg0 + 0x0200], CustomError_b9f4f1d1());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf0f44260
    /// @custom:signature   Unresolved_f0f44260(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f0f44260(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        if (!store_c[msg.sender].field_0) {
            uint256 var_a = var_a;
            revert CustomError_e2517d3f();
        } else {
            require(arg0, CustomError_d92e233d());
            circuitBreakerBpse = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & circuitBreakerBpse;
            emit TreasuryUpdated(arg0);
        }
    }
    
    /// @custom:selector    0xf2c2b8cd
    /// @custom:signature   Unresolved_f2c2b8cd(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2c2b8cd(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        uint256 var_a = var_a;
        require(store_c[msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        circuitBreakerBpsf = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & circuitBreakerBpsf;
        emit UsdonUpdated(arg0);
    }
    
    /// @custom:selector    0xffffffff
    /// @custom:signature   Unresolved_ffffffff(uint32 arg0, address arg1, bool arg2) public returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_ffffffff(uint32 arg0, address arg1, bool arg2) public returns (bool) {
        if (0x01ffc9a7 == msg.data[0] >> 0xe0) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
            require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
            if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
                return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
            }
        } else {
            if (0x05483a15 == msg.data[0] >> 0xe0) {
                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
                uint256 var_b = var_b;
                if (!storage_map_ag[msg.sender].field_0) {
                    uint256 var_b = var_b;
                    revert CustomError_e2517d3f();
                } else {
                    store_k = arg0;
                    emit DailyWithdrawalLimitUpdated(arg0);
                }
            } else {
                if (0x07bd0265 == msg.data[0] >> 0xe0) {
                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                    uint256 var_b = var_b;
                    return var_b;
                } else {
                    if (0x07ff2f48 == msg.data[0] >> 0xe0) {
                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
                        require(!(address(arg0) - arg0));
                        require(!(arg1 - arg1));
                        uint256 var_b = var_b;
                        if (!storage_map_ag[msg.sender].field_0) {
                            uint256 var_b = var_b;
                            revert CustomError_e2517d3f();
                        } else {
                            if (address(arg0)) {
                                uint256 var_b = var_b;
                                require(!storage_map_l[address(arg0)].field_0, CustomError_d92e233d());
                                storage_map_m[address(arg0)] = uint8(arg1) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_m[address(arg0)];
                                emit AllowedRouteTargetUpdated(address(arg0), arg1);
                            } else {
                                require(address(arg0), CustomError_d92e233d());
                                address var_b = address(arg0);
                                storage_map_m[var_b] = uint8(arg1) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_m[var_b];
                                emit AllowedRouteTargetUpdated(var_b, arg1);
                            }
                        }
                    } else {
                        if (0x0ba36121 == msg.data[0] >> 0xe0) {
                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
                            require(!(address(arg0) - arg0));
                            address var_b = address(arg0);
                            return unresolved_0ba36121[var_b];
                        } else {
                            if (0x0bb62d65 == msg.data[0] >> 0xe0) {
                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
                                require(!(address(arg0) - arg0));
                                require(!tstore_b, CustomError_3ee5aeb5());
                                tstore_b = 0x01;
                                uint256 var_b = var_b;
                                require(storage_map_ag[msg.sender].field_0, CustomError_e2517d3f());
                                require(unresolved_61d027b3, CustomError_f2fb16b2());
                                require(arg1, CustomError_1f2a2005());
                                (bool success, bytes memory ret0) = address(0x1f2a200500000000000000000000000000000000000000000000000000000000).Unresolved_70a08231(address(this)); // staticcall
                                require(success);
                                if (!success && (storage_map_j[address(arg0)] <= storage_map_j[address(arg0)] + storage_map_j[address(arg0)] && 0 - (storage_map_j[address(arg0)] + storage_map_j[address(arg0)]) <= 0)) {
                                    require(0 - (storage_map_j[address(arg0)] + storage_map_j[address(arg0)]) >= arg1, CustomError_a343d5e0());
                                    if (!(var_k + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_k + 0x24) - var_k + 0x1f) < var_k | var_k + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_k + 0x24) - var_k + 0x1f) > 0xffffffffffffffff)) {
                                        (bool success, bytes memory ret0) = address(0x4e487b7100000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(unresolved_61d027b3); // call
                                        require(success);
                                        if (ret0.length) {
                                            require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
                                        } else {
                                            require(address(arg0).code.length, CustomError_5274afe7());
                                        }
                                        emit Withdrawn(0x5274afe700000000000000000000000000000000000000000000000000000000, unresolved_61d027b3, arg1);
                                        tstore_b = 0;
                                    }
                                }
                            } else {
                                if (0x0fc05b27 == msg.data[0] >> 0xe0) {
                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
                                    require(arg0 <= 0xffffffffffffffff);
                                    require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
                                    require(!(arg1 - arg1));
                                    require(!(uint8(arg2) - arg2));
                                    uint256 var_b = var_b;
                                    if (!storage_map_p[msg.sender].field_0) {
                                        uint256 var_b = var_b;
                                        uint256 var_b = var_b;
                                        revert CustomError_e2517d3f();
                                    } else {
                                        require(msg.data[0x04 + arg0], CustomError_198c27f6());
                                        require(arg1, CustomError_d92e233d());
                                    }
                                } else {
                                    if (0x110dc1d1 == msg.data[0] >> 0xe0) {
                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                        return unresolved_110dc1d1;
                                    } else {
                                        if (0x17e9f1ac == msg.data[0] >> 0xe0) {
                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                        } else {
                                            if (0x21b1cc2e == msg.data[0] >> 0xe0) {
                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                return circuitBreakerBps;
                                            } else {
                                                if (0x248a9ca3 == msg.data[0] >> 0xe0) {
                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
                                                    uint256 var_b = var_b;
                                                    return storage_map_ag[var_b].field_1;
                                                } else {
                                                    if (0x24ea54f4 == msg.data[0] >> 0xe0) {
                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                        uint256 var_b = var_b;
                                                        return var_b;
                                                    } else {
                                                        if (0x2566a6f3 == msg.data[0] >> 0xe0) {
                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                        } else {
                                                            if (0x2630c12f == msg.data[0] >> 0xe0) {
                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                return unresolved_2630c12f;
                                                            } else {
                                                                if (0x2bed62c2 == msg.data[0] >> 0xe0) {
                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
                                                                    return abi.encodePacked(storage_map_q[arg0].field_0, storage_map_q[arg0].field_160, storage_map_q[arg0].field_168);
                                                                } else {
                                                                    if (0x2f2ff15d == msg.data[0] >> 0xe0) {
                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                    } else {
                                                                        if (0x36568abe == msg.data[0] >> 0xe0) {
                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                        } else {
                                                                            if (0x3e413bee == msg.data[0] >> 0xe0) {
                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                return unresolved_3e413bee;
                                                                            } else {
                                                                                if (0x3f4ba83a == msg.data[0] >> 0xe0) {
                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                    uint256 var_b = var_b;
                                                                                    if (!storage_map_ag[msg.sender].field_0) {
                                                                                        uint256 var_b = var_b;
                                                                                        revert CustomError_e2517d3f();
                                                                                    } else {
                                                                                        require(circuitBreakerBpsh, CustomError_8dfc202b());
                                                                                        storage_map_ag = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_ag;
                                                                                        emit Event_5db9ee0a(msg.sender);
                                                                                    }
                                                                                } else {
                                                                                    if (0x42797141 == msg.data[0] >> 0xe0) {
                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                    } else {
                                                                                        if (0x4441fad9 == msg.data[0] >> 0xe0) {
                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                            return perTxWithdrawalLimit;
                                                                                        } else {
                                                                                            if (0x45c7e01d == msg.data[0] >> 0xe0) {
                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                            } else {
                                                                                                if (0x47e7ef24 == msg.data[0] >> 0xe0) {
                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                                                } else {
                                                                                                    if (0x490b48f8 == msg.data[0] >> 0xe0) {
                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                        uint256 var_b = var_b;
                                                                                                        return var_b;
                                                                                                    } else {
                                                                                                        if (0x4f1ef286 == msg.data[0] >> 0xe0) {
                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                                                        } else {
                                                                                                            if (0x52d1902d == msg.data[0] >> 0xe0) {
                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                require(!(address(this) - 0xf036cfa5e0e796195cfb8cf7f1a89b4aaca6883b), CustomError_e07c8dba());
                                                                                                                uint256 var_b = var_b;
                                                                                                                return var_b;
                                                                                                            } else {
                                                                                                                if (0x530e784f == msg.data[0] >> 0xe0) {
                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                } else {
                                                                                                                    if (0x54ce7d8b == msg.data[0] >> 0xe0) {
                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
                                                                                                                        require(arg0 - arg0);
                                                                                                                    } else {
                                                                                                                        if (0x5c6c9805 == msg.data[0] >> 0xe0) {
                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                            return true;
                                                                                                                        } else {
                                                                                                                            if (0x5c975abb == msg.data[0] >> 0xe0) {
                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                return circuitBreakerBpsh;
                                                                                                                            } else {
                                                                                                                                if (0x60c19d36 == msg.data[0] >> 0xe0) {
                                                                                                                                    require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
                                                                                                                                    require(arg0 <= 0xffffffffffffffff);
                                                                                                                                    require(msg.data.length - (0x04 + arg0) < 0x0280);
                                                                                                                                } else {
                                                                                                                                    if (0x61d027b3 == msg.data[0] >> 0xe0) {
                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                        return unresolved_61d027b3;
                                                                                                                                    } else {
                                                                                                                                        if (0x62af086b == msg.data[0] >> 0xe0) {
                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                        } else {
                                                                                                                                            if (0x69328dec == msg.data[0] >> 0xe0) {
                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x60);
                                                                                                                                            } else {
                                                                                                                                                if (0x6ed2afa9 == msg.data[0] >> 0xe0) {
                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                                                                                                } else {
                                                                                                                                                    if (0x75b238fc == msg.data[0] >> 0xe0) {
                                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                        uint256 var_b = var_b;
                                                                                                                                                        return var_b;
                                                                                                                                                    } else {
                                                                                                                                                        if (0x7620843a == msg.data[0] >> 0xe0) {
                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                            return store_k;
                                                                                                                                                        } else {
                                                                                                                                                            if (0x79b309ac == msg.data[0] >> 0xe0) {
                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                                                                                                            } else {
                                                                                                                                                                if (0x8456cb59 == msg.data[0] >> 0xe0) {
                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                    uint256 var_b = var_b;
                                                                                                                                                                    if (!storage_map_ag[msg.sender].field_0) {
                                                                                                                                                                        uint256 var_b = var_b;
                                                                                                                                                                        revert CustomError_e2517d3f();
                                                                                                                                                                    } else {
                                                                                                                                                                        require(!circuitBreakerBpsh, CustomError_d93c0665());
                                                                                                                                                                        storage_map_ag = storage_map_ag & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                                                                                                                                                                        emit Event_62e78cea(msg.sender);
                                                                                                                                                                    }
                                                                                                                                                                } else {
                                                                                                                                                                    if (0x8757b15b == msg.data[0] >> 0xe0) {
                                                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0);
                                                                                                                                                                    } else {
                                                                                                                                                                        if (0x8fe6d27c == msg.data[0] >> 0xe0) {
                                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                                                        } else {
                                                                                                                                                                            if (0x91d14854 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
                                                                                                                                                                                require(!(arg1 - arg1));
                                                                                                                                                                                uint256 var_b = var_b;
                                                                                                                                                                                return storage_map_ag[arg1][arg1].field_0;
                                                                                                                                                                            } else {
                                                                                                                                                                                if (0x9ce9ae97 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                                                                } else {
                                                                                                                                                                                    if (0xa217fddf == msg.data[0] >> 0xe0) {
                                                                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                        return false;
                                                                                                                                                                                    } else {
                                                                                                                                                                                        if (0xa659e858 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                            return circuitBreakerBpsb;
                                                                                                                                                                                        } else {
                                                                                                                                                                                            if (0xaa2003ea == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
                                                                                                                                                                                                return storage_map_y[arg0].field_0;
                                                                                                                                                                                            } else {
                                                                                                                                                                                                if (0xad3cb1cc == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0);
                                                                                                                                                                                                } else {
                                                                                                                                                                                                    if (0xae6db958 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
                                                                                                                                                                                                        require(arg0 <= 0xffffffffffffffff);
                                                                                                                                                                                                        require(msg.data.length - (0x04 + arg0) < 0x0280);
                                                                                                                                                                                                    } else {
                                                                                                                                                                                                        if (0xafb3e63e == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                                                                                        } else {
                                                                                                                                                                                                            if (0xb33f9527 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0xe0);
                                                                                                                                                                                                            } else {
                                                                                                                                                                                                                if (0xba87c2ab == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                                                    return circuitBreakerBpsc;
                                                                                                                                                                                                                } else {
                                                                                                                                                                                                                    if (0xbd5d370c == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                                                        return unresolved_bd5d370c;
                                                                                                                                                                                                                    } else {
                                                                                                                                                                                                                        if (0xc27ac23d == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
                                                                                                                                                                                                                            require(arg0 <= 0xffffffffffffffff);
                                                                                                                                                                                                                            require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
                                                                                                                                                                                                                            require(0x04 + arg0 + msg.data[0x04 + arg0] + 0x20 > msg.data.length);
                                                                                                                                                                                                                        } else {
                                                                                                                                                                                                                            if (0xc2ed01b4 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                                                                                                                                                                            } else {
                                                                                                                                                                                                                                if (0xc36468d3 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                                                                                                                } else {
                                                                                                                                                                                                                                    if (0xc4c6cd41 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                                                                        uint256 var_b = var_b;
                                                                                                                                                                                                                                        return var_b;
                                                                                                                                                                                                                                    } else {
                                                                                                                                                                                                                                        if (0xcb146879 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                                                                                                                        } else {
                                                                                                                                                                                                                                            if (0xd13531d3 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                                                                                return unresolved_d13531d3;
                                                                                                                                                                                                                                            } else {
                                                                                                                                                                                                                                                if (0xd547741f == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x40);
                                                                                                                                                                                                                                                } else {
                                                                                                                                                                                                                                                    if (0xdf2ab5bb == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x60);
                                                                                                                                                                                                                                                    } else {
                                                                                                                                                                                                                                                        if (0xe24ae557 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x60);
                                                                                                                                                                                                                                                        } else {
                                                                                                                                                                                                                                                            if (0xe312f9a6 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                                                                                                return 0x02;
                                                                                                                                                                                                                                                            } else {
                                                                                                                                                                                                                                                                if (0xf05bb6c4 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
                                                                                                                                                                                                                                                                    require(arg0 > 0xffffffffffffffff);
                                                                                                                                                                                                                                                                } else {
                                                                                                                                                                                                                                                                    if (0xf0f44260 == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                                        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                                                                                                                                                    } else {
                                                                                                                                                                                                                                                                        if (0xf2c2b8cd == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                                            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
                                                                                                                                                                                                                                                                        } else {
                                                                                                                                                                                                                                                                            if (0xf72c0d8b == msg.data[0] >> 0xe0) {
                                                                                                                                                                                                                                                                                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
                                                                                                                                                                                                                                                                                uint256 var_b = var_b;
                                                                                                                                                                                                                                                                                return var_b;
                                                                                                                                                                                                                                                                            } else {
                                                                                                                                                                                                                                                                                if (0xf9cc2dbb - (msg.data[0] >> 0xe0)) {
                                                                                                                                                                                                                                                                                    require((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) == 0xa3db40c100000000000000000000000000000000000000000000000000000000 | (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) == 0x75e047d400000000000000000000000000000000000000000000000000000000 | ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) == 0x1060b34300000000000000000000000000000000000000000000000000000000 | (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) == 0x1626ba7e00000000000000000000000000000000000000000000000000000000));
                                                                                                                                                                                                                                                                                    uint256 var_b = msg.data[0:msg.data.length];
                                                                                                                                                                                                                                                                                    (bool success, bytes memory ret0) = address(0xed9ec81f941b1a91128ca177b3767dd5366d358a).Unresolved_00000000(msg.sender); // delegatecall
                                                                                                                                                                                                                                                                                    require(success);
                                                                                                                                                                                                                                                                                    return var_b;
                                                                                                                                                                                                                                                                                } else {
                                                                                                                                                                                                                                                                                    require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length < 0x20);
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
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x6ed2afa9
    /// @custom:signature   withdrawRetainedFeesToTreasury(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawRetainedFeesToTreasury(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        uint256 var_a = var_a;
        require(store_c[msg.sender].field_0, CustomError_e2517d3f());
        require(unresolved_61d027b3, CustomError_f2fb16b2());
        require(arg1, CustomError_1f2a2005());
        if (!(var_i + 0x80 < var_i | var_i + 0x80 > 0xffffffffffffffff)) {
            uint256 var_i = var_i + 0x80;
            (bool success, bytes memory ret0) = address(address(this)).Unresolved_a3db40c1(arg0); // call
            if (!ret0.length) {
                require(success);
                require(0x60 + var_j + 0x20 - 0x80 >= 0x20);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_i + 0x20 < var_i | var_i + 0x20 > 0xffffffffffffffff)) {
                        uint256 var_i = var_i + 0x20;
                        require(var_i + 0x20 - var_i >= 0x20);
                    }
                } else {
                    if (0 - vaultBalances[arg0] <= 0) {
                        require(0 - vaultBalances[arg0] >= arg1, CustomError_677171b7());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc2ed01b4
    /// @custom:signature   withdrawVaultToTreasury(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawVaultToTreasury(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!tcircuitBreakerBps, CustomError_3ee5aeb5());
        tcircuitBreakerBps = 0x01;
        uint256 var_a = var_a;
        require(store_c[msg.sender].field_0, CustomError_e2517d3f());
        require(unresolved_61d027b3, CustomError_f2fb16b2());
        require(arg1, CustomError_1f2a2005());
        if (!(var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) < var_i | var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) > 0xffffffffffffffff)) {
            (bool success, bytes memory ret0) = address(address(this)).Unresolved_a3db40c1(arg0); // call
            if (!ret0.length) {
                require(success);
                require(0x60 + var_j + 0x20 - 0x80 < 0x20);
            }
        }
    }
}