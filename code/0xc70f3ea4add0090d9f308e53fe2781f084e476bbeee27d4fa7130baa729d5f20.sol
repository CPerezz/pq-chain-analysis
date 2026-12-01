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
    uint256 public constant unresolved_6b36abf3 = 110090435110000180105414119049483082532907134107492784778028212989205113158144;
    
    bytes32 store_n; // storage slot: 0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a0a
    address store_a; // storage slot: var_a
    address store_c; // storage slot: store_b
    address store_k; // storage slot: var_a
    address store_p; // storage slot: arg1
    address store_q; // storage slot: var_d
    bytes32 store_b; // storage slot: var_a
    bytes32 store_i; // storage slot: store_b
    bytes32 store_m; // storage slot: arg1
    bytes32 store_o; // storage slot: msg.data[0x04 + arg1 + 0x20]
    bytes32 store_r; // storage slot: var_d
    uint8 store_d; // storage slot: var_a
    uint8 store_j; // storage slot: var_a
    
    mapping(bytes32 => uint8) storage_map_f; // storage slot: 0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a02
    mapping(bytes32 => mapping(bytes32 => address)) storage_map_h; // storage slot: 0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a09
    mapping(bytes32 => uint8) storage_map_g; // storage slot: 0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a0e
    mapping(address => uint8) storage_map_l; // storage slot: 0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a12
    mapping(address => uint8) storage_map_e; // storage slot: 0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a15
    
    error CustomError_00000000();
    event Event_7e644d79();
    event Event_bc7cd75a();
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public payable returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public payable returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) - arg0));
        (bool success, bytes memory ret0) = address(store_a).Unresolved_01ffc9a7(arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(!(var_f - var_f));
                return var_f;
            }
        } else {
            return false;
        }
    }
    
    /// @custom:selector    0x03f34385
    /// @custom:signature   Unresolved_03f34385(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint256 arg6, address arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_03f34385(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint256 arg6, address arg7) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(arg3 - arg3));
        require(!(arg4 - arg4));
        require(!((arg5 & 0xffffffff00000000000000000000000000000000000000000000000000000000) - arg5));
        require(0x03 > arg6);
        require(!(arg7 - arg7));
        require(arg0 != 0xa113d86805a4be07c25b7718cc9c182fa41ab331);
        if (store_a) {
            require(msg.sender == store_a);
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            store_b = 0xff000000000000000000000000000000000000000000 & !arg3 << 0xa8 | 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff0000000000000000000000000000000000000000 & !arg3 << 0xa0 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff00000000000000000000000000000000000000000000 & arg4 << 0xb0 | 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xffffffff0000000000000000000000000000000000000000000000 & arg5 >> 0x28 | 0xffffffffff00000000ffffffffffffffffffffffffffffffffffffffffffffff & store_b;
            if (!(0xa113d86805a4be07c25b7718cc9c182fa41ab331 - store_a)) {
                uint256 var_a = var_a;
                store_b = var_a;
            }
        } else {
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
            if (block.timestamp <= block.timestamp + 0x3c) {
                store_b = block.timestamp + 0x3c;
            }
        }
    }
    
    /// @custom:selector    0x04964aeb
    /// @custom:signature   Unresolved_04964aeb(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_04964aeb(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!(arg4 - uint8(arg4)));
        require(address(this) != arg0);
        require(arg0.code.length, CustomError_e673afa3());
        require(arg1.code.length, CustomError_0ef18e0d());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_08ea90f3{ gas: 0x7530 }(var_d, var_e); // staticcall
        require(ret0.length, CustomError_622c7bf2());
    }
    
    /// @custom:selector    0x05361a43
    /// @custom:signature   Unresolved_05361a43(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint32 arg6, uint256 arg7, address arg8) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint32", "bytes4", "int32"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_05361a43(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint32 arg6, uint256 arg7, address arg8) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(arg3 - arg3));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(!(arg5 - arg5));
        require(!((arg6 & 0xffffffff00000000000000000000000000000000000000000000000000000000) - arg6));
        require(0x03 > arg7);
        require(!(arg8 - arg8));
        require(arg0 != 0xa113d86805a4be07c25b7718cc9c182fa41ab331);
        if (store_a) {
            require(msg.sender == store_a);
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            store_b = 0xff000000000000000000000000000000000000000000 & !arg3 << 0xa8 | 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff0000000000000000000000000000000000000000 & !arg3 << 0xa0 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff00000000000000000000000000000000000000000000 & arg5 << 0xb0 | 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xffffffff0000000000000000000000000000000000000000000000 & arg6 >> 0x28 | 0xffffffffff00000000ffffffffffffffffffffffffffffffffffffffffffffff & store_b;
            if (!(0xa113d86805a4be07c25b7718cc9c182fa41ab331 - store_a)) {
                uint256 var_a = var_a;
                store_b = var_a;
            }
        } else {
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
            if (block.timestamp <= block.timestamp + 0x3c) {
                store_b = block.timestamp + 0x3c;
            }
        }
    }
    
    /// @custom:selector    0x0900f010
    /// @custom:signature   Unresolved_0900f010(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0900f010(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender && store_d && block.timestamp <= store_b) {
            require(storage_map_e[msg.sender].field_0);
            if (msg.sender != tx.origin) {
                if (msg.sender == tx.origin) {
                    if (!((msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - (0xffffffff00000000000000000000000000000000000000000000000000000000 & address(this) << 0x60))) {
                        require(msg.data.length > msg.data.length);
                    }
                } else {
                    if (store_b >= 0x05) {
                        require(store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                        require(msg.sender != store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                        if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0) {
                            require(storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 != 0x01);
                            if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && (storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && 0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) == 0x3659cfe600000000000000000000000000000000000000000000000000000000 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) != 0x3659cfe600000000000000000000000000000000000000000000000000000000 && (storage_map_g[0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0])].field_0 && (storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0 && msg.data.length <= 0xffffffffffffffff)) && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j))))) {
                                uint256 var_j = var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(msg.data.length <= msg.data.length);
                                (bool success, bytes memory ret0) = address(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0).Unresolved_(memory[var_j + 0x20:var_j + 0x20 + var_l]); // delegatecall
                                if (!ret0.length) {
                                    require(success);
                                    if (!var_m) {
                                        require(!storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                    } else {
                                        require(var_m);
                                        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                        store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                    }
                                } else {
                                    if (ret0.length <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                        require(success);
                                        require(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                        store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x108ed7ac
    /// @custom:signature   Unresolved_108ed7ac(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_108ed7ac(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                if (0 < msg.data[0x04 + arg1]) {
                    require((msg.data[0x04 + arg1 + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - msg.data[0x04 + arg1 + 0x20]);
                } else {
                    if (0 < msg.data[0x04 + arg2]) {
                        require(msg.data[0x04 + arg2 + 0x20] - msg.data[0x04 + arg2 + 0x20]);
                    } else {
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_108ed7ac{ value: 0 }(arg0); // call
                        require(success);
                        if (success && !(var_g > 0xffffffffffffffff | var_g < var_g)) {
                            var_g = var_g;
                            require(var_g - var_g >= 0);
                        }
                    }
                }
            } else {
                require(msg.data[0x04 + arg1] == msg.data[0x04 + arg2]);
                if (0 >= msg.data[0x04 + arg1] && !store_j) {
                    store_b = store_b & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x13382276
    /// @custom:signature   Unresolved_13382276(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint32 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint32", "bytes4", "int32"]
    function Unresolved_13382276(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint32 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(arg3 - arg3));
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg4] << 0x05) + (0x04 + arg4) + 0x20 <= msg.data.length);
        require(!(arg5 - arg5));
        require(!((arg6 & 0xffffffff00000000000000000000000000000000000000000000000000000000) - arg6));
        require(arg0 != 0xa113d86805a4be07c25b7718cc9c182fa41ab331);
        if (store_a) {
            require(msg.sender == store_a);
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            store_b = 0xff000000000000000000000000000000000000000000 & !arg3 << 0xa8 | 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff0000000000000000000000000000000000000000 & !arg3 << 0xa0 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff00000000000000000000000000000000000000000000 & arg5 << 0xb0 | 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xffffffff0000000000000000000000000000000000000000000000 & arg6 >> 0x28 | 0xffffffffff00000000ffffffffffffffffffffffffffffffffffffffffffffff & store_b;
            if (!(0xa113d86805a4be07c25b7718cc9c182fa41ab331 - store_a)) {
                uint256 var_a = var_a;
                store_b = var_a;
            }
        } else {
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
            if (block.timestamp <= block.timestamp + 0x3c) {
                store_b = block.timestamp + 0x3c;
            }
        }
    }
    
    /// @custom:selector    0x1c0f5759
    /// @custom:signature   Unresolved_1c0f5759(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_1c0f5759(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_1c0f5759{ value: 0 }(arg0); // call
                require(success);
                if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
                    var_f = var_f;
                    require(var_f - var_f >= 0);
                }
            } else {
                store_b = 0xff0000000000000000000000000000000000000000 & arg1 << 0xa0 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
                store_b = 0xff000000000000000000000000000000000000000000 & arg2 << 0xa8 | 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff & store_b;
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x1d565416
    /// @custom:signature   Unresolved_1d565416(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1d565416(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            require(arg0);
            if (arg0 == store_k) {
                emit Event_bc7cd75a(arg0);
                store_b = 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff & store_b;
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x3267593f
    /// @custom:signature   Unresolved_3267593f(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3267593f(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!store_b);
        store_b = 0x01;
        require(storage_map_l[tx.origin].field_0);
        require(address(this) != arg0);
        require(arg0.code.length, CustomError_e673afa3());
        require(arg1.code.length, CustomError_0ef18e0d());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_08ea90f3{ gas: 0x7530 }(var_e, var_f); // staticcall
        revert CustomError_622c7bf2();
    }
    
    /// @custom:selector    0x3659cfe6
    /// @custom:signature   Unresolved_3659cfe6(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3659cfe6(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender && store_d && block.timestamp <= store_b) {
            require(storage_map_e[msg.sender].field_0);
            if (msg.sender != tx.origin) {
                if (msg.sender == tx.origin) {
                    if (!((msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - (0xffffffff00000000000000000000000000000000000000000000000000000000 & address(this) << 0x60))) {
                        require(msg.data.length > msg.data.length);
                    }
                } else {
                    if (store_b >= 0x05) {
                        require(store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                        require(msg.sender != store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                        if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0) {
                            require(storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 != 0x01);
                            if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && (storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && 0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) != 0x3659cfe600000000000000000000000000000000000000000000000000000000 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) != 0x4f1ef28600000000000000000000000000000000000000000000000000000000 && (storage_map_g[0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0])].field_0 && (storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0 && msg.data.length <= 0xffffffffffffffff))) && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)))) {
                                uint256 var_j = var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(msg.data.length <= msg.data.length);
                                (bool success, bytes memory ret0) = address(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0).Unresolved_(memory[var_j + 0x20:var_j + 0x20 + var_l]); // delegatecall
                                if (!ret0.length) {
                                    require(success);
                                    if (!var_m) {
                                        require(!storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                    } else {
                                        require(var_m);
                                        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                        store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                    }
                                } else {
                                    if (ret0.length <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                        require(success);
                                        require(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                        store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3b11ad99
    /// @custom:signature   Unresolved_3b11ad99(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_3b11ad99(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(0x03 > arg2);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                if (0 < msg.data[0x04 + arg1]) {
                    require((msg.data[0x04 + arg1 + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - msg.data[0x04 + arg1 + 0x20]);
                } else {
                    if (0x03 > arg2) {
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_3b11ad99{ value: 0 }(arg0); // call
                        require(success);
                        if (success && !(var_h > 0xffffffffffffffff | var_h < var_h)) {
                            var_h = var_h;
                            require(var_h - var_h >= 0);
                        }
                    }
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x3e923b8c
    /// @custom:signature   Unresolved_3e923b8c(address arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3e923b8c(address arg0, uint256 arg1) public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (0 < msg.data[0x04 + arg1]) {
                require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 > msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
            } else {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_3e923b8c{ value: 0 }(arg0); // call
                require(success);
                if (success) {
                    if (!(var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                        uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_g + ret0.length - var_g >= 0x20);
                        require(var_i <= 0xffffffffffffffff);
                        require(var_g + var_i + 0x1f < var_g + ret0.length);
                        if (var_j <= 0xffffffffffffffff && !(var_g + (0x20 + (var_j << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (var_j << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                            uint256 var_g = var_g + (0x20 + (var_j << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_g + var_i + (var_j << 0x05) + 0x20 <= var_g + ret0.length);
                            require(var_l <= 0xffffffffffffffff);
                            require(var_g + var_i + var_l + 0x20 + 0x1f < var_g + ret0.length);
                            if (var_m <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_m) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_m) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                                uint256 var_g = var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_m) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(var_g + var_i + var_l + 0x20 + var_m + 0x20 > var_g + ret0.length);
                            }
                        }
                    }
                } else {
                    if (0 >= 0x4e487b7100000000000000000000000000000000000000000000000000000000) {
                        return abi.encodePacked(0x20, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
                    }
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x42294bb0
    /// @custom:signature   Unresolved_42294bb0(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_42294bb0(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_42294bb0{ value: 0 }(arg0); // call
                require(success);
                if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
                    var_f = var_f;
                    require(var_f - var_f >= 0);
                }
            } else {
                store_m = arg2;
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x4348352c
    /// @custom:signature   Unresolved_4348352c(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_4348352c(address arg0, uint256 arg1, bool arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(!(arg2 - uint8(arg2)));
        require(arg0 != address(this));
    }
    
    /// @custom:selector    0x4e325f3c
    /// @custom:signature   Unresolved_4e325f3c(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_4e325f3c(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!(arg4 - arg4));
        require(!store_b);
        store_b = 0x01;
        require(storage_map_l[tx.origin].field_0);
        require(address(this) != arg0);
        require(arg0.code.length, CustomError_e673afa3());
        require(arg1.code.length, CustomError_0ef18e0d());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_08ea90f3{ gas: 0x7530 }(var_e, var_f); // staticcall
        revert CustomError_622c7bf2();
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.sender && store_d && block.timestamp <= store_b) {
            require(storage_map_e[msg.sender].field_0);
            if (msg.sender != tx.origin) {
                if (msg.sender == tx.origin) {
                    if (!((msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - (0xffffffff00000000000000000000000000000000000000000000000000000000 & address(this) << 0x60))) {
                        require(msg.data.length > msg.data.length);
                    }
                } else {
                    if (store_b >= 0x05) {
                        require(store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                        require(msg.sender != store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                        if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0) {
                            require(storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 != 0x01);
                            if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && (storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && 0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) == 0x3659cfe600000000000000000000000000000000000000000000000000000000 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) != 0x3659cfe600000000000000000000000000000000000000000000000000000000 && (storage_map_g[0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0])].field_0 && (storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0 && msg.data.length <= 0xffffffffffffffff)) && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j))))) {
                                uint256 var_j = var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(msg.data.length <= msg.data.length);
                                (bool success, bytes memory ret0) = address(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0).Unresolved_(memory[var_j + 0x20:var_j + 0x20 + var_l]); // delegatecall
                                if (!ret0.length) {
                                    require(success);
                                    if (!var_m) {
                                        require(!storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                    } else {
                                        require(var_m);
                                        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                        store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                    }
                                } else {
                                    if (ret0.length <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                        require(success);
                                        require(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                        store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x58ee48cf
    /// @custom:signature   Unresolved_58ee48cf(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_58ee48cf(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                if (0 < msg.data[0x04 + arg1]) {
                    require((msg.data[0x04 + arg1 + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - msg.data[0x04 + arg1 + 0x20]);
                } else {
                    if (0 < msg.data[0x04 + arg2]) {
                        require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]);
                    } else {
                        if (0 < msg.data[0x04 + arg3]) {
                            require(msg.data[0x04 + arg3 + 0x20] - msg.data[0x04 + arg3 + 0x20]);
                        } else {
                            (bool success, bytes memory ret0) = address(arg0).Unresolved_58ee48cf{ value: 0 }(arg0); // call
                            require(success);
                            if (success && !(var_g > 0xffffffffffffffff | var_g < var_g)) {
                                var_g = var_g;
                                require(var_g - var_g >= 0);
                            }
                        }
                    }
                }
            } else {
                require(msg.data[0x04 + arg1] == msg.data[0x04 + arg2]);
                if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg3]) {
                    require(msg.data[0x04 + arg3 + 0x20] - msg.data[0x04 + arg3 + 0x20]);
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x5c60da1b
    /// @custom:signature   Unresolved_5c60da1b(uint32 arg0) public payable returns (address)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_5c60da1b(uint32 arg0) public payable returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (msg.sender) {
            if (msg.sender != store_a) {
                if (store_d && block.timestamp <= store_b) {
                    require(storage_map_e[msg.sender].field_0);
                    if (msg.sender != tx.origin) {
                        if (msg.sender == tx.origin) {
                            if (!((msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - (0xffffffff00000000000000000000000000000000000000000000000000000000 & address(this) << 0x60))) {
                                require(msg.data.length > msg.data.length);
                            }
                        } else {
                            if (store_b >= 0x05) {
                                require(store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                                require(msg.sender != store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                                if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0) {
                                    require(storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 != 0x01);
                                    if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && (storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && 0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) != 0x3659cfe600000000000000000000000000000000000000000000000000000000 && (storage_map_g[0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0])].field_0 && (storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0 && msg.data.length <= 0xffffffffffffffff)) && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)))) {
                                        uint256 var_j = var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(msg.data.length <= msg.data.length);
                                        (bool success, bytes memory ret0) = address(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0).Unresolved_(memory[var_j + 0x20:var_j + 0x20 + var_l]); // delegatecall
                                        if (!ret0.length) {
                                            require(success);
                                            if (!var_m) {
                                                require(!storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                            } else {
                                                require(var_m);
                                                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                                store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                            }
                                        } else {
                                            if (ret0.length <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                                require(success);
                                                require(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                                store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                return store_a;
            }
        } else {
            return store_a;
        }
    }
    
    /// @custom:selector    0x5edc1662
    /// @custom:signature   Unresolved_5edc1662(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5edc1662(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(address(this) - 0xa113d86805a4be07c25b7718cc9c182fa41ab331));
        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
    }
    
    /// @custom:selector    0x63118a51
    /// @custom:signature   Unresolved_63118a51() public view returns (address)
    function Unresolved_63118a51() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x63c22a3b
    /// @custom:signature   Unresolved_63c22a3b(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_63c22a3b(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                if (0 < msg.data[0x04 + arg2]) {
                    require(address(msg.data[0x04 + arg2 + 0x20]) - msg.data[0x04 + arg2 + 0x20]);
                } else {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_63c22a3b{ value: 0 }(arg0); // call
                    require(success);
                    if (success && !(var_h > 0xffffffffffffffff | var_h < var_h)) {
                        var_h = var_h;
                        require(var_h - var_h >= 0);
                    }
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x753d02bd
    /// @custom:signature   Unresolved_753d02bd(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_753d02bd(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 + 0xffffffffffffffffffffffff949db9237bec27ffb35e631a946d73736588ed33 && store_c == arg0) {
                store_i = 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x8078438b
    /// @custom:signature   Unresolved_8078438b(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8078438b(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                require(msg.data[0x04 + arg1] > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            } else {
                require(msg.data[0x04 + arg1] == msg.data[0x04 + arg2]);
                if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg2]) {
                    require(msg.data[0x04 + arg2 + 0x20] != store_o);
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x8550c6ad
    /// @custom:signature   Unresolved_8550c6ad(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8550c6ad(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_8550c6ad{ value: msg.value }(arg0); // call
                require(success);
                if (success) {
                    if (!(var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                        uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_g + ret0.length - var_g >= 0x20);
                        require(var_k <= 0xffffffffffffffff);
                        require(var_g + var_k + 0x1f < var_g + ret0.length);
                        if (var_l <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_l) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_l) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                            uint256 var_g = var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_l) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_g + var_k + var_l + 0x20 > var_g + ret0.length);
                        }
                    }
                } else {
                    return abi.encodePacked(0x20, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
                }
            } else {
                if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                    uint256 var_b = msg.data[0x04 + arg2];
                    require(address(this).balance >= msg.value, CustomError_cf479181());
                    payable(address(arg1)).transfer(msg.value);
                    require(!success, CustomError_9996b315());
                    require(var_q, CustomError_d6bda275());
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x8c84497d
    /// @custom:signature   Unresolved_8c84497d(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8c84497d(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                if (0 < msg.data[0x04 + arg1]) {
                    require(address(msg.data[0x04 + arg1 + 0x20]) - msg.data[0x04 + arg1 + 0x20]);
                } else {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_8c84497d{ value: 0 }(arg0); // call
                    require(success);
                    if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
                        var_f = var_f;
                        require(var_f - var_f >= 0);
                    }
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0x8f283970
    /// @custom:signature   Unresolved_8f283970(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8f283970(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (msg.sender) {
            if (msg.sender != store_a) {
                if (store_d && block.timestamp <= store_b) {
                    require(storage_map_e[msg.sender].field_0);
                    if (msg.sender != tx.origin) {
                        if (msg.sender == tx.origin) {
                            if (!((msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - (0xffffffff00000000000000000000000000000000000000000000000000000000 & address(this) << 0x60))) {
                                require(msg.data.length > msg.data.length);
                            }
                        } else {
                            if (store_b >= 0x05) {
                                require(store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                                require(msg.sender != store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                                if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0) {
                                    require(storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 != 0x01);
                                    if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && (storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && 0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) != 0x3659cfe600000000000000000000000000000000000000000000000000000000 && (storage_map_g[0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0])].field_0 && (storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0 && msg.data.length <= 0xffffffffffffffff)) && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)))) {
                                        uint256 var_j = var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(msg.data.length <= msg.data.length);
                                        (bool success, bytes memory ret0) = address(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0).Unresolved_(memory[var_j + 0x20:var_j + 0x20 + var_l]); // delegatecall
                                        if (!ret0.length) {
                                            require(success);
                                            if (!var_m) {
                                                require(!storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                            } else {
                                                require(var_m);
                                                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                                store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                            }
                                        } else {
                                            if (ret0.length <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                                require(success);
                                                require(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                                store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                emit Event_7e644d79(store_a, arg0);
                require(arg0, CustomError_62e77ba2());
                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            }
        }
    }
    
    /// @custom:selector    0x984cae21
    /// @custom:signature   Unresolved_984cae21(address arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_984cae21(address arg0, uint256 arg1) public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        if (0 < msg.data[0x04 + arg1]) {
            require((msg.data[0x04 + arg1 + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - msg.data[0x04 + arg1 + 0x20]);
        } else {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_984cae21(arg0); // staticcall
            require(success);
            if (success) {
                if (!(var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                    uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_e + ret0.length - var_e >= 0x20);
                    require(var_h <= 0xffffffffffffffff);
                    require(var_e + var_h + 0x1f < var_e + ret0.length);
                    if (var_i <= 0xffffffffffffffff && !(var_e + (0x20 + (var_i << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (var_i << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                        uint256 var_e = var_e + (0x20 + (var_i << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_e + var_h + (var_i << 0x05) + 0x20 <= var_e + ret0.length);
                        if (0x20 + (var_e + var_h) >= var_e + var_h + (var_i << 0x05) + 0x20) {
                            require(var_k - var_k);
                        }
                    }
                }
            } else {
                return abi.encodePacked(0x20, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
            }
        }
    }
    
    /// @custom:selector    0x9eb6ef66
    /// @custom:signature   Unresolved_9eb6ef66(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9eb6ef66(address arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_9eb6ef66{ value: 0 }(arg0); // call
                require(success);
            } else {
                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0xa0782a26
    /// @custom:signature   Unresolved_a0782a26(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a0782a26(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(arg2 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg2];
            require(arg2 + 0x24 + msg.data[0x04 + arg2] <= msg.data.length);
            if (msg.sender != store_a) {
                require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
                if (arg0 - address(this)) {
                    if (!arg1) {
                        require(!arg0.code.length);
                    } else {
                        require(arg0.code.length);
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_a0782a26{ value: msg.value }(arg0); // call
                        require(success);
                    }
                } else {
                    require(arg1);
                    (bool success, bytes memory ret0) = address(0x41).Unresolved_6b36abf3{ value: 0 }(arg0); // call
                    if (!success) {
                        require(success, CustomError_4c9c8ce3());
                        uint256 var_a = var_a;
                        require(!(0 - var_a), CustomError_aa1d49a4());
                        require(arg1.code.length, CustomError_4c9c8ce3());
                        uint256 var_a = var_a;
                        require(store_b != var_a);
                        store_i = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                        if (!(var_c + (var_c + 0x44 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x44 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                            uint256 var_c = var_c + (var_c + 0x44 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            (bool success, bytes memory ret0) = address(arg1).Unresolved_753d02bd(0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa); // delegatecall
                            (bool success, bytes memory ret0) = address(arg1).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_k]); // delegatecall
                            if (!ret0.length) {
                                if (success) {
                                    require(var_n, CustomError_9996b315());
                                    require(var_n, CustomError_9996b315());
                                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_6b36abf3{ value: 0 }(var_k); // call
                                    require(success);
                                } else {
                                    require(var_n, CustomError_d6bda275());
                                }
                            } else {
                                if (ret0.length <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                                    if (success) {
                                        require(arg1.code.length, CustomError_9996b315());
                                        (bool success, bytes memory ret0) = address(address(this)).Unresolved_6b36abf3{ value: 0 }(var_q); // call
                                        require(success);
                                    } else {
                                        require(var_k, CustomError_d6bda275());
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                require(msg.sender != store_a);
            }
        }
    }
    
    /// @custom:selector    0xaa4ee5a6
    /// @custom:signature   Unresolved_aa4ee5a6(address arg0, uint256 arg1, address arg2, address arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_aa4ee5a6(address arg0, uint256 arg1, address arg2, address arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                if (0 < msg.data[0x04 + arg1]) {
                    require((msg.data[0x04 + arg1 + 0x20] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - msg.data[0x04 + arg1 + 0x20]);
                } else {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_aa4ee5a6{ value: 0 }(arg0); // call
                    require(success);
                    if (success && !(var_h > 0xffffffffffffffff | var_h < var_h)) {
                        var_h = var_h;
                        require(var_h - var_h >= 0);
                    }
                }
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0xe0c30834
    /// @custom:signature   Unresolved_e0c30834(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e0c30834(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        if (msg.sender != store_a) {
            require(msg.sender == 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa);
            if (arg0 - address(this)) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_e0c30834{ value: 0 }(arg0); // call
                require(success);
                if (success && !(var_e > 0xffffffffffffffff | var_e < var_e)) {
                    var_e = var_e;
                    require(var_e - var_e >= 0);
                }
            } else {
                require(store_b < 0x05);
                require(store_p);
                store_b = arg1;
                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_p;
                store_m = 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
            }
        } else {
            require(msg.sender != store_a);
        }
    }
    
    /// @custom:selector    0xe72b1970
    /// @custom:signature   Unresolved_e72b1970(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    function Unresolved_e72b1970(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(arg3 - arg3));
        require(!(arg4 - arg4));
        require(!((arg5 & 0xffffffff00000000000000000000000000000000000000000000000000000000) - arg5));
        require(arg0 != 0xa113d86805a4be07c25b7718cc9c182fa41ab331);
        if (store_a) {
            require(msg.sender == store_a);
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            store_b = 0xff000000000000000000000000000000000000000000 & !arg3 << 0xa8 | 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff0000000000000000000000000000000000000000 & !arg3 << 0xa0 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xff00000000000000000000000000000000000000000000 & arg4 << 0xb0 | 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff & store_b;
            store_b = 0xffffffff0000000000000000000000000000000000000000000000 & arg5 >> 0x28 | 0xffffffffff00000000ffffffffffffffffffffffffffffffffffffffffffffff & store_b;
            if (!(0xa113d86805a4be07c25b7718cc9c182fa41ab331 - store_a)) {
                uint256 var_a = var_a;
                store_b = var_a;
            }
        } else {
            store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
            if (block.timestamp <= block.timestamp + 0x3c) {
                store_b = block.timestamp + 0x3c;
            }
        }
    }
    
    /// @custom:selector    0xf3314a61
    /// @custom:signature   Unresolved_f3314a61(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f3314a61(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (arg0 - address(this)) {
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_f3314a61{ value: 0 }(arg0); // call
            require(success);
            if (success && !(var_c > 0xffffffffffffffff | var_c < var_c)) {
                var_c = var_c;
                require(var_c - var_c >= 0);
            }
        } else {
            if (msg.sender) {
                require(msg.sender == store_q);
            } else {
                require(msg.sender);
            }
            store_r = store_r & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_q;
            store_r = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
        }
    }
    
    /// @custom:selector    0xf851a440
    /// @custom:signature   Unresolved_f851a440(uint32 arg0) public payable returns (address)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_f851a440(uint32 arg0) public payable returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (msg.sender) {
            if (msg.sender != store_a) {
                if (store_d && block.timestamp <= store_b) {
                    require(storage_map_e[msg.sender].field_0);
                    if (msg.sender != tx.origin) {
                        if (msg.sender == tx.origin) {
                            if (!((msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000) - (0xffffffff00000000000000000000000000000000000000000000000000000000 & address(this) << 0x60))) {
                                require(msg.data.length > msg.data.length);
                            }
                        } else {
                            if (store_b >= 0x05) {
                                require(store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                                require(msg.sender != store_a, "TransparentUpgradeableProxy: admin cannot fallback to proxy target");
                                if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0) {
                                    require(storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 != 0x01);
                                    if (0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && (storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && 0x03 > storage_map_f[0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]].field_0 && ((0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0]) != 0x3659cfe600000000000000000000000000000000000000000000000000000000 && (storage_map_g[0xffffffff00000000000000000000000000000000000000000000000000000000 & (0xffffffff00000000000000000000000000000000000000000000000000000000 & msg.data[0])].field_0 && (storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0 && msg.data.length <= 0xffffffffffffffff)) && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)))) {
                                        uint256 var_j = var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(msg.data.length <= msg.data.length);
                                        (bool success, bytes memory ret0) = address(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0).Unresolved_(memory[var_j + 0x20:var_j + 0x20 + var_l]); // delegatecall
                                        if (!ret0.length) {
                                            require(success);
                                            if (!var_m) {
                                                require(!storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                            } else {
                                                require(var_m);
                                                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                                store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                            }
                                        } else {
                                            if (ret0.length <= 0xffffffffffffffff && !(var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                                                require(success);
                                                require(storage_map_h[0xffffffff00000000000000000000000000000000000000000000000000000000 & (msg.data[0] & 0xffffffff00000000000000000000000000000000000000000000000000000000)][store_a].field_0.field_0.code.length);
                                                store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | store_c;
                                                store_i = 0xa113d86805a4be07c25b7718cc9c182fa41ab331 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                return store_a;
            }
        } else {
            return store_a;
        }
    }
}