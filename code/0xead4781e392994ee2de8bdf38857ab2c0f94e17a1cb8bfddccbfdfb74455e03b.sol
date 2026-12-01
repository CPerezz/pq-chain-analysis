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
    uint256 public constant minimumBet = 100000000000000000;
    uint256 public constant unresolved_58e6c770 = 8;
    uint256 public constant unresolved_f4586f5d = 16;
    
    address store_v; // storage slot: 0x00
    bytes32 store_u; // storage slot: 0x00
    address store_t; // storage slot: 0x01
    bytes32 store_z; // storage slot: 0x01
    bytes32[] store_w; // storage slot: 0x02
    bytes store_a; // storage slot: 0x05
    bytes store_c; // storage slot: 0x06
    bytes store_d; // storage slot: 0x07
    bytes store_e; // storage slot: 0x08
    bytes store_f; // storage slot: 0x09
    bytes store_i; // storage slot: 0x0a
    bytes32 store_aa; // storage slot: 0x0b
    bytes store_b; // storage slot: 0x0c
    bytes store_j; // storage slot: 0x0d
    uint8 store_af; // storage slot: 0x0e
    uint8 store_aj; // storage slot: 0x0e
    address store_g; // storage slot: 0x11
    bytes store_h; // storage slot: 0x12
    address store_ai; // storage slot: 0x15
    bytes store_ac; // storage slot: 0x04 * arg0 + keccak256(0x0d) + 0x01
    bytes store_ad; // storage slot: 0x04 * arg0 + keccak256(0x04 * arg0 + keccak256(0x0d) + 0x01) + 0x02
    bytes store_ae; // storage slot: 0x04 * arg0 + keccak256(0x04 * arg0 + keccak256(0x04 * arg0 + keccak256(0x0d) + 0x01) + 0x02) + 0x03
    bytes store_ag; // storage slot: 0x02 * (arg2 * arg1) + keccak256(0x11) + 0x01
    bytes store_am; // storage slot: 0x02 + (0x04 * arg1 + keccak256(0x0d))
    bytes store_an; // storage slot: 0x03 + (0x04 * arg1 + keccak256(0x0d))
    bytes store_k; // storage slot: 0x20 + keccak256(0x0d) + 0x01
    bytes store_l; // storage slot: 0x20 + keccak256(0x20 + keccak256(0x0d) + 0x01) + 0x02
    bytes store_m; // storage slot: 0x20 + keccak256(0x20 + keccak256(0x20 + keccak256(0x0d) + 0x01) + 0x02) + 0x03
    bytes32 store_ah; // storage slot: 0x02 * arg0 + keccak256(0x11) + 0x01
    bytes32 store_p; // storage slot: 0x02 * store_h + keccak256(0x11) + 0x01
    bytes32[] store_ak; // storage slot: 0x01 + (store_j * 0x04 + keccak256(0x0d))
    bytes32[] store_al; // storage slot: 0x01 + (0x04 * (store_j - 0x01) + keccak256(0x0d))
    bytes32[] store_x; // storage slot: 0x02 + (0x04 * uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) + keccak256(0x0d))
    bytes32[] store_y; // storage slot: 0x03 + (0x04 * uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) + keccak256(0x0d))
    uint256 store_r; // storage slot: 0x01 + (store_g * 0x02 + keccak256(0x11))
    
    mapping(uint256 => bytes32) storage_map_ab; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_q; // storage slot: 0x0f
    mapping(address => bytes) storage_map_s; // storage slot: 0x10
    mapping(address => bytes) storage_map_n; // storage slot: 0x13
    mapping(address => bytes) storage_map_o; // storage slot: 0x14
    
    event Event_7aea84bb();
    event Event_9a009625();
    event RequestSubmitted(address, bytes32);
    event Withdraw(address, uint256);
    
    /// @custom:selector    0x0c657eb0
    /// @custom:signature   bankroll() public view returns (uint256)
    function bankroll() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xb593ff85
    /// @custom:signature   getAllStats() public returns (bytes memory)
    function getAllStats() public returns (bytes memory) {
        require(address(this).balance >= store_a);
        require(address(store_b / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).myTokens(); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        return abi.encodePacked(store_a, address(this).balance - store_a, store_c, store_d, store_e, store_f, store_g, store_h, store_i, var_l);
    }
    
    /// @custom:selector    0x6bf90c84
    /// @custom:signature   getPayouts() public view returns (bytes memory)
    function getPayouts() public view returns (bytes memory) {
        uint256 var_b = var_b + 0x0140;
        if (!0x09) {
            if (0 >= 0x09) {
                return abi.encodePacked(0x08, 0x10, 0x20 + (0x20 + (0x20 + var_b)) - var_b, var_g);
            } else {
                require(0x08 < store_j);
                if (0x08 < store_j) {
                    uint256 var_b = var_b + (0x20 + 0x20 * store_k);
                    uint256 var_b = var_b + (0x20 + 0x20 * store_l);
                    uint256 var_b = var_b + (0x20 + 0x20 * store_m);
                }
            }
        } else {
            uint256 var_b = var_b + 0x0220;
        }
    }
    
    /// @custom:selector    0x59328401
    /// @custom:signature   getPlayerInfo(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getPlayerInfo(address arg0) public view returns (bytes memory) {
        require(var_l + var_m >= var_n);
        if (0 >= 0x20) {
            uint256 var_c = 0x20 + var_c;
            if (0 >= 0) {
                if (!(0x1f & var_t)) {
                    return abi.encodePacked(storage_map_o[arg0], var_t, var_l + var_m, var_m, var_l + var_m - var_n, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_c))))) - var_c, var_t);
                } else {
                    return abi.encodePacked(storage_map_o[arg0], var_t, var_l + var_m, var_m, var_l + var_m - var_n, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_c))))) - var_c, var_t, ~(0x0100 ** (0x20 - (0x1f & var_t)) - 0x01) & var_aa);
                }
            }
        }
    }
    
    /// @custom:selector    0x86aa6c09
    /// @custom:signature   P3D_address() public view returns (address)
    function P3D_address() public view returns (address) {
        return address(store_b / 0x0100);
    }
    
    /// @custom:selector    0xc6f56901
    /// @custom:signature   processRefunds(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function processRefunds(uint256 arg0) public {
        require(store_b);
        if (store_h >= store_h + arg0) {
            store_h = store_h;
            store_i = store_i;
        } else {
            if (store_h >= store_g) {
                store_h = store_h;
                store_i = store_i;
            } else {
                require(store_h < store_g);
                if (store_h < store_g) {
                    require(address(this).balance >= store_a);
                    store_h = store_h;
                    store_i = store_i;
                }
            }
        }
    }
    
    /// @custom:selector    0xbf89662d
    /// @custom:signature   refundable() public view returns (uint256)
    function refundable() public view returns (uint256) {
        require(address(this).balance >= store_a);
        return address(this).balance - store_a;
    }
    
    /// @custom:selector    0x278564ee
    /// @custom:signature   totalAmountBet() public view returns (uint256)
    function totalAmountBet() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x26493848
    /// @custom:signature   totalAmountRefunded() public view returns (uint256)
    function totalAmountRefunded() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0x5c492129
    /// @custom:signature   totalGamesPlayed() public view returns (uint256)
    function totalGamesPlayed() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x01d025e4
    /// @custom:signature   Unresolved_01d025e4() public view returns (uint256)
    function Unresolved_01d025e4() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x0562b9f7
    /// @custom:signature   Unresolved_0562b9f7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0562b9f7(uint256 arg0) public {
        if (arg0 <= store_a) {
            require(var_l + var_m >= var_n);
        } else {
            require(var_l + var_m >= var_n);
            if (0 >= 0x20 && 0 >= 0) {
                require(store_a <= var_l + var_m - var_n);
                store_a -= store_a;
                storage_map_n[msg.sender].field_2 += store_a;
                emit Withdraw(msg.sender, store_a);
                payable(address(msg.sender)).transfer(store_a);
                require(success);
            }
        }
    }
    
    /// @custom:selector    0x15872d9c
    /// @custom:signature   Unresolved_15872d9c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_15872d9c(uint256 arg0) public {
        require(block.number - uint56(var_v) > 0x0100);
        require(0 == storage_map_q[arg0].field_4);
        require(storage_map_q[arg0].field_3.field_0);
        storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 += storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
        uint256 var_a = var_a + 0x20;
        emit Event_7aea84bb(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0, arg0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x010000000000000000000000000000000000000000), 0, 0x04, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, var_ag);
        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 > storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 > 0);
        store_g += 0x01;
        store_g[store_g * 0x02] = address(var_ag) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g[store_g * 0x02];
        store_r = var_ah;
        emit Event_9a009625(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0.field_0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, store_g - 0x01, store_g - store_h - 0x01);
        storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 = 0xffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffff & storage_map_n[storage_map_q[arg0].field_3.field_0].field_3;
        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
        storage_map_n[storage_map_q[arg0].field_3.field_0].field_4 = storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
    }
    
    /// @custom:selector    0x18e048fa
    /// @custom:signature   Unresolved_18e048fa(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_18e048fa(uint256 arg0) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + msg.data[0x04 + arg0]];
        if (var_e) {
            storage_map_o[msg.sender] = var_c;
        } else {
            storage_map_o[msg.sender] = 0;
        }
    }
    
    /// @custom:selector    0x1d03ee69
    /// @custom:signature   Unresolved_1d03ee69(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1d03ee69(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bytes memory) {
        require(arg1 > 0);
        if (arg1) {
            if (!(var_f % arg1)) {
                if (arg1) {
                    require(arg2 < var_f / arg1);
                }
            } else {
                if (arg1) {
                    require(arg2 < var_f / arg1 + 0x01);
                    if (arg2 != var_f / arg1 + 0x01 + type(uint256).max && arg2 != var_f / arg1 + 0x01 + type(uint256).max) {
                        uint256 var_c = var_c + (0x20 + 0x20 * arg1);
                        return abi.encodePacked(0x20 + (0x20 + (0x20 + var_c)) - var_c, 0x20 * var_f + (0x20 + (0x20 + (0x20 + (0x20 + var_c)))) - var_c, var_f / arg1 + 0x01, var_f, var_f);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        var_c = this.code[this.code.length:this.code.length];
        if (store_t) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_t.code.length);
                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_t.code.length);
                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_u = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                require(store_v.code.length);
                (bool success, bytes memory ret0) = address(store_v).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_j & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_o >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_j);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_o >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_t >> 0xf8);
                                if (0 >= var_t >> 0xf8) {
                                    require(var_f >= 0x29);
                                    require(var_f >= 0x40);
                                }
                            }
                        }
                        require(0 == storage_map_q[arg0].field_4);
                        require(storage_map_q[arg0].field_3.field_0);
                        if (uint56(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000000000) >= block.number) {
                            require(0 == storage_map_q[arg0].field_4);
                            require(storage_map_q[arg0].field_3.field_0);
                            storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 += storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                            uint256 var_a = var_a + 0x20;
                            var_j = this.code[this.code.length:this.code.length];
                            emit Event_7aea84bb(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0, arg0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x010000000000000000000000000000000000000000), 0, 0x04, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, var_f);
                            require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 > storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                            require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 > 0);
                            uint256 var_a = var_a + 0x40;
                            store_g += 0x01;
                            store_g[store_g * 0x02] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g[store_g * 0x02];
                            store_r = var_c;
                            emit Event_9a009625(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0.field_0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, store_g - 0x01, store_g - store_h - 0x01);
                            storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 = 0xffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffff & storage_map_n[storage_map_q[arg0].field_3.field_0].field_3;
                            require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                            storage_map_n[storage_map_q[arg0].field_3.field_0].field_4 = storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                        } else {
                            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))));
                            require(uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j);
                            if (uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j && (uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j && uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j)) {
                                uint256 var_a = var_a + (0x20 + 0x20 * uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000));
                                if (0 >= uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000) && uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000)) {
                                    require(0 * storage_map_q[arg0].field_2 / 0x010000000000000000 / uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000) > 0);
                                    store_f += 0 * storage_map_q[arg0].field_2 / 0x010000000000000000 / uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000);
                                    storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 += 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000);
                                    emit Event_7aea84bb(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0, arg0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x010000000000000000000000000000000000000000), uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000), uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000), 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000), var_f);
                                    if (0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000) < storage_map_n[storage_map_q[arg0].field_3.field_0].field_1) {
                                        require(uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000) <= 0x04);
                                        require(0x05 * (0x05 * uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000)) * (storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000)) / 0x64 > 0);
                                        store_g += 0x01;
                                        store_g[store_g * 0x02] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g[store_g * 0x02];
                                        store_r = var_c;
                                        emit Event_9a009625(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0.field_0, 0x05 * (0x05 * uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000)) * (storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000)) / 0x64, store_g - 0x01, store_g - store_h - 0x01);
                                    }
                                    storage_map_n[storage_map_q[arg0].field_3.field_0].field_4 = 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000);
                                }
                            }
                        }
                        require(0 == storage_map_q[arg0].field_4);
                        require(storage_map_q[arg0].field_3.field_0);
                        storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 += storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                        uint256 var_a = var_a + 0x20;
                        var_j = this.code[this.code.length:this.code.length];
                        emit Event_7aea84bb(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0, arg0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x010000000000000000000000000000000000000000), 0, 0x04, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, var_f);
                        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 > storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 > 0);
                        store_g += 0x01;
                        store_g[store_g * 0x02] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g[store_g * 0x02];
                        store_r = var_c;
                        emit Event_9a009625(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0.field_0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, store_g - 0x01, store_g - store_h - 0x01);
                        storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 = 0xffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffff & storage_map_n[storage_map_q[arg0].field_3.field_0].field_3;
                        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                        storage_map_n[storage_map_q[arg0].field_3.field_0].field_4 = storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                    }
                }
            } else {
                store_z = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
                store_w = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_w[0] = var_j;
                }
            }
        }
    }
    
    /// @custom:selector    0x32aae379
    /// @custom:signature   Unresolved_32aae379() public view returns (uint256)
    function Unresolved_32aae379() public view returns (uint256) {
        return store_aa;
    }
    
    /// @custom:selector    0x337cf4b2
    /// @custom:signature   Unresolved_337cf4b2() public view returns (uint256)
    function Unresolved_337cf4b2() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x356c5717
    /// @custom:signature   Unresolved_356c5717() public view returns (uint256)
    function Unresolved_356c5717() public view returns (uint256) {
        return store_f;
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
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (store_t) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_t.code.length);
                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_t.code.length);
                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_u = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                require(store_v.code.length);
                (bool success, bytes memory ret0) = address(store_v).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_j & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_o >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_j);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_o >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_t >> 0xf8);
                                if (0 >= var_t >> 0xf8) {
                                    require(var_f >= 0x29);
                                    uint256 var_a = 0x20 + (var_a + 0x40);
                                    require(var_f >= 0x40);
                                    bytes var_f = sha256(var_j & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                                    require(memory[0x20]);
                                    require(ret0.length >= 0x20);
                                    if (var_f < 0x20) {
                                        storage_map_ab[arg0] = 0;
                                        require(var_f >= 0x49);
                                    }
                                }
                            }
                        }
                        require(0 == storage_map_q[arg0].field_4);
                        require(storage_map_q[arg0].field_3.field_0);
                        if (uint56(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000000000) >= block.number) {
                            require(0 == storage_map_q[arg0].field_4);
                            require(storage_map_q[arg0].field_3.field_0);
                            storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 += storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                            uint256 var_a = var_a + 0x20;
                            var_j = this.code[this.code.length:this.code.length];
                            emit Event_7aea84bb(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0, arg0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x010000000000000000000000000000000000000000), 0, 0x04, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, var_f);
                            require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 > storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                            require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 > 0);
                            uint256 var_a = var_a + 0x40;
                            store_g += 0x01;
                            store_g[store_g * 0x02] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g[store_g * 0x02];
                            store_r = var_c;
                            emit Event_9a009625(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0.field_0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, store_g - 0x01, store_g - store_h - 0x01);
                            storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 = 0xffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffff & storage_map_n[storage_map_q[arg0].field_3.field_0].field_3;
                            require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                            storage_map_n[storage_map_q[arg0].field_3.field_0].field_4 = storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                        } else {
                            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))));
                            require(uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j);
                            if (uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j && (uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j && uint16(storage_map_q[arg0].field_3 / 0x010000000000000000000000000000000000000000) < store_j)) {
                                uint256 var_a = var_a + (0x20 + 0x20 * uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000));
                                if (0 >= uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000) && uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000)) {
                                    require(0 * storage_map_q[arg0].field_2 / 0x010000000000000000 / uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000) > 0);
                                    store_f += 0 * storage_map_q[arg0].field_2 / 0x010000000000000000 / uint16(storage_map_q[arg0].field_3 / 0x0100000000000000000000000000000000000000000000);
                                    storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 += 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000);
                                    emit Event_7aea84bb(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0, arg0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x010000000000000000000000000000000000000000), uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000), uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000), 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000), var_f);
                                    if (0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000) < storage_map_n[storage_map_q[arg0].field_3.field_0].field_1) {
                                        require(uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000) <= 0x04);
                                        require(0x05 * (0x05 * uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000)) * (storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000)) / 0x64 > 0);
                                        store_g += 0x01;
                                        store_g[store_g * 0x02] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g[store_g * 0x02];
                                        store_r = var_c;
                                        emit Event_9a009625(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0.field_0, 0x05 * (0x05 * uint8(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x01000000000000000000000000000000000000000000000000)) * (storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000)) / 0x64, store_g - 0x01, store_g - store_h - 0x01);
                                    }
                                    storage_map_n[storage_map_q[arg0].field_3.field_0].field_4 = 0 * storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 / 0x010000000000000000 / uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x0100000000000000000000000000000000000000000000);
                                }
                            }
                        }
                        require(0 == storage_map_q[arg0].field_4);
                        require(storage_map_q[arg0].field_3.field_0);
                        storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 += storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                        uint256 var_a = var_a + 0x20;
                        var_j = this.code[this.code.length:this.code.length];
                        emit Event_7aea84bb(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0, arg0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, uint16(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 / 0x010000000000000000000000000000000000000000), 0, 0x04, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - var_a, storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, var_f);
                        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 > storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2 > 0);
                        store_g += 0x01;
                        store_g[store_g * 0x02] = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g[store_g * 0x02];
                        store_r = var_c;
                        emit Event_9a009625(storage_map_n[storage_map_q[arg0].field_3.field_0].field_3.field_0.field_0, storage_map_n[storage_map_q[arg0].field_3.field_0].field_1 - storage_map_n[storage_map_q[arg0].field_3.field_0].field_2, store_g - 0x01, store_g - store_h - 0x01);
                        storage_map_n[storage_map_q[arg0].field_3.field_0].field_3 = 0xffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffff & storage_map_n[storage_map_q[arg0].field_3.field_0].field_3;
                        require(storage_map_n[storage_map_q[arg0].field_3.field_0].field_2);
                        storage_map_n[storage_map_q[arg0].field_3.field_0].field_4 = storage_map_n[storage_map_q[arg0].field_3.field_0].field_2;
                    }
                }
            } else {
                store_z = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
                store_w = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_w[0] = var_j;
                }
            }
        }
    }
    
    /// @custom:selector    0x4117d9a5
    /// @custom:signature   Unresolved_4117d9a5(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4117d9a5(uint256 arg0) public view returns (bytes memory) {
        require(arg0 < store_j);
        if (arg0 < store_j) {
            uint256 var_a = var_a + (0x20 + 0x20 * store_ac);
            uint256 var_a = var_a + (0x20 + 0x20 * store_ad);
            uint256 var_a = var_a + (0x20 + 0x20 * store_ae);
            uint256 var_a = var_a + (0x20 + 0x20 * var_p);
            return abi.encodePacked(var_s, 0x20 + (0x20 + (0x20 + (0x20 + var_a))) - var_a, 0x20 * var_v + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))) - var_a, 0x20 * var_z + (0x20 + (0x20 * var_v + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))))) - var_a, var_v, var_z, var_s);
        }
    }
    
    /// @custom:selector    0x6fd90795
    /// @custom:signature   Unresolved_6fd90795(uint256 arg0, uint16 arg1, uint16 arg2, bool arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_6fd90795(uint256 arg0, uint16 arg1, uint16 arg2, bool arg3) public {
        require(var_l + var_m >= var_n);
        if (0 >= 0x20) {
            var_q = this.code[this.code.length:this.code.length];
            if (0 >= 0) {
                require(arg0 <= var_l + var_m - var_n);
                storage_map_n[msg.sender].field_2 += arg0;
                require(store_af);
                require(arg0 >= 0x016345785d8a0000);
                if (arg1 < 0x08) {
                    require(arg1 >= 0x08);
                } else {
                    require(arg1 <= 0x10);
                    if (arg2 < 0x01) {
                        require(arg2 >= 0x01);
                    } else {
                        if (arg1) {
                            require(arg2 <= 0x0100 / arg1);
                            require(store_b);
                            require(store_a >= arg0);
                            require(tx.origin == msg.sender);
                            if (store_t) {
                                require(store_t.code.length);
                                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_t.code.length);
                                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_u = address(var_s) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                require(store_v.code.length);
                                (bool success, bytes memory ret0) = address(store_v).Unresolved_ca6ad1e4{ value: 0 }(0x3b9aca00 + tx.gasprice); // call
                                require(success);
                                if (storage_map_n[msg.sender].field_1) {
                                    uint256 var_c = var_c + 0x40;
                                    if (store_t) {
                                        require(store_t.code.length);
                                        (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        require(store_t.code.length);
                                        (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        store_u = address(var_s) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                        uint256 var_x = 0x20 + (0x20 + (0x04 + var_c)) - (0x04 + var_c);
                                        if (0 >= var_s) {
                                            if (!(0x1f & var_s)) {
                                                require(store_v.code.length);
                                                (bool success, bytes memory ret0) = address(store_v).Unresolved_2ef3accc{ value: 0 }(var_x); // call
                                                require(success);
                                                require(ret0.length >= 0x20);
                                                require(arg0 > var_s);
                                                require(arg3 <= 0x04);
                                                require(arg0 - var_s - 0x05 * arg3 * (arg0 - var_s) / 0x64 > 0x038d7ea4c68000);
                                                store_a -= 0x05 * arg3 * (arg0 - var_s) / 0x64 + var_s;
                                                store_c += 0x01;
                                                store_d += arg2;
                                                store_e += arg0 - var_s - 0x05 * arg3 * (arg0 - var_s) / 0x64;
                                                storage_map_n[msg.sender] += arg0;
                                                require(0x20 > 0);
                                                if (0 < var_s && store_t) {
                                                    require(store_t.code.length);
                                                    (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                    require(success);
                                                    require(ret0.length >= 0x20);
                                                    require(store_t.code.length);
                                                    (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                    require(success);
                                                    require(ret0.length >= 0x20);
                                                    store_u = address(var_s) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                    require(store_v.code.length);
                                                    (bool success, bytes memory ret0) = address(store_v).randomDS_getSessionPubKeyHash(); // staticcall
                                                    require(success);
                                                    require(ret0.length >= 0x20);
                                                    require(var_s >= 0x08);
                                                    if (0x38 >= 0x40) {
                                                        uint256 var_c = 0x80 + var_c;
                                                        if (store_t) {
                                                            require(store_t.code.length);
                                                            (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            require(store_t.code.length);
                                                            (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            store_u = address(var_s) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                            uint256 var_c = var_c + 0xa0;
                                                            if (!0x04 && (0 < var_s && (0x01 < var_s && (0x02 < var_s && (0x03 < var_s && store_t))))) {
                                                                if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                                                    require(store_t.code.length);
                                                                    (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                                    require(success);
                                                                    require(ret0.length >= 0x20);
                                                                    require(store_t.code.length);
                                                                    (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                                    require(success);
                                                                    require(ret0.length >= 0x20);
                                                                    store_u = address(var_s) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                                    uint256 var_ax = 0x20 + (0x20 + (0x04 + var_c)) - (0x04 + var_c);
                                                                    if (0 >= var_s) {
                                                                        if (!(0x1f & var_s)) {
                                                                            require(store_v.code.length);
                                                                            (bool success, bytes memory ret0) = address(store_v).Unresolved_2ef3accc{ value: 0 }(var_ax); // call
                                                                            require(success);
                                                                            require(ret0.length >= 0x20);
                                                                            if (var_s <= (0x030d40 + (0x03e8 + 0x32 * arg1) * arg2) * tx.gasprice + 0x0de0b6b3a7640000) {
                                                                                uint256 var_s = this.code[this.code.length:this.code.length + (memory.length - var_c)];
                                                                            } else {
                                                                                uint256 var_c = 0x20 + (var_c + 0x20);
                                                                                if (var_bg < 0x20) {
                                                                                    bytes var_s = sha256(var_bi & ~(0x0100 ** (0x20 - var_bg) - 0x01) | var_s & 0x0100 ** (0x20 - var_bg) - 0x01);
                                                                                    require(memory[0x20]);
                                                                                    require(ret0.length >= 0x20);
                                                                                    if (var_bt < 0x20) {
                                                                                        uint256 var_c = var_bt + (0x20 + (var_bq + (var_s + (0x20 + var_c))));
                                                                                        storage_map_ab[0] = keccak256(memory[0x20 + var_c:0x20 + var_c + var_s]);
                                                                                        uint256 var_c = var_c + 0x0120;
                                                                                        uint256 var_c = 0x20 + (0x20 + (0x20 + var_c));
                                                                                        storage_map_q[0] = var_s;
                                                                                        storage_map_q[0].field_1 = var_q;
                                                                                        storage_map_q[0].field_2 = var_as;
                                                                                        storage_map_q[0].field_3 = address(var_au) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_q[0].field_3;
                                                                                        storage_map_q[0].field_3 = uint16(var_cs) * 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffff & storage_map_q[0].field_3;
                                                                                        storage_map_q[0].field_3 = uint16(var_ct) * 0x0100000000000000000000000000000000000000000000 | 0xffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffff & storage_map_q[0].field_3;
                                                                                        storage_map_q[0].field_3 = uint8(var_cu) * 0x01000000000000000000000000000000000000000000000000 | 0xffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffffffff & storage_map_q[0].field_3;
                                                                                        storage_map_q[0].field_3 = uint56(var_cv) * 0x0100000000000000000000000000000000000000000000000000 | storage_map_q[0].field_3.field_0;
                                                                                        storage_map_q[0].field_4 = var_cw;
                                                                                        storage_map_s[msg.sender] += 0x01;
                                                                                        storage_map_s[msg.sender][storage_map_s[msg.sender]] = 0;
                                                                                        require(address(store_b / 0x0100).code.length);
                                                                                        payable(address(address(store_b / 0x0100))).transfer(0x05 * arg3 * (arg0 - var_s) / 0x64 / 0x02);
                                                                                        require(success);
                                                                                        require(ret0.length >= 0x20);
                                                                                        require(address(store_b / 0x0100).code.length);
                                                                                        (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).Unresolved_(memory[var_c:var_c + (0x24 + var_c - var_c)]); // staticcall
                                                                                        require(success);
                                                                                        require(ret0.length >= 0x20);
                                                                                        if (var_s <= 0x016345785d8a0000) {
                                                                                            require(store_b);
                                                                                            if (store_h >= store_h + 0x03) {
                                                                                                store_h = store_h;
                                                                                                store_i = store_i;
                                                                                                emit RequestSubmitted(msg.sender);
                                                                                            } else {
                                                                                                if (store_h >= store_g) {
                                                                                                    store_h = store_h;
                                                                                                    store_i = store_i;
                                                                                                    emit RequestSubmitted(msg.sender);
                                                                                                } else {
                                                                                                    require(store_h < store_g);
                                                                                                    if (store_h < store_g) {
                                                                                                        require(address(this).balance >= store_a);
                                                                                                        store_h = store_h;
                                                                                                        store_i = store_i;
                                                                                                        emit RequestSubmitted(msg.sender);
                                                                                                    }
                                                                                                }
                                                                                            }
                                                                                        } else {
                                                                                            if (address(store_b / 0x0100).code.length) {
                                                                                                payable(address(address(store_b / 0x0100))).transfer(0);
                                                                                            }
                                                                                            revert();
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        } else {
                                                                            require(store_v.code.length);
                                                                        }
                                                                    }
                                                                } else {
                                                                    store_z = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
                                                                    store_w = 0x01 + (var_s + var_s);
                                                                    if (var_s) {
                                                                        store_w[0] = var_l;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                require(store_v.code.length);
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
    
    /// @custom:selector    0x72ddf4a8
    /// @custom:signature   Unresolved_72ddf4a8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_72ddf4a8(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (bytes memory) {
        require(arg1 > 0);
        require(arg0 < 0x03);
        if (arg0 && 0x01 == arg0 && (arg3 && arg1)) {
            if (!(store_h % arg1)) {
                if (arg1) {
                    require(arg2 < store_h / arg1);
                }
            } else {
                if (arg1) {
                    require(arg2 < store_h / arg1 + 0x01);
                    if (arg2 != store_h / arg1 + 0x01 + type(uint256).max && arg2 != store_h / arg1 + 0x01 + type(uint256).max) {
                        uint256 var_b = var_b + (0x20 + 0x20 * arg1);
                        if (0 >= arg1) {
                            require(address(this).balance >= store_a);
                            return abi.encodePacked(0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_b)))) - var_b, 0x20 * var_j + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_b)))))) - var_b, 0x20 * var_j + (0x20 + (0x20 * var_j + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_b)))))))) - var_b, store_h / arg1 + 0x01, address(this).balance - store_a, var_j, var_j, var_j);
                        } else {
                            if (arg3 && 0 < var_j) {
                                require(arg2 * arg1 < store_g);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x853828b6
    /// @custom:signature   Unresolved_853828b6() public
    function Unresolved_853828b6() public {
        require(var_l + var_m >= var_n);
        if (0 >= 0) {
            require(var_l + var_m >= var_n);
            if (0 >= 0x20 && 0 >= 0) {
                require(store_a <= var_l + var_m - var_n);
                store_a -= store_a;
                storage_map_n[msg.sender].field_2 += store_a;
                emit Withdraw(msg.sender, store_a);
                payable(address(msg.sender)).transfer(store_a);
                require(success);
            }
        }
    }
    
    /// @custom:selector    0x8a4ecc68
    /// @custom:signature   Unresolved_8a4ecc68(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a4ecc68(uint256 arg0) public view returns (bool) {
        require(arg0 < store_g);
        if (arg0 < store_g) {
            return abi.encodePacked(address(var_h), var_j, arg0 < store_h);
        }
    }
    
    /// @custom:selector    0x9967852a
    /// @custom:signature   Unresolved_9967852a(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9967852a(uint256 arg0) public {
        require(msg.sender == store_ai);
        require(!store_af);
        if (store_j >= store_j + arg0) {
            if (0x10 < store_j) {
                store_aj = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_aj;
            }
        } else {
            if (0 >= store_j + 0x01) {
                uint256 var_b = var_b + 0x80;
                store_j += 0x01;
                store_j[store_j * 0x04] = var_n;
                store_ak = var_p;
                if (var_p) {
                    store_ak[0] = var_q;
                }
            }
        }
    }
    
    /// @custom:selector    0x9a3b49cb
    /// @custom:signature   Unresolved_9a3b49cb(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9a3b49cb(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bytes memory) {
        require(store_aj);
        require(0x0de0b6b3a7640000 >= 0x016345785d8a0000);
        if (arg1 < 0x08) {
            require(arg1 >= 0x08);
        } else {
            require(arg1 <= 0x10);
            if (arg2 < 0x01) {
                require(arg2 >= 0x01);
            } else {
                if (arg1) {
                    require(arg2 <= 0x0100 / arg1);
                    require(arg1 < store_j);
                    if (arg1 < store_j && (arg1 < store_j && arg1 < store_j)) {
                        uint256 var_f = var_f + (0x20 + 0x20 * arg2);
                        if (0 >= arg2 && arg2) {
                            require(0 / arg2 > 0);
                            return abi.encodePacked(0x20 + (0x20 + var_f) - var_f, 0 / arg2, var_o);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa17f3975
    /// @custom:signature   Unresolved_a17f3975() public view returns (uint256)
    function Unresolved_a17f3975() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0xb2c553b2
    /// @custom:signature   Unresolved_b2c553b2(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b2c553b2(uint256 arg0) public view returns (bytes memory) {
        require(address(var_v) != 0);
        return abi.encodePacked(address(var_x), var_z, var_ab, var_ad, uint16(var_af), uint16(var_ah), uint8(var_aj), uint56(var_al), var_an);
    }
    
    /// @custom:selector    0xc87ea9c0
    /// @custom:signature   Unresolved_c87ea9c0() public
    function Unresolved_c87ea9c0() public {
        require(msg.sender == store_ai);
        require(!store_b);
        store_b = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_b;
        store_a = store_aa / 0x05;
        storage_map_n[store_ai].field_1 += store_aa / 0x05 / 0x02;
        require(address(store_b / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).Unresolved_f088d547{ value: (store_aa - store_a) / 0x02 }(0); // call
        require(success);
        require(ret0.length >= 0x20);
        require(address(store_b / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).Unresolved_688abbf7(0x01); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (var_f > 0x016345785d8a0000) {
            require(address(store_b / 0x0100).code.length);
            (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).Unresolved_3ccfd60b{ value: 0 }(0x01); // call
            require(success);
        }
    }
    
    /// @custom:selector    0xce51d422
    /// @custom:signature   Unresolved_ce51d422() public returns (uint256)
    function Unresolved_ce51d422() public returns (uint256) {
        require(address(store_b / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).myTokens(); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        return var_c;
    }
    
    /// @custom:selector    0xcf76d98f
    /// @custom:signature   Unresolved_cf76d98f() public view returns (uint256)
    function Unresolved_cf76d98f() public view returns (uint256) {
        require(var_l + var_m >= var_n);
        if (0 >= 0x20 && 0 >= 0) {
            return var_l + var_m - var_n;
        }
    }
    
    /// @custom:selector    0xd844690f
    /// @custom:signature   Unresolved_d844690f() public view returns (uint256)
    function Unresolved_d844690f() public view returns (uint256) {
        return store_g - store_h;
    }
    
    /// @custom:selector    0xe71c9697
    /// @custom:signature   Unresolved_e71c9697(uint16 arg0, uint16 arg1, bool arg2) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_e71c9697(uint16 arg0, uint16 arg1, bool arg2) public payable {
        store_a += msg.value;
        require(store_aj);
        require(msg.value >= 0x016345785d8a0000);
        if (arg0 < 0x08) {
            require(arg0 >= 0x08);
        } else {
            require(arg0 <= 0x10);
            if (arg1 < 0x01) {
                require(arg1 >= 0x01);
            } else {
                if (arg0) {
                    require(arg1 <= 0x0100 / arg0);
                    require(store_b);
                    require(store_a >= msg.value);
                    require(tx.origin == msg.sender);
                    if (store_t) {
                        require(store_t.code.length);
                        (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_t.code.length);
                        (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_u = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                        require(store_v.code.length);
                        (bool success, bytes memory ret0) = address(store_v).Unresolved_ca6ad1e4{ value: 0 }(0x3b9aca00 + tx.gasprice); // call
                        require(success);
                        if (storage_map_n[msg.sender].field_1) {
                            uint256 var_b = var_b + 0x40;
                            if (store_t) {
                                require(store_t.code.length);
                                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_t.code.length);
                                (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_u = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                uint256 var_j = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                                if (0 >= var_c) {
                                    if (!(0x1f & var_c)) {
                                        require(store_v.code.length);
                                        (bool success, bytes memory ret0) = address(store_v).Unresolved_2ef3accc{ value: 0 }(var_j); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        require(msg.value > var_c);
                                        require(arg2 <= 0x04);
                                        require(msg.value - var_c - 0x05 * arg2 * (msg.value - var_c) / 0x64 > 0x038d7ea4c68000);
                                        store_a -= 0x05 * arg2 * (msg.value - var_c) / 0x64 + var_c;
                                        store_c += 0x01;
                                        store_d += arg1;
                                        store_e += msg.value - var_c - 0x05 * arg2 * (msg.value - var_c) / 0x64;
                                        storage_map_n[msg.sender] += msg.value;
                                        require(0x20 > 0);
                                        if (0 < var_c && store_t) {
                                            require(store_t.code.length);
                                            (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            require(store_t.code.length);
                                            (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            store_u = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                            require(store_v.code.length);
                                            (bool success, bytes memory ret0) = address(store_v).randomDS_getSessionPubKeyHash(); // staticcall
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            require(var_c >= 0x08);
                                            if (0x38 >= 0x40) {
                                                uint256 var_b = 0x80 + var_b;
                                                if (store_t) {
                                                    require(store_t.code.length);
                                                    (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                    require(success);
                                                    require(ret0.length >= 0x20);
                                                    require(store_t.code.length);
                                                    (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                    require(success);
                                                    require(ret0.length >= 0x20);
                                                    store_u = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                    uint256 var_b = var_b + 0xa0;
                                                    if (!0x04 && (0 < var_c && (0x01 < var_c && (0x02 < var_c && (0x03 < var_c && store_t))))) {
                                                        if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                                            require(store_t.code.length);
                                                            (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            require(store_t.code.length);
                                                            (bool success, bytes memory ret0) = address(store_t).getAddress{ value: 0 }(); // call
                                                            require(success);
                                                            require(ret0.length >= 0x20);
                                                            store_u = address(var_c) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_u;
                                                            uint256 var_ak = 0x20 + (0x20 + (0x04 + var_b)) - (0x04 + var_b);
                                                            if (0 >= var_c) {
                                                                if (!(0x1f & var_c)) {
                                                                    require(store_v.code.length);
                                                                    (bool success, bytes memory ret0) = address(store_v).Unresolved_2ef3accc{ value: 0 }(var_ak); // call
                                                                    require(success);
                                                                    require(ret0.length >= 0x20);
                                                                    if (var_c <= (0x030d40 + (0x03e8 + 0x32 * arg0) * arg1) * tx.gasprice + 0x0de0b6b3a7640000) {
                                                                        uint256 var_c = this.code[this.code.length:this.code.length + (memory.length - var_b)];
                                                                    } else {
                                                                        uint256 var_b = 0x20 + (var_b + 0x20);
                                                                        if (var_au < 0x20) {
                                                                            bytes var_c = sha256(var_aw & ~(0x0100 ** (0x20 - var_au) - 0x01) | var_c & 0x0100 ** (0x20 - var_au) - 0x01);
                                                                            require(memory[0x20]);
                                                                            require(ret0.length >= 0x20);
                                                                            if (var_bh < 0x20) {
                                                                                uint256 var_b = var_bh + (0x20 + (var_be + (var_c + (0x20 + var_b))));
                                                                                storage_map_ab[0] = keccak256(memory[0x20 + var_b:0x20 + var_b + var_c]);
                                                                                uint256 var_b = var_b + 0x0120;
                                                                                uint256 var_b = 0x20 + (0x20 + (0x20 + var_b));
                                                                                storage_map_q[0] = var_c;
                                                                                storage_map_q[0].field_1 = var_ao;
                                                                                storage_map_q[0].field_2 = var_af;
                                                                                storage_map_q[0].field_3 = address(var_ah) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_q[0].field_3;
                                                                                storage_map_q[0].field_3 = uint16(var_cg) * 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffff & storage_map_q[0].field_3;
                                                                                storage_map_q[0].field_3 = uint16(var_ch) * 0x0100000000000000000000000000000000000000000000 | 0xffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffff & storage_map_q[0].field_3;
                                                                                storage_map_q[0].field_3 = uint8(var_ci) * 0x01000000000000000000000000000000000000000000000000 | 0xffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffffffff & storage_map_q[0].field_3;
                                                                                storage_map_q[0].field_3 = uint56(var_cj) * 0x0100000000000000000000000000000000000000000000000000 | storage_map_q[0].field_3.field_0;
                                                                                storage_map_q[0].field_4 = var_ck;
                                                                                storage_map_s[msg.sender] += 0x01;
                                                                                storage_map_s[msg.sender][storage_map_s[msg.sender]] = 0;
                                                                                require(address(store_b / 0x0100).code.length);
                                                                                (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).Unresolved_f088d547{ value: 0x05 * arg2 * (msg.value - var_c) / 0x64 / 0x02 }(0); // call
                                                                                require(success);
                                                                                require(ret0.length >= 0x20);
                                                                                require(address(store_b / 0x0100).code.length);
                                                                                (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).Unresolved_688abbf7(0x01); // staticcall
                                                                                require(success);
                                                                                require(ret0.length >= 0x20);
                                                                                if (var_c <= 0x016345785d8a0000) {
                                                                                    require(store_b);
                                                                                    if (store_h >= store_h + 0x03) {
                                                                                        store_h = store_h;
                                                                                        store_i = store_i;
                                                                                        emit RequestSubmitted(msg.sender, 0);
                                                                                    } else {
                                                                                        if (store_h >= store_g) {
                                                                                            store_h = store_h;
                                                                                            store_i = store_i;
                                                                                            emit RequestSubmitted(msg.sender, 0);
                                                                                        } else {
                                                                                            require(store_h < store_g);
                                                                                            if (store_h < store_g) {
                                                                                                require(address(this).balance >= store_a);
                                                                                                store_h = store_h;
                                                                                                store_i = store_i;
                                                                                                emit RequestSubmitted(msg.sender, 0);
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    if (address(store_b / 0x0100).code.length) {
                                                                                        (bool success, bytes memory ret0) = address(address(store_b / 0x0100)).Unresolved_3ccfd60b{ value: 0 }(0x01); // call
                                                                                    }
                                                                                    revert();
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                } else {
                                                                    require(store_v.code.length);
                                                                }
                                                            }
                                                        } else {
                                                            store_z = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
                                                            store_w = 0x01 + (var_c + var_c);
                                                            if (var_c) {
                                                                store_w[0] = var_ad;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        require(store_v.code.length);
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