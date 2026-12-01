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
    uint256 public unresolved_a607ae5f; // storage slot: 0x00
    uint256 public unresolved_8fb41e9b; // storage slot: 0x01
    uint256 store_ad; // storage slot: 0x02
    uint256 store_w; // storage slot: 0x03
    uint64 store_j; // storage slot: 0x03
    address public unresolved_9a24cc57; // storage slot: 0x04
    bytes32 store_v; // storage slot: 0x04
    uint256 public unresolved_1d167da4; // storage slot: 0x05
    uint64 store_k; // storage slot: 0x05
    bytes32 store_u; // storage slot: 0x06
    uint32 store_b; // storage slot: 0x06
    uint8 store_f; // storage slot: 0x06
    uint8 store_y; // storage slot: 0x06
    uint8 store_z; // storage slot: 0x06
    bytes32 store_e; // storage slot: 0x1131
    bytes32 store_af; // storage slot: 0x2331
    bytes32 store_aa; // storage slot: 0x3858
    bytes32 store_c; // storage slot: 0x38a1
    bytes32 store_a; // storage slot: 0x521c
    bytes32 store_ac; // storage slot: 0x6a5d
    bytes32 store_ab; // storage slot: 0x70a6
    bytes32 store_n; // storage slot: 0x8871
    bytes32 store_r; // storage slot: 0x93e4
    bytes32 store_ae; // storage slot: 0x9f79
    bytes32 store_o; // storage slot: 0xab0c
    bytes32 store_q; // storage slot: 0xc342
    bytes32 store_g; // storage slot: 0xcb52
    bytes32 store_m; // storage slot: 0xd297
    bytes32 store_s; // storage slot: 0xd6fb
    bytes32 store_ag; // storage slot: 0xd79c
    bytes32 store_x; // storage slot: 0xd9b5
    bytes32 store_t; // storage slot: 0xece6
    bytes32 store_p; // storage slot: 0xee13
    
    error ZeroRewardAmount();
    
    /// @custom:selector    0x046cd0eb
    /// @custom:signature   Unresolved_046cd0eb(uint256 arg0, uint256 arg1) public payable
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_046cd0eb(uint256 arg0, uint256 arg1) public payable {
        if (!store_a && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0140);
            require(0x0104 <= msg.data.length);
            require(0x0144 <= msg.data.length);
            uint256 var_a = this.code[0x31dc:0x31dc + 0x20];
            uint256 var_a = this.code[0x323c:0x323c + 0x20];
            uint256 var_a = this.code[0x327c:0x327c + 0x20];
            (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
            (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
            require(success & (arg9 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001 & (success & (arg8 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001 & success)) & 0x01 & success), CustomError_a54f8e27());
            uint256 var_m = msg.data[0x04:0x04 + 0x0100];
            uint256 var_a = this.code[0x32bc:0x32bc + 0x20];
            uint256 var_a = this.code[0x32dc:0x32dc + 0x20];
            uint256 var_a = this.code[0x32fc:0x32fc + 0x20];
            (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
            require(var_m & success, CustomError_7fcdd1f4());
        }
    }
    
    /// @custom:selector    0x0cb2b9f7
    /// @custom:signature   Unresolved_0cb2b9f7(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0cb2b9f7(uint256 arg0) public pure returns (uint256) {
        if (0xb9 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x1173052fb0754d54120286fe5895c71e0a4f6adf26e3d14eb359e30f1a61dd9f;
        }
    }
    
    /// @custom:selector    0x0f5ba5b1
    /// @custom:signature   Unresolved_0f5ba5b1(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0f5ba5b1(uint256 arg0) public view returns (uint32) {
        if (0xa5 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_b;
        }
    }
    
    /// @custom:selector    0x20f52247
    /// @custom:signature   Unresolved_20f52247() public view returns (uint256)
    function Unresolved_20f52247() public view returns (uint256) {
        if (!store_e && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x39bc8fbbbb5dc2de302c4c5513a1a09877aa5a27;
        }
    }
    
    /// @custom:selector    0x25e56a1e
    /// @custom:signature   Unresolved_25e56a1e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25e56a1e(uint256 arg0) public view returns (bool) {
        if (0x25 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_f;
        }
    }
    
    /// @custom:selector    0x3d018011
    /// @custom:signature   Unresolved_3d018011(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d018011(uint256 arg0) public pure returns (uint256) {
        if (0x3d == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x0100;
        }
    }
    
    /// @custom:selector    0x44b6591b
    /// @custom:signature   Unresolved_44b6591b(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_44b6591b(uint64 arg0) public view {
        if (!store_g && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
            require(!(arg0 - arg0));
            if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
                uint256 var_a = var_a + 0x40;
                if (!(var_a + 0x40 > 0xffffffffffffffff | var_a + 0x40 < var_a)) {
                    uint256 var_a = var_a + 0x40;
                }
            }
        }
    }
    
    /// @custom:selector    0x464b6e89
    /// @custom:signature   Unresolved_464b6e89(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_464b6e89(uint256 arg0) public pure returns (uint256) {
        if (0x6e == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x4b;
        }
    }
    
    /// @custom:selector    0x52cb8fa4
    /// @custom:signature   Unresolved_52cb8fa4() public view returns (uint256)
    function Unresolved_52cb8fa4() public view returns (uint256) {
        if (!store_m && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x3921bc3888d15cd8a0c809ffabef14e3fb9ac8070df28f0d55fbd31d02bdabcd;
        }
    }
    
    /// @custom:selector    0x5add7712
    /// @custom:signature   Unresolved_5add7712(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5add7712(uint256 arg0) public view returns (uint256) {
        if (0x5a == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return unresolved_a607ae5f;
        }
    }
    
    /// @custom:selector    0x5c192ac4
    /// @custom:signature   Unresolved_5c192ac4() public view returns (uint256)
    function Unresolved_5c192ac4() public view returns (uint256) {
        if (!store_n && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x80;
        }
    }
    
    /// @custom:selector    0x6b5fb973
    /// @custom:signature   Unresolved_6b5fb973(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6b5fb973(uint256 arg0) public pure returns (uint256) {
        if (0x6b == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x0f4240;
        }
    }
    
    /// @custom:selector    0x6db090ca
    /// @custom:signature   Unresolved_6db090ca() public view returns (uint256)
    function Unresolved_6db090ca() public view returns (uint256) {
        if (!store_o && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0;
        }
    }
    
    /// @custom:selector    0x86c4ba04
    /// @custom:signature   Unresolved_86c4ba04(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_86c4ba04(uint256 arg0) public pure returns (uint256) {
        if (0x86 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0;
        }
    }
    
    /// @custom:selector    0x8c6e173b
    /// @custom:signature   Unresolved_8c6e173b() public view returns (uint256)
    function Unresolved_8c6e173b() public view returns (uint256) {
        if (!store_p && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x97bb09475d07cc408964bdc5de1699139beca52df475028bdc56d9628b320c40;
        }
    }
    
    /// @custom:selector    0x9dd8e909
    /// @custom:signature   Unresolved_9dd8e909(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9dd8e909(uint256 arg0) public pure returns (uint256) {
        if (0xe9 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x3d5ca9afb232493fc1e97daf4328857062b0133e;
        }
    }
    
    /// @custom:selector    0x9f0c4384
    /// @custom:signature   Unresolved_9f0c4384(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_9f0c4384(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        if (!store_s && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
            require(0x84 <= msg.data.length);
            require(0xc4 <= msg.data.length);
            if (!(var_a + 0x0300 > 0xffffffffffffffff | var_a + 0x0300 < var_a)) {
                uint256 var_a = var_a + 0x0300;
                uint256 var_d = msg.data[msg.data.length:msg.data.length + 0x0300];
                if (arg0) {
                    uint256 var_b = var_b;
                    require(arg0 >> 0x01 < var_b, CustomError_7fcdd1f4());
                    uint256 var_b = var_b;
                    uint256 var_b = var_b;
                    (bool success, bytes memory ret0) = address(0x05).Unresolved_00000000(var_k, var_l, var_m, var_n, var_o, var_p); // staticcall
                    require(success, CustomError_7fcdd1f4());
                    uint256 var_b = var_b;
                    require(!(var_d * var_d % var_b - ((arg0 >> 0x01) * (arg0 >> 0x01) % var_b * (arg0 >> 0x01) % var_b + 0x03) % var_b), CustomError_7fcdd1f4());
                    if ((arg0 & 0x01) == 0x01) {
                        if (!arg2) {
                            require(!arg3, CustomError_7fcdd1f4());
                            uint256 var_b = this.code[0x311c:0x311c + 0x20];
                            uint256 var_b = this.code[0x313c:0x313c + 0x20];
                            (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
                            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
                            (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
                            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
                            require(success & (arg5 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001 & (success & (arg4 < 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001 & success)) & 0x01 & success), CustomError_a54f8e27());
                            uint256 var_b = this.code[0x315c:0x315c + 0x20];
                            uint256 var_b = this.code[0x317c:0x317c + 0x20];
                            uint256 var_b = this.code[0x319c:0x319c + 0x20];
                            uint256 var_b = this.code[0x31bc:0x31bc + 0x20];
                            if (!(var_a + 0x20 > 0xffffffffffffffff | var_a + 0x20 < var_a)) {
                                uint256 var_d = msg.data[msg.data.length:msg.data.length + 0x20];
                                (bool success, bytes memory ret0) = address(0x08).Unresolved_00000000(var_ap, var_aq, var_ar, var_as, var_at, var_au, var_av, var_aw, var_ax, var_ay, var_az, var_ba, var_bb, var_bc, var_bd, var_be, var_bf, var_bg, var_bh, var_bi, var_bj, var_bk, var_bl, var_bm); // staticcall
                                if (success) {
                                    require(var_d == 0x01, CustomError_7fcdd1f4());
                                } else {
                                    require(success, CustomError_7fcdd1f4());
                                }
                            }
                        } else {
                            uint256 var_b = var_b;
                            require(arg2 >> 0x02 < var_b, CustomError_7fcdd1f4());
                            uint256 var_b = var_b;
                            uint256 var_b = var_b;
                            (bool success, bytes memory ret0) = address(0x05).Unresolved_00000000(var_k, var_l, var_m, var_n, var_o, var_p); // staticcall
                            require(success, CustomError_7fcdd1f4());
                            uint256 var_b = var_b;
                            require(!(var_d * var_d % var_b - ((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((arg2 >> 0x02) * (arg2 >> 0x02) % var_b * (arg2 >> 0x02) % var_b + (arg2 >> 0x02) * arg1 % var_b * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44 % var_b * arg1 % var_b) % var_b) % var_b * ((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((arg2 >> 0x02) * (arg2 >> 0x02) % var_b * (arg2 >> 0x02) % var_b + (arg2 >> 0x02) * arg1 % var_b * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44 % var_b * arg1 % var_b) % var_b) % var_b) % var_b + (var_b - (0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (arg1 * arg1 % var_b * arg1 % var_b + (arg2 >> 0x02) * arg1 % var_b * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44 % var_b * (arg2 >> 0x02) % var_b) % var_b) % var_b % var_b) % var_b * ((var_b - (0x2fcd3ac2a640a154eb23960892a85a68f031ca0c8344b23a577dcf1052b9e775 + (arg1 * arg1 % var_b * arg1 % var_b + (arg2 >> 0x02) * arg1 % var_b * 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd44 % var_b * (arg2 >> 0x02) % var_b) % var_b) % var_b % var_b) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
                        }
                    } else {
                        if (!arg2) {
                            require(!arg3, CustomError_7fcdd1f4());
                            uint256 var_b = this.code[0x311c:0x311c + 0x20];
                            uint256 var_b = this.code[0x313c:0x313c + 0x20];
                            (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
                            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
                            (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
                            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
                            revert CustomError_a54f8e27();
                        } else {
                            uint256 var_b = var_b;
                            if (arg2 >> 0x02 < var_b) {
                                uint256 var_b = var_b;
                                uint256 var_b = var_b;
                                (bool success, bytes memory ret0) = address(0x05).Unresolved_00000000(var_k, var_l, var_m, var_n, var_o, var_p); // staticcall
                            }
                            revert CustomError_7fcdd1f4();
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa1d9c9bc
    /// @custom:signature   Unresolved_a1d9c9bc() public payable
    function Unresolved_a1d9c9bc() public payable {
        if (!store_t && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            store_u = store_u & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff | 0x010000000000;
            require(uint8((store_u & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff | 0x010000000000) >> 0x30), CustomError_d5ef09ba());
            require(!(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e), CustomError_618bbdd5());
            require(block.number > unresolved_1d167da4, CustomError_9cbc1de1());
            store_v = store_v & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
            unresolved_1d167da4 = 0;
            store_w = 0;
            if (unresolved_8fb41e9b <= unresolved_8fb41e9b + unresolved_a607ae5f) {
                store_u = store_u & 0xffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffff;
                unresolved_8fb41e9b = 0;
                unresolved_a607ae5f = 0;
                store_w = 0;
                require(unresolved_8fb41e9b + unresolved_a607ae5f, CustomError_53cd7f79());
                (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(msg.sender); // call
                if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(!ret0.length & address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
            }
        }
    }
    
    /// @custom:selector    0xa63684e1
    /// @custom:signature   Unresolved_a63684e1(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a63684e1(uint256 arg0, uint256 arg1) public view {
        if (0x84 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
            require(arg1 <= 0xffffffffffffffff);
            require(arg1 + 0x23 < msg.data.length);
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            require(arg1 + msg.data[0x04 + arg1] + 0x24 <= msg.data.length);
            if (unresolved_1d167da4) {
                require(block.number <= unresolved_1d167da4, CustomError_9cbc1de1());
                require(store_y, CustomError_d5ef09ba());
                require(!store_z, CustomError_24793289());
                require(block.number > unresolved_1d167da4, CustomError_253ef1d2());
                require(!store_f, CustomError_85871744());
                if (store_f) {
                    require(arg0 <= 0, CustomError_c6a6aaef());
                }
            }
        }
    }
    
    /// @custom:selector    0xab2c574a
    /// @custom:signature   Unresolved_ab2c574a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ab2c574a(uint256 arg0) public view returns (bool) {
        if (0x57 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_z;
        }
    }
    
    /// @custom:selector    0xaba957b7
    /// @custom:signature   Unresolved_aba957b7() public view returns (uint256)
    function Unresolved_aba957b7() public view returns (uint256) {
        if (!store_aa && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0xa2bed2a9a4dbb7c1fa39f6b1d2c83b264d9df2fadce3708d42616b0381fecd15;
        }
    }
    
    /// @custom:selector    0xaece7d0c
    /// @custom:signature   Unresolved_aece7d0c() public view returns (uint256)
    function Unresolved_aece7d0c() public view returns (uint256) {
        if (!store_ab && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0;
        }
    }
    
    /// @custom:selector    0xb8b47fa0
    /// @custom:signature   Unresolved_b8b47fa0(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b8b47fa0(uint256 arg0) public view returns (uint256) {
        if (0xb8 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_w;
        }
    }
    
    /// @custom:selector    0xc8a80cef
    /// @custom:signature   Unresolved_c8a80cef() public view returns (bool)
    function Unresolved_c8a80cef() public view returns (bool) {
        if (!store_ac && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            if (unresolved_1d167da4) {
                return block.number <= unresolved_1d167da4;
            } else {
                return unresolved_1d167da4;
            }
        }
    }
    
    /// @custom:selector    0xca53b3e9
    /// @custom:signature   Unresolved_ca53b3e9(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca53b3e9(uint256 arg0) public view returns (uint256) {
        if (0xb3 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_ad;
        }
    }
    
    /// @custom:selector    0xca7c43bc
    /// @custom:signature   Unresolved_ca7c43bc(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca7c43bc(uint256 arg0) public payable {
        if (0xca == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
            require(!(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e), CustomError_618bbdd5());
            require(!store_y, CustomError_5adf6387());
            require(arg0, CustomError_ea1083a7());
            require(0x0e89c6 <= arg0, CustomError_c45ec4f8());
            unresolved_a607ae5f = arg0;
            store_ad = arg0;
            unresolved_8fb41e9b = 0x0f4240;
            store_u = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffff & store_u;
            if (arg0 <= arg0 + 0x0f4240) {
                (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(msg.sender); // call
                if (!(success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(!ret0.length & address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
                store_u = 0x01000000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffff & store_u;
            }
        }
    }
    
    /// @custom:selector    0xd92036e4
    /// @custom:signature   Unresolved_d92036e4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_d92036e4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        if (0x36 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
            require(0x0104 <= msg.data.length);
            if (!(var_a + 0x80 > 0xffffffffffffffff | var_a + 0x80 < var_a)) {
                uint256 var_d = msg.data[msg.data.length:msg.data.length + 0x80];
                uint256 var_b = var_b;
                if (arg0 < var_b) {
                    uint256 var_b = var_b;
                    uint256 var_b = var_b;
                    (bool success, bytes memory ret0) = address(0x05).Unresolved_00000000(var_k, var_l, var_m, var_n, var_o, var_p); // staticcall
                    if (success) {
                        uint256 var_b = var_b;
                        if (!(var_d * var_d % var_b - (arg0 * arg0 % var_b * arg0 % var_b + 0x03) % var_b) && !(var_d - arg1)) {
                            uint256 var_b = var_b;
                            if (arg3 < var_b) {
                                uint256 var_b = var_b;
                                uint256 var_b = var_b;
                                (bool success, bytes memory ret0) = address(0x05).Unresolved_00000000(var_k, var_l, var_m, var_n, var_o, var_p); // staticcall
                            }
                        }
                    }
                }
                revert CustomError_7fcdd1f4();
            }
        }
    }
    
    /// @custom:selector    0xdd4bb05b
    /// @custom:signature   Unresolved_dd4bb05b(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_dd4bb05b(uint256 arg0, uint64 arg1) public view {
        if (0xdd == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0160);
            require(0x0104 <= msg.data.length);
            require(0x0144 <= msg.data.length);
            require(!(arg10 - arg10));
            require(store_y, CustomError_d5ef09ba());
            require(unresolved_9a24cc57 != msg.sender, CustomError_ded7c80c());
            require(unresolved_9a24cc57 == msg.sender, CustomError_ded7c80c());
            require(arg10 < block.number, CustomError_7c54da14());
            if (block.number - arg10 <= block.number) {
                require(block.number - arg10 <= 0x80, CustomError_bd929db1());
                require(arg10 > store_w, CustomError_067d0201());
                require(blockhash(arg10), CustomError_2ab5333f());
                if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                    uint256 var_c = var_c + 0x40;
                }
            }
        }
    }
    
    /// @custom:selector    0xde6a2869
    /// @custom:signature   Unresolved_de6a2869() public payable
    function Unresolved_de6a2869() public payable {
        if (!store_ae && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            require(!(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e), CustomError_618bbdd5());
            store_u = 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff & store_u;
        }
    }
    
    /// @custom:selector    0xe6c22db6
    /// @custom:signature   Unresolved_e6c22db6(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e6c22db6(uint256 arg0) public payable {
        if (0x2d == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            require(!(msg.sender - 0x3d5ca9afb232493fc1e97daf4328857062b0133e), CustomError_618bbdd5());
            store_u = 0x010000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff & store_u;
        }
    }
    
    /// @custom:selector    0xf3ae367e
    /// @custom:signature   Unresolved_f3ae367e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f3ae367e(uint256 arg0) public view returns (bool) {
        if (0xf3 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_y;
        }
    }
    
    /// @custom:selector    0xfa358fb0
    /// @custom:signature   Unresolved_fa358fb0() public view returns (uint256)
    function Unresolved_fa358fb0() public view returns (uint256) {
        if (!store_af && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
        }
    }
    
    /// @custom:selector    0xfd928107
    /// @custom:signature   Unresolved_fd928107() public view returns (uint256)
    function Unresolved_fd928107() public view returns (uint256) {
        if (!store_ag && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x0e89c6;
        }
    }
}