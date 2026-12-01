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
    uint256 public unresolved_a7c9a5ab; // storage slot: 0x00
    uint256 public unresolved_e6ff3478; // storage slot: 0x01
    uint256 store_v; // storage slot: 0x02
    address public unresolved_9ed996d9; // storage slot: 0x03
    bytes32 store_af; // storage slot: 0x03
    uint256 store_x; // storage slot: 0x04
    uint64 store_t; // storage slot: 0x04
    uint256 public unresolved_c4cf393b; // storage slot: 0x05
    uint64 store_u; // storage slot: 0x05
    bytes32 store_g; // storage slot: 0x06
    uint32 store_i; // storage slot: 0x06
    uint8 store_ad; // storage slot: 0x06
    uint8 store_c; // storage slot: 0x06
    uint8 store_z; // storage slot: 0x06
    bytes32 store_h; // storage slot: 0x14e4
    bytes32 store_f; // storage slot: 0x22d3
    bytes32 store_d; // storage slot: 0x2ea2
    bytes32 store_p; // storage slot: 0x464f
    bytes32 store_ae; // storage slot: 0x50ae
    bytes32 store_b; // storage slot: 0x714c
    bytes32 store_y; // storage slot: 0x744f
    bytes32 store_aa; // storage slot: 0x7cc0
    bytes32 store_a; // storage slot: 0x85be
    bytes32 store_k; // storage slot: 0x8e53
    bytes32 store_ac; // storage slot: 0xa0e8
    bytes32 store_l; // storage slot: 0xa70e
    bytes32 store_m; // storage slot: 0xab05
    bytes32 store_e; // storage slot: 0xaecc
    bytes32 store_ag; // storage slot: 0xc969
    bytes32 store_w; // storage slot: 0xdf9e
    bytes32 store_n; // storage slot: 0xe57d
    bytes32 store_r; // storage slot: 0xf5b2
    bytes32 store_q; // storage slot: 0xff8a
    
    error ZeroRewardAmount();
    
    /// @custom:selector    0x03c861c5
    /// @custom:signature   Unresolved_03c861c5() public view returns (uint256)
    function Unresolved_03c861c5() public view returns (uint256) {
        if (!store_a && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x11bd1d;
        }
    }
    
    /// @custom:selector    0x0a81e907
    /// @custom:signature   Unresolved_0a81e907(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0a81e907(uint256 arg0) public pure returns (uint256) {
        if (0xe9 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee;
        }
    }
    
    /// @custom:selector    0x24d82884
    /// @custom:signature   Unresolved_24d82884() public view returns (uint256)
    function Unresolved_24d82884() public view returns (uint256) {
        if (!store_b && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x80;
        }
    }
    
    /// @custom:selector    0x25dee810
    /// @custom:signature   Unresolved_25dee810(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_25dee810(uint256 arg0) public view returns (bool) {
        if (0x25 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_c;
        }
    }
    
    /// @custom:selector    0x31fdef03
    /// @custom:signature   Unresolved_31fdef03(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint0", "bytes0", "int0"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_31fdef03(uint0 arg0, uint256 arg1, uint0 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        if (!store_d && 0 != 0x01) {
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
                            uint256 var_b = this.code[0x31e7:0x31e7 + 0x20];
                            uint256 var_b = this.code[0x3247:0x3247 + 0x20];
                            (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
                            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
                            uint256 var_b = this.code[0x3287:0x3287 + 0x20];
                            (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_m, var_n, var_o); // staticcall
                            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
                            require(success & (arg5 < (var_b ^ 0x44c13ca8 + (0x2260308001184005240000501d0833684800a0200100a00107318b5060 | 0x30644e72a1012028b01041b2818108482830804879b9509050d63a86fc373ef4 - var_b)) & (success & (arg4 < (var_b ^ 0x44c13ca8 + (0x2260308001184005240000501d0833684800a0200100a00107318b5060 | 0x30644e72a1012028b01041b2818108482830804879b9509050d63a86fc373ef4 - var_b)) & success)) & 0x01 & success), CustomError_a54f8e27());
                            uint256 var_b = this.code[0x32a7:0x32a7 + 0x20];
                            uint256 var_b = this.code[0x32e7:0x32e7 + 0x20];
                            uint256 var_b = this.code[0x3307:0x3307 + 0x20];
                            uint256 var_b = this.code[0x3347:0x3347 + 0x20];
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
                            require(!(var_d * var_d % var_b - ((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((arg2 >> 0x02) * (arg2 >> 0x02) % var_b * (arg2 >> 0x02) % var_b + (arg2 >> 0x02) * arg1 % var_b * (0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b * arg1 % var_b) % var_b) % var_b * ((0x2b149d40ceb8aaae81be18991be06ac3b5b4c5e559dbefa33267e6dc24a138e5 + ((arg2 >> 0x02) * (arg2 >> 0x02) % var_b * (arg2 >> 0x02) % var_b + (arg2 >> 0x02) * arg1 % var_b * (0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b * arg1 % var_b) % var_b) % var_b) % var_b + (var_b - (var_b + 0x29d638f64554405c896e042dbc4126e09af56d3bda708acae812fdd4a05e59a9 - 0xfa08fe339f139f079e4a6e252998cc77aac3a32f572bd89090952ec44da55b0e + (arg1 * arg1 % var_b * arg1 % var_b + (arg2 >> 0x02) * arg1 % var_b * (0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b * (arg2 >> 0x02) % var_b) % var_b) % var_b % var_b) % var_b * ((var_b - (var_b + 0x29d638f64554405c896e042dbc4126e09af56d3bda708acae812fdd4a05e59a9 - 0xfa08fe339f139f079e4a6e252998cc77aac3a32f572bd89090952ec44da55b0e + (arg1 * arg1 % var_b * arg1 % var_b + (arg2 >> 0x02) * arg1 % var_b * (0xc8509fecb9562bf5a64bb48a3d5c1aa4 + (var_b + 0x2465f738124bc0b31f99828eb261711c29e36a1dceba17ac9a5bee5c9896f530) - 0xf401a8c5311a208967493cd830e018bf5ab29f791f9e7915048716d094cda9ae) % var_b * (arg2 >> 0x02) % var_b) % var_b) % var_b % var_b) % var_b) % var_b) % var_b), CustomError_7fcdd1f4());
                        }
                    } else {
                        if (!arg2) {
                            require(!arg3, CustomError_7fcdd1f4());
                            uint256 var_b = this.code[0x31e7:0x31e7 + 0x20];
                            uint256 var_b = this.code[0x3247:0x3247 + 0x20];
                            (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_m, var_n, var_o); // staticcall
                            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_k, var_l, var_m, var_n); // staticcall
                            uint256 var_b = this.code[0x3287:0x3287 + 0x20];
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
    
    /// @custom:selector    0x383bf7d3
    /// @custom:signature   Unresolved_383bf7d3(uint256 arg0, uint256 arg1) public payable
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_383bf7d3(uint256 arg0, uint256 arg1) public payable {
        if (!store_e && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0140);
            require(0x0104 <= msg.data.length);
            require(0x0144 <= msg.data.length);
            uint256 var_d = this.code[0x3387:0x3387 + 0x20];
            (bool success, bytes memory ret0) = address(0x07).Unresolved_1196eed5(var_g, var_h, var_i); // staticcall
            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
            (bool success, bytes memory ret0) = address(0x07).Unresolved_2206b15b(var_g, var_h, var_i); // staticcall
            (bool success, bytes memory ret0) = address(0x06).Unresolved_097276ab(var_j, var_k, var_g, var_h); // staticcall
            require(success & (arg9 < (0x81e6 ^ (0x8fab36cbc9c00820a1dbb426e447e56024367e491135efd7b0f925a5c2cdb069 ^ (0x800b0cce7b601508c289984422255b0c4e2424401640424a45b0801010112401 | var_d / 0x02))) - 0x4e9c4ba2d4ef36debb0626b50529660141df60b8ae400ff8791ae6c5dd251778 - 0x4208c544034eefc9 & (success & (arg8 < (0x81e6 ^ (0x8fab36cbc9c00820a1dbb426e447e56024367e491135efd7b0f925a5c2cdb069 ^ (0x800b0cce7b601508c289984422255b0c4e2424401640424a45b0801010112401 | var_d / 0x02))) - 0x4e9c4ba2d4ef36debb0626b50529660141df60b8ae400ff8791ae6c5dd251778 - 0x4208c544034eefc9 & success)) & 0x01 & success), CustomError_a54f8e27());
            uint256 var_m = msg.data[0x04:0x04 + 0x0100];
            uint256 var_d = this.code[0x33a7:0x33a7 + 0x20];
            uint256 var_d = this.code[0x33c7:0x33c7 + 0x20];
            uint256 var_d = this.code[0x33e7:0x33e7 + 0x20];
            (bool success, bytes memory ret0) = address(0x08).Unresolved_097276ab(var_j, var_k, var_g, var_h, var_i, var_ae, var_af, var_ag, var_ah, var_ai, var_aj, var_ak, var_al, var_am, var_an, var_ao, var_ap, var_aq, var_ar, var_as, var_at); // staticcall
            require(var_m & success, CustomError_7fcdd1f4());
        }
    }
    
    /// @custom:selector    0x3bb1a9d2
    /// @custom:signature   Unresolved_3bb1a9d2() public view returns (uint256)
    function Unresolved_3bb1a9d2() public view returns (uint256) {
        if (!store_f && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48;
        }
    }
    
    /// @custom:selector    0x3d93dbcd
    /// @custom:signature   Unresolved_3d93dbcd(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d93dbcd(uint256 arg0) public pure returns (uint256) {
        if (0x3d == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x0100;
        }
    }
    
    /// @custom:selector    0x3fea2dde
    /// @custom:signature   Unresolved_3fea2dde(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3fea2dde(uint256 arg0) public payable {
        if (0x2d == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            require(!(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee), CustomError_618bbdd5());
            store_g = 0x010000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff & store_g;
        }
    }
    
    /// @custom:selector    0x44b21c50
    /// @custom:signature   Unresolved_44b21c50() public view returns (uint256)
    function Unresolved_44b21c50() public view returns (uint256) {
        if (!store_h && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x58cb02f8ddf4de6b4b2a2ab7216087e7355f0a31;
        }
    }
    
    /// @custom:selector    0x5603a54d
    /// @custom:signature   Unresolved_5603a54d(uint256 arg0) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5603a54d(uint256 arg0) public view returns (uint32) {
        if (0xa5 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_i;
        }
    }
    
    /// @custom:selector    0x5a5d8268
    /// @custom:signature   Unresolved_5a5d8268(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5a5d8268(uint256 arg0) public view returns (uint256) {
        if (0x5a == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return unresolved_a7c9a5ab;
        }
    }
    
    /// @custom:selector    0x5babb9a1
    /// @custom:signature   Unresolved_5babb9a1(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5babb9a1(uint256 arg0) public pure returns (uint256) {
        if (0xb9 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0xc744248888d3e483052aac9a24b18e97de8468d5f11ad07f84eccc89bc87c3d3;
        }
    }
    
    /// @custom:selector    0x6be09303
    /// @custom:signature   Unresolved_6be09303(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6be09303(uint256 arg0) public pure returns (uint256) {
        if (0x6b == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x01f0af7d40;
        }
    }
    
    /// @custom:selector    0x73d18b34
    /// @custom:signature   Unresolved_73d18b34() public view returns (uint256)
    function Unresolved_73d18b34() public view returns (uint256) {
        if (!store_k && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x685e79ef71eac7ca35bd494d6779ff8994056c096d2b9618ac8b774631fd8443;
        }
    }
    
    /// @custom:selector    0x74d4e825
    /// @custom:signature   Unresolved_74d4e825() public payable
    function Unresolved_74d4e825() public payable {
        if (!store_l && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            require(!(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee), CustomError_618bbdd5());
            store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff & store_g;
        }
    }
    
    /// @custom:selector    0x8306360e
    /// @custom:signature   Unresolved_8306360e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_8306360e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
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
                                uint256 var_b = this.code[0x3427:0x3427 + 0x20];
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
    
    /// @custom:selector    0x8687e67d
    /// @custom:signature   Unresolved_8687e67d(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8687e67d(uint256 arg0) public pure returns (uint256) {
        if (0x86 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0;
        }
    }
    
    /// @custom:selector    0x8b316eb1
    /// @custom:signature   Unresolved_8b316eb1(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8b316eb1(uint256 arg0) public pure returns (uint256) {
        if (0x6e == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x4b;
        }
    }
    
    /// @custom:selector    0x8d363375
    /// @custom:signature   Unresolved_8d363375() public view returns (uint256)
    function Unresolved_8d363375() public view returns (uint256) {
        if (!store_m && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0;
        }
    }
    
    /// @custom:selector    0x9f440516
    /// @custom:signature   Unresolved_9f440516() public view returns (uint256)
    function Unresolved_9f440516() public view returns (uint256) {
        if (!store_p && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x1fb274ab671bdacc7dd0163cba207084ee30b2d310a450a462a5a958dc73e062;
        }
    }
    
    /// @custom:selector    0xa7d293e5
    /// @custom:signature   Unresolved_a7d293e5(uint64 arg0) public view
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function Unresolved_a7d293e5(uint64 arg0) public view {
        if (!store_r && 0 != 0x01) {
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
    
    /// @custom:selector    0xaa7fb351
    /// @custom:signature   Unresolved_aa7fb351(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_aa7fb351(uint256 arg0) public view returns (uint256) {
        if (0xb3 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_v;
        }
    }
    
    /// @custom:selector    0xb731a037
    /// @custom:signature   Unresolved_b731a037() public view returns (uint256)
    function Unresolved_b731a037() public view returns (uint256) {
        if (!store_w && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0x4514d809879fccf7d5997fc65d2fab218a0d9ee5e9b3f7186254d43a3fbe60a7;
        }
    }
    
    /// @custom:selector    0xb85e448b
    /// @custom:signature   Unresolved_b85e448b(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b85e448b(uint256 arg0) public view returns (uint256) {
        if (0xb8 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_x;
        }
    }
    
    /// @custom:selector    0xbe90e495
    /// @custom:signature   Unresolved_be90e495() public view returns (uint256)
    function Unresolved_be90e495() public view returns (uint256) {
        if (!store_y && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return 0;
        }
    }
    
    /// @custom:selector    0xc2a85799
    /// @custom:signature   Unresolved_c2a85799(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c2a85799(uint256 arg0) public view returns (bool) {
        if (0x57 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_z;
        }
    }
    
    /// @custom:selector    0xc641ef9a
    /// @custom:signature   Unresolved_c641ef9a() public view returns (bool)
    function Unresolved_c641ef9a() public view returns (bool) {
        if (!store_ac && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            if (unresolved_c4cf393b) {
                return block.number <= unresolved_c4cf393b;
            } else {
                return unresolved_c4cf393b;
            }
        }
    }
    
    /// @custom:selector    0xca785126
    /// @custom:signature   Unresolved_ca785126(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca785126(uint256 arg0) public payable {
        if (0xca == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
            require(!(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee), CustomError_618bbdd5());
            require(!store_ad, CustomError_5adf6387());
            require(arg0, CustomError_ea1083a7());
            require(0x11bd1d <= arg0, CustomError_c45ec4f8());
            unresolved_a7c9a5ab = arg0;
            store_v = arg0;
            unresolved_e6ff3478 = 0x01f0af7d40;
            store_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffff & store_g;
            if (arg0 <= arg0 + 0x01f0af7d40) {
                (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_23b872dd(msg.sender); // call
                if (!(success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(!ret0.length & address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
                store_g = 0x01000000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffff & store_g;
            }
        }
    }
    
    /// @custom:selector    0xdd3b846f
    /// @custom:signature   Unresolved_dd3b846f(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_dd3b846f(uint256 arg0, uint256 arg1) public view {
        if (0x84 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
            require(arg1 <= 0xffffffffffffffff);
            require(arg1 + 0x23 < msg.data.length);
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            require(arg1 + msg.data[0x04 + arg1] + 0x24 <= msg.data.length);
            if (unresolved_c4cf393b) {
                require(block.number <= unresolved_c4cf393b, CustomError_9cbc1de1());
                require(store_ad, CustomError_d5ef09ba());
                require(!store_z, CustomError_24793289());
                require(block.number > unresolved_c4cf393b, CustomError_253ef1d2());
                require(!store_c, CustomError_85871744());
                if (store_c) {
                    require(arg0 <= 0, CustomError_c6a6aaef());
                }
            }
        }
    }
    
    /// @custom:selector    0xdd921bd5
    /// @custom:signature   Unresolved_dd921bd5(uint256 arg0, uint64 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint64", "bytes8", "int64"]
    function Unresolved_dd921bd5(uint256 arg0, uint64 arg1) public view {
        if (0xdd == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0160);
            require(0x0104 <= msg.data.length);
            require(0x0144 <= msg.data.length);
            require(!(arg10 - arg10));
            require(store_ad, CustomError_d5ef09ba());
            require(unresolved_9ed996d9 != msg.sender, CustomError_ded7c80c());
            require(unresolved_9ed996d9 == msg.sender, CustomError_ded7c80c());
            require(arg10 < block.number, CustomError_7c54da14());
            if (block.number - arg10 <= block.number) {
                require(block.number - arg10 <= 0x80, CustomError_bd929db1());
                require(arg10 > store_x, CustomError_067d0201());
                require(blockhash(arg10), CustomError_2ab5333f());
                if (!(var_c + 0x40 > 0xffffffffffffffff | var_c + 0x40 < var_c)) {
                    uint256 var_c = var_c + 0x40;
                }
            }
        }
    }
    
    /// @custom:selector    0xe58f9b54
    /// @custom:signature   Unresolved_e58f9b54() public payable
    function Unresolved_e58f9b54() public payable {
        if (!store_ae && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff | 0x010000000000;
            require(uint8((store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffff | 0x010000000000) >> 0x30), CustomError_d5ef09ba());
            require(!(msg.sender - 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee), CustomError_618bbdd5());
            require(block.number > unresolved_c4cf393b, CustomError_9cbc1de1());
            store_af = store_af & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
            unresolved_c4cf393b = 0;
            store_x = 0;
            if (unresolved_e6ff3478 <= unresolved_e6ff3478 + unresolved_a7c9a5ab) {
                store_g = store_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffff;
                unresolved_e6ff3478 = 0;
                unresolved_a7c9a5ab = 0;
                store_x = 0;
                require(unresolved_e6ff3478 + unresolved_a7c9a5ab, CustomError_53cd7f79());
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
    
    /// @custom:selector    0xf37e4427
    /// @custom:signature   Unresolved_f37e4427(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f37e4427(uint256 arg0) public view returns (bool) {
        if (0xf3 == msg.data[0] && 0 != 0x01) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
            return store_ad;
        }
    }
}