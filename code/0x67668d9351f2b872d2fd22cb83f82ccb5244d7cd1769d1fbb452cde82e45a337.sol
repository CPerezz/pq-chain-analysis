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
    address store_ad; // storage slot: 0x00
    bytes32 store_an; // storage slot: 0x00
    address store_ag; // storage slot: 0x01
    bytes32 store_ae; // storage slot: 0x01
    bytes32[] store_ao; // storage slot: 0x02
    address store_aw; // storage slot: 0x05
    bytes32 store_ab; // storage slot: 0x05
    address store_aa; // storage slot: 0x06
    bytes32 store_l; // storage slot: 0x07
    bytes32 store_y; // storage slot: 0x08
    uint16 public unresolved_f7eb24d7; // storage slot: 0x09
    uint256 public unresolved_2706a341; // storage slot: 0x0a
    uint256 public unresolved_ba1d2819; // storage slot: 0x0d
    address public unresolved_15b85d68; // storage slot: 0x0e
    bytes32 store_ai; // storage slot: 0x0e
    uint256 public unresolved_eb0241a7; // storage slot: 0x0f
    uint256 public unresolved_4f0eaf96; // storage slot: 0x11
    bytes32 store_ah; // storage slot: 0x12
    bytes32 store_d; // storage slot: 0x14
    uint8 store_ak; // storage slot: 0x14
    address store_am; // storage slot: 0x1d
    bytes32 store_ac; // storage slot: 0x1d
    address store_e; // storage slot: 0x1e
    bytes32 store_al; // storage slot: 0x1e
    uint256 public unresolved_a28b5167; // storage slot: 0x20
    uint256 public unresolved_a416f5ab; // storage slot: 0x24
    bytes32 store_c; // storage slot: 0x25
    bytes32 store_ba; // storage slot: 0x28
    bytes32 store_a; // storage slot: 0x29
    uint256 public unresolved_346dd7d5; // storage slot: 0x2d
    uint256 public unresolved_12f00e2f; // storage slot: 0x2e
    bytes32 store_aj; // storage slot: 0x72c6bfb7988af3a1efa6568f02a999bc52252641c659d85961ca3d372b57d5cf
    
    mapping(uint256 => bytes32) storage_map_az; // storage slot: 0x03
    mapping(uint256 => uint8) storage_map_ar; // storage slot: 0x0b
    mapping(address => bytes32) storage_map_ax; // storage slot: 0x0c
    mapping(bytes32 => uint256) storage_map_v; // storage slot: 0x10
    mapping(uint8 => uint256) storage_map_f; // storage slot: 0x13
    mapping(uint8 => uint256) public period; // storage slot: 0x15
    mapping(uint8 => bytes32) storage_map_x; // storage slot: 0x16
    mapping(uint8 => bytes32) storage_map_w; // storage slot: 0x17
    mapping(bytes32 => bytes32) storage_map_as; // storage slot: 0x18
    mapping(uint8 => uint256) storage_map_at; // storage slot: 0x19
    mapping(uint8 => bytes32) storage_map_t; // storage slot: 0x1a
    mapping(bytes32 => uint256) storage_map_au; // storage slot: 0x1b
    mapping(bytes32 => bytes32) storage_map_b; // storage slot: 0x1c
    mapping(address => uint8) storage_map_j; // storage slot: 0x21
    mapping(bytes32 => bytes32) storage_map_p; // storage slot: 0x22
    mapping(bytes32 => bytes32) storage_map_r; // storage slot: 0x23
    mapping(bytes32 => bytes32) storage_map_m; // storage slot: 0x26
    mapping(bytes32 => uint16) storage_map_u; // storage slot: 0x27
    mapping(uint256 => bytes32) storage_map_ay; // storage slot: 0x2a
    mapping(uint256 => bytes32) storage_map_ap; // storage slot: 0x2b
    mapping(uint256 => bytes32) storage_map_aq; // storage slot: 0x2c
    
    event AllocationAdjusted(uint256, address, uint16, uint16, uint16, uint16, uint16, uint16);
    event BetPlaced(uint256, uint256, address, uint256, uint256, uint256);
    event IncomeSentToTokensContract(uint256, uint256, address);
    event JackpotPlayStarted(uint256, uint8, address, bytes32, uint256);
    event JackpotResult(uint256, uint256, uint8, uint256, uint256, address, uint256, uint256);
    event JackpotWithdrawal(uint256, uint8, uint256, address);
    event OraclizeRandomValueVerificationWasFailed(uint256, uint256, uint8);
    event rewardPaid(uint256, address, uint256);
    event withdrawalFromMarketingFund(uint256, uint256);
    
    /// @custom:selector    0x95cc1948
    /// @custom:signature   currentKingVictoriesCounter() public view returns (uint256)
    function currentKingVictoriesCounter() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x106211d9
    /// @custom:signature   investAndPlayWithReferrer(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function investAndPlayWithReferrer(address arg0) public view {
        require(msg.value > 0);
    }
    
    /// @custom:selector    0xd49f8461
    /// @custom:signature   lastJackpotTime(uint8 arg0) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function lastJackpotTime(uint8 arg0) public view returns (uint256) {
        return storage_map_b[uint8(arg0)];
    }
    
    /// @custom:selector    0xc872d68c
    /// @custom:signature   lastUnplayedBet() public view returns (uint256)
    function lastUnplayedBet() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0xb8334960
    /// @custom:signature   payIncome() public returns (bool)
    function payIncome() public returns (bool) {
        require(store_e.code.length);
        (bool success, bytes memory ret0) = address(store_e).Unresolved_b7330cd3{ gas: gasleft() - 0x25ee, value: storage_map_f[uint8(store_d / 0x010000000000)] }(var_d); // call
        require(success);
        unresolved_2706a341 += 0x01;
        emit IncomeSentToTokensContract(0x01 + unresolved_2706a341, msg.sender, storage_map_f[uint8(store_d / 0x010000000000)]);
        storage_map_f[uint8(store_d / 0x010000000000)] = 0;
        return true;
    }
    
    /// @custom:selector    0xfd1aab35
    /// @custom:signature   placeABet() public payable
    function placeABet() public payable {
        require(unresolved_15b85d68 != msg.sender);
        require(msg.sender == tx.origin);
        require(!storage_map_j[msg.sender].field_0);
        if (store_c > unresolved_a416f5ab) {
            if (store_c > unresolved_a416f5ab) {
                if (store_l) {
                    unresolved_2706a341 += 0x01;
                    unresolved_a416f5ab += 0x01;
                    storage_map_m[unresolved_a416f5ab] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_m[unresolved_a416f5ab];
                    emit BetPlaced(unresolved_2706a341, unresolved_a416f5ab, msg.sender, msg.value, unresolved_ba1d2819, msg.value / store_l);
                    if (msg.value / store_l && (store_l * (msg.value / store_l) / (msg.value / store_l) == store_l && store_l * (msg.value / store_l) + storage_map_f[uint8(store_d / 0x010000000000000000)] >= storage_map_f[uint8(store_d / 0x010000000000000000)])) {
                        storage_map_f[uint8(store_d / 0x010000000000000000)] += store_l * (msg.value / store_l);
                        if (msg.value / store_l <= 0) {
                            require(msg.value / store_l > 0);
                        } else {
                            require(msg.value / store_l <= unresolved_f7eb24d7);
                        }
                    }
                }
            } else {
                require(store_c <= unresolved_a416f5ab);
                require(storage_map_j[storage_map_m[store_c].field_0].field_0);
                require(storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0] < block.number);
                unresolved_a28b5167 += 0x01;
                if (storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] && (store_l * storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] / storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] == store_l && (storage_map_r[storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0].field_0.field_0] + unresolved_eb0241a7 >= unresolved_eb0241a7 && store_l * storage_map_f[uint8(store_d / 0x010000000000000000)] <= storage_map_f[uint8(store_d / 0x010000000000000000)]))) {
                    storage_map_f[uint8(store_d / 0x010000000000000000)] -= store_l * storage_map_f[uint8(store_d / 0x010000000000000000)];
                    if (storage_map_p[storage_map_p[storage_map_f[uint8(store_d / 0x010000000000000000)].field_0.field_0].field_0.field_0] + unresolved_eb0241a7) {
                        if (keccak256(memory[var_f:var_f + (0x20 + var_f - var_f)]) % (storage_map_p[storage_map_p[storage_map_f[uint8(store_d / 0x010000000000000000)].field_0.field_0].field_0.field_0] + unresolved_eb0241a7) <= unresolved_eb0241a7) {
                            uint256 var_f = var_f + 0x20;
                        } else {
                            if (unresolved_eb0241a7 && store_l * unresolved_eb0241a7 / unresolved_eb0241a7 == store_l) {
                                uint256 var_f = var_f + 0x20;
                                if (memory.length < var_f && (uint8(store_d / 0x0100) > uint8(store_d / 0x0100000000) && (store_l * unresolved_eb0241a7 && (storage_map_t[uint8(store_d / 0x010000000000)].field_0 * (store_l * unresolved_eb0241a7) / (store_l * unresolved_eb0241a7) == storage_map_t[uint8(store_d / 0x010000000000)].field_0 && (storage_map_u[unresolved_15b85d68].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 / 0x02 <= storage_map_u[unresolved_15b85d68].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 && storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 / 0x02 + storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0] >= storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0]))))) {
                                    storage_map_v[storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0].field_0.field_0] += storage_map_v[storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0].field_0.field_0].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 / 0x02;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x93e84cd9
    /// @custom:signature   play() public
    function play() public {
        require(store_c <= unresolved_a416f5ab);
        require(storage_map_j[storage_map_m[store_c].field_0].field_0);
        require(storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0] < block.number);
        unresolved_a28b5167 += 0x01;
        if (storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] && (store_l * storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] / storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] == store_l && (storage_map_r[storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0].field_0.field_0] + unresolved_eb0241a7 >= unresolved_eb0241a7 && store_l * storage_map_f[uint8(store_d / 0x010000000000000000)] <= storage_map_f[uint8(store_d / 0x010000000000000000)]))) {
            storage_map_f[uint8(store_d / 0x010000000000000000)] -= store_l * storage_map_f[uint8(store_d / 0x010000000000000000)];
            if (block.number - storage_map_p[storage_map_f[uint8(store_d / 0x010000000000000000)].field_0.field_0] > 0xff) {
                uint256 var_d = var_d + 0x20;
                if (memory.length < var_d && (uint8(store_d / 0x0100) > uint8(store_d / 0x0100000000) && (store_l * storage_map_t[uint8(store_d / 0x010000000000)] && (storage_map_t[uint8(store_d / 0x010000000000)].field_0 * (store_l * storage_map_t[uint8(store_d / 0x010000000000)]) / (store_l * storage_map_t[uint8(store_d / 0x010000000000)]) == storage_map_t[uint8(store_d / 0x010000000000)].field_0 && (storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0 * (store_l * storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0]) / 0x2710 / 0x02 <= storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0 * (store_l * storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0]) / 0x2710 && storage_map_v[storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0.field_0].field_0 * (store_l * storage_map_v[storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0.field_0]) / 0x2710 / 0x02 + storage_map_v[storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0.field_0] >= storage_map_v[storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0.field_0]))))) {
                    storage_map_v[storage_map_v[storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0.field_0].field_0.field_0] += storage_map_v[storage_map_v[storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0.field_0].field_0.field_0].field_0 * (store_l * storage_map_v[storage_map_v[storage_map_u[storage_map_u[storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0].field_0.field_0].field_0.field_0].field_0.field_0]) / 0x2710 / 0x02;
                }
            }
        }
    }
    
    /// @custom:selector    0xdaf8b3dd
    /// @custom:signature   playerByBet(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function playerByBet(uint256 arg0) public view returns (address) {
        return storage_map_m[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x2cf003c2
    /// @custom:signature   referrer(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function referrer(address arg0) public view returns (address) {
        return storage_map_u[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x26a590a7
    /// @custom:signature   resetJackpotPlayIsRunning(uint8 arg0) public returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function resetJackpotPlayIsRunning(uint8 arg0) public returns (bool) {
        if (storage_map_w[uint8(arg0)] <= block.number) {
            if (block.number - storage_map_w[uint8(arg0)] > 0xc8) {
                storage_map_x[uint8(arg0)] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_x[uint8(arg0)];
            }
            return true;
        }
    }
    
    /// @custom:selector    0x2f8de810
    /// @custom:signature   tokenPriceInWei() public view returns (uint256)
    function tokenPriceInWei() public view returns (uint256) {
        return store_y;
    }
    
    /// @custom:selector    0x0cc4490d
    /// @custom:signature   Unresolved_0cc4490d() public view returns (uint256)
    function Unresolved_0cc4490d() public view returns (uint256) {
        return address(this).balance;
    }
    
    /// @custom:selector    0x0fd16148
    /// @custom:signature   Unresolved_0fd16148(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0fd16148(address arg0) public view returns (uint256) {
        return storage_map_p[arg0];
    }
    
    /// @custom:selector    0x19ab453c
    /// @custom:signature   Unresolved_19ab453c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19ab453c(address arg0) public payable {
        require(!unresolved_ba1d2819);
        require(arg0);
        require(store_aa == msg.sender);
        store_ab = 0x0bbab60c495413c870f8cabf09436bee9fe3542f | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ab;
        if (store_l) {
            require(msg.value / store_l >= 0x01);
            store_ac = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ac;
            uint256 var_a = var_a + 0x40;
            if (store_ad) {
                if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                    require(store_ad.code.length);
                    (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                    require(success);
                    require(store_ad.code.length);
                    (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                    require(success);
                    store_ae = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                    uint256 var_h = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                    if (0 >= var_f) {
                        if (!(0x1f & var_f)) {
                            require(store_ag.code.length);
                            (bool success, bytes memory ret0) = address(store_ag).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_h, unresolved_4f0eaf96); // call
                            require(success);
                            store_ah = var_f;
                            store_ai = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ai | msg.sender;
                            unresolved_eb0241a7 = 0x01;
                            unresolved_ba1d2819 = 0x01;
                            store_aj = address(0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ai | msg.sender) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_aj;
                            period[uint8(store_d / 0x0100)] = 0x015180;
                            period[uint8(store_d / 0x010000)] = 0x093a80;
                            period[uint8(store_d / 0x01000000)] = 0x278d00;
                            period[uint8(store_d / 0x0100000000)] = 0x01e13380;
                            if (uint8(store_d / 0x0100) <= uint8(store_d / 0x0100000000)) {
                                storage_map_b[uint8(store_d / 0x0100)] = block.timestamp;
                            }
                            storage_map_t[store_ak] = 0x2134 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[store_ak];
                            storage_map_t[uint8(store_d / 0x0100)] = 0x01f4 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x0100)];
                            storage_map_t[uint8(store_d / 0x010000)] = 0x012c | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x010000)];
                            storage_map_t[uint8(store_d / 0x01000000)] = 0x64 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x01000000)];
                            storage_map_t[uint8(store_d / 0x0100000000)] = 0x64 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x0100000000)];
                            storage_map_t[uint8(store_d / 0x010000000000)] = 0x01f4 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x010000000000)];
                            store_al = store_am | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_al;
                        } else {
                            require(store_ag.code.length);
                            (bool success, bytes memory ret0) = address(store_ag).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_h, unresolved_4f0eaf96); // call
                            require(success);
                        }
                    }
                } else {
                    store_an = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_an;
                    store_ao = 0x01 + (var_f + var_f);
                    if (var_f) {
                        store_ao[0] = var_n;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1c64e4dd
    /// @custom:signature   Unresolved_1c64e4dd() public view returns (bool)
    function Unresolved_1c64e4dd() public view returns (bool) {
        return uint8(store_d / 0x0100);
    }
    
    /// @custom:selector    0x1dde17c1
    /// @custom:signature   Unresolved_1dde17c1() public view returns (bool)
    function Unresolved_1dde17c1() public view returns (bool) {
        return uint8(store_d / 0x01000000);
    }
    
    /// @custom:selector    0x27dc297e
    /// @custom:signature   Unresolved_27dc297e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_27dc297e(uint256 arg0, uint256 arg1) public {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg1] + 0x1f) / 0x20) + 0x20);
        if (memory.length < var_a && store_ad) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_ae = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                require(store_ag.code.length);
                (bool success, bytes memory ret0) = address(store_ag).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                    if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_g) {
                            uint256 var_a = var_a + 0x20;
                            require(var_r >= 0x20);
                        }
                    } else {
                        if (!0x01) {
                            require(storage_map_x[storage_map_ap[arg0].field_0.field_0].field_0);
                            if (storage_map_aq[arg0]) {
                                storage_map_as[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0] = storage_map_as[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_as[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0];
                                if (storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0] + storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0] >= storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0]) {
                                    storage_map_at[storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0.field_0] += storage_map_at[storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0.field_0];
                                    unresolved_2706a341 += 0x01;
                                    storage_map_au[storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0.field_0] += 0x01;
                                    unresolved_346dd7d5 += 0x01;
                                    emit JackpotResult(unresolved_2706a341, storage_map_aq[arg0].field_0.field_0, storage_map_aq[arg0].field_0, 0x01 + unresolved_346dd7d5, storage_map_aq[arg0], storage_map_aq[arg0], keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0], storage_map_aq[arg0]);
                                    storage_map_f[storage_map_aq[arg0].field_0.field_0] = 0;
                                    storage_map_b[storage_map_aq[arg0].field_0.field_0] = block.timestamp;
                                    storage_map_x[storage_map_aq[arg0].field_0.field_0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_x[storage_map_aq[arg0].field_0.field_0];
                                }
                            }
                        } else {
                            unresolved_2706a341 += 0x01;
                            unresolved_12f00e2f += 0x01;
                            emit OraclizeRandomValueVerificationWasFailed(0x01 + unresolved_2706a341, 0x01 + unresolved_12f00e2f, storage_map_ap[arg0].field_0.field_0);
                            storage_map_x[storage_map_ap[arg0].field_0.field_0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_x[storage_map_ap[arg0].field_0.field_0];
                        }
                    }
                }
            } else {
                store_an = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_an;
                store_ao = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_ao[0] = var_v;
                }
            }
        }
    }
    
    /// @custom:selector    0x350724a9
    /// @custom:signature   Unresolved_350724a9(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_350724a9(address arg0) public returns (uint256) {
        require(store_e.code.length);
        (bool success, bytes memory ret0) = address(store_e).Unresolved_70a08231{ gas: gasleft() - 0x02c6, value: 0 }(arg0, var_d); // call
        require(success);
        return var_f;
    }
    
    /// @custom:selector    0x38bbfa50
    /// @custom:signature   Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_38bbfa50(uint256 arg0, uint256 arg1, uint256 arg2) public {
        if (store_ad) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_ae = address(var_g) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                require(store_ag.code.length);
                (bool success, bytes memory ret0) = address(store_ag).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(msg.sender == address(var_g));
                if (0 < var_g && (0x01 < var_g && 0x02 < var_g)) {
                    if ((0x0100000000000000000000000000000000000000000000000000000000000000 * (var_j / 0x0100000000000000000000000000000000000000000000000000000000000000) & 0xff00000000000000000000000000000000000000000000000000000000000000) == 0x0100000000000000000000000000000000000000000000000000000000000000) {
                        if (0x45 < var_g) {
                            uint256 var_a = var_a + 0x20;
                            require(var_g >= 0x20);
                        }
                    } else {
                        if (!0x01) {
                            require(storage_map_x[storage_map_ap[arg0].field_0.field_0].field_0);
                            if (storage_map_aq[arg0]) {
                                storage_map_as[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0] = storage_map_as[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_as[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0];
                                if (storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0] + storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0] >= storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0]) {
                                    storage_map_at[storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0.field_0] += storage_map_at[storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0.field_0];
                                    unresolved_2706a341 += 0x01;
                                    storage_map_au[storage_map_at[storage_map_ar[keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0]].field_0.field_0].field_0.field_0] += 0x01;
                                    unresolved_346dd7d5 += 0x01;
                                    emit JackpotResult(unresolved_2706a341, storage_map_aq[arg0].field_0.field_0, storage_map_aq[arg0].field_0, 0x01 + unresolved_346dd7d5, storage_map_aq[arg0], storage_map_aq[arg0], keccak256(memory[var_a:var_a + (var_g + var_a - var_a)]) % storage_map_aq[arg0], storage_map_aq[arg0]);
                                    storage_map_f[storage_map_aq[arg0].field_0.field_0] = 0;
                                    storage_map_b[storage_map_aq[arg0].field_0.field_0] = block.timestamp;
                                    storage_map_x[storage_map_aq[arg0].field_0.field_0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_x[storage_map_aq[arg0].field_0.field_0];
                                }
                            }
                        } else {
                            unresolved_2706a341 += 0x01;
                            unresolved_12f00e2f += 0x01;
                            emit OraclizeRandomValueVerificationWasFailed(0x01 + unresolved_2706a341, 0x01 + unresolved_12f00e2f, storage_map_ap[arg0].field_0.field_0);
                            storage_map_x[storage_map_ap[arg0].field_0.field_0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_x[storage_map_ap[arg0].field_0.field_0];
                        }
                    }
                }
            } else {
                store_an = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_an;
                store_ao = 0x01 + (var_g + var_g);
                if (var_g) {
                    store_ao[0] = var_u;
                }
            }
        }
    }
    
    /// @custom:selector    0x3bad360b
    /// @custom:signature   Unresolved_3bad360b() public view returns (uint256)
    function Unresolved_3bad360b() public view returns (uint256) {
        return store_e.balance;
    }
    
    /// @custom:selector    0x3c04b547
    /// @custom:signature   Unresolved_3c04b547(bool arg0) public view returns (uint16)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_3c04b547(bool arg0) public view returns (uint16) {
        return storage_map_t[uint8(arg0)].field_0.field_0;
    }
    
    /// @custom:selector    0x3d18b912
    /// @custom:signature   Unresolved_3d18b912() public
    function Unresolved_3d18b912() public {
        require(storage_map_v[msg.sender] > 0);
        payable(address(msg.sender)).transfer(storage_map_v[msg.sender]);
        require(success);
        unresolved_2706a341 += 0x01;
        emit rewardPaid(0x01 + unresolved_2706a341, msg.sender, storage_map_v[msg.sender]);
        if (storage_map_f[uint8(store_d / 0x0100000000000000)] <= storage_map_f[uint8(store_d / 0x0100000000000000)]) {
            storage_map_f[uint8(store_d / 0x0100000000000000)] -= storage_map_f[uint8(store_d / 0x0100000000000000)];
            storage_map_v[msg.sender] = 0;
        }
    }
    
    /// @custom:selector    0x41003a1c
    /// @custom:signature   Unresolved_41003a1c() public view returns (address)
    function Unresolved_41003a1c() public view returns (address) {
        return store_e;
    }
    
    /// @custom:selector    0x42923ede
    /// @custom:signature   Unresolved_42923ede() public returns (address)
    function Unresolved_42923ede() public returns (address) {
        if (store_ad) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_ae = address(var_d) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                require(store_ag.code.length);
                (bool success, bytes memory ret0) = address(store_ag).cbAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                return address(var_d);
            } else {
                store_an = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_an;
                store_ao = 0x01 + (var_d + var_d);
                if (var_d) {
                    store_ao[0] = var_f;
                }
            }
        }
    }
    
    /// @custom:selector    0x46645f5b
    /// @custom:signature   Unresolved_46645f5b(bool arg0) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_46645f5b(bool arg0) public view returns (uint256) {
        return storage_map_w[uint8(arg0)];
    }
    
    /// @custom:selector    0x4d035a6f
    /// @custom:signature   Unresolved_4d035a6f() public view returns (bool)
    function Unresolved_4d035a6f() public view returns (bool) {
        return store_ak;
    }
    
    /// @custom:selector    0x4d2b99bb
    /// @custom:signature   Unresolved_4d2b99bb(uint16 arg0, uint16 arg1, uint16 arg2, uint16 arg3, uint16 arg4, uint16 arg5) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint16", "bytes2", "int16"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    /// @param              arg5 ["uint16", "bytes2", "int16"]
    function Unresolved_4d2b99bb(uint16 arg0, uint16 arg1, uint16 arg2, uint16 arg3, uint16 arg4, uint16 arg5) public {
        require(store_aw == msg.sender);
        storage_map_t[store_ak] = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[store_ak];
        storage_map_t[uint8(store_d / 0x0100)] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x0100)];
        storage_map_t[uint8(store_d / 0x010000)] = arg2 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x010000)];
        storage_map_t[uint8(store_d / 0x01000000)] = arg3 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x01000000)];
        storage_map_t[uint8(store_d / 0x0100000000)] = arg4 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x0100000000)];
        storage_map_t[uint8(store_d / 0x010000000000)] = arg5 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000 & storage_map_t[uint8(store_d / 0x010000000000)];
        if (store_ak > uint8(store_d / 0x010000000000)) {
            require(0 == 0x2710);
            unresolved_2706a341 += 0x01;
            emit AllocationAdjusted(0x01 + unresolved_2706a341, msg.sender, storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0, storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0, storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0, storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0, storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0, storage_map_t[uint8(store_d / 0x010000000000)].field_0.field_0);
        }
    }
    
    /// @custom:selector    0x4ff1ded3
    /// @custom:signature   Unresolved_4ff1ded3(bool arg0) public view returns (address)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_4ff1ded3(bool arg0) public view returns (address) {
        return storage_map_as[uint8(arg0)].field_0.field_0;
    }
    
    /// @custom:selector    0x6353586b
    /// @custom:signature   Unresolved_6353586b(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6353586b(address arg0) public view returns (uint256) {
        return storage_map_v[arg0];
    }
    
    /// @custom:selector    0x66be735f
    /// @custom:signature   Unresolved_66be735f(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_66be735f(uint256 arg0) public view returns (address) {
        return storage_map_ar[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x6d7893a8
    /// @custom:signature   Unresolved_6d7893a8(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6d7893a8(uint256 arg0) public view returns (uint256) {
        return storage_map_aq[arg0];
    }
    
    /// @custom:selector    0x70ef48d1
    /// @custom:signature   Unresolved_70ef48d1() public view returns (bool)
    function Unresolved_70ef48d1() public view returns (bool) {
        return uint8(store_d / 0x010000);
    }
    
    /// @custom:selector    0x73e2c855
    /// @custom:signature   Unresolved_73e2c855(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_73e2c855(address arg0) public view returns (uint256) {
        return storage_map_ax[arg0];
    }
    
    /// @custom:selector    0x81f11e9c
    /// @custom:signature   Unresolved_81f11e9c() public view
    function Unresolved_81f11e9c() public view {
        require(msg.value > 0);
    }
    
    /// @custom:selector    0x8663d068
    /// @custom:signature   Unresolved_8663d068() public view returns (address)
    function Unresolved_8663d068() public view returns (address) {
        return store_am;
    }
    
    /// @custom:selector    0x8805493f
    /// @custom:signature   Unresolved_8805493f() public returns (uint256)
    function Unresolved_8805493f() public returns (uint256) {
        uint256 var_a = var_a + 0x40;
        if (store_ad) {
            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                require(store_ad.code.length);
                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                require(success);
                store_ae = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                uint256 var_h = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                if (0 >= var_f) {
                    require(store_ag.code.length);
                    (bool success, bytes memory ret0) = address(store_ag).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_h, unresolved_4f0eaf96); // call
                    require(success);
                    store_ah = var_f;
                    return var_f;
                }
            } else {
                store_an = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_an;
                store_ao = 0x01 + (var_f + var_f);
                if (var_f) {
                    store_ao[0] = var_l;
                }
            }
        }
    }
    
    /// @custom:selector    0x88b45046
    /// @custom:signature   Unresolved_88b45046() public view returns (bool)
    function Unresolved_88b45046() public view returns (bool) {
        return uint8(store_d / 0x010000000000);
    }
    
    /// @custom:selector    0x8a528efc
    /// @custom:signature   Unresolved_8a528efc(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a528efc(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_ay[arg0], storage_map_ay[arg0].field_1.field_0.field_0, storage_map_ay[arg0].field_2);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_aw;
    }
    
    /// @custom:selector    0x95a08221
    /// @custom:signature   Unresolved_95a08221() public returns (uint256)
    function Unresolved_95a08221() public returns (uint256) {
        require(store_e.code.length);
        (bool success, bytes memory ret0) = address(store_e).Unresolved_18160ddd{ gas: gasleft() - 0x02c6, value: 0 }(var_c); // call
        require(success);
        return var_e;
    }
    
    /// @custom:selector    0x99eed4ba
    /// @custom:signature   Unresolved_99eed4ba() public returns (bool)
    function Unresolved_99eed4ba() public returns (bool) {
        require(store_e.code.length);
        (bool success, bytes memory ret0) = address(store_e).Unresolved_99eed4ba{ gas: gasleft() - 0x02c6, value: 0 }(var_c); // call
        require(success);
        return var_e;
    }
    
    /// @custom:selector    0x9d4dcb83
    /// @custom:signature   Unresolved_9d4dcb83(bool arg0) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_9d4dcb83(bool arg0) public view returns (uint256) {
        return storage_map_f[uint8(arg0)];
    }
    
    /// @custom:selector    0x9d5dbb69
    /// @custom:signature   Unresolved_9d5dbb69(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9d5dbb69(address arg0) public view returns (bool) {
        return storage_map_j[arg0].field_0;
    }
    
    /// @custom:selector    0xa19ba1d2
    /// @custom:signature   Unresolved_a19ba1d2(bool arg0) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_a19ba1d2(bool arg0) public view returns (uint256) {
        return storage_map_at[uint8(arg0)];
    }
    
    /// @custom:selector    0xab5f5f13
    /// @custom:signature   Unresolved_ab5f5f13(bool arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_ab5f5f13(bool arg0) public payable {
        uint256 var_a = var_a + 0x40;
        require(store_ad.code.length);
        (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
        require(success);
        require(store_ad.code.length);
        (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
        require(success);
        store_ae = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
        uint256 var_h = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
        require(store_ag.code.length);
        (bool success, bytes memory ret0) = address(store_ag).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_h, unresolved_4f0eaf96); // call
        require(success);
        store_ah = var_f;
        require(msg.value >= var_f);
        if (uint8(arg0) < 0x01) {
            require(uint8(arg0) >= 0x01);
        } else {
            require(uint8(arg0) <= 0x04);
            if (storage_map_w[uint8(arg0)] <= block.number) {
                storage_map_x[uint8(arg0)] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_x[uint8(arg0)];
                require(!storage_map_x[uint8(arg0)].field_0);
                if (storage_map_b[uint8(arg0)] + storage_map_b[uint8(arg0)] >= storage_map_b[uint8(arg0)]) {
                    require(block.timestamp >= storage_map_b[uint8(arg0)] + storage_map_b[uint8(arg0)]);
                    uint256 var_a = var_a + 0x40;
                    if (store_ad) {
                        require(store_ad.code.length);
                        (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        require(store_ad.code.length);
                        (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                        require(success);
                        store_ae = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                        uint256 var_i = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                        var_o = var_f;
                        if (0 >= var_f) {
                            if (!(0x1f & var_f)) {
                                if (store_ag.code.length) {
                                    (bool success, bytes memory ret0) = address(store_ag).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_i, unresolved_4f0eaf96); // call
                                    if (success) {
                                        store_ah = var_f;
                                        if (msg.value >= var_f) {
                                            uint256 var_a = var_a + 0x20;
                                            if (0 < var_f) {
                                                uint256 var_a = 0x20 + (var_a + 0x20);
                                                if (memory.length >= var_a && store_ad) {
                                                    require(store_ad.code.length);
                                                    (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(store_ad.code.length);
                                                    (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    store_ae = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                                                    require(store_ag.code.length);
                                                    (bool success, bytes memory ret0) = address(store_ag).randomDS_getSessionPubKeyHash{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                    require(success);
                                                    require(var_f >= 0x08);
                                                    if (0x38 >= 0x40) {
                                                        uint256 var_a = var_a + 0x80;
                                                        uint256 var_a = var_a + 0x20;
                                                        if (store_ad) {
                                                            require(store_ad.code.length);
                                                            (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                            require(success);
                                                            require(store_ad.code.length);
                                                            (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                            require(success);
                                                            store_ae = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                                                            if (memory.length < var_a) {
                                                                if (!0x04) {
                                                                    if (0 < var_f && (0x01 < var_f && (0x02 < var_f && 0x03 < var_f))) {
                                                                        uint256 var_a = var_a + 0x20;
                                                                        if (store_ad) {
                                                                            if (address(0x146500cfd35b22e4a392fe0adc06de1a1368ed48).code.length <= 0) {
                                                                                require(store_ad.code.length);
                                                                                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                                require(success);
                                                                                require(store_ad.code.length);
                                                                                (bool success, bytes memory ret0) = address(store_ad).getAddress{ gas: gasleft() - 0x02c6, value: 0 }(); // call
                                                                                require(success);
                                                                                store_ae = address(var_f) | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
                                                                                uint256 var_ax = 0x20 + (0x20 + (0x04 + var_a)) - (0x04 + var_a);
                                                                                var_ay = var_f;
                                                                                if (0 >= var_f) {
                                                                                    if (!(0x1f & var_f)) {
                                                                                        require(store_ag.code.length);
                                                                                        (bool success, bytes memory ret0) = address(store_ag).Unresolved_2ef3accc{ gas: gasleft() - 0x02c6, value: 0 }(var_ax, unresolved_4f0eaf96); // call
                                                                                        require(success);
                                                                                        uint256 var_a = 0x20 + (var_a + 0x20);
                                                                                        if (var_bh < 0x20) {
                                                                                            bytes var_f = sha256(var_bj & ~(0x0100 ** (0x20 - var_bh) - 0x01) | var_f & 0x0100 ** (0x20 - var_bh) - 0x01);
                                                                                            require(memory[memory[0x40]]);
                                                                                            storage_map_az[0] = keccak256(memory[var_a:var_a + (var_bs + (0x20 + (var_bp + (var_f + var_a))) - var_a)]);
                                                                                            storage_map_ap[0] = uint8(arg0) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_ap[0];
                                                                                            storage_map_x[uint8(arg0)] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_x[uint8(arg0)];
                                                                                            storage_map_w[uint8(arg0)] = block.number;
                                                                                            storage_map_aq[0] = unresolved_ba1d2819;
                                                                                            unresolved_2706a341 += 0x01;
                                                                                            emit JackpotPlayStarted(0x01 + unresolved_2706a341, uint8(arg0), msg.sender, 0, storage_map_aq[0]);
                                                                                        }
                                                                                    } else {
                                                                                        require(store_ag.code.length);
                                                                                        (bool success, bytes memory ret0) = address(store_ag).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_ax, var_ba / 0x0100000000000000000000000000000000000000000000000000000000, var_ay, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_cb, var_cc); // call
                                                                                        require(success);
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                store_an = 0x146500cfd35b22e4a392fe0adc06de1a1368ed48 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_an;
                                                                                store_ao = 0x01 + (var_f + var_f);
                                                                                if (var_f) {
                                                                                    store_ao[0] = var_ao;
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
                                require(store_ag.code.length);
                                (bool success, bytes memory ret0) = address(store_ag).Unresolved_00000000{ gas: gasleft() - 0x02c6, value: 0 }(var_i, unresolved_4f0eaf96, var_o, ~(0x0100 ** (0x20 - (0x1f & var_f)) - 0x01) & var_cb, var_cg); // call
                                require(success);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xafddbbc9
    /// @custom:signature   Unresolved_afddbbc9(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_afddbbc9(uint256 arg0) public returns (bool) {
        require(store_aw == msg.sender);
        unresolved_4f0eaf96 = arg0;
        return true;
    }
    
    /// @custom:selector    0xb4979f5f
    /// @custom:signature   Unresolved_b4979f5f(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b4979f5f(address arg0) public view returns (uint256) {
        return storage_map_r[arg0];
    }
    
    /// @custom:selector    0xbf0e0364
    /// @custom:signature   Unresolved_bf0e0364(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bf0e0364(address arg0) public payable {
        require(unresolved_15b85d68 != msg.sender);
        require(msg.sender == tx.origin);
        require(!storage_map_j[msg.sender].field_0);
        if (store_c > unresolved_a416f5ab) {
            if (store_c > unresolved_a416f5ab) {
                if (store_l) {
                    unresolved_2706a341 += 0x01;
                    unresolved_a416f5ab += 0x01;
                    storage_map_m[unresolved_a416f5ab] = unresolved_a416f5ab | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_m[unresolved_a416f5ab];
                    emit BetPlaced(unresolved_2706a341, unresolved_a416f5ab, unresolved_a416f5ab, msg.value, unresolved_ba1d2819, msg.value / store_l);
                    if (msg.value / store_l && (store_l * (msg.value / store_l) / (msg.value / store_l) == store_l && store_l * (msg.value / store_l) + storage_map_f[uint8(store_d / 0x010000000000000000)] >= storage_map_f[uint8(store_d / 0x010000000000000000)])) {
                        storage_map_f[uint8(store_d / 0x010000000000000000)] += store_l * (msg.value / store_l);
                        if (msg.value / store_l <= 0) {
                            require(msg.value / store_l > 0);
                        } else {
                            require(msg.value / store_l <= unresolved_f7eb24d7);
                        }
                    }
                }
            } else {
                require(store_c <= unresolved_a416f5ab);
                require(storage_map_j[storage_map_m[store_c].field_0].field_0);
                require(storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0] < block.number);
                unresolved_a28b5167 += 0x01;
                if (storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] && (store_l * storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] / storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0] == store_l && (storage_map_r[storage_map_r[storage_map_p[storage_map_j[storage_map_m[store_c].field_0].field_0.field_0].field_0.field_0].field_0.field_0] + unresolved_eb0241a7 >= unresolved_eb0241a7 && store_l * storage_map_f[uint8(store_d / 0x010000000000000000)] <= storage_map_f[uint8(store_d / 0x010000000000000000)]))) {
                    storage_map_f[uint8(store_d / 0x010000000000000000)] -= store_l * storage_map_f[uint8(store_d / 0x010000000000000000)];
                    if (storage_map_p[storage_map_p[storage_map_f[uint8(store_d / 0x010000000000000000)].field_0.field_0].field_0.field_0] + unresolved_eb0241a7) {
                        if (keccak256(memory[var_f:var_f + (0x20 + var_f - var_f)]) % (storage_map_p[storage_map_p[storage_map_f[uint8(store_d / 0x010000000000000000)].field_0.field_0].field_0.field_0] + unresolved_eb0241a7) <= unresolved_eb0241a7) {
                            uint256 var_f = var_f + 0x20;
                        } else {
                            if (unresolved_eb0241a7 && store_l * unresolved_eb0241a7 / unresolved_eb0241a7 == store_l) {
                                uint256 var_f = var_f + 0x20;
                                if (memory.length < var_f && (uint8(store_d / 0x0100) > uint8(store_d / 0x0100000000) && (store_l * unresolved_eb0241a7 && (storage_map_t[uint8(store_d / 0x010000000000)].field_0 * (store_l * unresolved_eb0241a7) / (store_l * unresolved_eb0241a7) == storage_map_t[uint8(store_d / 0x010000000000)].field_0 && (storage_map_u[unresolved_15b85d68].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 / 0x02 <= storage_map_u[unresolved_15b85d68].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 && storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 / 0x02 + storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0] >= storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0]))))) {
                                    storage_map_v[storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0].field_0.field_0] += storage_map_v[storage_map_v[storage_map_u[unresolved_15b85d68].field_0.field_0].field_0.field_0].field_0 * (store_l * unresolved_eb0241a7) / 0x2710 / 0x02;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc0ad4133
    /// @custom:signature   Unresolved_c0ad4133() public view returns (bool)
    function Unresolved_c0ad4133() public view returns (bool) {
        return uint8(store_d / 0x0100000000);
    }
    
    /// @custom:selector    0xcff36c5c
    /// @custom:signature   Unresolved_cff36c5c(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cff36c5c(uint256 arg0) public view returns (bool) {
        return storage_map_ap[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0xd3f19d5d
    /// @custom:signature   Unresolved_d3f19d5d(bool arg0) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_d3f19d5d(bool arg0) public {
        require(storage_map_as[uint8(arg0)].field_0 == msg.sender);
        require(storage_map_at[uint8(arg0)] > 0);
        payable(address(msg.sender)).transfer(storage_map_at[uint8(arg0)]);
        require(success);
        storage_map_at[uint8(arg0)] = 0;
        unresolved_2706a341 += 0x01;
        emit JackpotWithdrawal(0x01 + unresolved_2706a341, uint8(arg0), storage_map_at[uint8(arg0)], msg.sender);
    }
    
    /// @custom:selector    0xe8732ada
    /// @custom:signature   Unresolved_e8732ada() public view returns (bool)
    function Unresolved_e8732ada() public view returns (bool) {
        return uint8(store_d / 0x0100000000000000);
    }
    
    /// @custom:selector    0xee0988ab
    /// @custom:signature   Unresolved_ee0988ab() public view returns (uint256)
    function Unresolved_ee0988ab() public view returns (uint256) {
        return store_ah;
    }
    
    /// @custom:selector    0xefc08a62
    /// @custom:signature   Unresolved_efc08a62() public view returns (uint256)
    function Unresolved_efc08a62() public view returns (uint256) {
        return store_l;
    }
    
    /// @custom:selector    0xf256b130
    /// @custom:signature   Unresolved_f256b130() public view returns (bool)
    function Unresolved_f256b130() public view returns (bool) {
        return uint8(store_d / 0x01000000000000);
    }
    
    /// @custom:selector    0xf62f6f9f
    /// @custom:signature   Unresolved_f62f6f9f(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_f62f6f9f(bool arg0) public view returns (bool) {
        return storage_map_x[uint8(arg0)].field_0;
    }
    
    /// @custom:selector    0xfb069e20
    /// @custom:signature   Unresolved_fb069e20() public view returns (bool)
    function Unresolved_fb069e20() public view returns (bool) {
        return uint8(store_d / 0x010000000000000000);
    }
    
    /// @custom:selector    0xff2be494
    /// @custom:signature   Unresolved_ff2be494() public view returns (uint256)
    function Unresolved_ff2be494() public view returns (uint256) {
        return store_ba;
    }
    
    /// @custom:selector    0x5b39925c
    /// @custom:signature   withdrawFromMarketingFund() public
    function withdrawFromMarketingFund() public {
        require(store_aw == msg.sender);
        payable(address(store_aw)).transfer(storage_map_f[uint8(store_d / 0x01000000000000)]);
        require(success);
        unresolved_2706a341 += 0x01;
        emit withdrawalFromMarketingFund(0x01 + unresolved_2706a341, storage_map_f[uint8(store_d / 0x01000000000000)]);
        storage_map_f[uint8(store_d / 0x01000000000000)] = 0;
    }
}