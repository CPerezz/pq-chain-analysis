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
    uint256 public constant MAX_ROLL_UNDER = 96;
    uint256 public constant MIN_ROLL_UNDER = 6;
    uint256 public constant unresolved_e1e158a5 = 100000000000000000;
    
    bytes store_a; // storage slot: 0x00
    address store_f; // storage slot: 0x01
    bytes store_e; // storage slot: 0x02
    bytes store_i; // storage slot: 0x03
    bytes store_b; // storage slot: 0x06
    uint256 public maxBet; // storage slot: 0x07
    bytes store_d; // storage slot: 0x09
    
    mapping(uint256 => bytes) storage_map_g; // storage slot: 0x04
    mapping(uint256 => bytes32) storage_map_h; // storage slot: 0x0a
    mapping(address => bytes) storage_map_c; // storage slot: 0x0b
    
    event logBetStarted(address, uint256, uint256, uint256, uint256, uint256);
    event logBetSuccess(address, uint256, uint256, uint256, uint256, uint256, uint256);
    event logDeposit(address, uint256, uint256);
    event logWithdraw(address, uint256, uint256);
    
    /// @custom:selector    0x6ffcc719
    /// @custom:signature   bet(uint256 arg0, uint256 arg1) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function bet(uint256 arg0, uint256 arg1) public returns (bytes memory) {
        require(msg.sender != store_a, "caller must not be the owner");
        require(arg0 >= store_b, "stake is outside allowed limits");
        require(arg1 >= 0x06, "spinUnder must be between or equal to 11 and 91");
        require(arg1 <= 0x60, "spinUnder must be between or equal to 11 and 91");
        require(storage_map_c[msg.sender] >= arg0, "insufficient balance to cover stake");
        require(arg1 - 0x01 < 0x64, "probability must be between 0 and 100");
        require(arg1 - 0x01 > 0, "probability must be between 0 and 100");
        if (arg1 - 0x01 && arg0) {
            require((0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64 * arg0 / arg0 == (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64, "SafeMath: multiplication overflow");
            if (arg0 <= (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64 * arg0 / 0x64) {
                require(storage_map_c[store_a] >= (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64 * arg0 / 0x64 - arg0, "insufficient contract balance to cover the prize");
                if (arg0 <= storage_map_c[msg.sender]) {
                    storage_map_c[msg.sender] -= arg0;
                    require(arg0 + storage_map_c[store_a] >= storage_map_c[store_a], "SafeMath: addition overflow");
                    storage_map_c[store_a] += arg0;
                    require(0x07 > 0);
                    if (0 < var_l && store_e) {
                        require(store_e.code.length);
                        (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        require(store_e.code.length);
                        (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                        require(success);
                        require(ret0.length >= 0x20);
                        store_f = address(var_l) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                        require(store_f.code.length);
                        (bool success, bytes memory ret0) = address(store_f).randomDS_getSessionPubKeyHash(); // staticcall
                        require(success);
                        require(ret0.length >= 0x20);
                        require(var_l >= 0x08);
                        if (0x38 >= 0x40) {
                            uint256 var_c = 0x80 + var_c;
                            if (store_e) {
                                require(store_e.code.length);
                                (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(store_e.code.length);
                                (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                store_f = address(var_l) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                                uint256 var_c = var_c + 0xa0;
                                if (!0x04 && (0 < var_l && (0x01 < var_l && (0x02 < var_l && (0x03 < var_l && store_e))))) {
                                    if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                        require(store_e.code.length);
                                        (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        require(store_e.code.length);
                                        (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                                        require(success);
                                        require(ret0.length >= 0x20);
                                        store_f = address(var_l) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                                        uint256 var_al = 0x20 + (0x20 + (0x04 + var_c)) - (0x04 + var_c);
                                        if (0 >= var_l) {
                                            if (!(0x1f & var_l)) {
                                                require(store_f.code.length);
                                                (bool success, bytes memory ret0) = address(store_f).Unresolved_2ef3accc{ value: 0 }(var_al); // call
                                                require(success);
                                                require(ret0.length >= 0x20);
                                                if (var_l <= 0x030d40 * tx.gasprice + 0x0de0b6b3a7640000) {
                                                    uint256 var_l = this.code[this.code.length:this.code.length + (memory.length - var_c)];
                                                } else {
                                                    uint256 var_c = 0x20 + (var_c + 0x20);
                                                    if (var_av < 0x20) {
                                                        bytes var_l = sha256(var_ax & ~(0x0100 ** (0x20 - var_av) - 0x01) | var_l & 0x0100 ** (0x20 - var_av) - 0x01);
                                                        require(memory[0x20]);
                                                        require(ret0.length >= 0x20);
                                                        if (var_bi < 0x20) {
                                                            uint256 var_c = var_bi + (0x20 + (var_bf + (var_l + (0x20 + var_c))));
                                                            storage_map_g[0] = keccak256(memory[0x20 + var_c:0x20 + var_c + var_l]);
                                                            uint256 var_c = var_c + 0xa0;
                                                        } else {
                                                            uint256 var_c = var_bi + (0x20 + (var_bf + (var_l + (0x20 + var_c))));
                                                            storage_map_g[0] = keccak256(memory[0x20 + var_c:0x20 + var_c + var_l]);
                                                        }
                                                        storage_map_h[0] = var_l;
                                                        storage_map_h[0].field_1 = var_ap;
                                                        storage_map_h[0].field_2 = var_ag;
                                                        storage_map_h[0].field_3 = var_ai;
                                                        storage_map_h[0].field_4 = address(var_br) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_h[0].field_4;
                                                        emit logBetStarted(msg.sender, arg1, arg0, (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64 * arg0 / 0x64, (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64, storage_map_h[0]);
                                                        return abi.encodePacked(arg1, arg0, (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64 * arg0 / 0x64, (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64, storage_map_h[0]);
                                                    }
                                                }
                                            } else {
                                                require(store_f.code.length);
                                            }
                                        }
                                    } else {
                                        store_e = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        uint256 var_c = var_c + 0x40;
                                        store_i = 0x01 + (var_l + var_l);
                                        if (var_l) {
                                            store_i[0] = var_ae;
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    uint256 var_cd = 0x20 + (0x04 + var_c) - (0x04 + var_c);
                    require(0 < var_l, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                }
            } else {
                require(0 < var_l, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            }
        }
    }
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   getBalance() public view returns (uint256)
    function getBalance() public view returns (uint256) {
        return storage_map_c[msg.sender];
    }
    
    /// @custom:selector    0x136d6a39
    /// @custom:signature   getBalanceByAddress(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getBalanceByAddress(address arg0) public view returns (uint256) {
        return storage_map_c[arg0];
    }
    
    /// @custom:selector    0x9784359a
    /// @custom:signature   getPrizeAndPayout(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getPrizeAndPayout(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(arg1 - 0x01 < 0x64, "probability must be between 0 and 100");
        require(arg1 - 0x01 > 0, "probability must be between 0 and 100");
        if (arg1 - 0x01 && arg0) {
            require((0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64 * arg0 / arg0 == (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64, "SafeMath: multiplication overflow");
            return abi.encodePacked((0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64, (0x64 + 0x64 * (0x64 - (arg1 - 0x01)) / (arg1 - 0x01)) * (0x64 - store_d) / 0x64 * arg0 / 0x64);
        }
    }
    
    /// @custom:selector    0x1c47b6ed
    /// @custom:signature   houseCommissionPercentage() public view returns (uint256)
    function houseCommissionPercentage() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0xbedcf003
    /// @custom:signature   ownerBalance() public view returns (uint256)
    function ownerBalance() public view returns (uint256) {
        return storage_map_c[store_a];
    }
    
    /// @custom:selector    0xf39649ab
    /// @custom:signature   setHouseCommissionPercentage(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setHouseCommissionPercentage(uint256 arg0) public {
        require(msg.sender == store_a, "caller must be the owner");
        if (arg0 <= 0) {
            require(arg0 > 0, "houseCommissionPercentage must be between 0 and 100");
        } else {
            require(arg0 < 0x64, "houseCommissionPercentage must be between 0 and 100");
        }
        store_d = arg0;
    }
    
    /// @custom:selector    0x881eff1e
    /// @custom:signature   setMaxBet(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxBet(uint256 arg0) public {
        require(msg.sender == store_a, "caller must be the owner");
        require(arg0 > store_b, "maxBet must be bigger than minBet");
        maxBet = arg0;
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        if (store_e) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_f = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                require(storage_map_h[arg0].field_4.field_0 != 0, "query does not exist");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_p >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_k);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_p >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_u >> 0xf8);
                                if (0 >= var_u >> 0xf8) {
                                    require(var_f >= 0x29);
                                    uint256 var_a = 0x20 + (var_a + 0x40);
                                    require(var_f >= 0x40);
                                }
                            }
                        }
                        require(!0x02);
                        require(!0);
                        uint256 var_a = var_a + 0xa0;
                        if (keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff % 0x64 + 0x01 >= var_f) {
                            emit logBetSuccess(address(var_ad), keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff % 0x64 + 0x01, var_f, var_k, var_ai, var_ak, storage_map_c[address(var_ad)]);
                            storage_map_h[arg0] = 0;
                            storage_map_h[arg0].field_1 = 0;
                            storage_map_h[arg0].field_2 = 0;
                            storage_map_h[arg0].field_3 = 0;
                            storage_map_h[arg0].field_4 = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_h[arg0].field_4;
                        } else {
                            uint256 var_a = var_a + 0x40;
                            if (var_ai <= storage_map_c[store_a]) {
                                storage_map_c[store_a] -= var_ai;
                                require(var_ai + storage_map_c[address(var_ad)] >= storage_map_c[address(var_ad)], "SafeMath: addition overflow");
                                storage_map_c[address(var_ad)] += var_ai;
                                emit logBetSuccess(address(var_ad), keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff % 0x64 + 0x01, var_f, var_k, var_ai, var_ak, storage_map_c[address(var_ad)]);
                                storage_map_h[arg0] = 0;
                                storage_map_h[arg0].field_1 = 0;
                                storage_map_h[arg0].field_2 = 0;
                                storage_map_h[arg0].field_3 = 0;
                                storage_map_h[arg0].field_4 = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_h[arg0].field_4;
                            } else {
                                require(0 < var_f, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            }
                        }
                    }
                }
            } else {
                store_e = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                store_i = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_i[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public returns (uint256) {
        require(arg0 <= storage_map_c[msg.sender], "insufficient balance");
        uint256 var_c = var_c + 0x40;
        if (arg0 <= storage_map_c[msg.sender]) {
            storage_map_c[msg.sender] -= arg0;
            payable(address(msg.sender)).transfer(arg0);
            require(success);
            emit logWithdraw(msg.sender, arg0, storage_map_c[msg.sender]);
            return storage_map_c[msg.sender];
        } else {
            require(0 < var_j, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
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
        if (store_e) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_e.code.length);
                (bool success, bytes memory ret0) = address(store_e).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_f = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                require(store_f.code.length);
                (bool success, bytes memory ret0) = address(store_f).cbAddress(); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f));
                require(storage_map_h[arg0].field_4.field_0 != 0, "query does not exist");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x20 + (var_a + 0x20);
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (var_f + (0x20 + var_a));
                    if (var_f < 0x20) {
                        bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        if (0x66 + (var_p >> 0xf8) + 0x4a < var_f) {
                            require(var_f >= var_f);
                            bytes var_f = sha256(var_k);
                            require(memory[0x20]);
                            require(ret0.length >= 0x20);
                            if (0x66 + (var_p >> 0xf8) + 0x28 < var_f) {
                                require(var_f == var_u >> 0xf8);
                                if (0 >= var_u >> 0xf8) {
                                    require(var_f >= 0x29);
                                    uint256 var_a = 0x20 + (var_a + 0x40);
                                    require(var_f >= 0x40);
                                    bytes var_f = sha256(var_k & ~(0x0100 ** (0x20 - var_f) - 0x01) | var_f & 0x0100 ** (0x20 - var_f) - 0x01);
                                    require(memory[0x20]);
                                    require(ret0.length >= 0x20);
                                    if (var_f < 0x20) {
                                        storage_map_g[arg0] = 0;
                                        uint256 var_a = 0x20 + (var_a + 0x60);
                                        require(var_f >= 0x49);
                                    }
                                }
                            }
                        }
                        require(!0x02);
                        require(!0);
                        uint256 var_a = var_a + 0xa0;
                        if (keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff % 0x64 + 0x01 >= var_f) {
                            emit logBetSuccess(address(var_af), keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff % 0x64 + 0x01, var_f, var_k, var_ak, var_am, storage_map_c[address(var_af)]);
                            storage_map_h[arg0] = 0;
                            storage_map_h[arg0].field_1 = 0;
                            storage_map_h[arg0].field_2 = 0;
                            storage_map_h[arg0].field_3 = 0;
                            storage_map_h[arg0].field_4 = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_h[arg0].field_4;
                        } else {
                            uint256 var_a = var_a + 0x40;
                            if (var_ak <= storage_map_c[store_a]) {
                                storage_map_c[store_a] -= var_ak;
                                require(var_ak + storage_map_c[address(var_af)] >= storage_map_c[address(var_af)], "SafeMath: addition overflow");
                                storage_map_c[address(var_af)] += var_ak;
                                emit logBetSuccess(address(var_af), keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % 0xffffffffffffff % 0x64 + 0x01, var_f, var_k, var_ak, var_am, storage_map_c[address(var_af)]);
                                storage_map_h[arg0] = 0;
                                storage_map_h[arg0].field_1 = 0;
                                storage_map_h[arg0].field_2 = 0;
                                storage_map_h[arg0].field_3 = 0;
                                storage_map_h[arg0].field_4 = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_h[arg0].field_4;
                            } else {
                                require(0 < var_f, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            }
                        }
                    }
                }
            } else {
                store_e = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                store_i = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_i[0] = var_k;
                }
            }
        }
    }
    
    /// @custom:selector    0x88ea41b9
    /// @custom:signature   Unresolved_88ea41b9(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_88ea41b9(uint256 arg0) public {
        require(msg.sender == store_a, "caller must be the owner");
        require(arg0 < maxBet, "minBet must be between 0 and maxBet");
        store_b = arg0;
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_a;
    }
    
    /// @custom:selector    0x8f32d59b
    /// @custom:signature   Unresolved_8f32d59b() public view returns (bool)
    function Unresolved_8f32d59b() public view returns (bool) {
        return msg.sender == store_a;
    }
    
    /// @custom:selector    0x9619367d
    /// @custom:signature   Unresolved_9619367d() public view returns (uint256)
    function Unresolved_9619367d() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable returns (uint256)
    function Unresolved_d0e30db0() public payable returns (uint256) {
        require(msg.value >= 0x016345785d8a0000, "below minimum deposit");
        require(msg.value + storage_map_c[msg.sender] >= storage_map_c[msg.sender], "SafeMath: addition overflow");
        storage_map_c[msg.sender] += msg.value;
        emit logDeposit(msg.sender, msg.value, storage_map_c[msg.sender]);
        return storage_map_c[msg.sender];
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == store_a, "caller must be the owner");
        require(arg0, "new owner is the zero address");
        store_a = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_a;
    }
}