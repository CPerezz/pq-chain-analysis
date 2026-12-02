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
    uint256 public constant getHubChainId = 4278608;
    uint256 public constant getHubDomain = 4278608;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_s; // storage slot: 0x00
    uint256 store_m; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x03
    uint8 store_c; // storage slot: 0x03
    uint8 store_k; // storage slot: 0x03
    bytes32 store_l; // storage slot: 0x04
    address store_p; // storage slot: 0x05
    bytes32 store_o; // storage slot: 0x05
    address public unresolved_74cd4db0; // storage slot: 0x06
    bytes32 store_u; // storage slot: 0x06
    bytes32 store_w; // storage slot: 0x07
    address public unresolved_c066d80e; // storage slot: 0x08
    bytes32 store_x; // storage slot: 0x08
    uint256 store_n; // storage slot: 0x09
    uint256 store_j; // storage slot: 0x0a
    
    mapping(address => mapping(uint256 => bytes32)) storage_map_h; // storage slot: 0x02
    mapping(address => bytes32) storage_map_f; // storage slot: 0x0b
    mapping(address => uint256) public normalizedBalanceOf; // storage slot: 0x0c
    mapping(address => uint256) public dustOf; // storage slot: 0x0d
    mapping(address => bytes32) storage_map_d; // storage slot: 0x0e
    mapping(address => bytes32) storage_map_e; // storage slot: 0x0f
    mapping(address => bytes32) storage_map_q; // storage slot: 0x10
    mapping(bytes32 => bytes32) storage_map_r; // storage slot: 0x11
    
    error CustomError_00000000();
    event ActiveStatusSet(bool);
    event AssetDelisted(address);
    event AssetDeposited(address, address, uint256);
    event AssetDisabled(address);
    event AssetEnabled(address);
    event AssetWhitelisted(address);
    event Event_501d89b7();
    event Event_56f40533();
    event Event_8be0079c();
    event Event_c0751c4d();
    event Event_c410cd96();
    
    /// @custom:selector    0x0f15f4c0
    /// @custom:signature   activate() public payable returns (uint256)
    function activate() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff | 0x0100;
        emit ActiveStatusSet(0x01);
        return ;
    }
    
    /// @custom:selector    0xabffc9ac
    /// @custom:signature   delistToken(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function delistToken(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(store_c, CustomError_aeba968e());
        if (0x05 > storage_map_d[arg0].field_0) {
            if (storage_map_d[arg0].field_0 - 0x04) {
                require(0, CustomError_ffa33308());
                storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                storage_map_e[arg0] = 0;
                storage_map_f[arg0] = storage_map_f[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                emit AssetDelisted(arg0);
                return ;
            } else {
                if (storage_map_e[arg0] <= storage_map_e[arg0] + 0x015180) {
                    require(block.timestamp >= storage_map_e[arg0] + 0x015180, CustomError_ffa33308());
                    storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                    storage_map_e[arg0] = 0;
                    storage_map_f[arg0] = storage_map_f[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                    emit AssetDelisted(arg0);
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x23e27a64
    /// @custom:signature   disableToken(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function disableToken(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_c, CustomError_aeba968e());
        if (0x05 > storage_map_d[arg0].field_0) {
            require(storage_map_d[arg0].field_0 == 0x02, CustomError_656badbd());
            storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x03;
            emit AssetDisabled(arg0);
            return ;
        }
    }
    
    /// @custom:selector    0xc690908a
    /// @custom:signature   enableToken(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function enableToken(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_c, CustomError_aeba968e());
        if (0x05 > storage_map_d[arg0].field_0 && storage_map_d[arg0].field_0 == 0x01) {
            require(storage_map_d[arg0].field_0 == 0x01, CustomError_aba779a6());
            storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x02;
            emit AssetEnabled(arg0);
            return ;
        }
    }
    
    /// @custom:selector    0x2dcec770
    /// @custom:signature   getAssetStatus(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getAssetStatus(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        if (0x05 > storage_map_d[arg0].field_0) {
            var_d = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0;
            return var_d;
        }
    }
    
    /// @custom:selector    0x4fe02b44
    /// @custom:signature   nonceBitmap(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function nonceBitmap(address arg0, uint256 arg1) public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        var_c = storage_map_h[arg0][arg1];
        return var_c;
    }
    
    /// @custom:selector    0x7e4958d1
    /// @custom:signature   setDepositGasLimit(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setDepositGasLimit(uint256 arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_j = arg0;
        return ;
    }
    
    /// @custom:selector    0xfc0e74d1
    /// @custom:signature   shutdown() public payable returns (uint256)
    function shutdown() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!store_k, CustomError_4a2c4a0d());
        store_b = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
        store_l = block.timestamp;
        emit Event_c410cd96();
        return ;
    }
    
    /// @custom:selector    0x0704f0b5
    /// @custom:signature   Unresolved_0704f0b5(uint256 arg0, uint32 arg1, address arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_0704f0b5(uint256 arg0, uint32 arg1, address arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0160);
        require(0xc0 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(!(arg6 - arg6));
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(arg9 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg9] <= 0xffffffffffffffff);
        require(arg10 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg10] <= 0xffffffffffffffff);
        require(store_k, CustomError_3b8c92b0());
        if (store_l <= store_l + 0x015180) {
            require(block.timestamp < store_l + 0x015180, CustomError_3b8c92b0());
            require(store_c, CustomError_aeba968e());
            require(store_m != 0x02, CustomError_3ee5aeb5());
            store_m = 0x02;
            require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
            if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
                uint256 var_c = var_c + 0xc0;
                require(!(arg1 - arg1));
                require(!(arg2 - arg2));
                require(!(arg4 - arg4));
                require(!(arg5 - arg5));
                if (msg.data[0x04 + arg8] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg8]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg8]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    require(0x04 + arg8 + 0x20 + msg.data[0x04 + arg8] > msg.data.length);
                }
            }
        }
    }
    
    /// @custom:selector    0x0e97bdd5
    /// @custom:signature   Unresolved_0e97bdd5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0e97bdd5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
        require(0x80 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(!(arg4 - arg4));
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(store_m != 0x02, CustomError_3ee5aeb5());
        store_m = 0x02;
        require(!store_k, CustomError_3b8c92b0());
        require(store_c, CustomError_aeba968e());
        require(!(arg0 - address(arg0)));
        if (0x05 > storage_map_d[address(arg0)].field_0) {
            require(storage_map_d[address(arg0)].field_0 == 0x02, CustomError_f60049db());
            if (!(var_d + 0x40 > 0xffffffffffffffff | var_d + 0x40 < var_d)) {
                uint256 var_d = var_d + 0x40;
                require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                require(!(arg0 - address(arg0)));
                address var_h = var_v;
                uint256 var_r = msg.data[0x04 + arg5];
                (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_30f28b7a{ value: 0 }(var_h); // call
                require(success);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    if (storage_map_f[address(arg0)].field_0 >= 0x12 && normalizedBalanceOf[address(arg0)] <= normalizedBalanceOf[address(arg0)] + arg1) {
                        normalizedBalanceOf[var_v] += arg1;
                        emit AssetDeposited(var_v, arg4, arg1);
                        if (store_n != type(uint256).max) {
                            store_n += 0x01;
                            if (!(var_d + 0xa0 > 0xffffffffffffffff | var_d + 0xa0 < var_d)) {
                                uint256 var_d = var_d + 0xa0;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1c950fc2
    /// @custom:signature   Unresolved_1c950fc2(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_1c950fc2(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0100);
        require(0x80 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(!(arg4 - arg4));
        require(arg5 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg5] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg5]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg5]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg5];
            require(arg7 <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
            require(store_m != 0x02, CustomError_3ee5aeb5());
            store_m = 0x02;
            require(!store_k, CustomError_3b8c92b0());
            require(store_c, CustomError_aeba968e());
            require(!(arg0 - address(arg0)));
            if (0x05 > storage_map_d[address(arg0)].field_0) {
                require(storage_map_d[address(arg0)].field_0 == 0x02, CustomError_f60049db());
                if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
                    uint256 var_c = var_c + 0x80;
                    if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                        uint256 var_c = var_c + 0x40;
                        if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                            uint256 var_c = var_c + 0xa0;
                            require(address(0x22d473030f116ddee9f6b43ac78ba3).code.length);
                            require(!(arg0 - address(arg0)));
                            address var_t = address(arg0);
                            uint256 var_ag = msg.data[0x04 + arg7];
                            (bool success, bytes memory ret0) = address(0x22d473030f116ddee9f6b43ac78ba3).Unresolved_137c29fe{ value: 0 }(var_t); // call
                            require(success);
                            if (storage_map_f[address(arg0)].field_0 >= 0x12 && normalizedBalanceOf[address(arg0)] <= normalizedBalanceOf[address(arg0)] + arg1) {
                                normalizedBalanceOf[var_t] += arg1;
                                emit AssetDeposited(var_t, arg4, arg1);
                                if (store_n != type(uint256).max) {
                                    store_n += 0x01;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x253481bd
    /// @custom:signature   Unresolved_253481bd(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_253481bd(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_o = store_o & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        return ;
    }
    
    /// @custom:selector    0x30d1a5fb
    /// @custom:signature   Unresolved_30d1a5fb() public view returns (address)
    function Unresolved_30d1a5fb() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_p;
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   Unresolved_47e7ef24(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e7ef24(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(store_m != 0x02, CustomError_3ee5aeb5());
        store_m = 0x02;
        require(!store_k, CustomError_3b8c92b0());
        require(store_c, CustomError_aeba968e());
        if (!(var_b + 0x20 > 0xffffffffffffffff | var_b + 0x20 < var_b)) {
            uint256 var_b = var_b + 0x20;
            if (0x05 > storage_map_d[arg0].field_0) {
                require(storage_map_d[arg0].field_0 == 0x02, CustomError_f60049db());
                if (arg0 - 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                    if (!(var_b + 0xa0 > 0xffffffffffffffff | var_b + 0xa0 < var_b)) {
                        uint256 var_b = var_b + 0xa0;
                        (bool success, bytes memory ret0) = address(0x23b872dd00000000000000000000000000000000000000000000000000000000).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(arg0.code.length, CustomError_5274afe7());
                    }
                } else {
                    require(msg.value >= arg1, CustomError_eda517d9());
                    if (msg.value - arg1 <= msg.value && (storage_map_f[arg0].field_0 >= 0x12 && normalizedBalanceOf[arg0] <= normalizedBalanceOf[arg0] + arg1)) {
                        normalizedBalanceOf[0x23b872dd00000000000000000000000000000000000000000000000000000000] += arg1;
                        emit AssetDeposited(0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender, arg1);
                        if (store_n != type(uint256).max) {
                            store_n += 0x01;
                            if (!(var_b + 0xa0 > 0xffffffffffffffff | var_b + 0xa0 < var_b)) {
                                uint256 var_b = var_b + 0xa0;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4e54ef6f
    /// @custom:signature   Unresolved_4e54ef6f(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4e54ef6f(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_edc0e80e());
        storage_map_q[arg0] = storage_map_q[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_501d89b7(arg0);
        return ;
    }
    
    /// @custom:selector    0x56d5d475
    /// @custom:signature   Unresolved_56d5d475(uint32 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_56d5d475(uint32 arg0, address arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(store_c, CustomError_aeba968e());
        if (store_k) {
            require(store_l > store_l + 0x015180, CustomError_3b8c92b0());
        } else {
            require(!store_k, CustomError_3b8c92b0());
            require(store_m != 0x02, CustomError_3ee5aeb5());
            store_m = 0x02;
            require(!(0x414950 - arg0), CustomError_0b301b90());
            require(!(msg.sender - store_p), CustomError_db4efe9b());
            require(arg1 <= 0xffffffffffffffffffffffffffffffffffffffff, "TypeCasts: bytes32ToAddress overflow");
            require(storage_map_q[arg1].field_0, CustomError_2e1e86ff());
            if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_i)) {
                uint256 var_i = var_i + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + 0x08c379a000000000000000000000000000000000000000000000000000000000) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_c = msg.data[0x04 + arg2];
                require(!storage_map_r[keccak256(memory[var_i + 0x20:var_i + 0x20 + var_l])].field_0, CustomError_3b1bc33e());
                var_a = keccak256(memory[var_i + 0x20:var_i + 0x20 + var_l]);
                storage_map_r[var_a] = storage_map_r[var_a] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] - (0x04 + arg2 + 0x20) >= 0xa0);
                if (!(var_i + 0xa0 > 0xffffffffffffffff | var_i + 0xa0 < var_i)) {
                    require(msg.data[0x04 + arg2 + 0x20] - address(msg.data[0x04 + arg2 + 0x20]));
                }
            }
        }
    }
    
    /// @custom:selector    0x64121a05
    /// @custom:signature   Unresolved_64121a05(address arg0, bool arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_64121a05(address arg0, bool arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - uint8(arg1)));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_c, CustomError_aeba968e());
        require(arg0, CustomError_357fa2c5());
        require(uint8(arg1) <= 0x12, CustomError_e4182e12());
        storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        storage_map_f[arg0] = storage_map_f[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | uint8(arg1);
        emit AssetWhitelisted(arg0);
        return ;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        if (storage_map_f[arg0].field_0 < 0x12) {
            if (0x12 - storage_map_f[arg0].field_0.field_0 <= 0xff && (uint8(0x12 - storage_map_f[arg0].field_0.field_0) <= 0x4d && 0x0a ** uint8(0x12 - storage_map_f[arg0].field_0.field_0))) {
                return storage_map_f[0x4e487b7100000000000000000000000000000000000000000000000000000000] / 0x0a ** uint8(0x12 - storage_map_f[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0.field_0);
            }
        } else {
            var_d = storage_map_f[0x4e487b7100000000000000000000000000000000000000000000000000000000];
            return var_d;
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_s = store_s & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        return ;
    }
    
    /// @custom:selector    0x7ed1e19f
    /// @custom:signature   Unresolved_7ed1e19f(address arg0, address arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7ed1e19f(address arg0, address arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        if (!(var_a + 0xa0 > 0xffffffffffffffff | var_a + 0xa0 < var_a)) {
            uint256 var_a = var_a + 0xa0;
            if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_h) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_h = msg.data[0x04 + arg3];
                uint256 var_i = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + var_h];
            }
        }
    }
    
    /// @custom:selector    0x8455c439
    /// @custom:signature   Unresolved_8455c439(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8455c439(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_u = store_u & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        return ;
    }
    
    /// @custom:selector    0x891d4a76
    /// @custom:signature   Unresolved_891d4a76(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_891d4a76(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_c, CustomError_aeba968e());
        if (0x05 > storage_map_d[arg0].field_0) {
            require(!(storage_map_d[arg0].field_0 - 0x03), CustomError_a7c81fd9());
            storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x04;
            storage_map_e[arg0] = block.timestamp;
            emit Event_c0751c4d(arg0);
            return ;
        }
    }
    
    /// @custom:selector    0x92a52985
    /// @custom:signature   Unresolved_92a52985(address arg0, bool arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_92a52985(address arg0, bool arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - uint8(arg1)));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_c, CustomError_aeba968e());
        require(arg0, CustomError_357fa2c5());
        require(uint8(arg1) <= 0x12, CustomError_e4182e12());
        storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x02;
        storage_map_f[arg0] = storage_map_f[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | uint8(arg1);
        emit AssetEnabled(arg0);
        return ;
    }
    
    /// @custom:selector    0xcb55adb6
    /// @custom:signature   Unresolved_cb55adb6(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cb55adb6(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_c, CustomError_aeba968e());
        require(arg0, CustomError_357fa2c5());
        if (0x05 > storage_map_d[arg0].field_0) {
            require(!storage_map_d[arg0].field_0, CustomError_0355ab99());
            (bool success, bytes memory ret0) = address(0x0355ab9900000000000000000000000000000000000000000000000000000000).Unresolved_313ce567(var_e); // staticcall
            require(success);
            if (success) {
                if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                    uint256 var_f = var_f + 0x20;
                    require(var_f + 0x20 - var_f >= 0x20);
                    require(var_g - uint8(var_g));
                }
            } else {
                require(0 <= 0x12, CustomError_e4182e12());
                storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                storage_map_f[arg0] = storage_map_f[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                emit AssetWhitelisted(arg0);
                return ;
            }
        }
    }
    
    /// @custom:selector    0xcc090b38
    /// @custom:signature   Unresolved_cc090b38(uint256 arg0, uint32 arg1, address arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_cc090b38(uint256 arg0, uint32 arg1, address arg2, uint256 arg3, address arg4, address arg5, address arg6, uint256 arg7, uint256 arg8) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0120);
        require(0xc0 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(!(arg6 - arg6));
        require(arg7 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        if (store_k) {
            require(store_l > store_l + 0x015180, CustomError_3b8c92b0());
        } else {
            require(!store_k, CustomError_3b8c92b0());
            require(store_c, CustomError_aeba968e());
            require(store_m != 0x02, CustomError_3ee5aeb5());
            store_m = 0x02;
            require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xc0);
            if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
                require(!(arg1 - arg1));
                require(!(arg2 - arg2));
                require(!(arg4 - arg4));
                require(!(arg5 - arg5));
            }
        }
    }
    
    /// @custom:selector    0xd2f323fa
    /// @custom:signature   Unresolved_d2f323fa(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d2f323fa(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_w = store_w & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        return ;
    }
    
    /// @custom:selector    0xd308b7bc
    /// @custom:signature   Unresolved_d308b7bc(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d308b7bc(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_x = store_x & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        return ;
    }
    
    /// @custom:selector    0xd3b02dc0
    /// @custom:signature   Unresolved_d3b02dc0(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d3b02dc0(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        storage_map_q[arg0] = storage_map_q[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_56f40533(arg0);
        return ;
    }
    
    /// @custom:selector    0xd8ff8980
    /// @custom:signature   Unresolved_d8ff8980(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d8ff8980(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_c, CustomError_aeba968e());
        require(arg0, CustomError_357fa2c5());
        if (0x05 > storage_map_d[arg0].field_0) {
            require(!storage_map_d[arg0].field_0, CustomError_0355ab99());
            (bool success, bytes memory ret0) = address(0x0355ab9900000000000000000000000000000000000000000000000000000000).Unresolved_313ce567(var_e); // staticcall
            require(success);
            if (success) {
                if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                    uint256 var_f = var_f + 0x20;
                    require(var_f + 0x20 - var_f >= 0x20);
                    require(var_g - uint8(var_g));
                }
            } else {
                require(0 <= 0x12, CustomError_e4182e12());
                storage_map_d[arg0] = storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x02;
                storage_map_f[arg0] = storage_map_f[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                emit AssetEnabled(arg0);
                return ;
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_s = store_s & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        return ;
    }
    
    /// @custom:selector    0xf3125a1f
    /// @custom:signature   Unresolved_f3125a1f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f3125a1f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg2];
            uint256 var_e = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + var_d];
            require(store_m != 0x02, CustomError_3ee5aeb5());
            store_m = 0x02;
            require(!store_k, CustomError_3b8c92b0());
            require(store_c, CustomError_aeba968e());
            if (0x05 > storage_map_d[arg0].field_0) {
                require(storage_map_d[arg0].field_0 == 0x02, CustomError_f60049db());
                if (arg0 - 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                    if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                        uint256 var_c = var_c + 0xa0;
                        (bool success, bytes memory ret0) = address(0x23b872dd00000000000000000000000000000000000000000000000000000000).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
                        require(success);
                        require(!ret0.length, CustomError_5274afe7());
                        require(arg0.code.length, CustomError_5274afe7());
                    }
                } else {
                    require(msg.value >= arg1, CustomError_eda517d9());
                    if (msg.value - arg1 <= msg.value && (storage_map_f[arg0].field_0 >= 0x12 && normalizedBalanceOf[arg0] <= normalizedBalanceOf[arg0] + arg1)) {
                        normalizedBalanceOf[0x23b872dd00000000000000000000000000000000000000000000000000000000] += arg1;
                        emit AssetDeposited(0x23b872dd00000000000000000000000000000000000000000000000000000000, msg.sender, arg1);
                        if (store_n != type(uint256).max) {
                            store_n += 0x01;
                            if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                                uint256 var_c = var_c + 0xa0;
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb3508011
    /// @custom:signature   withdrawDust(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function withdrawDust(address arg0, address arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(store_m != 0x02, CustomError_3ee5aeb5());
        store_m = 0x02;
        require(store_c, CustomError_aeba968e());
        if (store_k) {
            require(store_l > store_l + 0x015180, CustomError_3b8c92b0());
        } else {
            require(!store_k, CustomError_3b8c92b0());
            require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
            if (storage_map_f[arg0].field_0 >= 0x12) {
                if (storage_map_f[arg0]) {
                    if (storage_map_f[arg0].field_0 >= 0x12 && dustOf[arg0] - dustOf[arg0] <= dustOf[arg0]) {
                        dustOf[0x4e487b7100000000000000000000000000000000000000000000000000000000] -= dustOf[0x4e487b7100000000000000000000000000000000000000000000000000000000];
                        payable(address(arg1)).transfer(dustOf[0x4e487b7100000000000000000000000000000000000000000000000000000000]);
                        if (!ret0.length) {
                            require(success, CustomError_5020e567());
                            store_m = 0x01;
                            return ;
                        }
                    }
                } else {
                    store_m = 0x01;
                    return ;
                }
            }
        }
    }
}