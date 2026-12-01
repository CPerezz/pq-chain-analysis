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
    address store_n; // storage slot: 0x00
    bytes32 store_q; // storage slot: 0x00
    bytes32 store_o; // storage slot: 0x01
    bytes32[] store_j; // storage slot: 0x02
    address public unresolved_8da5cb5b; // storage slot: 0x05
    bytes store_a; // storage slot: 0x06
    address public winnerAddress; // storage slot: 0x07
    bytes store_d; // storage slot: 0x09
    bytes32 store_g; // storage slot: 0x0b
    bytes32 store_b; // storage slot: 0x0c
    bytes32 store_h; // storage slot: 0x0d
    uint256 store_c; // storage slot: 0x0e
    bytes32 store_l; // storage slot: 0x0f
    bytes32 store_i; // storage slot: 0x10
    bytes32 store_m; // storage slot: 0x11
    uint8 store_e; // storage slot: 0x11
    
    mapping(uint256 => bytes32) storage_map_p; // storage slot: 0x03
    mapping(address => uint256) public unresolved_27e235e3; // storage slot: 0x08
    
    event Event_47cb7a68();
    
    /// @custom:selector    0xedf26d9b
    /// @custom:signature   addresses(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function addresses(uint256 arg0) public view returns (address) {
        if (!msg.value && arg0 < store_a) {
            return store_a[arg0].field_0.field_0;
        }
    }
    
    /// @custom:selector    0x28102e54
    /// @custom:signature   amountWon() public view returns (uint256)
    function amountWon() public view returns (uint256) {
        if (!msg.value) {
            return store_b;
        }
    }
    
    /// @custom:selector    0x439f5ac2
    /// @custom:signature   getEndTime() public view returns (uint256)
    function getEndTime() public view returns (uint256) {
        if (!msg.value) {
            return store_c;
        }
    }
    
    /// @custom:selector    0xfab2c469
    /// @custom:signature   getSlots() public view returns (bytes memory)
    function getSlots() public view returns (bytes memory) {
        if (!msg.value) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x11daca81
    /// @custom:signature   joinPot() public payable
    function joinPot() public payable {
        require(block.timestamp <= store_c);
        require(!store_e);
        if (0 > 0) {
            store_a += 0x01;
        }
    }
    
    /// @custom:selector    0xbe26733c
    /// @custom:signature   Kill() public
    function Kill() public {
        if (!msg.value && unresolved_8da5cb5b == msg.sender) {
            selfdestruct(unresolved_8da5cb5b);
        }
    }
    
    /// @custom:selector    0x68b6d55d
    /// @custom:signature   potSize() public view returns (uint256)
    function potSize() public view returns (uint256) {
        if (!msg.value) {
            return store_g;
        }
    }
    
    /// @custom:selector    0xf05a64bc
    /// @custom:signature   potTime() public view returns (uint256)
    function potTime() public view returns (uint256) {
        if (!msg.value) {
            return store_h;
        }
    }
    
    /// @custom:selector    0x60a59bdb
    /// @custom:signature   random_number() public view returns (uint256)
    function random_number() public view returns (uint256) {
        if (!msg.value) {
            return store_i;
        }
    }
    
    /// @custom:selector    0x387dd9e9
    /// @custom:signature   slots(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function slots(uint256 arg0) public view returns (uint256) {
        if (!msg.value && arg0 < store_d) {
            return store_d[arg0];
        }
    }
    
    /// @custom:selector    0x05e49d1d
    /// @custom:signature   Unresolved_05e49d1d(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_05e49d1d(uint256 arg0) public view returns (uint256) {
        if (!msg.value) {
            if (0 >= store_d) {
                return 0;
            } else {
                if (0 < store_d && 0 < store_a) {
                    return store_a[0].field_0.field_0;
                }
            }
        }
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public view {
        if (!msg.value && (0 < var_e && (0x01 < var_e && 0x02 < var_e))) {
            require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
            if (0x45 < var_e) {
                require(var_q >= 0x20);
            }
        }
    }
    
    /// @custom:selector    0x3197cbb6
    /// @custom:signature   Unresolved_3197cbb6() public view returns (uint256)
    function Unresolved_3197cbb6() public view returns (uint256) {
        if (!msg.value) {
            return store_c;
        }
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        if (!msg.value && (0 < var_e && (0x01 < var_e && 0x02 < var_e))) {
            require((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_f / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000);
            if (0x45 < var_e) {
                require(var_e >= 0x20);
            }
        }
    }
    
    /// @custom:selector    0x8b5b9ccc
    /// @custom:signature   Unresolved_8b5b9ccc() public view returns (bytes memory)
    function Unresolved_8b5b9ccc() public view returns (bytes memory) {
        if (!msg.value) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xcf309012
    /// @custom:signature   Unresolved_cf309012() public view returns (bool)
    function Unresolved_cf309012() public view returns (bool) {
        if (!msg.value) {
            return store_e;
        }
    }
    
    /// @custom:selector    0xfe5e1853
    /// @custom:signature   Unresolved_fe5e1853() public view returns (uint256)
    function Unresolved_fe5e1853() public view returns (uint256) {
        if (!msg.value) {
            return store_l;
        }
    }
    
    /// @custom:selector    0xfebdb9b8
    /// @custom:signature   Unresolved_febdb9b8() public payable
    function Unresolved_febdb9b8() public payable {
        require(block.timestamp >= store_c);
        require(!store_e);
        store_m = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_m;
        if (0x01 != store_a) {
            uint256 var_a = var_a + 0x20;
            if (0 < var_h) {
                uint256 var_a = var_a + 0x0420;
                if (memory.length >= var_a && (store_n && store_n.code.length)) {
                    (bool success, bytes memory ret0) = address(store_n).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                    if (success) {
                        store_o = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                        if (address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o).code.length) {
                            (bool success, bytes memory ret0) = address(address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o)).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                            if (success) {
                                uint256 var_a = var_a + 0x60;
                                uint256 var_a = var_a + 0x20;
                                if (store_n && store_n.code.length) {
                                    (bool success, bytes memory ret0) = address(store_n).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                    if (success) {
                                        store_o = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                                        if (memory.length < var_a) {
                                            if (!0x03) {
                                                if (0 < var_h && (0x01 < var_h && 0x02 < var_h)) {
                                                    uint256 var_a = var_a + 0x20;
                                                    if (store_n) {
                                                        if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                            if (store_n.code.length) {
                                                                (bool success, bytes memory ret0) = address(store_n).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                if (success) {
                                                                    store_o = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                                                                    if (!var_h && address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o).code.length) {
                                                                        (bool success, bytes memory ret0) = address(address(address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o)).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(0x40, 0x061a80); // call
                                                                        if (success && var_af < 0x20) {
                                                                            bytes var_h = sha256(type(uint256).max + 0x0100 ** (0x20 - var_af) & var_h | var_ag & ~(type(uint256).max + 0x0100 ** (0x20 - var_af)));
                                                                            if (memory[memory[0x40]]) {
                                                                                storage_map_p[0] = keccak256(memory[var_a:var_a + (var_ao + (0x20 + (0x08 + var_a + var_ak)) - var_a)]);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        } else {
                                                            store_q = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
                                                            store_j = 0x01 + (var_h + var_h);
                                                            if (var_h) {
                                                                store_j[0] = var_ay;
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
                        }
                    }
                }
            }
            revert();
        } else {
            store_c = block.timestamp + store_h;
            emit Event_47cb7a68(store_c - block.timestamp);
            store_m = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_m;
        }
    }
    
    /// @custom:selector    0x5fd8c710
    /// @custom:signature   withdrawBalance() public payable
    function withdrawBalance() public payable {
        if (unresolved_27e235e3[msg.sender] > 0) {
            unresolved_27e235e3[msg.sender] = 0;
            payable(address(msg.sender)).transfer(unresolved_27e235e3[msg.sender]);
            if (!success) {
                unresolved_27e235e3[msg.sender] += unresolved_27e235e3[msg.sender];
            }
        }
    }
}