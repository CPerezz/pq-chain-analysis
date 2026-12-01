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
    address store_g; // storage slot: 0x00
    bytes32 store_k; // storage slot: 0x00
    address store_i; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    bytes32[] store_j; // storage slot: 0x02
    address public creator; // storage slot: 0x05
    address public unresolved_e673df8a; // storage slot: 0x06
    bytes32 store_c; // storage slot: 0x0b
    bytes32 store_o; // storage slot: 0x0c
    bytes32 store_n; // storage slot: 0x0d
    
    mapping(uint256 => bytes32) storage_map_m; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_f; // storage slot: 0x07
    mapping(address => uint256) public getAddressBalance; // storage slot: 0x08
    mapping(bytes32 => bytes32) storage_map_e; // storage slot: 0x09
    mapping(uint256 => bytes) storage_map_d; // storage slot: 0x0a
    
    event Event_a406bb2f();
    
    /// @custom:selector    0x2f9aa1fe
    /// @custom:signature   getLotteryCount() public view returns (uint256)
    function getLotteryCount() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x76b3c8a8
    /// @custom:signature   getLotteryInfo(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getLotteryInfo(uint256 arg0) public view returns (bool) {
        return abi.encodePacked(storage_map_e[storage_map_d[arg0]].field_0, uint8(storage_map_e[storage_map_d[arg0]] / 0x0100), storage_map_e[storage_map_d[arg0]], storage_map_e[storage_map_d[arg0]].field_1, storage_map_e[storage_map_d[arg0]].field_2, storage_map_e[storage_map_d[arg0]].field_3, storage_map_e[storage_map_d[arg0]].field_4.field_0.field_0.field_0);
    }
    
    /// @custom:selector    0x90dee8dc
    /// @custom:signature   getTableInfo(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getTableInfo(uint256 arg0) public view returns (bytes memory) {
        if (arg0 <= 0) {
            require(arg0 > 0, "tableindex outof range");
        } else {
            require(arg0 <= 0x09, "tableindex outof range");
        }
        return abi.encodePacked(storage_map_f[arg0].field_0.field_0.field_0, uint8(storage_map_f[arg0] / 0x0100), storage_map_f[arg0].field_2);
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        var_c = this.code[this.code.length:this.code.length];
        if (store_g != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) >= 0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                    }
                }
            } else {
                store_k = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                store_j = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_j[0] = var_c;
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
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (store_g != 0) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_h = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = var_a + 0x40;
                    require(var_f >= 0x20);
                    if (0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) >= 0x20 + (0x44 + (0x0100000000000000000000000000000000000000000000000000000000000000 * (var_i / 0x0100000000000000000000000000000000000000000000000000000000000000) / 0x0100000000000000000000000000000000000000000000000000000000000000 + 0x02) + 0x20) + 0x20) {
                        bytes var_f = sha256(arg0);
                        require(memory[memory[0x40]]);
                        require(ret0.length >= 0x20);
                    }
                }
            } else {
                store_k = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                store_j = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_j[0] = var_c;
                }
            }
        }
    }
    
    /// @custom:selector    0x41c0e1b5
    /// @custom:signature   Unresolved_41c0e1b5() public
    function Unresolved_41c0e1b5() public {
        if (msg.sender == creator) {
            selfdestruct(creator);
        }
    }
    
    /// @custom:selector    0x6922dab8
    /// @custom:signature   Unresolved_6922dab8(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6922dab8(uint256 arg0) public payable {
        require(unresolved_e673df8a == msg.sender);
        require(arg0 < store_c);
        require(storage_map_e[storage_map_d[arg0]].field_0 == 0);
        require(storage_map_e[storage_map_d[arg0]].field_3 > 0);
        if (store_g != 0) {
            require(store_g.code.length);
            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            require(store_g.code.length);
            (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
            require(success);
            require(ret0.length >= 0x20);
            store_h = address(var_e) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
            require(store_i.code.length);
            (bool success, bytes memory ret0) = address(store_i).Unresolved_688dcfd7{ value: 0 }(0x3000000000000000000000000000000000000000000000000000000000000000); // call
            require(success);
            require(0x04 > 0);
            if (0 < var_e && store_g != 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_h = address(var_e) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).randomDS_getSessionPubKeyHash{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(var_e >= 0x08);
                if (0x38 >= 0x40) {
                    uint256 var_d = var_d + 0x80;
                    if (store_g != 0) {
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_h = address(var_e) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                        uint256 var_d = var_d + 0xa0;
                        if (!0x04 && (0 < 0x04 && (0 < var_e && (0x01 < 0x04 && (0x01 < var_e && (0x02 < 0x04 && (0x02 < var_e && (0x03 < 0x04 && (0x03 < var_e && store_g != 0))))))))) {
                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_g.code.length);
                                (bool success, bytes memory ret0) = address(store_g).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_h = address(var_e) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                uint256 var_af = 0x20 + (0x20 + (0x04 + var_d)) - (0x04 + var_d);
                                if (0 >= var_e) {
                                    if (!(0x1f & var_e)) {
                                        require(store_i.code.length);
                                        (bool success, bytes memory ret0) = address(store_i).Unresolved_2ef3accc{ value: 0 }(var_af); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        if (var_e <= 0x0de0b6b3a7640000 + tx.gasprice * 0x030d40) {
                                            uint256 var_d = var_d + 0x40;
                                            uint256 var_e = this.code[this.code.length:this.code.length + (memory.length - var_d)];
                                        } else {
                                            uint256 var_d = var_d + 0x40;
                                            if (0x01 < 0x04 && (0 < 0x04 && var_ap < 0x20)) {
                                                bytes var_e = sha256(var_ar & ~(0x0100 ** (0x20 - var_ap) - 0x01) | var_e & 0x0100 ** (0x20 - var_ap) - 0x01);
                                                require(memory[memory[0x40]]);
                                                require(ret0.length >= 0x20);
                                                if (0x02 < 0x04 && var_bb < 0x20) {
                                                    storage_map_m[0] = keccak256(memory[var_d:var_d + (var_bb + (0x20 + (var_ay + (var_e + var_d))) - var_d)]);
                                                    storage_map_e[0].field_1 = storage_map_e[0].field_1;
                                                    storage_map_e[0].field_2 = storage_map_e[0].field_2;
                                                    storage_map_e[0] = uint8(storage_map_e[0] / 0x0100) * 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & storage_map_e[0];
                                                    storage_map_e[0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[0];
                                                    storage_map_e[0].field_3 = block.timestamp;
                                                    storage_map_d[arg0] = 0;
                                                }
                                            }
                                        }
                                    } else {
                                        require(store_i.code.length);
                                    }
                                }
                            } else {
                                store_k = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                                store_j = 0x01 + (var_e + var_e);
                                if (var_e) {
                                    store_j[0] = var_y;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x91ccfbc2
    /// @custom:signature   Unresolved_91ccfbc2() public view returns (uint256)
    function Unresolved_91ccfbc2() public view returns (uint256) {
        return store_n;
    }
    
    /// @custom:selector    0xb2473f83
    /// @custom:signature   Unresolved_b2473f83() public view returns (uint256)
    function Unresolved_b2473f83() public view returns (uint256) {
        return address(this).balance;
    }
    
    /// @custom:selector    0xbb8a20e5
    /// @custom:signature   Unresolved_bb8a20e5(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bb8a20e5(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0, storage_map_e[storage_map_d[arg0]].field_5[0].field_5[0x01].field_5[0x02].field_5[0x03].field_5[0x04].field_5[0x05].field_5[0x06].field_5[0x07].field_5[0x08].field_5[0x09].field_0.field_0.field_0);
    }
    
    /// @custom:selector    0xe4725269
    /// @custom:signature   Unresolved_e4725269(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e4725269(uint256 arg0) public view returns (uint256) {
        return storage_map_d[arg0];
    }
    
    /// @custom:selector    0xf733a79a
    /// @custom:signature   Unresolved_f733a79a(uint256 arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f733a79a(uint256 arg0, address arg1, address arg2) public payable {
        require(msg.value >= storage_map_f[arg0].field_2, "Amount is to less");
        storage_map_f[arg0].field_3[storage_map_f[arg0].field_0.field_0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_f[arg0].field_3[storage_map_f[arg0].field_0.field_0];
        storage_map_f[arg0].field_3[storage_map_f[arg0].field_0.field_0] = uint8(0x01 + storage_map_f[arg0].field_3[storage_map_f[arg0].field_0.field_0].field_0) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg0].field_3[storage_map_f[arg0].field_0.field_0];
        emit Event_a406bb2f(storage_map_f[arg0].field_3[storage_map_f[arg0].field_0.field_0].field_1, storage_map_f[arg0].field_3[storage_map_f[arg0].field_0.field_0].field_0.field_0);
    }
    
    /// @custom:selector    0xfaf6efd1
    /// @custom:signature   Unresolved_faf6efd1() public view returns (uint256)
    function Unresolved_faf6efd1() public view returns (uint256) {
        return store_o;
    }
    
    /// @custom:selector    0xc1075329
    /// @custom:signature   withdrawFunds(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawFunds(address arg0, uint256 arg1) public {
        require(arg1 <= address(this).balance, "Increase amount larger than balance.");
        require(getAddressBalance[arg0] >= arg1, "out of bonusBalances");
        if (arg1 <= getAddressBalance[arg0]) {
            getAddressBalance[arg0] -= arg1;
            payable(address(arg0)).transfer(arg1);
            require(success);
        }
    }
}