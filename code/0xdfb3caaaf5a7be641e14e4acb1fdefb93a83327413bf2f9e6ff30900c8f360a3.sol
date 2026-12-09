// heimdall 0.9.2 decompile of 0x379ebb850cb30cb5e50a351b6da437a00eaadc20, runtime code read at block 26,588,000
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
    string public constant name = "OneETH Official";
    uint256 public constant rndGap_ = 345600;
    uint256 public constant rndMax_ = 43200;
    uint256 public constant unresolved_cd8d483a = 3600;
    uint256 public constant rndInit_ = 43200;
    string public constant symbol = "OneETH";
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_bd;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_am;
    uint256 public rID_;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_bl;
    address store_ad;
    mapping(bytes32 => bytes32) storage_map_ap;
    mapping(bytes32 => bytes32) storage_map_au;
    uint256 public unresolved_b2560529;
    mapping(bytes32 => bytes32) storage_map_bo;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_ba;
    mapping(bytes32 => bytes32) storage_map_bj;
    bytes32 store_ac;
    mapping(bytes32 => bytes32) storage_map_bq;
    mapping(bytes32 => bytes32) storage_map_k;
    uint256 public unresolved_26012895;
    mapping(bytes32 => bytes32) storage_map_bc;
    mapping(bytes32 => bytes32) storage_map_br;
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_ay;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_bb;
    mapping(bytes32 => bytes32) storage_map_bh;
    mapping(bytes32 => bytes32) storage_map_az;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_be;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_bn;
    uint256 public unresolved_baf0ed38;
    mapping(bytes32 => bytes32) storage_map_ah;
    uint256 public unresolved_1681f429;
    mapping(bytes32 => bytes32) storage_map_bm;
    mapping(bytes32 => bytes32) storage_map_bs;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_bp;
    bool public activated_;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ax;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_bi;
    mapping(bytes32 => bytes32) storage_map_bk;
    mapping(bytes32 => bytes32) storage_map_v;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_af;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_bf;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_aw;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_bg;
    
    event Event_16230c76();
    event Event_c28c2bff();
    
    /// @custom:selector    0xea17532e
    /// @custom:signature   getPlayerInfo(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPlayerInfo(uint256 arg0) public view returns (bytes memory) {
        uint256 var_a = arg0;
        return abi.encodePacked(address(storage_map_a[var_a]), storage_map_b[var_a]);
    }
    
    /// @custom:selector    0x9e14d659
    /// @custom:signature   isPlayed(uint256 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function isPlayed(uint256 arg0, uint256 arg1) public view returns (bool) {
        if (arg0) {
            var_a = arg1;
            return !(!(storage_map_c[var_a]) > 0);
            var_a = arg1;
            return !(!(storage_map_c[var_a]) > 0);
        }
    }
    
    /// @custom:selector    0x60eebeab
    /// @custom:signature   Unresolved_60eebeab(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_60eebeab(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        var_a = arg1;
        require(storage_map_e[var_a]);
        require(0x2710 > 0);
        require(0x2710);
        var_a = arg1;
        require(!(storage_map_f[var_a] / 0x2710) == (storage_map_g[var_a]));
        require(storage_map_g[var_a]);
        require(!(storage_map_g[var_a]) < (storage_map_f[var_a] / 0x2710));
        var_a = storage_map_g[var_a];
        require(!storage_map_a[var_a]);
        var_a = storage_map_g[var_a];
        require(storage_map_b[var_a]);
        require(storage_map_b[var_a]);
        require((0x64 * (storage_map_b[var_a])) / (storage_map_b[var_a]) == 0x64);
        require(storage_map_a[var_a] > 0);
        require(storage_map_a[var_a]);
        require(!((0x64 * (storage_map_b[var_a])) / storage_map_a[var_a] + 0) < 0);
        require(!(storage_map_g[var_a]) < (storage_map_f[var_a] / 0x2710));
        var_a = arg0;
        require(storage_map_g[var_a] + 0x01);
        var_a = 0;
        require(storage_map_h[var_a] < (storage_map_e[var_a]));
        require(storage_map_h[var_a] < (storage_map_e[var_a]));
        var_a = storage_map_g[var_a];
        require(storage_map_b[var_a]);
        require(storage_map_b[var_a]);
        require((0x64 * (storage_map_b[var_a])) / (storage_map_b[var_a]) == 0x64);
        var_a = storage_map_g[var_a];
        if (!storage_map_a[var_a]) {
        }
        require(storage_map_g[var_a] + 0x01);
        require((0x2710 * (storage_map_g[var_a] + 0x01)) / (storage_map_g[var_a] + 0x01) == 0x2710);
        return abi.encodePacked(0, (storage_map_f[var_a]) / 0x2710);
        var_a = arg1;
        return abi.encodePacked(storage_map_i[var_a], (storage_map_f[var_a]) / 0x2710);
        return abi.encodePacked(0, 0);
    }
    
    /// @custom:selector    0x974ecee0
    /// @custom:signature   Unresolved_974ecee0(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_974ecee0(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        if (arg0) {
            var_a = arg1;
            uint256 var_c = 0x20 + (var_c + (0x20 * (storage_map_j[var_a])));
            if (!storage_map_j[var_a]) {
                var_a = 0x0b + keccak256(var_a);
                if ((var_c + 0x20) + (0x20 * (storage_map_j[var_a])) > (0x20 + (var_c + 0x20))) {
                    if (!0 < (var_c.length * 0x20)) {
                        return abi.encodePacked(0x20, var_c.length);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa2bccae9
    /// @custom:signature   plyrRnds_(uint256 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function plyrRnds_(uint256 arg0, uint256 arg1) public view returns (bool) {
        uint256 var_b = arg0;
        var_b = arg1;
        return abi.encodePacked(storage_map_k[var_b], storage_map_l[var_b], storage_map_m[var_b], storage_map_n[var_b], storage_map_o[var_b], !(!bytes1(storage_map_p[var_b])), storage_map_q[var_b], storage_map_r[var_b], storage_map_s[var_b]);
    }
    
    /// @custom:selector    0xc5db4740
    /// @custom:signature   Unresolved_c5db4740(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c5db4740(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        if (arg0) {
            var_a = arg1;
            uint256 var_c = 0x20 + (var_c + (0x20 * (storage_map_c[var_a])));
            if (!storage_map_c[var_a]) {
                var_a = 0x0e + keccak256(var_a);
                if ((var_c + 0x20) + (0x20 * (storage_map_c[var_a])) > (0x20 + (var_c + 0x20))) {
                    if ((var_c + 0x20) + (0x20 * (storage_map_c[var_a])) > (0x20 + (0x20 + (var_c + 0x20)))) {
                        if (!0 < (var_c.length * 0x20)) {
                            return abi.encodePacked(0x20, var_c.length);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xcca55375
    /// @custom:signature   Unresolved_cca55375(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_cca55375(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(!0x7080 > block.timestamp);
        require(0x015180);
        var_a = arg1;
        require(!((block.timestamp - 0x7080) / 0x015180) == (storage_map_u[var_a]));
        return abi.encodePacked(0, storage_map_u[var_a], storage_map_u[var_a]);
        require(storage_map_u[var_a]);
        var_a = arg0;
        require(!bytes1(storage_map_g[var_a]));
        var_a = arg0;
        require(!0x7080 > (storage_map_e[var_a]));
        require(0x015180);
        require(!(storage_map_u[var_a]) < ((storage_map_e[var_a] - 0x7080) / 0x015180));
        var_a = arg0;
        require(!bytes1(storage_map_g[var_a]));
        require(!(storage_map_u[var_a]) == ((storage_map_e[var_a] - 0x7080) / 0x015180));
        var_a = storage_map_u[var_a];
        var_a = arg1;
        var_a = storage_map_u[var_a];
        require(!storage_map_a[var_a]);
        var_a = storage_map_u[var_a];
        require(!storage_map_a[var_a] < (storage_map_g[var_a]));
        require(!0 < 0);
        return abi.encodePacked(0, storage_map_u[var_a], storage_map_u[var_a]);
        require(!0 < 0x05);
        require(0 < 0x05);
        var_a = storage_map_u[var_a];
        require(0 < 0x05);
        require(!0 == (storage_map_v[0 + keccak256(var_a)]));
        var_a = storage_map_u[var_a];
        require(0 < 0x05);
        require(!storage_map_a[var_a] == (storage_map_h[var_a]));
        require(!(storage_map_v[0 + keccak256(var_a)] + 0) < 0);
        require(0 > 0x04);
        require(storage_map_a[var_a]);
        require(storage_map_a[var_a]);
        require((0 * storage_map_a[var_a]) / storage_map_a[var_a] == 0);
        require(0x64 > 0);
        if (0x64) {
            if (!0 < (storage_map_v[0 + keccak256(var_a)])) {
                require(0x64);
                require(!0 < (storage_map_v[0 + keccak256(var_a)]));
                require(0);
                require(!0x01 == 0);
                require(!0x02 == 0);
            }
            require(!0x03 == 0);
        }
        return abi.encodePacked(0, storage_map_u[var_a], storage_map_u[var_a]);
    }
    
    /// @custom:selector    0x626002a2
    /// @custom:signature   Unresolved_626002a2(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_626002a2(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        var_a = arg1;
        require(storage_map_c[var_a]);
        require(!(storage_map_f[var_a]) > 0x64);
        require(!0x63 > (storage_map_f[var_a]));
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < 0);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < 0);
        return abi.encodePacked(0, 0);
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(!(storage_map_y[var_a]) == (storage_map_f[var_a]));
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(storage_map_y[var_a] < (storage_map_f[var_a] - 0x63));
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(!(storage_map_y[var_a]) < (storage_map_f[var_a]));
        require(storage_map_f[var_a]);
        require(storage_map_f[var_a]);
        require(storage_map_b[var_a] * (storage_map_f[var_a]) / (storage_map_f[var_a]) == (storage_map_b[var_a]));
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(storage_map_y[var_a] < 0x01);
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(!(storage_map_y[var_a]) < (storage_map_f[var_a] - 0x63));
        return abi.encodePacked(0, 0);
        require(storage_map_y[var_a] < 0x01);
        return abi.encodePacked(0, 0);
        return abi.encodePacked(0, 0);
    }
    
    /// @custom:selector    0xadfb3a76
    /// @custom:signature   Unresolved_adfb3a76(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_adfb3a76(uint256 arg0, uint256 arg1) public view returns (uint256) {
        uint256 var_a = arg0;
        require(storage_map_t[var_a]);
        require(storage_map_t[var_a]);
        require((0x03 * (storage_map_t[var_a])) / (storage_map_t[var_a]) == 0x03);
        var_a = arg1;
        require(!0 < (storage_map_c[var_a]));
        var_a = arg1;
        require(0 < (storage_map_c[var_a]));
        var_a = arg0;
        require(!(storage_map_z[var_a]) > 0);
        require(storage_map_aa[var_a] > (storage_map_z[var_a]));
        require(storage_map_f[var_a] > (storage_map_aa[var_a]));
        var_a = storage_map_aa[var_a];
        require(!storage_map_a[var_a] > (storage_map_f[var_a]));
        require(!(storage_map_aa[var_a]) < 0xc8);
        require(storage_map_aa[var_a] < 0xc8);
        require(!0);
        require(storage_map_f[var_a] > 0xc8);
        require(!0 > (storage_map_f[var_a]));
        require(storage_map_f[var_a] - 0);
        require(storage_map_f[var_a] - 0);
        require(((storage_map_b[var_a] / 0x0a) / 0x64) * (storage_map_f[var_a] - 0) / (storage_map_f[var_a] - 0) == ((storage_map_b[var_a] / 0x0a) / 0x64));
        require((0x64 + (storage_map_aa[var_a])) > (storage_map_f[var_a]));
        require(!(storage_map_aa[var_a]) < 0x65);
        require(!(storage_map_aa[var_a]) > (0x64 + (storage_map_z[var_a])));
        var_a = arg0;
        require(!(0x64 + (storage_map_aa[var_a])) < (storage_map_aa[var_a]));
        var_a = arg0;
        require(!(0x64 + (storage_map_aa[var_a])) < (storage_map_aa[var_a]));
        if (storage_map_f[var_a] > (storage_map_aa[var_a])) {
            require(storage_map_f[var_a] > (storage_map_aa[var_a]));
            require(!(storage_map_aa[var_a]) > 0xc8);
        }
        require(storage_map_aa[var_a] < 0x65);
        require(!(storage_map_f[var_a]) < 0xc8);
        require(storage_map_f[var_a] > 0x012c);
        require(!(storage_map_f[var_a]) > 0x012c);
        require(!0x64 > (storage_map_aa[var_a]));
        require(storage_map_aa[var_a] - 0x64);
        require(storage_map_aa[var_a] - 0x64);
        if (!(storage_map_aa[var_a]) < (storage_map_f[var_a] - 0x64)) {
        }
        if (storage_map_f[var_a] > 0xc8) {
        }
        if (storage_map_aa[var_a] < (storage_map_f[var_a])) {
        }
        if (0 < (0x03 * (storage_map_t[var_a]))) {
        }
        if (!(storage_map_z[var_a]) > 0) {
        }
        return 0;
    }
    
    /// @custom:selector    0x93f2fc59
    /// @custom:signature   Unresolved_93f2fc59(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_93f2fc59(address arg0) public {
        address var_b = msg.sender;
        require(address(store_ac).code.length);
        (bool success, bytes memory ret0) = address(store_ac).{ value: 0 ether }Unresolved_24d7806c(var_b); // call
        require(!(ret0.length < 0x20), "only admin can change this.");
        require(var_c.length, "only admin can change this.");
        require(address(arg0));
        store_ad = (address(arg0)) | (uint96(store_ad));
    }
    
    /// @custom:selector    0xc487d1f4
    /// @custom:signature   withdrawCommon(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawCommon(uint256 arg0) public {
        require((bytes1(activated_)) == 0x01, "sorry, human only");
        require(!address(msg.sender).code.length, "sorry, human only");
        require(msg.sender == tx.origin, "sorry, human only");
        var_d = var_d;
        require(arg0, "you must wait a block to withdraw");
        address var_d = msg.sender;
        require(!storage_map_af[var_d], "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(0 < (storage_map_ag[var_d]), "you must wait a block to withdraw");
        var_d = storage_map_ah[var_d];
        require(!(!(storage_map_ai[var_d]) < block.number), "you must wait a block to withdraw");
        var_d = arg0;
        require(!0x01 == (bytes1(storage_map_aj[var_d])));
        var_d = storage_map_af[var_d];
        require(!0x01 == (bytes1(storage_map_ak[var_d])));
        var_d = arg0;
        require(!block.timestamp > (storage_map_al[var_d]));
        require(!block.timestamp > (storage_map_al[var_d]));
        require(!block.timestamp > (storage_map_al[var_d]));
        var_d = arg0;
        require(!0x01 == (bytes1(storage_map_aj[var_d])));
        require(!0 < 0);
        var_d = arg0;
        storage_map_aj[var_d] = 0x01 | (uint248(storage_map_aj[var_d]));
        var_d = storage_map_af[var_d];
        storage_map_am[var_d] = storage_map_an[var_d];
        var_d = arg0;
        storage_map_ao[var_d] = 0x01 | (uint248(storage_map_ao[var_d]));
        require(!arg0 > 0x01);
        require(!0x01 > arg0);
        var_d = arg0 - 0x01;
        require(0 == (storage_map_ap[var_d]));
        require(!0x01 > arg0);
        var_d = arg0 - 0x01;
        require(!(storage_map_ap[var_d] + 0) < 0);
        var_d = arg0;
        require(0x2710 > 0);
        require(0x2710);
        require(storage_map_ai[var_d] / 0x2710);
        require(storage_map_ai[var_d] / 0x2710);
        require((0x2710 * (storage_map_ai[var_d] / 0x2710)) / (storage_map_ai[var_d] / 0x2710) == 0x2710);
        require(!(0x2710 * (storage_map_ai[var_d] / 0x2710)) > (storage_map_ai[var_d]));
        var_d = arg0;
        require(storage_map_ai[var_d] - (0x2710 * (storage_map_ai[var_d] / 0x2710)));
        require(storage_map_ai[var_d] - (0x2710 * (storage_map_ai[var_d] / 0x2710)));
        require(storage_map_aq[var_d] * (storage_map_ai[var_d] - (0x2710 * (storage_map_ai[var_d] / 0x2710))) / (storage_map_ai[var_d] - (0x2710 * (storage_map_ai[var_d] / 0x2710))) == (storage_map_aq[var_d]));
        var_d = arg0;
        if (!storage_map_af[var_d]) {
        }
        var_d = msg.sender;
        require(!storage_map_af[var_d], "you haven't bet in this round");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you haven't bet in this round");
        var_d = var_d;
        var_d = var_d;
    }
    
    /// @custom:selector    0x686e82d0
    /// @custom:signature   Unresolved_686e82d0(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_686e82d0(uint256 arg0, uint256 arg1) public view returns (uint256) {
        uint256 var_b = arg0;
        var_b = arg1;
        return storage_map_ar[var_b];
    }
    
    /// @custom:selector    0x7b5ed556
    /// @custom:signature   Unresolved_7b5ed556(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7b5ed556(uint256 arg0) public pure returns (uint256) {
        if (arg0 < 0x01) {
            if (!arg0 > 0x32) {
                return 0;
                if (!0x01 == arg0) {
                    return 0x03e8;
                    if (!0x02 == arg0) {
                        return 0x01f4;
                        if (!0x03 == arg0) {
                            return 0x012c;
                            if (!0x04 == arg0) {
                                return 0xc8;
                                if (!0x05 == arg0) {
                                    return 0x64;
                                    if (!0x06 == arg0) {
                                        return 0x5a;
                                        if (!0x07 == arg0) {
                                            return 0x46;
                                            if (!0x08 == arg0) {
                                                return 0x32;
                                                if (!0x09 == arg0) {
                                                    return 0x1e;
                                                    if (!0x0a == arg0) {
                                                        return 0x14;
                                                        if (arg0 < 0x0b) {
                                                            if (arg0 > 0x1e) {
                                                                if (arg0 < 0x1f) {
                                                                    if (arg0 > 0x32) {
                                                                        return 0;
                                                                        return 0x0a;
                                                                        if (arg0 < 0x1f) {
                                                                            return 0x0a;
                                                                            return 0;
                                                                            return 0x11;
                                                                            if (arg0 < 0x0b) {
                                                                                return 0x11;
                                                                                if (!arg0 < 0x01) {
                                                                                    return 0;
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
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x74d6b1b3
    /// @custom:signature   Unresolved_74d6b1b3(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_74d6b1b3(uint256 arg0, uint256 arg1) public view {
        require(arg0);
        var_a = arg1;
        require(storage_map_e[var_a]);
        require(0x2710 > 0);
        require(0x2710);
        var_a = arg1;
        require(!(storage_map_f[var_a] / 0x2710) == (storage_map_g[var_a]));
        require(storage_map_g[var_a]);
        require(!(storage_map_g[var_a]) < (storage_map_f[var_a] / 0x2710));
        var_a = storage_map_g[var_a];
        require(!storage_map_a[var_a]);
        var_a = storage_map_g[var_a];
        require(storage_map_b[var_a]);
        require(storage_map_b[var_a]);
        require((0x64 * (storage_map_b[var_a])) / (storage_map_b[var_a]) == 0x64);
        require(storage_map_a[var_a] > 0);
        require(storage_map_a[var_a]);
        require(!((0x64 * (storage_map_b[var_a])) / storage_map_a[var_a] + 0) < 0);
        require(!(storage_map_g[var_a]) < (storage_map_f[var_a] / 0x2710));
        var_a = arg0;
        require(storage_map_g[var_a] + 0x01);
        var_a = 0;
        require(storage_map_h[var_a] < (storage_map_e[var_a]));
        require(storage_map_h[var_a] < (storage_map_e[var_a]));
        var_a = storage_map_g[var_a];
        require(storage_map_b[var_a]);
        require(storage_map_b[var_a]);
        require((0x64 * (storage_map_b[var_a])) / (storage_map_b[var_a]) == 0x64);
        var_a = storage_map_g[var_a];
        if (!storage_map_a[var_a]) {
        }
        require(storage_map_g[var_a] + 0x01);
        require((0x2710 * (storage_map_g[var_a] + 0x01)) / (storage_map_g[var_a] + 0x01) == 0x2710);
        var_a = arg1;
        if (storage_map_e[var_a]) {
        }
    }
    
    /// @custom:selector    0xdac4d251
    /// @custom:signature   Unresolved_dac4d251(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_dac4d251(uint256 arg0) public {
        address var_b = msg.sender;
        require(address(store_ac).code.length);
        (bool success, bytes memory ret0) = address(store_ac).{ value: 0 ether }Unresolved_24d7806c(var_b); // call
        require(!(ret0.length < 0x20), "only admin can change this.");
        require(var_c.length, "only admin can change this.");
        unresolved_1681f429 = arg0;
    }
    
    /// @custom:selector    0x4b54794f
    /// @custom:signature   Unresolved_4b54794f(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4b54794f(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        var_a = 0x0b;
        uint256 var_b = var_b + 0x0180;
        if (!0 < 0x05) {
            var_d = arg1;
            if (0x0a < var_b.length) {
                if (!0 < (var_b.length * 0x20)) {
                    return abi.encodePacked(0x20, var_b.length);
                    var_d = arg1;
                    if (0 < 0x05) {
                        var_d = arg1;
                        if (0 < 0x05) {
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x25a5e6e9
    /// @custom:signature   players_(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function players_(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        return abi.encodePacked(address(storage_map_ar[var_b]), storage_map_au[var_b]);
    }
    
    /// @custom:selector    0x88c3ffb0
    /// @custom:signature   getRoundInfo(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoundInfo(uint256 arg0) public view returns (bool) {
        require(!address(msg.sender).code.length, "sorry, human only");
        require(msg.sender == tx.origin, "sorry, human only");
        var_d = var_d;
        require(arg0);
        require(!0x7080 > block.timestamp);
        require(0x015180);
        var_d = (block.timestamp - 0x7080) / 0x015180;
        return abi.encodePacked(storage_map_av[var_d], storage_map_aq[var_d], storage_map_ai[var_d], storage_map_aw[var_d], storage_map_al[var_d], storage_map_ax[var_d], !(!bytes1(storage_map_aj[var_d] / 0x01)), storage_map_an[var_d], storage_map_af[var_d]);
        require(!0x7080 > block.timestamp);
        var_d = var_d;
    }
    
    /// @custom:selector    0xf97bd139
    /// @custom:signature   Unresolved_f97bd139(uint256 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f97bd139(uint256 arg0, address arg1, uint256 arg2) public {
        require(msg.sender == (address(store_ay)), "player book only");
        address var_e = address(arg1);
        if (storage_map_az[var_e]) {
            var_e = address(arg1);
            storage_map_az[var_e] = arg0;
            var_e = arg0;
            storage_map_az[var_e] = (address(arg1)) | (uint96(storage_map_az[var_e]));
            storage_map_ba[var_e] = arg2;
        }
    }
    
    /// @custom:selector    0xd110ed36
    /// @custom:signature   Unresolved_d110ed36(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d110ed36(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        var_a = arg2;
        var_a = arg1;
        var_a = arg2;
        require(!storage_map_a[var_a]);
        var_a = arg2;
        require(!storage_map_a[var_a] < (storage_map_g[var_a]));
        return 0;
        require(!0 < 0x05);
        return 0;
        require(0 < 0x05);
        return 0;
        var_a = arg2;
        require(0 < 0x05);
        require(!0 == (storage_map_v[0 + keccak256(var_a)]));
        var_a = arg2;
        require(0 < 0x05);
        require(!storage_map_a[var_a] == (storage_map_h[var_a]));
        require(!(storage_map_v[0 + keccak256(var_a)] + 0) < 0);
        require(0 > 0x04);
        require(storage_map_a[var_a]);
        require(storage_map_a[var_a]);
        require((0 * storage_map_a[var_a]) / storage_map_a[var_a] == 0);
        require(0x64 > 0);
        if (0x64) {
            if (!0 < (storage_map_v[0 + keccak256(var_a)])) {
                if (0) {
                    if (!0x01 == 0) {
                        if (!0x02 == 0) {
                            if (!0x03 == 0) {
                                if (!0x04 == 0) {
                                }
                                return 0;
                                if (storage_map_a[var_a]) {
                                    return 0;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfaa00609
    /// @custom:signature   getRoundPot(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoundPot(uint256 arg0) public view returns (uint256) {
        if (arg0) {
            uint256 var_a = arg0;
            return storage_map_bb[var_a];
            var_a = 0x01;
            return storage_map_bb[var_a];
        }
    }
    
    /// @custom:selector    0x954a5c19
    /// @custom:signature   addPot() public payable
    function addPot() public payable {
        require(0 < rID_);
        require(msg.value > 0);
        var_a = rID_;
        require(!(msg.value + (storage_map_bb[var_a])) < (storage_map_bb[var_a]));
        var_a = rID_;
        storage_map_bb[var_a] = msg.value + (storage_map_bb[var_a]);
    }
    
    /// @custom:selector    0x98163a21
    /// @custom:signature   Unresolved_98163a21(uint256 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_98163a21(uint256 arg0, uint256 arg1) public view returns (bool) {
        require(arg1 > 0);
        var_a = arg1;
        require(storage_map_j[var_a] < 0x1e);
        return abi.encodePacked(0, 0);
        var_a = arg0;
        require(0x01 < 0x01);
        require(!0x01 < 0x01);
        require(storage_map_t[var_a]);
        require(storage_map_t[var_a]);
        require((0x1e - (storage_map_j[var_a])) * (storage_map_t[var_a]) / (storage_map_t[var_a]) == (0x1e - (storage_map_j[var_a])));
        require(!0x01 == 0x01);
        require(!0x02 == 0x01);
        require(storage_map_t[var_a]);
        require(storage_map_t[var_a]);
        require((0x1e - (storage_map_j[var_a])) * (storage_map_t[var_a]) / (storage_map_t[var_a]) == (0x1e - (storage_map_j[var_a])));
        require(!0x03 == 0x01);
        require(storage_map_t[var_a]);
        require(storage_map_t[var_a]);
        require((0x1e - (storage_map_j[var_a])) * (storage_map_t[var_a]) / (storage_map_t[var_a]) == (0x1e - (storage_map_j[var_a])));
        require(!0x04 == 0x01);
        require(storage_map_t[var_a]);
        require(storage_map_t[var_a]);
        require((0x1e - (storage_map_j[var_a])) * (storage_map_t[var_a]) / (storage_map_t[var_a]) == (0x1e - (storage_map_j[var_a])));
        if (!0x05 == 0x01) {
            if (!0x06 == 0x01) {
                if (!0x07 == 0x01) {
                    if (!0x08 == 0x01) {
                        if (!0x09 == 0x01) {
                            require(!(0x05 == 0x01), "invalid pid");
                            require(!(0x06 == 0x01), "invalid pid");
                            require(!(0x07 == 0x01), "invalid pid");
                            require(!(0x08 == 0x01), "invalid pid");
                            require(!(0x09 == 0x01), "invalid pid");
                        }
                        require(!(0x0a == 0x01), "invalid pid");
                    }
                }
                require(!(!0x01 > 0x1e), "invalid pid");
            }
        }
    }
    
    /// @custom:selector    0xd214d15a
    /// @custom:signature   activeGame(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function activeGame(uint256 arg0) public {
        address var_b = msg.sender;
        require(address(store_ac).code.length);
        (bool success, bytes memory ret0) = address(store_ac).{ value: 0 ether }Unresolved_24d7806c(var_b); // call
        require(!(ret0.length < 0x20), "only admin can change this.");
        require(var_c.length, "only admin can change this.");
        require(!(bytes1(activated_)), "the game has already been activated before");
        require(!arg0 < block.timestamp);
        activated_ = 0x01 | (uint248(activated_));
        rID_ = 0x01;
        var_g = 0x01;
        storage_map_bc[var_g] = arg0;
        require(!(0xa8c0 + arg0) < arg0);
        var_g = 0x01;
        storage_map_bd[var_g] = 0xa8c0 + arg0;
        storage_map_be[var_g] = unresolved_1681f429;
        require(!(0x01 > 0x01), "start time shouldn't be smaller than now");
        var_g = 0x01;
        storage_map_bf[var_g] = 0;
        emit Event_16230c76(arg0, msg.sender);
        emit Event_16230c76(arg0, msg.sender);
    }
    
    /// @custom:selector    0x5d76a28d
    /// @custom:signature   lotteryRequest(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function lotteryRequest(uint256 arg0) public view returns (bool) {
        var_a = rID_;
        if (block.timestamp < (storage_map_bg[var_a])) {
            if (!block.timestamp < (storage_map_bg[var_a])) {
                var_a = rID_;
                if (!block.timestamp > (storage_map_e[var_a])) {
                    if (!block.timestamp > (storage_map_e[var_a])) {
                        return abi.encodePacked(0, 0, rID_);
                        uint256 var_a = arg0;
                        if (!(storage_map_c[var_a]) > 0) {
                            var_a = arg0;
                            if (0 < (storage_map_c[var_a])) {
                                var_a = rID_;
                                if (storage_map_i[var_a] < (storage_map_aa[var_a])) {
                                    return abi.encodePacked(0x01, 0, rID_);
                                    return abi.encodePacked(0x01, 0x01, rID_);
                                    return abi.encodePacked(0x01, 0, rID_);
                                    var_a = rID_;
                                    if (!block.timestamp > (storage_map_e[var_a])) {
                                        if (block.timestamp > (storage_map_e[var_a])) {
                                            return abi.encodePacked(0, 0, rID_);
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
    
    /// @custom:selector    0x2cd4a2cc
    /// @custom:signature   Unresolved_2cd4a2cc(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2cd4a2cc(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_ar[var_b];
    }
    
    /// @custom:selector    0xb623bcf3
    /// @custom:signature   withdrawDT(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawDT(uint256 arg0) public {
        require((bytes1(activated_)) == 0x01, "sorry, human only");
        require(!address(msg.sender).code.length, "sorry, human only");
        require(msg.sender == tx.origin, "sorry, human only");
        var_d = var_d;
        require(arg0, "you must wait a block to withdraw");
        address var_d = msg.sender;
        require(!storage_map_af[var_d], "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(0 < (storage_map_ag[var_d]), "you must wait a block to withdraw");
        var_d = storage_map_ah[var_d];
        require(!(!(storage_map_ai[var_d]) < block.number), "you must wait a block to withdraw");
        require(!0x7080 > block.timestamp);
        require(0x015180);
        var_d = storage_map_af[var_d];
        require(!((block.timestamp - 0x7080) / 0x015180) == (storage_map_an[var_d]));
        var_d = storage_map_af[var_d];
        require(storage_map_an[var_d] == (storage_map_an[var_d]));
        var_d = storage_map_af[var_d];
        storage_map_an[var_d] = storage_map_an[var_d];
        require(!0 > 0);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(0);
        emit Event_c28c2bff(arg0, storage_map_af[var_d], msg.sender, 0, storage_map_an[var_d], storage_map_an[var_d], block.timestamp);
        require(storage_map_an[var_d]);
        var_d = arg0;
        require(!bytes1(storage_map_aj[var_d]));
        var_d = arg0;
        require(!0x7080 > (storage_map_al[var_d]));
        require(0x015180);
        require(!(storage_map_an[var_d]) < ((storage_map_al[var_d] - 0x7080) / 0x015180));
        var_d = arg0;
        require(!bytes1(storage_map_aj[var_d]));
        require(!(storage_map_an[var_d]) == ((storage_map_al[var_d] - 0x7080) / 0x015180));
        var_d = storage_map_an[var_d];
        var_d = storage_map_af[var_d];
        var_d = storage_map_an[var_d];
        require(!storage_map_af[var_d]);
        var_d = storage_map_an[var_d];
        require(!storage_map_af[var_d] < (storage_map_aj[var_d]));
        require(!0 < 0);
        require(!0 < 0x05);
        require(0 < 0x05);
        var_d = storage_map_an[var_d];
        require(0 < 0x05);
        require(!0 == (storage_map_bh[0 + keccak256(var_d)]));
        var_d = storage_map_an[var_d];
        require(0 < 0x05);
        require(!storage_map_af[var_d] == (storage_map_av[var_d]));
        require(!(storage_map_bh[0 + keccak256(var_d)] + 0) < 0);
        if (0 > 0x04) {
            if (!0 < (storage_map_bh[0 + keccak256(var_d)])) {
                require(0 > 0x04);
                require(!0 < (storage_map_bh[0 + keccak256(var_d)]));
                require(0);
                require(!0x01 == 0);
                require(!0x02 == 0);
            }
            require(!0x03 == 0);
        }
        var_d = msg.sender;
        require(!storage_map_af[var_d], "you haven't bet in this round");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you haven't bet in this round");
        var_d = var_d;
        var_d = var_d;
    }
    
    /// @custom:selector    0x82d25556
    /// @custom:signature   Unresolved_82d25556(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_82d25556(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        var_a = arg1;
        return abi.encodePacked(storage_map_a[var_a], storage_map_b[var_a], storage_map_f[var_a]);
    }
    
    /// @custom:selector    0x627b7222
    /// @custom:signature   Unresolved_627b7222(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_627b7222(uint256 arg0, uint256 arg1) public view returns (uint256) {
        uint256 var_a = arg0;
        require(!(storage_map_z[var_a]) > 0);
        require(arg1 > (storage_map_z[var_a]));
        require(storage_map_f[var_a] > arg1);
        var_a = arg1;
        require(!storage_map_a[var_a] > (storage_map_f[var_a]));
        require(!arg1 < 0xc8);
        require(arg1 < 0xc8);
        require(!0);
        require(storage_map_f[var_a] > 0xc8);
        require(!0 > (storage_map_f[var_a]));
        require(storage_map_f[var_a] - 0);
        require(storage_map_f[var_a] - 0);
        require(((storage_map_b[var_a] / 0x0a) / 0x64) * (storage_map_f[var_a] - 0) / (storage_map_f[var_a] - 0) == ((storage_map_b[var_a] / 0x0a) / 0x64));
        require((0x64 + arg1) > (storage_map_f[var_a]));
        require(!arg1 < 0x65);
        require(!arg1 > (0x64 + (storage_map_z[var_a])));
        require(!(0x64 + arg1) < arg1);
        var_a = arg0;
        require(!(0x64 + arg1) < arg1);
        if (storage_map_f[var_a] > arg1) {
            require(storage_map_f[var_a] > arg1);
            require(!arg1 > 0xc8);
        }
        require(arg1 < 0x65);
        require(!(storage_map_f[var_a]) < 0xc8);
        require(storage_map_f[var_a] > 0x012c);
        require(!(storage_map_f[var_a]) > 0x012c);
        require(!0x64 > arg1);
        require(arg1 - 0x64);
        require(arg1 - 0x64);
        if (!arg1 < (storage_map_f[var_a] - 0x64)) {
        }
        if (storage_map_f[var_a] > 0xc8) {
        }
        if (arg1 < (storage_map_f[var_a])) {
        }
        if (!arg1 < 0xc8) {
            if (arg1 < 0xc8) {
            }
            return 0;
            if (!(storage_map_z[var_a]) > 0) {
            }
        }
    }
    
    /// @custom:selector    0xf2e7514c
    /// @custom:signature   Unresolved_f2e7514c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f2e7514c(uint256 arg0) public payable {
        uint256 var_a = 0x20 + (var_a + (0x20 * ((arg0 + 0x1f) / 0x20)));
        require((bytes1(activated_)) == 0x01, "sorry, human only");
        require(!address(msg.sender).code.length, "sorry, human only");
        require(msg.sender == tx.origin, "sorry, human only");
        var_g = var_g;
        var_g = rID_;
        require(!(msg.value < (storage_map_be[var_g])), "not enough ether");
        address var_g = msg.sender;
        require(storage_map_bi[var_g], "too much bought, 200 max");
        var_g = storage_map_bi[var_g];
        require(!(storage_map_bj[var_g] > unresolved_26012895), "too much bought, 200 max");
        var_g = rID_;
        require(block.timestamp < (storage_map_bc[var_g]), "current game round not start");
        require(!(!block.timestamp < (storage_map_bc[var_g])), "current game round not start");
        var_g = rID_;
        require(!(block.timestamp > (storage_map_bk[var_g])), "current game round not start");
        require(!(block.timestamp > (storage_map_bk[var_g])), "current game round not start");
        var_g = rID_;
        storage_map_bl[var_g] = 0x01 | (uint248(storage_map_bl[var_g]));
        var_g = storage_map_bi[var_g];
        storage_map_bm[var_g] = storage_map_bn[var_g];
        var_g = rID_;
        storage_map_bo[var_g] = 0x01 | (uint248(storage_map_bo[var_g]));
        require(!rID_ > 0x01);
        require(!0x01 > rID_);
        var_g = rID_ - 0x01;
        require(0 == (storage_map_bp[var_g]));
        require(!0x01 > rID_);
        var_g = rID_ - 0x01;
        require(!(storage_map_bp[var_g] + 0) < 0);
        var_g = rID_;
        require(0x2710 > 0);
        require(0x2710);
        require(storage_map_bq[var_g] / 0x2710);
        require(storage_map_bq[var_g] / 0x2710);
        require((0x2710 * (storage_map_bq[var_g] / 0x2710)) / (storage_map_bq[var_g] / 0x2710) == 0x2710);
        require(!(0x2710 * (storage_map_bq[var_g] / 0x2710)) > (storage_map_bq[var_g]));
        var_g = rID_;
        require(storage_map_bq[var_g] - (0x2710 * (storage_map_bq[var_g] / 0x2710)));
        require(storage_map_bq[var_g] - (0x2710 * (storage_map_bq[var_g] / 0x2710)));
        require(storage_map_be[var_g] * (storage_map_bq[var_g] - (0x2710 * (storage_map_bq[var_g] / 0x2710))) / (storage_map_bq[var_g] - (0x2710 * (storage_map_bq[var_g] / 0x2710))) == (storage_map_be[var_g]));
        require(!rID_ > 0x01);
        var_g = storage_map_bi[var_g];
        require(storage_map_bj[var_g]);
        require(!0);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(0);
        if (!0) {
        }
        var_g = rID_ - 0x01;
        if (!0x01 == (storage_map_bl[var_g])) {
        }
        if (!rID_ > 0x01) {
        }
        var_g = rID_;
        if (!block.timestamp > (storage_map_bk[var_g])) {
            if (block.timestamp > (storage_map_bk[var_g])) {
            }
            var_g = rID_;
            if (!block.timestamp > (storage_map_bk[var_g])) {
            }
        }
        address var_e = msg.sender;
        require(!bytes1(var_a.length));
        require(address(store_ay).code.length);
        (bool success, bytes memory ret0) = address(store_ay).{ value: 0 ether }Unresolved_c49ce6a9(var_e); // call
        require(!(ret0.length < 0x60), "your referer hasn't register");
        require(!(!var_l), "your referer hasn't register");
        var_g = var_a.length;
        require(!(storage_map_bj[var_g] > unresolved_26012895), "too much bought, 200 max");
        var_g = rID_;
        require(block.timestamp < (storage_map_bc[var_g]), "current game round not start");
        require(!(!block.timestamp < (storage_map_bc[var_g])), "current game round not start");
        var_g = rID_;
        require(!(block.timestamp > (storage_map_bk[var_g])), "current game round not start");
        require(!(block.timestamp > (storage_map_bk[var_g])), "current game round not start");
        var_g = rID_;
        storage_map_bl[var_g] = 0x01 | (uint248(storage_map_bl[var_g]));
        var_g = storage_map_bi[var_g];
        storage_map_bm[var_g] = storage_map_bn[var_g];
        var_g = rID_;
        storage_map_bo[var_g] = 0x01 | (uint248(storage_map_bo[var_g]));
        require(!rID_ > 0x01);
        require(!rID_ > 0x01);
        require(0x2710 > 0);
        require(0x2710);
        require(!rID_ > 0x01);
        var_g = var_a.length;
        require(storage_map_bj[var_g]);
        require(!0);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(0);
        if (!0) {
        }
        var_g = rID_ - 0x01;
        require(!0x01 == (bytes1(storage_map_bl[var_g])));
        require(!0 < 0);
        if (!rID_ > 0x01) {
        }
        var_g = rID_;
        if (!block.timestamp > (storage_map_bk[var_g])) {
            if (block.timestamp > (storage_map_bk[var_g])) {
            }
            var_g = rID_;
            if (!block.timestamp > (storage_map_bk[var_g])) {
            }
        }
        require(address(store_ay).code.length);
        var_g = var_g;
        var_g = var_g;
    }
    
    /// @custom:selector    0x958e2d31
    /// @custom:signature   withdrawAll(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawAll(uint256 arg0) public {
        require((bytes1(activated_)) == 0x01, "sorry, human only");
        require(!address(msg.sender).code.length, "sorry, human only");
        require(msg.sender == tx.origin, "sorry, human only");
        var_d = var_d;
        require((bytes1(activated_)) == 0x01, "sorry, human only");
        require(!address(msg.sender).code.length, "sorry, human only");
        require(msg.sender == tx.origin, "sorry, human only");
        var_d = var_d;
        require(arg0, "you must wait a block to withdraw");
        address var_d = msg.sender;
        require(!storage_map_af[var_d], "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(0 < (storage_map_ag[var_d]), "you must wait a block to withdraw");
        var_d = storage_map_ah[var_d];
        require(!(!(storage_map_ai[var_d]) < block.number), "you must wait a block to withdraw");
        require(!0x7080 > block.timestamp);
        require(0x015180);
        var_d = storage_map_af[var_d];
        require(!((block.timestamp - 0x7080) / 0x015180) == (storage_map_an[var_d]));
        var_d = storage_map_af[var_d];
        require(storage_map_an[var_d] == (storage_map_an[var_d]));
        var_d = storage_map_af[var_d];
        storage_map_an[var_d] = storage_map_an[var_d];
        require(!0 > 0);
        (bool success, bytes memory ret0) = address(msg.sender).transfer(0);
        uint256 var_h = 0;
        emit Event_c28c2bff(arg0, storage_map_af[var_d], msg.sender, 0, storage_map_an[var_d], storage_map_an[var_d], block.timestamp);
        require((bytes1(activated_)) == 0x01, "sorry, human only");
        require(!address(msg.sender).code.length, "sorry, human only");
        require(msg.sender == tx.origin, "sorry, human only");
        var_d = var_d;
        require(arg0, "you must wait a block to withdraw");
        var_d = msg.sender;
        require(!storage_map_af[var_d], "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you must wait a block to withdraw");
        var_d = storage_map_af[var_d];
        require(0 < (storage_map_ag[var_d]), "you must wait a block to withdraw");
        var_d = storage_map_ah[var_d];
        require(!(!(storage_map_ai[var_d]) < block.number), "you must wait a block to withdraw");
        var_e = 0x796f75206d7573742077616974206120626c6f636b20746f2077697468647261;
        var_d = arg0;
        require(!0x01 == (bytes1(storage_map_aj[var_d])));
        var_d = storage_map_af[var_d];
        require(!0x01 == (bytes1(storage_map_ak[var_d])));
        var_d = msg.sender;
        uint256 var_b = arg0;
        address var_c = storage_map_af[var_d];
        require(address(store_ad).code.length);
        (bool success, bytes memory ret0) = address(store_ad).{ value: var_h ether }getProfits(var_b, var_c); // call
        require(!ret0.length < 0x40);
        require(!(var_l) > 0);
        var_d = msg.sender;
        var_b = arg0;
        var_c = storage_map_af[var_d];
        require(address(store_ad).code.length);
        (bool success, bytes memory ret0) = address(store_ad).{ value: var_h ether }Unresolved_cca8c5ec(var_b, var_c, var_e); // call
        var_d = arg0;
        if (!block.timestamp > (storage_map_al[var_d])) {
            if (!block.timestamp > (storage_map_al[var_d])) {
                if (!block.timestamp > (storage_map_al[var_d])) {
                    var_d = arg0;
                    if (!0x01 == (storage_map_aj[var_d])) {
                    }
                    var_d = arg0;
                    storage_map_aj[var_d] = 0x01 | (uint248(storage_map_aj[var_d]));
                    var_d = storage_map_af[var_d];
                    storage_map_am[var_d] = storage_map_an[var_d];
                    var_d = arg0;
                    storage_map_ao[var_d] = 0x01 | (uint248(storage_map_ao[var_d]));
                    require(!(block.timestamp > (storage_map_al[var_d])), "you haven't bet in this round");
                    require(!(block.timestamp > (storage_map_al[var_d])), "you haven't bet in this round");
                }
            }
            var_d = arg0;
            require(!(block.timestamp > (storage_map_al[var_d])), "you haven't bet in this round");
        }
        var_d = msg.sender;
        require(!storage_map_af[var_d], "you haven't bet in this round");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you haven't bet in this round");
        var_d = var_d;
        var_d = var_d;
        if (storage_map_an[var_d]) {
            var_d = arg0;
            require(storage_map_an[var_d]);
            var_d = arg0;
            require(!bytes1(storage_map_aj[var_d]));
            require(!0x7080 > (storage_map_al[var_d]));
            require(0x015180);
            var_d = arg0;
            require(!(storage_map_an[var_d]) < ((storage_map_al[var_d] - 0x7080) / 0x015180));
            require(!bytes1(storage_map_aj[var_d]));
        }
        var_d = msg.sender;
        require(!storage_map_af[var_d], "you haven't bet in this round");
        var_d = storage_map_af[var_d];
        require(!(!(storage_map_ag[var_d]) > 0), "you haven't bet in this round");
        var_d = var_d;
        var_d = var_d;
        var_d = var_d;
        var_d = var_d;
    }
    
    /// @custom:selector    0x5205ed22
    /// @custom:signature   Unresolved_5205ed22(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5205ed22(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        uint256 var_a = arg0;
        require(!0x01 == (bytes1(storage_map_g[var_a])));
        var_a = arg1;
        require(storage_map_c[var_a]);
        require(!(storage_map_f[var_a]) > 0x64);
        require(!0x63 > (storage_map_f[var_a]));
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < 0);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < 0);
        var_a = arg1;
        require(!(0 + (storage_map_br[var_a])) < (storage_map_br[var_a]));
        return abi.encodePacked(0 + (storage_map_br[var_a]), 0);
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(!(storage_map_y[var_a]) == (storage_map_f[var_a]));
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(storage_map_y[var_a] < (storage_map_f[var_a] - 0x63));
        var_a = arg1;
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
        var_a = 0x0e + keccak256(var_a);
        require(!(storage_map_y[var_a]) < (storage_map_f[var_a]));
        require(storage_map_f[var_a]);
        require(storage_map_f[var_a]);
        require(storage_map_b[var_a] * (storage_map_f[var_a]) / (storage_map_f[var_a]) == (storage_map_b[var_a]));
        var_a = arg1;
        if ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a])) {
            var_a = 0x0e + keccak256(var_a);
            if (storage_map_y[var_a] < 0x01) {
                var_a = arg1;
                if ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a])) {
                    var_a = 0x0e + keccak256(var_a);
                    require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
                }
                require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (storage_map_c[var_a])) < (storage_map_c[var_a]));
            }
        }
    }
    
    /// @custom:selector    0x35c0203c
    /// @custom:signature   Unresolved_35c0203c(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_35c0203c(uint256 arg0) public view returns (bytes memory) {
        uint256 var_a = arg0;
        uint256 var_c = 0x20 + (var_c + (0x20 * (storage_map_bs[var_a])));
        if (!storage_map_bs[var_a]) {
            var_a = 0x09 + keccak256(var_a);
            if ((var_c + 0x20) + (0x20 * (storage_map_bs[var_a])) > (0x20 + (var_c + 0x20))) {
                if (!0 < (var_c.length * 0x20)) {
                    return abi.encodePacked(0x20, var_c.length);
                }
            }
        }
    }
    
    /// @custom:selector    0x0592be82
    /// @custom:signature   Unresolved_0592be82(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0592be82(uint256 arg0) public pure returns (uint256) {
        if (arg0) {
            if (!0x01 == arg0) {
                return 0x14;
                if (!0x02 == arg0) {
                    return 0x0f;
                    if (!0x03 == arg0) {
                        return 0x0a;
                        if (!0x04 == arg0) {
                            return 0x05;
                            return 0;
                            return 0x32;
                        }
                    }
                }
            }
        }
    }
}