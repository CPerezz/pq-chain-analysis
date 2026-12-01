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
    uint256 public constant minNumber = 2;
    uint256 public constant unresolved_3a4f6999 = 99;
    uint256 public constant unresolved_43c1598d = 1000000;
    uint256 public constant unresolved_e5c774de = 1000;
    
    address store_g; // storage slot: 0x00
    bytes32 store_j; // storage slot: 0x00
    address store_i; // storage slot: 0x01
    bytes32 store_h; // storage slot: 0x01
    bytes32[] store_k; // storage slot: 0x02
    bytes32 store_a; // storage slot: 0x05
    uint8 store_z; // storage slot: 0x05
    address store_x; // storage slot: 0x06
    bytes32 store_w; // storage slot: 0x06
    uint256 public unresolved_8b7afe2e; // storage slot: 0x07
    uint256 public unresolved_d667dcd7; // storage slot: 0x08
    uint256 public unresolved_b539cd55; // storage slot: 0x09
    uint256 public unresolved_23214fab; // storage slot: 0x0a
    uint256 public unresolved_9619367d; // storage slot: 0x0b
    bytes32 store_y; // storage slot: 0x0c
    uint8 store_aa; // storage slot: 0x0c
    uint256 public unresolved_befa1e2f; // storage slot: 0x0d
    uint256 public unresolved_ed62f501; // storage slot: 0x0e
    bytes32 store_l; // storage slot: 0x0f
    uint256 public unresolved_666f4cad; // storage slot: 0x10
    
    mapping(uint256 => address) storage_map_m; // storage slot: 0x11
    mapping(uint256 => bytes32) storage_map_p; // storage slot: 0x12
    mapping(uint256 => uint256) storage_map_s; // storage slot: 0x15
    mapping(uint256 => bytes32) storage_map_n; // storage slot: 0x16
    mapping(uint256 => uint256) storage_map_o; // storage slot: 0x17
    mapping(address => bytes32) storage_map_v; // storage slot: 0x19
    mapping(uint256 => uint256) storage_map_q; // storage slot: 0x1b
    
    event Event_05c30eee();
    event LogOwnerTransfer(address, uint256);
    event LogRefund(bytes32, address, uint256);
    event LogResult(uint256, bytes32, address, uint256, uint256, uint256, int256, bytes, uint256);
    
    /// @custom:selector    0xd263b7eb
    /// @custom:signature   ownerkill() public
    function ownerkill() public {
        require(address(store_a / 0x010000000000) == msg.sender);
        selfdestruct(address(store_a / 0x010000000000));
    }
    
    /// @custom:selector    0x268d50fe
    /// @custom:signature   ownerSetHouseEdge(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerSetHouseEdge(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        unresolved_d667dcd7 = arg0;
    }
    
    /// @custom:selector    0x5e968a49
    /// @custom:signature   ownerSetMaxProfitAsPercentOfHouse(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerSetMaxProfitAsPercentOfHouse(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        require(arg0 <= 0x2710);
        unresolved_23214fab = arg0;
        unresolved_b539cd55 = unresolved_23214fab * unresolved_8b7afe2e / 0x0f4240;
    }
    
    /// @custom:selector    0x6cdf4c90
    /// @custom:signature   ownerSetMinBet(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function ownerSetMinBet(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        unresolved_9619367d = arg0;
    }
    
    /// @custom:selector    0x301cf6e7
    /// @custom:signature   payoutsPaused() public view returns (bool)
    function payoutsPaused() public view returns (bool) {
        return uint8(store_a / 0x0100000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x126596e7
    /// @custom:signature   Unresolved_126596e7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_126596e7(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        if (store_g) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_h = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).setCustomGasPrice{ gas: gasleft() - 0x02c6, value: 0 }(arg0); // call
                require(success);
            } else {
                store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                store_k = 0x01 + (var_d + var_d);
                if (var_d) {
                    store_k[0] = var_g;
                }
            }
        }
    }
    
    /// @custom:selector    0x15c12d4d
    /// @custom:signature   Unresolved_15c12d4d() public view returns (uint256)
    function Unresolved_15c12d4d() public view returns (uint256) {
        return store_l;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg1] + 0x1f) / 0x20) + 0x20);
        if (memory.length < var_a && store_g) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_h = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                require(0x01 != uint8(store_a / 0x0100000000000000000000000000000000000000000000000000));
                if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                    if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_g) {
                            uint256 var_a = var_a + 0x20;
                            require(var_q >= 0x20);
                        }
                    } else {
                        if (!0x01) {
                            require(storage_map_m[arg0].field_0);
                            storage_map_n[arg0] = keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]);
                            storage_map_o[arg0] = 0x01 + keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]) % 0x64;
                            emit Event_05c30eee(0x40, 0x01 + keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]) % 0x64, 0x06, 0x52616e646f6d0000000000000000000000000000000000000000000000000000);
                            storage_map_p[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_p[arg0] | storage_map_p[arg0].field_0;
                            storage_map_p[arg0] = storage_map_p[arg0] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
                            storage_map_q[arg0] = storage_map_q[arg0];
                            storage_map_q[arg0] = 0;
                            require(storage_map_q[arg0] <= unresolved_ed62f501);
                            unresolved_ed62f501 -= storage_map_q[arg0];
                            storage_map_s[arg0] = storage_map_s[arg0];
                            storage_map_s[arg0] = 0;
                            unresolved_befa1e2f += 0x01;
                            unresolved_666f4cad += storage_map_s[arg0];
                            if (!storage_map_o[arg0] && (!storage_map_o[arg0] && !storage_map_o[arg0])) {
                                emit LogResult(keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]), storage_map_n[arg0], storage_map_n[arg0].field_0, storage_map_n[arg0], storage_map_n[arg0], storage_map_n[arg0], 0x03, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))) - var_a, storage_map_n[arg0], var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_y);
                                payable(address(storage_map_s[arg0].field_0)).transfer(storage_map_s[arg0]);
                                if (!success) {
                                    emit LogResult(keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]), storage_map_n[arg0], storage_map_n[arg0].field_0, storage_map_n[arg0], storage_map_n[arg0], storage_map_n[arg0], 0x04, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))) - var_a, storage_map_n[arg0], var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_y);
                                    require(storage_map_s[arg0] + storage_map_s[arg0] >= storage_map_s[arg0]);
                                    storage_map_v[storage_map_p[arg0].field_0] += storage_map_v[storage_map_p[arg0].field_0];
                                }
                            }
                        } else {
                            if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                    if (0x45 < var_g) {
                                        uint256 var_a = var_a + 0x20;
                                        require(var_q >= 0x20);
                                    }
                                } else {
                                    emit Event_05c30eee(0x20 + (0x20 + var_a) - var_a, 0x2711, 0x20, 0x72616e646f6d44535f70726f6f665665726966795f5f72657475726e436f6465);
                                    revert();
                                }
                            }
                        }
                    }
                }
            } else {
                store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                store_k = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_k[0] = var_v;
                }
            }
        }
    }
    
    /// @custom:selector    0x31375242
    /// @custom:signature   Unresolved_31375242(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_31375242(address arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        store_w = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        if (store_g) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_g.code.length);
                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_h = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                require(store_i.code.length);
                (bool success, bytes memory ret0) = address(store_i).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                require(0x01 != uint8(store_a / 0x0100000000000000000000000000000000000000000000000000));
                if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                    if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_g) {
                            uint256 var_a = var_a + 0x20;
                            require(var_g >= 0x20);
                        }
                    } else {
                        if (!0x01) {
                            require(storage_map_m[arg0].field_0);
                            storage_map_n[arg0] = keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]);
                            storage_map_o[arg0] = 0x01 + keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]) % 0x64;
                            emit Event_05c30eee(0x40, 0x01 + keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]) % 0x64, 0x06, 0x52616e646f6d0000000000000000000000000000000000000000000000000000);
                            storage_map_p[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_p[arg0] | storage_map_p[arg0].field_0;
                            storage_map_p[arg0] = storage_map_p[arg0] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
                            storage_map_q[arg0] = storage_map_q[arg0];
                            storage_map_q[arg0] = 0;
                            require(storage_map_q[arg0] <= unresolved_ed62f501);
                            unresolved_ed62f501 -= storage_map_q[arg0];
                            storage_map_s[arg0] = storage_map_s[arg0];
                            storage_map_s[arg0] = 0;
                            unresolved_befa1e2f += 0x01;
                            unresolved_666f4cad += storage_map_s[arg0];
                            if (!storage_map_o[arg0] && (!storage_map_o[arg0] && !storage_map_o[arg0])) {
                                emit LogResult(keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]), storage_map_n[arg0], storage_map_n[arg0].field_0, storage_map_n[arg0], storage_map_n[arg0], storage_map_n[arg0], 0x03, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))) - var_a, storage_map_n[arg0], var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_x);
                                payable(address(storage_map_s[arg0].field_0)).transfer(storage_map_s[arg0]);
                                if (!success) {
                                    emit LogResult(keccak256(memory[var_a:var_a + (var_g + (var_g + var_a) - var_a)]), storage_map_n[arg0], storage_map_n[arg0].field_0, storage_map_n[arg0], storage_map_n[arg0], storage_map_n[arg0], 0x04, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))) - var_a, storage_map_n[arg0], var_g, ~(0x0100 ** (0x20 - (0x1f & var_g)) - 0x01) & var_x);
                                    require(storage_map_s[arg0] + storage_map_s[arg0] >= storage_map_s[arg0]);
                                    storage_map_v[storage_map_p[arg0].field_0] += storage_map_v[storage_map_p[arg0].field_0];
                                }
                            }
                        } else {
                            if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                                if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_h / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                                    if (0x45 < var_g) {
                                        uint256 var_a = var_a + 0x20;
                                        require(var_g >= 0x20);
                                    }
                                } else {
                                    emit Event_05c30eee(0x20 + (0x20 + var_a) - var_a, 0x2711, 0x20, 0x72616e646f6d44535f70726f6f665665726966795f5f72657475726e436f6465);
                                    revert();
                                }
                            }
                        }
                    }
                }
            } else {
                store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                store_k = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_k[0] = var_u;
                }
            }
        }
    }
    
    /// @custom:selector    0x3c314a91
    /// @custom:signature   Unresolved_3c314a91(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3c314a91(address arg0) public view returns (uint256) {
        return storage_map_v[arg0];
    }
    
    /// @custom:selector    0x4025b5a8
    /// @custom:signature   Unresolved_4025b5a8(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4025b5a8(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        unresolved_8b7afe2e = arg0;
    }
    
    /// @custom:selector    0x4b7fcee7
    /// @custom:signature   Unresolved_4b7fcee7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4b7fcee7(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        store_a = store_a & 0xffffffffffff00ffffffffffffffffffffffffffffffffffffffffffffffffff | 0x0100000000000000000000000000000000000000000000000000 * arg0;
    }
    
    /// @custom:selector    0x4f44728d
    /// @custom:signature   Unresolved_4f44728d(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4f44728d(address arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        store_a = store_a & 0xffffffffffffff0000000000000000000000000000000000000000ffffffffff | 0x010000000000 * arg0;
    }
    
    /// @custom:selector    0x61d027b3
    /// @custom:signature   Unresolved_61d027b3() public view returns (address)
    function Unresolved_61d027b3() public view returns (address) {
        return store_x;
    }
    
    /// @custom:selector    0x6eacd48a
    /// @custom:signature   Unresolved_6eacd48a(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6eacd48a(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        store_a = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_a;
    }
    
    /// @custom:selector    0x7072a977
    /// @custom:signature   Unresolved_7072a977() public view returns (uint32)
    function Unresolved_7072a977() public view returns (uint32) {
        return uint32(store_a / 0x0100);
    }
    
    /// @custom:selector    0x7ac37d58
    /// @custom:signature   Unresolved_7ac37d58(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7ac37d58(address arg0, uint256 arg1) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        require(arg1 <= unresolved_8b7afe2e);
        unresolved_8b7afe2e -= arg1;
        unresolved_b539cd55 = unresolved_23214fab * unresolved_8b7afe2e / 0x0f4240;
        payable(address(arg0)).transfer(arg1);
        require(success);
        emit LogOwnerTransfer(arg0, arg1);
    }
    
    /// @custom:selector    0x89750aa5
    /// @custom:signature   Unresolved_89750aa5(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_89750aa5(uint256 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        store_y = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_y;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return address(store_a / 0x010000000000);
    }
    
    /// @custom:selector    0xa5f4af33
    /// @custom:signature   Unresolved_a5f4af33() public returns (bool)
    function Unresolved_a5f4af33() public returns (bool) {
        require(0x01 != uint8(store_a / 0x0100000000000000000000000000000000000000000000000000));
        storage_map_v[msg.sender] = 0;
        payable(address(msg.sender)).transfer(storage_map_v[msg.sender]);
        if (!success) {
            storage_map_v[msg.sender] = storage_map_v[msg.sender];
            return false;
        } else {
            return true;
        }
    }
    
    /// @custom:selector    0xc3de1ab9
    /// @custom:signature   Unresolved_c3de1ab9() public view returns (bool)
    function Unresolved_c3de1ab9() public view returns (bool) {
        return store_z;
    }
    
    /// @custom:selector    0xcf832ce2
    /// @custom:signature   Unresolved_cf832ce2(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_cf832ce2(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        require(arg2 <= unresolved_ed62f501);
        unresolved_ed62f501 -= arg2;
        payable(address(arg1)).transfer(arg3);
        require(success);
        emit LogRefund(arg0, arg1, arg3);
    }
    
    /// @custom:selector    0xd207e757
    /// @custom:signature   Unresolved_d207e757(uint32 arg0) public
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_d207e757(uint32 arg0) public {
        require(address(store_a / 0x010000000000) == msg.sender);
        store_a = store_a & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000ff | 0x0100 * arg0;
    }
    
    /// @custom:selector    0xdc6dd152
    /// @custom:signature   Unresolved_dc6dd152(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_dc6dd152(uint256 arg0) public payable {
        require(0x01 != store_z);
        require(0x01 <= arg0);
        require(0x01 <= arg0);
        if (arg0 - 0x01) {
            if ((msg.value * (0x64 - (arg0 - 0x01)) / (arg0 - 0x01) + msg.value) * unresolved_d667dcd7 / 0x03e8 - msg.value > unresolved_b539cd55) {
                require((msg.value * (0x64 - (arg0 - 0x01)) / (arg0 - 0x01) + msg.value) * unresolved_d667dcd7 / 0x03e8 - msg.value <= unresolved_b539cd55);
                uint256 var_a = var_a + 0x20;
                require(0x07 > 0);
                if (0 < var_h) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    if (memory.length >= var_a && store_g) {
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        require(store_g.code.length);
                        (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        store_h = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                        require(store_i.code.length);
                        (bool success, bytes memory ret0) = address(store_i).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        uint256 var_a = var_a + 0x60;
                        uint256 var_a = var_a + 0x20;
                        if (store_g) {
                            require(store_g.code.length);
                            (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            require(store_g.code.length);
                            (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            require(success);
                            store_h = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                            if (memory.length < var_a) {
                                if (!0x03) {
                                    if (0 < var_h && (0x01 < var_h && 0x02 < var_h)) {
                                        uint256 var_a = var_a + 0x20;
                                        if (store_g) {
                                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                require(store_g.code.length);
                                                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                require(store_g.code.length);
                                                (bool success, bytes memory ret0) = address(store_g).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                require(success);
                                                store_h = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                                                uint32 var_ab = uint32(store_a / 0x0100);
                                                uint256 var_ac = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                var_ad = var_h;
                                                if (0 >= var_h) {
                                                    if (!(0x1f & var_h)) {
                                                        require(store_i.code.length);
                                                        (bool success, bytes memory ret0) = address(store_i).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_ac, var_ab); // call
                                                        require(success);
                                                        uint256 var_a = var_a + 0x20;
                                                        if (memory.length < var_a) {
                                                            uint256 var_a = var_a + (0x20 + 0x20 * var_h);
                                                            if (!var_h) {
                                                                if (memory.length >= var_a) {
                                                                    uint256 var_a = 0x20 + (memory.length + 0x20);
                                                                    if (0x01 <= 0 && 0 >= var_h) {
                                                                        uint256 var_al = 0x20 + (0x20 + (0x20 + (0x20 + (0x04 + var_a)))) - (0x04 + var_a);
                                                                        if (0 >= var_h) {
                                                                            if (!(0x1f & var_h)) {
                                                                                if (0 >= var_ap) {
                                                                                    if (!(0x1f & var_ap)) {
                                                                                        require(store_i.code.length);
                                                                                        (bool success, bytes memory ret0) = address(store_i).Unresolved_c55c1cb6{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                        require(success);
                                                                                        if (var_aq < 0x20) {
                                                                                            bytes var_h = sha256(var_ar & ~(0x0100 ** (0x20 - var_aq) - 0x01) | var_h & 0x0100 ** (0x20 - var_aq) - 0x01);
                                                                                            require(memory[memory[0x40]]);
                                                                                        }
                                                                                    } else {
                                                                                        require(store_i.code.length);
                                                                                        (bool success, bytes memory ret0) = address(store_i).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                        require(success);
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                if (0 < var_ap) {
                                                                                    require(store_i.code.length);
                                                                                    (bool success, bytes memory ret0) = address(store_i).Unresolved_00000000{ gas: gasleft() - 0x25ee, value: var_h }(0, var_al); // call
                                                                                    require(success);
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                uint256 var_a = var_a + 0x20;
                                                            }
                                                        }
                                                    } else {
                                                        require(store_i.code.length);
                                                        (bool success, bytes memory ret0) = address(store_i).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_ac, var_ab, var_ad, ~(0x0100 ** (0x20 - (0x1f & var_h)) - 0x01) & var_bp, var_bq); // call
                                                        require(success);
                                                    }
                                                }
                                            } else {
                                                store_j = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
                                                store_k = 0x01 + (var_h + var_h);
                                                if (var_h) {
                                                    store_k[0] = var_v;
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    uint256 var_a = var_a + 0x20;
                                }
                            }
                        }
                    }
                }
            } else {
                if (arg0 >= 0x02) {
                    require(arg0 >= 0x02);
                }
            }
        }
    }
    
    /// @custom:selector    0xf09c25e6
    /// @custom:signature   Unresolved_f09c25e6(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f09c25e6(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg1] + 0x1f) / 0x20) + 0x20);
        return 0x01 + keccak256(memory[var_a:var_a + (var_i + (0x20 + var_a) - var_a)]) % 0x64;
    }
    
    /// @custom:selector    0x963d2637
    /// @custom:signature   verifyProof() public view returns (bool)
    function verifyProof() public view returns (bool) {
        return store_aa;
    }
}