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
    bytes public constant getConfiguration = 3ee5aeb5;
    uint256 public constant rfqSigner = 798291481512869034726850224933787286071614266427;
    uint256 public constant unresolved_2dc6d6d1 = 500;
    uint256 public constant unresolved_763cd4eb = 50000000000000000000;
    uint256 public constant unresolved_a6ba0886 = 1000;
    uint256 public constant WNATIVE = 1097077688018008265106216665536940668749033598146;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_r; // storage slot: 0x00
    address store_t; // storage slot: 0x01
    bytes32 store_q; // storage slot: 0x01
    bytes32 store_u; // storage slot: 0x02
    bytes32 store_v; // storage slot: 0x03
    bytes32 store_j; // storage slot: 0x04
    uint16 store_s; // storage slot: 0x04
    uint32 store_m; // storage slot: 0x04
    uint8 store_k; // storage slot: 0x04
    uint8 store_n; // storage slot: 0x04
    bytes store_e; // storage slot: 0x06
    address public keeper; // storage slot: 0x09
    bytes32 store_i; // storage slot: 0x09
    address store_o; // storage slot: 0x0a
    bytes32 store_h; // storage slot: 0x0a
    address public unresolved_2630c12f; // storage slot: 0x0c
    bytes32 store_p; // storage slot: 0x0c
    uint72 store_l; // storage slot: 0x0c
    address store_y; // storage slot: 0x0d
    bytes32 store_x; // storage slot: 0x0d
    bytes32 tstore_b; // storage slot: unknown
    uint256 tunresolved_8da5cb5b; // storage slot: unknown
    
    mapping(address => bytes32) storage_map_c; // storage slot: 0x05
    mapping(address => bytes32) storage_map_b; // storage slot: 0x07
    mapping(uint256 => bytes32) storage_map_w; // storage slot: 0x08
    mapping(address => bytes32) storage_map_f; // storage slot: 0x0b
    
    error CustomError_00000000();
    event Deposited(address, address, uint256, uint256);
    event Escaped(address, address, uint256);
    event Event_1fbce073();
    event Event_2da4c32b();
    event Event_325defe3();
    event Event_4d76478d();
    event Event_67894138();
    event Event_83ce35b0();
    event Event_8be0079c();
    event Event_dbe1985e();
    event Event_fe9a17a4();
    event GuardianSet(address);
    event KeeperSet(address);
    event OwnershipTransferStarted(address, address);
    event PoolPaused();
    event PoolUnpaused();
    event PriceOracleSet(address);
    event TokenAdded(address, uint32, uint16);
    event TokenRemoved(address, bool);
    event Withdrawn(address, address, uint256, uint256);
    
    /// @custom:selector    0xe88d51a9
    /// @custom:signature   addToken(address arg0, uint32 arg1, uint16 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    function addToken(address arg0, uint32 arg1, uint16 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(arg0, CustomError_c4f0c56d());
        require(arg1, CustomError_830f7f2e());
        require(arg2 <= 0x01f4, CustomError_5a298ad1());
        if (0 == !storage_map_b[arg0]) {
            require(0, CustomError_43efd39d());
            storage_map_c[arg0] = 0xffffffffffffffffffffffffffffffffffffffffff00000000ffffffffffffff & storage_map_c[arg0] | arg1 << 0x38 & 0xffffffff00000000000000;
            storage_map_c[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000ff & storage_map_c[arg0] | arg2 << 0x08 & 0xffff00;
            (bool success, bytes memory ret0) = address(arg0).Unresolved_313ce567(var_e); // staticcall
            require(success);
            if (!success) {
                storage_map_c[arg0] = storage_map_c[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                (bool success, bytes memory ret0) = address(unresolved_2630c12f).Unresolved_d02641a0(arg0); // call
                require(success);
                if (success) {
                    if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                        uint256 var_f = var_f + 0x20;
                        require(var_f + 0x20 - var_f >= 0x20);
                        require(var_g, CustomError_04beb044());
                        emit TokenAdded(0x04beb04400000000000000000000000000000000000000000000000000000000, 0xd02641a000000000000000000000000000000000000000000000000000000000, 0xd02641a000000000000000000000000000000000000000000000000000000000);
                        tunresolved_8da5cb5b = 0;
                        return ;
                    }
                } else {
                    require(0, CustomError_04beb044());
                    emit TokenAdded(0x04beb04400000000000000000000000000000000000000000000000000000000, arg1, arg2);
                    tunresolved_8da5cb5b = 0;
                    return ;
                }
            }
        } else {
            if (store_e < 0x010000000000000000) {
                store_e += 0x01;
                if (store_e < store_e) {
                    store_e[store_e] = 0 & store_e[store_e] | arg0;
                    storage_map_b[arg0] = store_e;
                    revert CustomError_43efd39d();
                }
            }
        }
    }
    
    /// @custom:selector    0x7b334154
    /// @custom:signature   allowedCallers(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function allowedCallers(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_f[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x339c3418
    /// @custom:signature   escape(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function escape(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender == unresolved_8da5cb5b, CustomError_ef6d0f02());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        if (0 == !arg0) {
            if (!(arg1 - type(uint256).max)) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                        uint256 var_d = var_d + 0x20;
                        require(var_d + 0x20 - var_d >= 0x20);
                    }
                } else {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(unresolved_8da5cb5b, 0); // call
                    if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                        require(!(!success & 0x01));
                        require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                    } else {
                        require(success, CustomError_5274afe7());
                    }
                    emit Escaped(arg0, unresolved_8da5cb5b, 0);
                    tunresolved_8da5cb5b = 0;
                    return ;
                }
            }
        } else {
            if (arg1 - type(uint256).max) {
                require(!address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
            } else {
                require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_d0e30db0{ value: address(this).balance }(address(this)); // call
                require(success);
            }
        }
    }
    
    /// @custom:selector    0xaa6ca808
    /// @custom:signature   getTokens() public view returns (bytes memory)
    function getTokens() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x8a0dac4a
    /// @custom:signature   setGuardian(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGuardian(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit GuardianSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x748747e6
    /// @custom:signature   setKeeper(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setKeeper(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit KeeperSet(arg0);
        return ;
    }
    
    /// @custom:selector    0xfc0e74d1
    /// @custom:signature   shutdown() public payable returns (uint256)
    function shutdown() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == unresolved_8da5cb5b, CustomError_ef6d0f02());
        store_j = store_j & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit PoolPaused();
        store_j = store_j & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff | 0x0100;
        emit Event_4d76478d();
        return ;
    }
    
    /// @custom:selector    0x1803b5d6
    /// @custom:signature   Unresolved_1803b5d6(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_1803b5d6(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(arg0 < 0x02);
        require(!(arg4 - arg4));
        require(!(arg5 - arg5));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(!store_k, CustomError_9e87fac8());
        require(0x04 + arg6 + 0x20 + msg.data[0x04 + arg6] - (0x04 + arg6 + 0x20) >= 0x0360);
        if (!(var_b + 0x0360 > 0xffffffffffffffff | var_b + 0x0360 < var_b)) {
            require(msg.data[0x04 + arg6 + 0x20] < 0x02);
            require(msg.data[0x04 + arg6 + 0x20 + 0x20] - address(msg.data[0x04 + arg6 + 0x20 + 0x20]));
        }
    }
    
    /// @custom:selector    0x2719532f
    /// @custom:signature   Unresolved_2719532f() public payable returns (uint256)
    function Unresolved_2719532f() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        if (address(this).balance > store_l) {
            require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_d0e30db0{ value: address(this).balance - store_l }(var_d); // call
            require(success);
        } else {
            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (!success && 0 >= store_l - address(this).balance) {
                if (!(store_l - address(this).balance)) {
                    if (storage_map_c[0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2].field_232) {
                        (bool success, bytes memory ret0) = address(unresolved_2630c12f).Unresolved_d02641a0(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2); // call
                        require(success);
                        if (!success) {
                            if (!storage_map_c[0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2].field_232) {
                                tunresolved_8da5cb5b = 0;
                                return ;
                            } else {
                                (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_70a08231(address(this)); // staticcall
                                require(success);
                                if (success && !(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                                    uint256 var_f = var_f + 0x20;
                                    require(var_f + 0x20 - var_f >= 0x20);
                                }
                            }
                        }
                    } else {
                        tunresolved_8da5cb5b = 0;
                        return ;
                    }
                } else {
                    require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
                    (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d(store_l - address(this).balance); // call
                    require(success);
                    tunresolved_8da5cb5b = 0;
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable returns (uint256)
    function Unresolved_3f4ba83a() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!store_n, CustomError_361d247e());
        store_j = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
        emit PoolUnpaused();
        return ;
    }
    
    /// @custom:selector    0x452a9320
    /// @custom:signature   Unresolved_452a9320() public view returns (address)
    function Unresolved_452a9320() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_o;
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   Unresolved_47e7ef24(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e7ef24(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(!store_k, CustomError_9e87fac8());
        require(arg1, CustomError_cf9dc228());
        if (!storage_map_c[arg0].field_232) {
            (bool success, bytes memory ret0) = address(0x23b872dd00000000000000000000000000000000000000000000000000000000).Unresolved_23b872dd(msg.sender, address(this)); // call
            if (!(success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                require(!(!success & 0x01));
                require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
            } else {
                var_f = var_f;
                require(success, CustomError_5274afe7());
            }
            emit Deposited(0x5274afe700000000000000000000000000000000000000000000000000000000, msg.sender, arg1, 0);
            tunresolved_8da5cb5b = 0;
            return ;
        } else {
            if (!(var_f + (var_f + 0x20 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (var_f + 0x20 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
                uint256 var_f = var_f + (var_f + 0x20 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (0 < var_j && (0 < var_j && 0 < var_j)) {
                    (bool success, bytes memory ret0) = address(unresolved_2630c12f).Unresolved_d02641a0(address(0x4e487b7100000000000000000000000000000000000000000000000000000000)); // call
                    require(success);
                    if (!success) {
                        (bool success, bytes memory ret0) = address(address(var_k)).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                        if (success && !(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                            uint256 var_f = var_f + 0x20;
                            require(var_f + 0x20 - var_f >= 0x20);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x530e784f
    /// @custom:signature   Unresolved_530e784f(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_530e784f(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_c4f0c56d());
        store_p = store_p & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | var_c;
        emit PriceOracleSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x687ef541
    /// @custom:signature   Unresolved_687ef541(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_687ef541(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(storage_map_b[arg0], CustomError_ec398688());
        require(!storage_map_c[arg0].field_232, CustomError_238fa5f5());
        if (!storage_map_b[arg0]) {
            storage_map_c[arg0] = 0;
            if (arg1) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (success) {
                    if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                        uint256 var_f = var_f + 0x20;
                        if (var_f + 0x20 - var_f >= 0x20) {
                            (bool success, bytes memory ret0) = address(0xa9059cbb00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(unresolved_8da5cb5b, var_h, var_i); // call
                        }
                        revert();
                    }
                } else {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(unresolved_8da5cb5b, 0, var_i); // call
                    if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                        require(!(!success & 0x01));
                        require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                    } else {
                        require(success, CustomError_5274afe7());
                    }
                    emit TokenRemoved(arg0, arg1);
                    tunresolved_8da5cb5b = 0;
                    return ;
                }
            } else {
                emit TokenRemoved(arg0, arg1);
                tunresolved_8da5cb5b = 0;
                return ;
            }
        }
    }
    
    /// @custom:selector    0x6dbea44b
    /// @custom:signature   Unresolved_6dbea44b(uint72 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint72", "bytes9", "int72"]
    function Unresolved_6dbea44b(uint72 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0 <= 0x02b5e3af16b1880000, CustomError_3a6a5c2c());
        store_p = store_p & 0xffffff000000000000000000ffffffffffffffffffffffffffffffffffffffff | arg0 << 0xa0 & 0xffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_325defe3(arg0);
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_q = store_q & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_r = store_r & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        return ;
    }
    
    /// @custom:selector    0x78ff96bb
    /// @custom:signature   Unresolved_78ff96bb(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_78ff96bb(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(!(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0])));
                storage_map_f[address(msg.data[0x24 + arg0])] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[address(msg.data[0x24 + arg0])];
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
                }
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x79b1cd0c
    /// @custom:signature   Unresolved_79b1cd0c() public payable
    function Unresolved_79b1cd0c() public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == unresolved_8da5cb5b, CustomError_f512b278());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(block.timestamp / 0x015180 <= 0xffff, CustomError_6dfcc650());
        require(uint16(block.timestamp / 0x015180) > store_s, CustomError_531b36b7());
        (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                uint256 var_f = var_f + 0x20;
                require(var_f + 0x20 - var_f < 0x20);
            }
        } else {
            if (0 >= store_l - address(this).balance) {
                if (!(store_l - address(this).balance)) {
                    if (!(var_f + (var_f + 0x20 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_f + (var_f + 0x20 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_f)) {
                        uint256 var_f = var_f + (var_f + 0x20 - var_f + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        (bool success, bytes memory ret0) = address(unresolved_2630c12f).Unresolved_45ac924d(0x20); // call
                        require(success);
                    }
                } else {
                    require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
                    (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d(store_l - address(this).balance, 0x20); // call
                    require(success);
                }
            }
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(store_t - msg.sender), CustomError_118cdaa7());
        store_q = store_q & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_r = store_r & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
        return ;
    }
    
    /// @custom:selector    0x7dac6b67
    /// @custom:signature   Unresolved_7dac6b67(address arg0, uint16 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function Unresolved_7dac6b67(address arg0, uint16 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(storage_map_b[arg0], CustomError_ec398688());
        require(arg1 <= 0x01f4, CustomError_5a298ad1());
        storage_map_c[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000ff & storage_map_c[arg0] | arg1 << 0x08 & 0xffff00;
        emit Event_1fbce073(arg0, arg1);
        tunresolved_8da5cb5b = 0;
        return ;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable returns (uint256)
    function Unresolved_8456cb59() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == unresolved_8da5cb5b, CustomError_ef6d0f02());
        store_j = store_j & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit PoolPaused();
        return ;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(0x5377616170205661756c7400000000000000000000000000000000000000000b == 0xff, CustomError_b3512b0c());
        if ((store_u & 0x01) != (store_u >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if ((store_v & 0x01) != (store_v >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                        uint256 var_d = var_d + 0x20;
                        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_j, var_j, var_j);
                    }
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0x87d8b8b1
    /// @custom:signature   Unresolved_87d8b8b1(uint16 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_87d8b8b1(uint16 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(arg0 <= 0x03e8, CustomError_6405fd89());
        store_j = 0xffff00000000 & arg0 << 0x20 | (0xffff0000 & arg0 << 0x10 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00000000ffff & store_j);
        emit Event_dbe1985e(arg0);
        tunresolved_8da5cb5b = 0;
        return ;
    }
    
    /// @custom:selector    0x8cb65b32
    /// @custom:signature   Unresolved_8cb65b32(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_8cb65b32(bool arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        bytes32 var_c = 0x01 << uint8(arg0) & storage_map_w[arg0 >> 0x08];
        return var_c;
    }
    
    /// @custom:selector    0x91a242ad
    /// @custom:signature   Unresolved_91a242ad() public payable returns (uint256)
    function Unresolved_91a242ad() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d) && 0 >= var_e) {
            store_j = store_j & 0xffffffffffffffffffffffffffffffff0000000000000000ffffffffffffffff;
            emit Event_83ce35b0();
            tunresolved_8da5cb5b = 0;
            return ;
        }
    }
    
    /// @custom:selector    0x944d3e86
    /// @custom:signature   Unresolved_944d3e86() public view returns (uint72)
    function Unresolved_944d3e86() public view returns (uint72) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_l;
    }
    
    /// @custom:selector    0xa4e3b372
    /// @custom:signature   Unresolved_a4e3b372(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a4e3b372(uint256 arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + msg.data[0x04 + arg0] * 0x60 + 0x24 <= msg.data.length);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
    }
    
    /// @custom:selector    0xcf6b6faa
    /// @custom:signature   Unresolved_cf6b6faa(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_cf6b6faa(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data.length - arg2 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xa0);
        require(!uint8(tstore_b), CustomError_eda7949c());
        tstore_b = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & tstore_b;
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        require(!store_k, CustomError_9e87fac8());
        require(storage_map_f[msg.sender].field_0, CustomError_2af07d20());
        require(msg.data[0x04 + arg2] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg2 + msg.data[0x04 + arg2]) <= msg.data.length - (msg.data[0x04 + arg2 + msg.data[0x04 + arg2]] << 0x06));
        if (0 < msg.data[0x04 + arg2 + msg.data[0x04 + arg2]]) {
            if (0 < msg.data[0x04 + arg2 + msg.data[0x04 + arg2]]) {
                require(msg.data[0x20 + (0x04 + arg2 + msg.data[0x04 + arg2])] - address(msg.data[0x20 + (0x04 + arg2 + msg.data[0x04 + arg2])]), CustomError_0c8d817f());
            }
        } else {
            require(arg0.code.length);
            uint256 var_f = msg.data[0x04 + arg1];
            (bool success, bytes memory ret0) = address(arg0).Unresolved_3b60fe0e(0x20); // call
            require(success);
            if (!success) {
                tstore_b = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & tstore_b;
                return ;
            }
        }
    }
    
    /// @custom:selector    0xdd7580b6
    /// @custom:signature   Unresolved_dd7580b6(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd7580b6(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(!(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0])));
                storage_map_f[address(msg.data[0x24 + arg0])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[address(msg.data[0x24 + arg0])];
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
                }
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xe253e538
    /// @custom:signature   Unresolved_e253e538(uint64 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_e253e538(uint64 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0 <= 0x14d1120d7b160000, CustomError_fdecf96e());
        store_j = store_j & 0xffffffffffffffff0000000000000000ffffffffffffffffffffffffffffffff | arg0 << 0x80 & 0xffffffffffffffff00000000000000000000000000000000;
        emit Event_fe9a17a4(arg0);
        return ;
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_t;
    }
    
    /// @custom:selector    0xeef67c9f
    /// @custom:signature   Unresolved_eef67c9f(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eef67c9f(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_x = store_x & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | var_c;
        emit Event_67894138(arg0);
        return ;
    }
    
    /// @custom:selector    0xefdf3c8c
    /// @custom:signature   Unresolved_efdf3c8c() public view returns (address)
    function Unresolved_efdf3c8c() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_y;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_q = store_q & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
        return ;
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(!store_k, CustomError_9e87fac8());
        require(arg1, CustomError_cf9dc228());
        if (!storage_map_c[arg0].field_232) {
            (bool success, bytes memory ret0) = address(0xa9059cbb00000000000000000000000000000000000000000000000000000000).Unresolved_a9059cbb(unresolved_8da5cb5b, arg1); // call
            if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                require(!(!success & 0x01));
                require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
            } else {
                var_e = var_e;
                require(success, CustomError_5274afe7());
            }
            emit Withdrawn(0x5274afe700000000000000000000000000000000000000000000000000000000, unresolved_8da5cb5b, arg1, 0);
            tunresolved_8da5cb5b = 0;
            return ;
        } else {
            if (!(var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                uint256 var_e = var_e + (var_e + 0x20 - var_e + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (0 < var_h && (0 < var_h && 0 < var_h)) {
                    (bool success, bytes memory ret0) = address(unresolved_2630c12f).Unresolved_d02641a0(address(0x4e487b7100000000000000000000000000000000000000000000000000000000)); // call
                    require(success);
                    if (!success) {
                        (bool success, bytes memory ret0) = address(address(var_i)).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                        if (success && !(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                            uint256 var_e = var_e + 0x20;
                            require(var_e + 0x20 - var_e >= 0x20);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfe4df4d1
    /// @custom:signature   Unresolved_fe4df4d1(address arg0, uint32 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function Unresolved_fe4df4d1(address arg0, uint32 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(storage_map_b[arg0], CustomError_ec398688());
        require(arg1, CustomError_830f7f2e());
        require((storage_map_c[arg0] >> 0x57 & 0x01fffffffe) <= arg1, CustomError_9cab05f3());
        storage_map_c[0x9cab05f300000000000000000000000000000000000000000000000000000000] = 0xffffffff00000000000000 & arg1 << 0x38 | 0xffffffffffffffffffffffffffffffffffffffffff00000000ffffffffffffff & storage_map_c[0x9cab05f300000000000000000000000000000000000000000000000000000000];
        if (store_m - storage_map_c[arg0].field_24 <= store_m && store_m - storage_map_c[arg0].field_24 <= store_m - storage_map_c[arg0].field_24 + (arg1 ^ (storage_map_c[arg0].field_24 ^ arg1) * (storage_map_c[arg0].field_24 < arg1))) {
            store_j = 0xffffffffffffffffffffffffffffffffffffffff00000000ffffffffffffffff & store_j | store_m - storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_24 + (var_d ^ (storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_24 ^ var_d) * (storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_24 < var_d)) << 0x40 & 0xffffffff0000000000000000;
            storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000] = 0xffffffffffffffffffffffffffffffffffffffffffffffffff00000000ffffff & storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000] | uint32(var_d ^ (storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_24 ^ var_d) * (storage_map_c[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_24 < var_d)) << 0x18 & 0xffffffff000000;
            emit Event_2da4c32b(0x4e487b7100000000000000000000000000000000000000000000000000000000, arg1);
            tunresolved_8da5cb5b = 0;
            return ;
        }
    }
}