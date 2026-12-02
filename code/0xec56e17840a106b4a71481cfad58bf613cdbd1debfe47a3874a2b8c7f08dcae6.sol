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
    bytes public constant getRoles = 0xBytes([161, 53, 93, 212, 31, 21, 169]);
    
    bytes32 store_j; // storage slot: 0x00
    uint8 store_h; // storage slot: 0x00
    bytes store_a; // storage slot: 0x01
    address public unresolved_8da5cb5b; // storage slot: 0x02
    bytes32 store_i; // storage slot: 0x02
    string public getDomainName; // storage slot: 0x03
    bytes public getDomainVersion; // storage slot: 0x04
    bytes32 store_e; // storage slot: 0x05
    address public securitySchemeAddress; // storage slot: 0x06
    address store_g; // storage slot: 0x06
    
    error CustomError_00000000();
    event Event_2efd77dd();
    event Event_8be0079c();
    event OnDeposit(address, address, uint256);
    
    /// @custom:selector    0xdb6b5246
    /// @custom:signature   depositNative() public payable
    function depositNative() public payable {
        require(store_a - 0x02, CustomError_37ed32e8());
        store_a = 0x02;
        require(securitySchemeAddress, CustomError_d311bc39());
        if (msg.sender == unresolved_8da5cb5b) {
            emit OnDeposit(0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, msg.sender, msg.value);
            store_a = 0x01;
        } else {
            (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_918ab028(msg.sender); // staticcall
            require(success);
            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_d + ret0.length - var_d >= 0x20);
            if (var_e) {
                (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_0250e65e(var_e); // staticcall
                require(success);
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_d + ret0.length - var_d >= 0x20);
                require(var_e, CustomError_1e092104());
                emit OnDeposit(0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, msg.sender, msg.value);
                store_a = 0x01;
            } else {
                (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_918ab028(msg.sender, 0); // staticcall
                revert();
            }
        }
    }
    
    /// @custom:selector    0xed24911d
    /// @custom:signature   getDomainSeparator() public view returns (uint256)
    function getDomainSeparator() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (var_e <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x04) {
                    if (0x03 == 0) {
                        (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_918ab028(msg.sender, address(this), var_n); // staticcall
                        require(success);
                        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_a + ret0.length - var_a >= 0x20);
                        if (var_o) {
                            (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_0250e65e(var_o, address(this), 0x1626ba7e00000000000000000000000000000000000000000000000000000000, address(this)); // staticcall
                            require(success);
                            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            require(var_a + ret0.length - var_a >= 0x20);
                            require(var_o, CustomError_1e092104());
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        } else {
                            (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_918ab028(0, 0, 0x1626ba7e00000000000000000000000000000000000000000000000000000000); // staticcall
                            revert();
                        }
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x46739e73
    /// @custom:signature   Unresolved_46739e73(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_46739e73(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(store_a - 0x02, CustomError_37ed32e8());
        store_a = 0x02;
        require(msg.sender == securitySchemeAddress, CustomError_e6a84642());
        emit Event_2efd77dd(0x20, msg.data[0x04 + arg0]);
        store_a = 0x01;
    }
    
    /// @custom:selector    0x47e7ef24
    /// @custom:signature   Unresolved_47e7ef24(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e7ef24(address arg0, uint256 arg1) public {
        require(true);
        require(store_a - 0x02, CustomError_37ed32e8());
        store_a = 0x02;
        require(securitySchemeAddress, CustomError_d311bc39());
        if (msg.sender == unresolved_8da5cb5b) {
            require(address(this).balance >= 0, "Address: insufficient balance for call");
            payable(address(arg0)).transfer(0);
            if (ret0.length == 0) {
                if (!success) {
                    require(var_k, "SafeERC20: low-level call failed");
                } else {
                    require(0 - var_k, "Address: call to non-contract");
                    emit OnDeposit(arg0, msg.sender, arg1);
                    store_a = 0x01;
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_918ab028(msg.sender, address(this)); // staticcall
            if (success) {
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_e + ret0.length - var_e >= 0x20) {
                    if (var_o) {
                        (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_0250e65e(var_o); // staticcall
                        if (success) {
                            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_e + ret0.length - var_e >= 0x20) {
                                require(var_o, CustomError_1e092104());
                                require(address(this).balance >= 0, "Address: insufficient balance for call");
                                payable(address(arg0)).transfer(0);
                                if (ret0.length == 0) {
                                    if (!success) {
                                        require(var_k, "SafeERC20: low-level call failed");
                                    } else {
                                        require(0 - var_k, "Address: call to non-contract");
                                        if (var_k) {
                                            require(0x80 + var_k - 0x80 >= 0x20);
                                            require(0x918ab02800000000000000000000000000000000000000000000000000000000, "SafeERC20: ERC20 operation did not succeed");
                                        }
                                        emit OnDeposit(arg0, msg.sender, arg1);
                                        store_a = 0x01;
                                    }
                                } else {
                                    if (!success) {
                                        require(var_o, "SafeERC20: low-level call failed");
                                    } else {
                                        require(arg0.code.length, "Address: call to non-contract");
                                        emit OnDeposit(arg0, msg.sender, arg1);
                                        store_a = 0x01;
                                    }
                                }
                            }
                        }
                    } else {
                        (bool success, bytes memory ret0) = address(securitySchemeAddress).Unresolved_918ab028(msg.sender, 0, msg.sender); // staticcall
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x58b8dc6c
    /// @custom:signature   Unresolved_58b8dc6c(uint256 arg0, address arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_58b8dc6c(uint256 arg0, address arg1) public payable returns (bytes memory) {
        if (arg0 <= 0xffffffffffffffff && msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            require(store_g, CustomError_d311bc39());
            require(0 - msg.data[0x04 + arg0], CustomError_bad1e8f8());
            (bool success, bytes memory ret0) = address(store_g).Unresolved_918ab028(msg.sender); // staticcall
            if (success) {
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_d + ret0.length - var_d >= 0x20) {
                    var_c = var_f;
                    (bool success, bytes memory ret0) = address(store_g).Unresolved_c1a667ec(var_c); // staticcall
                    if (success) {
                        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        if (var_d + ret0.length - var_d >= 0x20) {
                            require(var_f, CustomError_1e092104());
                            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
                                if (0 >= msg.data[0x04 + arg0]) {
                                    require(store_a - 0x02, CustomError_37ed32e8());
                                    store_a = 0x02;
                                    if (!arg1) {
                                        store_a = 0x01;
                                        return abi.encodePacked(0x20, var_f);
                                    } else {
                                        (bool success, bytes memory ret0) = address(store_g).getOraclePrice(arg1); // staticcall
                                        require(success);
                                        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(var_d + ret0.length - var_d >= 0x20);
                                        (bool success, bytes memory ret0) = address(store_g).Unresolved_75f620ac(0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee); // staticcall
                                        require(success);
                                        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(var_d + ret0.length - var_d >= 0x20);
                                        if (arg1 + 0xffffffffffffffffffffffff1111111111111111111111111111111111111112) {
                                            (bool success, bytes memory ret0) = address(arg1).Unresolved_313ce567(var_m); // staticcall
                                            require(success);
                                            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            require(var_d + ret0.length - var_d >= 0x20);
                                            require(var_f == uint8(var_f));
                                        } else {
                                            (bool success, bytes memory ret0) = address(store_g).Unresolved_20d06ff9(0x260d2569b832f39d6cacd75d0a41567887c96dafdbf0800b3206e9fa7536d55f); // staticcall
                                            require(success);
                                            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            require(var_d + ret0.length - var_d >= 0x20);
                                            require(var_f == address(var_f));
                                            require(address(var_f), CustomError_82775a54());
                                            (bool success, bytes memory ret0) = address(store_g).Unresolved_20d06ff9(0x84a2dc6ded10e3311455eb6dca44d897655a6973bb67b2f0f0660ad3420cdaf2); // staticcall
                                            require(success);
                                            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            require(var_d + ret0.length - var_d >= 0x20);
                                            require(var_f == address(var_f));
                                            require(address(var_f), CustomError_82775a54());
                                            (bool success, bytes memory ret0) = address(address(var_f)).Unresolved_71f8ca86(0); // staticcall
                                            require(success);
                                            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            require(var_d + ret0.length - var_d >= 0x0100);
                                            require(var_d + ret0.length - var_d >= 0x80);
                                            if (!(var_d + 0x80 < var_d | var_d + 0x80 > 0xffffffffffffffff)) {
                                                uint256 var_d = var_d + 0x80;
                                                require(var_f == address(var_f));
                                            }
                                        }
                                    }
                                } else {
                                    if (0 < msg.data[0x04 + arg0]) {
                                        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                        require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
                                        require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                                        uint256 var_f = msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]):0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]];
                                        (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_d:var_d + (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + var_d - var_d)]); // delegatecall
                                        if (ret0.length == 0 && !success) {
                                            require(var_u >= 0x44);
                                            require(0x84 + var_v - 0x84 >= 0x20);
                                            require(msg.sender <= 0xffffffffffffffff);
                                            require(0x84 + var_v > 0x84 + msg.sender + 0x1f);
                                            if (var_w <= 0xffffffffffffffff && !(var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_w) + 0x1f) < var_d | var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_w) + 0x1f) > 0xffffffffffffffff)) {
                                                require(0x84 + msg.sender + 0x20 + var_w > 0x84 + var_v, "");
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
        revert();
    }
    
    /// @custom:selector    0x69328dec
    /// @custom:signature   Unresolved_69328dec(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_69328dec(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
    }
    
    /// @custom:selector    0x8c42f5aa
    /// @custom:signature   Unresolved_8c42f5aa(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8c42f5aa(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xac9650d8
    /// @custom:signature   Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ac9650d8(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (0 >= msg.data[0x04 + arg0]) {
                return abi.encodePacked(0x20, var_e);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                    uint256 var_e = msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]):0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]];
                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_(memory[var_b:var_b + (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + var_b - var_b)]); // delegatecall
                    if (ret0.length == 0 && !success) {
                        require(var_h >= 0x44);
                        require(0x84 + var_i - 0x84 >= 0x20);
                        require(var_j <= 0xffffffffffffffff);
                        require(0x84 + var_i > 0x84 + var_j + 0x1f);
                        if (var_k <= 0xffffffffffffffff && !(var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f) < var_b | var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + 0x1f) > 0xffffffffffffffff)) {
                            require(0x84 + var_j + 0x20 + var_k > 0x84 + var_i, "");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb52c14f4
    /// @custom:signature   Unresolved_b52c14f4() public view returns (bool)
    function Unresolved_b52c14f4() public view returns (bool) {
        return store_h;
    }
    
    /// @custom:selector    0xcb1eec6d
    /// @custom:signature   Unresolved_cb1eec6d(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_cb1eec6d(uint256 arg0, uint256 arg1) public payable {
        if (arg1 <= 0xffffffffffffffff && msg.data[0x04 + arg1] <= 0xffffffffffffffff) {
            require(store_a - 0x02, CustomError_37ed32e8());
            store_a = 0x02;
            require(store_g, CustomError_d311bc39());
            (bool success, bytes memory ret0) = address(store_g).Unresolved_918ab028(msg.sender); // staticcall
            if (success) {
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_d + ret0.length - var_d >= 0x20) {
                    if (var_e) {
                        var_c = var_e;
                        (bool success, bytes memory ret0) = address(store_g).Unresolved_0250e65e(var_c); // staticcall
                        if (success) {
                            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_d + ret0.length - var_d >= 0x20) {
                                require(var_e, CustomError_1e092104());
                                (bool success, bytes memory ret0) = address(store_g).getModulesRegistry(); // staticcall
                                require(success);
                                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(var_d + ret0.length - var_d >= 0x20);
                                require(var_e == address(var_e));
                                (bool success, bytes memory ret0) = address(address(var_e)).Unresolved_85acd641(arg0); // staticcall
                                require(success);
                                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(var_d + ret0.length - var_d >= 0x40);
                                require(var_e == address(var_e));
                                require(var_l == uint8(var_l));
                                require(0x01 == uint8(var_l), CustomError_dd914b28());
                                uint256 var_e = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
                                (bool success, bytes memory ret0) = address(address(var_e)).Unresolved_(memory[var_d:var_d + (msg.data[0x04 + arg1] + var_d - var_d)]); // staticcall
                                require(ret0.length == 0, CustomError_c101c236());
                                require(success, CustomError_c101c236());
                                require(0x80 + var_n - 0x80 >= 0x20);
                                require(0x918ab02800000000000000000000000000000000000000000000000000000000 <= 0xffffffffffffffff);
                                require(0x80 + var_n - (0x80 + 0x918ab02800000000000000000000000000000000000000000000000000000000) >= 0xc0);
                                if (!(var_d + 0xc0 < var_d | var_d + 0xc0 > 0xffffffffffffffff)) {
                                    uint256 var_d = var_d + 0xc0;
                                    require(var_o <= 0xffffffffffffffff);
                                    require(0x80 + 0x918ab02800000000000000000000000000000000000000000000000000000000 + var_o + 0x1f < 0x80 + var_n);
                                    if (var_p <= 0xffffffffffffffff && !(var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (var_p << 0x05) + 0x1f) < var_d | var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (var_p << 0x05) + 0x1f) > 0xffffffffffffffff)) {
                                        uint256 var_d = var_d + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (var_p << 0x05) + 0x1f);
                                        require(0x80 + 0x918ab02800000000000000000000000000000000000000000000000000000000 + var_o + (var_p << 0x05) + 0x20 <= 0x80 + var_n);
                                        if (0x80 + 0x918ab02800000000000000000000000000000000000000000000000000000000 + var_o + 0x20 < 0x80 + 0x918ab02800000000000000000000000000000000000000000000000000000000 + var_o + (var_p << 0x05) + 0x20) {
                                            require(var_r <= 0xffffffffffffffff);
                                            require(0x80 + 0x918ab02800000000000000000000000000000000000000000000000000000000 + var_r + 0x1f < 0x80 + var_n);
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        (bool success, bytes memory ret0) = address(store_g).Unresolved_918ab028(msg.sender, 0, arg0); // staticcall
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(store_a - 0x02, CustomError_37ed32e8());
        store_a = 0x02;
        require(msg.sender == unresolved_8da5cb5b, CustomError_5fc483c5());
        store_i = arg0 | store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_a = 0x01;
    }
    
    /// @custom:selector    0xf62d1888
    /// @custom:signature   Unresolved_f62d1888(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f62d1888(uint256 arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f) > 0xffffffffffffffff)) {
            require(uint8(store_j / 0x0100), "Initializable: contract is already initialized");
            require(0x01 == store_h, "Initializable: contract is already initialized");
            store_j = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
            require(!store_e, "Domain already set");
        }
    }
}