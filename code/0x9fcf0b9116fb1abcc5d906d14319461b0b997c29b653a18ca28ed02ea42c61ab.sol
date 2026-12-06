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
    uint256 public constant REFUND_SPONSOR = 1118882123272064504963597703210662944567062573658;
    uint256 public constant unresolved_d8264920 = 697323163401596485410334513241460920685086001293;
    
    address store_m; // storage slot: 0x00
    bytes32 store_l; // storage slot: 0x00
    address store_k; // storage slot: 0x01
    bytes32 store_o; // storage slot: 0x01
    uint256[] store_p; // storage slot: 0x02
    address public unresolved_125e44c3; // storage slot: 0x05
    bytes32 unresolved_125e44c3e; // storage slot: 0x05
    address public UNISWAP_PAIR; // storage slot: 0x06
    bytes32 unresolved_125e44c3f; // storage slot: 0x06
    address public unresolved_73178c0d; // storage slot: 0x07
    bytes32 store_w; // storage slot: 0x07
    bytes store_d; // storage slot: 0x08
    uint64 store_c; // storage slot: 0x08
    bytes store_f; // storage slot: 0x09
    bytes store_g; // storage slot: 0x0a
    bytes store_h; // storage slot: 0x0b
    bytes32 store_e; // storage slot: 0x16
    bytes32 store_x; // storage slot: 0x17
    bytes32 unresolved_125e44c3d; // storage slot: 0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b5c
    
    mapping(uint256 => uint256) storage_map_n; // storage slot: 0x03
    mapping(uint64 => bytes32) storage_map_j; // storage slot: 0x0c
    mapping(uint64 => uint256) storage_map_i; // storage slot: 0x0d
    mapping(uint8 => uint256) storage_map_b; // storage slot: 0x0e
    mapping(uint256 => bytes32) storage_map_q; // storage slot: 0x0f
    mapping(uint256 => mapping(uint256 => address)) public investorAccounts; // storage slot: 0x10
    mapping(address => mapping(uint8 => uint256)) storage_map_s; // storage slot: 0x11
    mapping(bytes32 => uint256) storage_map_ac; // storage slot: 0x12
    mapping(bytes32 => uint256) storage_map_aa; // storage slot: 0x13
    mapping(address => uint256) public unresolved_9b071049; // storage slot: 0x14
    mapping(address => uint256) storage_map_ab; // storage slot: 0x15
    mapping(uint256 => address) public uniqueInvestors; // storage slot: 0x18
    mapping(uint256 => address) public referralAccounts; // storage slot: 0x19
    
    event GeneratedStaticSupply(uint256, uint256);
    event GeneratingRandomSupply(uint256);
    event GenerationStatus(uint64, bool);
    event LogNewProvableQuery(string);
    event WiseReservation(address, uint256, uint256);
    
    /// @custom:selector    0xe2e35000
    /// @custom:signature   _currentWiseDay() public returns (uint64)
    function _currentWiseDay() public returns (uint64) {
        require(unresolved_125e44c3.code.length);
        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(var_b); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        return uint64(var_d);
    }
    
    /// @custom:selector    0xca01a52c
    /// @custom:signature   dailyTotalInvestment(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function dailyTotalInvestment(uint256 arg0) public view returns (uint256) {
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0xe7cbe05a
    /// @custom:signature   forwardLiquidity() public
    function forwardLiquidity() public {
        require(unresolved_125e44c3.code.length);
        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(var_b); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(uint64(var_d) > 0x32, "WISE: ongoing investment phase");
        if (0x01 > 0x32) {
            require(0 == store_c, "WISE: must generate supply for all days");
            require(uint64(store_d / 0x01000000000000000000000000000000000000000000000000) == store_e, "WISE: must prepare all referrals");
            require(store_f, "WISE: must have tokens to transfer");
            require(0x0a > 0, "WISE: division by zero");
            if (store_g / 0x0a > 0x6c6b935b8bbd400000) {
                require(0x6c6b935b8bbd400000 <= store_g, "WISE: subtraction overflow");
                require(!(store_f + store_h), "WISE: multiplication overflow");
            } else {
                require(store_g / 0x0a <= store_g, "WISE: subtraction overflow");
            }
        }
    }
    
    /// @custom:selector    0x2d76991a
    /// @custom:signature   generateSupply(uint64 arg0) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function generateSupply(uint64 arg0) public {
        if (arg0 <= 0) {
            uint256 var_b = 0x20 + (0x04 + var_c) - (0x04 + var_c);
            revert("WISE: not in initial investment days range");
        } else {
            require(arg0 <= 0x32, "WISE: not in initial investment days range");
            require(storage_map_b[arg0], "WISE: no investments on that day");
            require(unresolved_125e44c3.code.length);
            (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(var_b); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(arg0 < uint64(var_h), "WISE: investment day must be in past");
            require(!uint64(store_d / 0x010000000000000000), "WISE: supply generation in progress");
            require(!storage_map_i[arg0], "WISE: supply already generated");
            store_d = arg0 * 0x010000000000000000 | 0xffffffffffffffffffffffffffffffff0000000000000000ffffffffffffffff & store_d;
            require(0x1c20 + block.timestamp >= block.timestamp, "WISE: addition overflow");
            store_d = uint64(0x1c20 + block.timestamp) * 0x0100000000000000000000000000000000 | 0xffffffffffffffff0000000000000000ffffffffffffffffffffffffffffffff & store_d;
            if (0x989680 - storage_map_j[arg0] == storage_map_j[arg0]) {
                storage_map_i[arg0] *= 0x0de0b6b3a7640000;
                store_f += storage_map_i[arg0] * 0x0de0b6b3a7640000;
                store_d = 0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & (uint64(0x01 + store_c) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000);
                emit GeneratedStaticSupply(arg0, storage_map_i[arg0]);
            } else {
                require(0x07 > 0);
                if (0 < var_h && store_k) {
                    require(store_k.code.length);
                    (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(store_k.code.length);
                    (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    store_l = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
                    require(store_m.code.length);
                    (bool success, bytes memory ret0) = address(store_m).randomDS_getSessionPubKeyHash(); // staticcall
                    require(success);
                    require(ret0.length >= 0x20);
                    require(var_h >= 0x08);
                    if (0x38 >= 0x40) {
                        uint256 var_c = 0x80 + var_c;
                        if (store_k) {
                            require(store_k.code.length);
                            (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            require(store_k.code.length);
                            (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                            require(success);
                            require(ret0.length >= 0x20);
                            store_l = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
                            if (var_h && (0x01 < var_h && (0x02 < var_h && (0x03 < var_h && store_k)))) {
                                if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                                    require(store_k.code.length);
                                    (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    require(store_k.code.length);
                                    (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                                    require(success);
                                    require(ret0.length >= 0x20);
                                    store_l = address(var_h) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
                                    if (0 >= var_h) {
                                        if (!(0x1f & var_h)) {
                                            require(store_m.code.length);
                                            (bool success, bytes memory ret0) = address(store_m).Unresolved_2ef3accc{ value: 0 }(0x40); // call
                                            require(success);
                                            require(ret0.length >= 0x20);
                                            if (var_h > 0x030d40 * tx.gasprice + 0x0de0b6b3a7640000) {
                                                uint256 var_c = 0x40 + var_c;
                                                uint256 var_i = msg.data[msg.data.length:msg.data.length + 0x08];
                                                if (var_ar < 0x20) {
                                                    bytes var_h = sha256(type(uint256).max + 0x0100 ** (0x20 - var_ar) & var_h | var_at & ~(type(uint256).max + 0x0100 ** (0x20 - var_ar)));
                                                    require(memory[0x20]);
                                                    require(ret0.length >= 0x20);
                                                    uint256 var_c = var_be + (0x20 + (0x20 + var_c + var_h + var_ba));
                                                    storage_map_n[0] = keccak256(memory[0x20 + var_c:0x20 + var_c + var_h]);
                                                    emit GeneratingRandomSupply(arg0);
                                                    emit LogNewProvableQuery(0x20 + var_c - var_c, 0x36);
                                                }
                                            }
                                        } else {
                                            require(store_m.code.length);
                                        }
                                    }
                                } else {
                                    store_o = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                                    uint256 var_c = 0x40 + var_c;
                                    store_p = 0x01 + (var_h + var_h);
                                    if (var_h) {
                                        store_p[0] = var_i;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xacdf6d35
    /// @custom:signature   investmentsOnAllDays() public view returns (bytes memory)
    function investmentsOnAllDays() public view returns (bytes memory) {
        if (0x01 > 0x32) {
            return ;
        }
    }
    
    /// @custom:selector    0xe20fbce4
    /// @custom:signature   investorAccountCount(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function investorAccountCount(uint256 arg0) public view returns (uint256) {
        return storage_map_q[arg0];
    }
    
    /// @custom:selector    0x0af5ca78
    /// @custom:signature   investorBalances(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function investorBalances(address arg0, uint256 arg1) public view returns (uint256) {
        return storage_map_s[arg0][arg1];
    }
    
    /// @custom:selector    0x3a3e8e60
    /// @custom:signature   investorsOnDay(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function investorsOnDay(uint256 arg0) public view returns (uint256) {
        if (storage_map_b[arg0]) {
            return storage_map_q[arg0];
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xcdf04564
    /// @custom:signature   myInvestmentAmount(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function myInvestmentAmount(uint256 arg0) public view returns (uint256) {
        return storage_map_s[msg.sender][arg0];
    }
    
    /// @custom:selector    0xdcd12881
    /// @custom:signature   myInvestmentAmountAllDays() public view returns (bytes memory)
    function myInvestmentAmountAllDays() public view returns (bytes memory) {
        if (0x01 > 0x32) {
            return ;
        }
    }
    
    /// @custom:selector    0xf700b14f
    /// @custom:signature   myTotalInvestmentAmount() public view returns (uint256)
    function myTotalInvestmentAmount() public view returns (uint256) {
        return unresolved_9b071049[msg.sender];
    }
    
    /// @custom:selector    0xe7f326e4
    /// @custom:signature   payoutInvestorAddress(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function payoutInvestorAddress(address arg0) public returns (uint256) {
        if (!store_c) {
            uint256 var_d = var_d;
            revert("WISE: forward liquidity first");
        } else {
            if (!store_g) {
                if (0x01 > 0x32) {
                    if (0) {
                        require(unresolved_125e44c3.code.length);
                        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_e742806a{ value: 0 }(arg0); // call
                        require(success);
                    }
                    return 0;
                } else {
                    if (storage_map_i[0x01]) {
                        require(0x056bc75e2d63100000 * storage_map_i[0x01] / storage_map_i[0x01] == 0x056bc75e2d63100000, "WISE: multiplication overflow");
                        require(storage_map_i[0x01] > 0, "WISE: division by zero");
                        if (storage_map_i[0x01] && storage_map_i[0x01]) {
                            require(0x056bc75e2d63100000 * storage_map_i[0x01] / storage_map_i[0x01] == 0x056bc75e2d63100000, "WISE: multiplication overflow");
                            require(storage_map_i[0x01], "WISE: modulo by zero");
                            require(!storage_map_i[0x01], "WISE: addition overflow");
                        }
                    }
                }
            } else {
                uint256 var_d = var_d;
                revert("WISE: forward liquidity first");
            }
        }
    }
    
    /// @custom:selector    0xffd59710
    /// @custom:signature   requestTeamFunds(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function requestTeamFunds(uint256 arg0) public {
        if (!store_c) {
            uint256 var_d = var_d;
            revert("WISE: forward liquidity first");
        } else {
            if (!store_g) {
                payable(address(0x88ecfe0a6428a104a8bde2f31ae771ae4d37f6b4)).transfer(arg0);
                require(success);
            } else {
                uint256 var_d = var_d;
                revert("WISE: forward liquidity first");
            }
        }
    }
    
    /// @custom:selector    0xf9b3a1a2
    /// @custom:signature   reserveWise(uint8[] arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function reserveWise(uint8[] arg0, address arg1) public payable {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(msg.value >= msg.data[0x04 + arg0] * 0xb1a2bc2ec50000, "WISE: investment below minimum");
        require(unresolved_125e44c3.code.length);
        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(var_e); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (0 >= var_f) {
            uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + 0x20 * msg.data[0x04 + arg0]];
            require(msg.sender != arg1, "WISE: must be a different address");
            require(!uint32(arg1.code.length), "WISE: invalid referral address");
            if (!arg1) {
                require(var_f > 0, "WISE: division by zero");
                if (var_f) {
                    require(var_f, "WISE: modulo by zero");
                }
            } else {
                if (msg.value) {
                    require(0x044c * msg.value / msg.value == 0x044c, "WISE: multiplication overflow");
                    require(0x03e8 > 0, "WISE: division by zero");
                    require(var_f > 0, "WISE: division by zero");
                    if (var_f) {
                        require(var_f, "WISE: modulo by zero");
                        if (var_f && 0 < var_f) {
                            require(0x044c * msg.value / 0x03e8 % var_f + 0x044c * msg.value / 0x03e8 / var_f >= 0x044c * msg.value / 0x03e8 / var_f, "WISE: addition overflow");
                            storage_map_s[msg.sender][uint8(var_c)] += 0x044c * msg.value / 0x03e8 % var_f + 0x044c * msg.value / 0x03e8 / var_f;
                            storage_map_b[uint8(var_c)] += 0x044c * msg.value / 0x03e8 % var_f + 0x044c * msg.value / 0x03e8 / var_f;
                            emit WiseReservation(msg.sender, uint8(var_c), 0x044c * msg.value / 0x03e8 % var_f + 0x044c * msg.value / 0x03e8 / var_f);
                            if (0x01 >= var_f) {
                                unresolved_9b071049[msg.sender] += 0x044c * msg.value / 0x03e8;
                            }
                        }
                    }
                }
            }
        } else {
            if (0 < var_f) {
                require(uint8(var_c) >= uint64(var_f), "WISE: investment day already passed");
                if (0 < var_f) {
                    require(uint8(var_c) > 0, "WISE: incorrect investment day");
                    require(0 >= var_f, "WISE: incorrect investment day");
                }
            }
        }
    }
    
    /// @custom:selector    0x4e4c7d9b
    /// @custom:signature   revokeAccess() public
    function revokeAccess() public {
        require(msg.sender == unresolved_73178c0d, "WISE: wrong sender");
        store_w = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w;
    }
    
    /// @custom:selector    0x87ca9f2a
    /// @custom:signature   supplyOnAllDays() public view returns (bytes memory)
    function supplyOnAllDays() public view returns (bytes memory) {
        if (0x01 > 0x32) {
            return ;
        }
    }
    
    /// @custom:selector    0xf70dac52
    /// @custom:signature   uniqueInvestorCount() public view returns (uint256)
    function uniqueInvestorCount() public view returns (uint256) {
        return store_x;
    }
    
    /// @custom:selector    0x0504a298
    /// @custom:signature   Unresolved_0504a298(address arg0, uint256 arg1, uint256 arg2, address arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0504a298(address arg0, uint256 arg1, uint256 arg2, address arg3) public {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
        require(success);
        require(ret0.length >= 0x20);
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3{ value: 0 }(0x7a250d5630b4cf539739df2c5dacb4c659f2488d); // call
        require(success);
        require(ret0.length >= 0x20);
        uint256 var_e = var_e + 0x60;
        if (0 < var_g && 0x01 < var_g) {
            require(0x1c20 + block.timestamp >= block.timestamp, "WISE: addition overflow");
            require(address(0x7a250d5630b4cf539739df2c5dacb4c659f2488d).code.length);
            (bool success, bytes memory ret0) = address(0x7a250d5630b4cf539739df2c5dacb4c659f2488d).Unresolved_18cbafe5{ value: 0 }(arg1); // call
            require(success);
            uint256 var_e = var_e + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
            require(ret0.length >= 0x20);
            require(var_g <= 0x0100000000);
            require(var_e + var_g + 0x20 <= var_e + ret0.length);
            require(!(var_q > 0x0100000000 | var_e + var_g + 0x20 + var_q * 0x20 > var_e + ret0.length));
            if (0x01 < var_g) {
                require(var_s >= 0xb1a2bc2ec50000 * msg.data[0x04 + arg2], "WISE: investment below minimum");
                require(unresolved_125e44c3.code.length);
                (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(address(this)); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                if (0 >= var_g) {
                    uint256 var_e = var_e + (0x20 + 0x20 * msg.data[0x04 + arg2]);
                    uint256 var_u = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + 0x20 * msg.data[0x04 + arg2]];
                    if (0x01 < var_g) {
                        require(msg.sender != arg3, "WISE: must be a different address");
                        require(!uint32(arg3.code.length), "WISE: invalid referral address");
                        if (var_s) {
                            require(0x044c * var_s / var_s == 0x044c, "WISE: multiplication overflow");
                            require(0x03e8 > 0, "WISE: division by zero");
                            require(var_g > 0, "WISE: division by zero");
                            if (var_g) {
                                require(var_g, "WISE: modulo by zero");
                                if (var_g && 0 < var_g) {
                                    require(0x044c * var_s / 0x03e8 % var_g + 0x044c * var_s / 0x03e8 / var_g >= 0x044c * var_s / 0x03e8 / var_g, "WISE: addition overflow");
                                    storage_map_s[msg.sender][uint8(var_u)] += 0x044c * var_s / 0x03e8 % var_g + 0x044c * var_s / 0x03e8 / var_g;
                                    storage_map_b[uint8(var_u)] += 0x044c * var_s / 0x03e8 % var_g + 0x044c * var_s / 0x03e8 / var_g;
                                    emit WiseReservation(msg.sender, uint8(var_u), 0x044c * var_s / 0x03e8 % var_g + 0x044c * var_s / 0x03e8 / var_g);
                                    if (0x01 >= var_g) {
                                        unresolved_9b071049[msg.sender] += 0x044c * var_s / 0x03e8;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (0 < var_g) {
                        require(uint8(var_u) >= uint64(var_g), "WISE: investment day already passed");
                        if (0 < var_g) {
                            require(uint8(var_u) > 0, "WISE: incorrect investment day");
                            require(0 >= var_g, "WISE: incorrect investment day");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1595cac0
    /// @custom:signature   Unresolved_1595cac0(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1595cac0(address arg0) public returns (uint256) {
        if (!store_c) {
            uint256 var_d = var_d;
            revert("WISE: forward liquidity first");
        } else {
            if (!store_g) {
                if (storage_map_aa[arg0]) {
                    storage_map_aa[arg0] = 0;
                    require(unresolved_125e44c3.code.length);
                    (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_e742806a{ value: 0 }(arg0); // call
                    require(success);
                }
                return storage_map_aa[arg0];
            } else {
                uint256 var_d = var_d;
                revert("WISE: forward liquidity first");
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
        if (store_k) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_k.code.length);
                (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_k.code.length);
                (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_l = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
                require(store_m.code.length);
                (bool success, bytes memory ret0) = address(store_m).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "WISE: can only be called by Oracle");
                require(uint64(store_d / 0x010000000000000000), "WISE: incorrect generation day");
                require(uint64(store_d / 0x010000000000000000) <= 0x32, "WISE: incorrect generation day");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x40 + var_a;
                    uint256 var_c = msg.data[msg.data.length:msg.data.length + 0x20];
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (0x20 + var_a + var_f);
                    if (var_f < 0x20) {
                        bytes var_f = sha256(type(uint256).max + 0x0100 ** (0x20 - var_f) & var_p | var_q & ~(type(uint256).max + 0x0100 ** (0x20 - var_f)));
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        uint256 var_a = 0x40 + var_a;
                        if (keccak256(memory[var_a + 0x20:var_a + 0x20 + var_f]) == keccak256(memory[0x20 + var_a:0x20 + var_a + var_f])) {
                            if (0x01 + (0x49 + (0x66 + (var_s >> 0xf8))) < var_f) {
                                require(0x02 + (var_t >> 0xf8) <= 0xffffffffffffffff);
                                require(var_f >= var_f);
                                bytes var_f = sha256(var_c);
                                require(memory[0x20]);
                                require(ret0.length >= 0x20);
                                if (0x66 + (var_s >> 0xf8) + 0x28 < var_f) {
                                    require(var_x >> 0xf8 == var_f);
                                    if (0 >= var_x >> 0xf8) {
                                        require(var_f >= 0x29);
                                        uint256 var_a = 0x60 + var_a;
                                        uint256 var_q = msg.data[msg.data.length:msg.data.length + 0x40];
                                        require(var_f >= 0x40);
                                    }
                                }
                            }
                        } else {
                            store_d = 0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d;
                            emit GenerationStatus(uint64((0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d) / 0x010000000000000000), 0);
                            if (!0) {
                                store_d = uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
                                require(storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] <= 0x989680, "WISE: subtraction overflow");
                                require(storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] <= 0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)], "WISE: subtraction overflow");
                                uint256 var_a = var_f + (0x20 + var_a);
                                if (0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]) {
                                    require(!storage_map_i[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)], "WISE: supply already generated!");
                                    require(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]) + storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] >= storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)], "WISE: addition overflow");
                                    require(!(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]) + storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]), "WISE: multiplication overflow");
                                }
                            } else {
                                store_d = 0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d;
                                emit GenerationStatus(uint64((0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d) / 0x010000000000000000), 0);
                            }
                        }
                    }
                }
            } else {
                store_o = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                store_p = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_p[0] = var_q;
                }
            }
        }
    }
    
    /// @custom:selector    0x2e7df3d5
    /// @custom:signature   Unresolved_2e7df3d5() public view returns (uint256)
    function Unresolved_2e7df3d5() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x32af4701
    /// @custom:signature   Unresolved_32af4701(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_32af4701(uint256 arg0) public view returns (uint256) {
        return storage_map_i[arg0];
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
        if (store_k) {
            if (address(0xa2998efd205fb9d4b4963afb70778d6354ad3a41).code.length <= 0) {
                require(store_k.code.length);
                (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(store_k.code.length);
                (bool success, bytes memory ret0) = address(store_k).getAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                store_l = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
                require(store_m.code.length);
                (bool success, bytes memory ret0) = address(store_m).cbAddress{ value: 0 }(); // call
                require(success);
                require(ret0.length >= 0x20);
                require(msg.sender == address(var_f), "WISE: can only be called by Oracle");
                require(uint64(store_d / 0x010000000000000000), "WISE: incorrect generation day");
                require(uint64(store_d / 0x010000000000000000) <= 0x32, "WISE: incorrect generation day");
                if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x45 < var_f))) {
                    uint256 var_a = 0x40 + var_a;
                    uint256 var_c = msg.data[msg.data.length:msg.data.length + 0x20];
                    require(var_f >= 0x20);
                    uint256 var_a = 0x20 + (0x20 + var_a + var_f);
                    if (var_f < 0x20) {
                        bytes var_f = sha256(type(uint256).max + 0x0100 ** (0x20 - var_f) & var_p | var_q & ~(type(uint256).max + 0x0100 ** (0x20 - var_f)));
                        require(memory[0x20]);
                        require(ret0.length >= 0x20);
                        uint256 var_a = 0x40 + var_a;
                        if (keccak256(memory[var_a + 0x20:var_a + 0x20 + var_f]) == keccak256(memory[0x20 + var_a:0x20 + var_a + var_f])) {
                            if (0x01 + (0x49 + (0x66 + (var_s >> 0xf8))) < var_f) {
                                require(0x02 + (var_t >> 0xf8) <= 0xffffffffffffffff);
                                require(var_f >= var_f);
                                bytes var_f = sha256(var_c);
                                require(memory[0x20]);
                                require(ret0.length >= 0x20);
                                if (0x66 + (var_s >> 0xf8) + 0x28 < var_f) {
                                    require(var_x >> 0xf8 == var_f);
                                    if (0 >= var_x >> 0xf8) {
                                        require(var_f >= 0x29);
                                        uint256 var_a = 0x60 + var_a;
                                        uint256 var_q = msg.data[msg.data.length:msg.data.length + 0x40];
                                        require(var_f >= 0x40);
                                        bytes var_f = sha256(type(uint256).max + 0x0100 ** (0x20 - var_f) & var_f | var_c & ~(type(uint256).max + 0x0100 ** (0x20 - var_f)));
                                        require(memory[0x20]);
                                        require(ret0.length >= 0x20);
                                        if (var_f < 0x20) {
                                            storage_map_n[arg0] = 0;
                                            uint256 var_a = var_a + 0x80;
                                            uint256 var_q = msg.data[msg.data.length:msg.data.length + 0x49];
                                            require(var_f >= 0x49);
                                        }
                                    }
                                }
                            }
                        } else {
                            store_d = 0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d;
                            emit GenerationStatus(uint64((0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d) / 0x010000000000000000), 0);
                            if (!0) {
                                store_d = uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
                                require(storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] <= 0x989680, "WISE: subtraction overflow");
                                require(storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] <= 0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)], "WISE: subtraction overflow");
                                uint256 var_a = var_f + (0x20 + var_a);
                                if (0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]) {
                                    require(!storage_map_i[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)], "WISE: supply already generated!");
                                    require(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]) + storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] >= storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)], "WISE: addition overflow");
                                    require(!(keccak256(memory[0x20 + var_a:0x20 + var_a + var_f]) % (0x989680 - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)] - storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]) + storage_map_j[uint64((uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000) / 0x010000000000000000)]), "WISE: multiplication overflow");
                                }
                            } else {
                                store_d = 0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d;
                                emit GenerationStatus(uint64((0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d) / 0x010000000000000000), 0);
                            }
                        }
                    }
                }
            } else {
                store_o = 0xa2998efd205fb9d4b4963afb70778d6354ad3a41 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_o;
                store_p = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_p[0] = var_q;
                }
            }
        }
    }
    
    /// @custom:selector    0x50adbd7a
    /// @custom:signature   Unresolved_50adbd7a(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_50adbd7a(uint256 arg0, uint256 arg1) public {
        if (!store_c) {
            uint256 var_d = var_d;
            revert("WISE: forward liquidity first");
        } else {
            if (!store_g) {
                require(arg0 < arg1, "WISE: incorrect referral batch");
                if (arg0 < arg1) {
                    storage_map_aa[storage_map_aa[referralAccounts[arg0].field_0].field_0.field_0] = 0;
                    var_b = storage_map_aa[storage_map_aa[referralAccounts[arg0].field_0].field_0.field_0].field_0.field_0;
                    if (unresolved_125e44c3.code.length) {
                        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_e742806a{ value: 0 }(var_b); // call
                    }
                    revert();
                }
            } else {
                uint256 var_d = var_d;
                revert("WISE: forward liquidity first");
            }
        }
    }
    
    /// @custom:selector    0x52ee38d1
    /// @custom:signature   Unresolved_52ee38d1() public
    function Unresolved_52ee38d1() public {
        if (!store_c) {
            uint256 var_d = var_d;
            revert("WISE: forward liquidity first");
        } else {
            if (!store_g) {
                if (!store_c) {
                    uint256 var_d = var_d;
                    revert("WISE: forward liquidity first");
                } else {
                    if (!store_g) {
                        if (0x01 > 0x32) {
                            require(unresolved_125e44c3.code.length);
                            (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_e742806a{ value: 0 }(msg.sender); // call
                            require(success);
                            if (!store_c) {
                                uint256 var_d = var_d;
                                revert("WISE: forward liquidity first");
                            } else {
                                if (!store_g) {
                                    if (storage_map_aa[msg.sender]) {
                                        storage_map_aa[msg.sender] = 0;
                                        require(unresolved_125e44c3.code.length);
                                    }
                                } else {
                                    uint256 var_d = var_d;
                                    revert("WISE: forward liquidity first");
                                }
                            }
                        } else {
                            if (storage_map_i[0x01]) {
                                require(0x056bc75e2d63100000 * storage_map_i[0x01] / storage_map_i[0x01] == 0x056bc75e2d63100000, "WISE: multiplication overflow");
                                require(storage_map_i[0x01] > 0, "WISE: division by zero");
                                if (storage_map_i[0x01] && storage_map_i[0x01]) {
                                    require(0x056bc75e2d63100000 * storage_map_i[0x01] / storage_map_i[0x01] == 0x056bc75e2d63100000, "WISE: multiplication overflow");
                                    require(storage_map_i[0x01], "WISE: modulo by zero");
                                    require(!storage_map_i[0x01], "WISE: addition overflow");
                                }
                            }
                        }
                    } else {
                        uint256 var_d = var_d;
                        revert("WISE: forward liquidity first");
                    }
                }
            } else {
                uint256 var_d = var_d;
                revert("WISE: forward liquidity first");
            }
        }
    }
    
    /// @custom:selector    0x60b5bb7f
    /// @custom:signature   Unresolved_60b5bb7f(address arg0, address arg1) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_60b5bb7f(address arg0, address arg1) public returns (uint256) {
        require(unresolved_125e44c3.code.length);
        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(var_d); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(uint64(var_f) > 0x3c, "WISE: liquidity successfully forwarded to uniswap 🦄");
        storage_map_ab[arg0] = 0;
        payable(address(arg1)).transfer(storage_map_ab[arg0]);
        require(success);
        store_f = 0;
        return storage_map_ab[arg0];
    }
    
    /// @custom:selector    0x6d9bf9e9
    /// @custom:signature   Unresolved_6d9bf9e9(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6d9bf9e9(uint256 arg0, uint256 arg1) public {
        require(unresolved_125e44c3.code.length);
        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(var_b); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(uint64(var_d) > 0x32, "WISE: ongoing investment phase");
        require(arg0 < arg1, "WISE: incorrect referral batch");
        require(uint64(store_d / 0x01000000000000000000000000000000000000000000000000) < store_e, "WISE: all referrals already prepared");
        require(store_g > 0, "WISE: division by zero");
        if (store_g && arg0 < arg1) {
            storage_map_ac[storage_map_ac[referralAccounts[arg0].field_0].field_0.field_0] = 0;
            require(0x0a > 0, "WISE: division by zero");
            if (storage_map_ac[storage_map_ac[referralAccounts[arg0].field_0].field_0.field_0] / 0x0a) {
                require(store_f / store_g * (storage_map_ac[storage_map_ac[referralAccounts[arg0].field_0].field_0.field_0] / 0x0a) / (storage_map_ac[storage_map_ac[referralAccounts[arg0].field_0].field_0.field_0] / 0x0a) == store_f / store_g, "WISE: multiplication overflow");
                storage_map_aa[storage_map_ac[storage_map_ac[referralAccounts[arg0].field_0].field_0.field_0].field_0.field_0] = store_f / store_g * (storage_map_aa[storage_map_ac[storage_map_ac[referralAccounts[arg0].field_0].field_0.field_0].field_0.field_0] / 0x0a);
                var_b = storage_map_aa[storage_map_ac[storage_map_ac[referralAccounts[arg0].field_0].field_0.field_0].field_0.field_0].field_0.field_0;
                require(unresolved_125e44c3.code.length);
                (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_4dfc7a03{ value: 0 }(var_b); // call
                require(!success, "WISE: addition overflow");
            }
        }
    }
    
    /// @custom:selector    0x938b9f91
    /// @custom:signature   Unresolved_938b9f91() public view returns (bytes memory)
    function Unresolved_938b9f91() public view returns (bytes memory) {
        if (0x01 > 0x32) {
            return ;
        }
    }
    
    /// @custom:selector    0x95d4c7bb
    /// @custom:signature   Unresolved_95d4c7bb(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_95d4c7bb(address arg0) public view returns (uint256) {
        return storage_map_ac[arg0];
    }
    
    /// @custom:selector    0xa741214a
    /// @custom:signature   Unresolved_a741214a() public
    function Unresolved_a741214a() public {
        require(uint64(store_d / 0x0100000000000000000000000000000000), "WISE: still awaiting!");
        require(uint64(store_d / 0x0100000000000000000000000000000000) < block.timestamp, "WISE: still awaiting!");
        require(uint64(store_d / 0x010000000000000000), "WISE: incorrect generation day");
        require(uint64(store_d / 0x010000000000000000) <= 0x32, "WISE: incorrect generation day");
        require(!storage_map_i[uint64(store_d / 0x010000000000000000)], "WISE: supply already generated!");
        require(unresolved_125e44c3.code.length);
        (bool success, bytes memory ret0) = address(unresolved_125e44c3).Unresolved_48e4ccab(0x20); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (uint64(var_h - uint64(store_d / 0x010000000000000000)) <= 0x01) {
            emit GenerationStatus(uint64(store_d / 0x010000000000000000), 0);
            store_d = 0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d;
        } else {
            if (unresolved_125e44c3d) {
                require(0x0de0b6b3a7640000 * unresolved_125e44c3d / unresolved_125e44c3d == 0x0de0b6b3a7640000, "WISE: multiplication overflow");
                storage_map_i[uint64(store_d / 0x010000000000000000)] = 0x0de0b6b3a7640000 * unresolved_125e44c3d;
                require(0x0de0b6b3a7640000 * unresolved_125e44c3d + store_f >= store_f, "WISE: addition overflow");
                store_f += 0x0de0b6b3a7640000 * unresolved_125e44c3d;
                store_d = uint64(store_c + 0x01) | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
                emit GeneratedStaticSupply(uint64(store_d / 0x010000000000000000), storage_map_i[uint64(store_d / 0x010000000000000000)]);
                emit GenerationStatus(uint64(store_d / 0x010000000000000000), 0x01);
                store_d = 0xffffffffffffffff00000000000000000000000000000000ffffffffffffffff & store_d;
            }
        }
    }
    
    /// @custom:selector    0xa8986fd8
    /// @custom:signature   Unresolved_a8986fd8(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a8986fd8(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        if (!store_c) {
            uint256 var_d = var_d;
            revert("WISE: forward liquidity first");
        } else {
            if (!store_g) {
                require(storage_map_b[arg0], "WISE: no investments on that day");
                require(arg1 < arg2, "WISE: incorrect investment batch");
                if (storage_map_i[arg0]) {
                    require(0x056bc75e2d63100000 * storage_map_i[arg0] / storage_map_i[arg0] == 0x056bc75e2d63100000, "WISE: multiplication overflow");
                    require(storage_map_i[arg0] > 0, "WISE: division by zero");
                    if (storage_map_i[arg0] && storage_map_i[arg0]) {
                        require(0x056bc75e2d63100000 * storage_map_i[arg0] / storage_map_i[arg0] == 0x056bc75e2d63100000, "WISE: multiplication overflow");
                        require(storage_map_i[arg0], "WISE: modulo by zero");
                        if (storage_map_i[arg0] && 0x056bc75e2d63100000 * storage_map_i[arg0] % storage_map_i[arg0]) {
                            require(0x01 + 0x056bc75e2d63100000 * storage_map_i[arg0] / storage_map_i[arg0] >= 0x056bc75e2d63100000 * storage_map_i[arg0] / storage_map_i[arg0], "WISE: addition overflow");
                        }
                    }
                }
            } else {
                uint256 var_d = var_d;
                revert("WISE: forward liquidity first");
            }
        }
    }
    
    /// @custom:selector    0xbf8579c5
    /// @custom:signature   Unresolved_bf8579c5(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bf8579c5(address arg0, address arg1) public {
        require(msg.sender == unresolved_73178c0d, "WISE: wrong sender");
        unresolved_125e44c3e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_125e44c3e | arg0;
        unresolved_125e44c3f = unresolved_125e44c3f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
    }
    
    /// @custom:selector    0xd2819ab3
    /// @custom:signature   Unresolved_d2819ab3(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d2819ab3(address arg0) public view returns (uint256) {
        return storage_map_aa[arg0];
    }
    
    /// @custom:selector    0xd70b9a49
    /// @custom:signature   Unresolved_d70b9a49() public view returns (uint256)
    function Unresolved_d70b9a49() public view returns (uint256) {
        if (0x01 > 0x32) {
            return 0;
        }
    }
    
    /// @custom:selector    0xe2179b8e
    /// @custom:signature   Unresolved_e2179b8e() public view returns (bytes memory)
    function Unresolved_e2179b8e() public view returns (bytes memory) {
        return abi.encodePacked(store_d, uint64(store_d / 0x010000000000000000), uint64(store_d / 0x0100000000000000000000000000000000), uint64(store_d / 0x01000000000000000000000000000000000000000000000000), store_f, store_g, store_h);
    }
}