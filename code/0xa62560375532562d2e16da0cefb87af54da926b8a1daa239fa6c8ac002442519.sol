// heimdall 0.9.2 decompile of 0xac10e7132e2fb3e72751873d760f3bed4ddc56b3, runtime code read at block 26,588,000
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
    uint256 public constant unresolved_1a169497 = 5000000000000000000;
    uint256 public constant LAG = 25;
    uint256 public constant DEPLOYER = 7689131102164664534076662166471750607192839562;
    uint256 public constant W = 300;
    uint256 public constant DRAND = 600801202978938412581054060502748684856534135229;
    uint256 public constant CHECK = 91098096704152354463973295554695293511454905991;
    
    mapping(bytes32 => bytes32) storage_map_u;
    uint64 public unresolved_e5bac265;
    bool public unresolved_0a67b69c;
    mapping(bytes32 => bytes32) storage_map_z;
    uint64 public armBlock;
    bytes32 store_p;
    bytes32 HOOKe;
    bytes32 store_v;
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_m;
    bytes32 store_x;
    bytes32 store_n;
    mapping(bytes32 => bytes32) storage_map_t;
    bytes32 store_h;
    bytes32 store_s;
    mapping(bytes32 => bytes32) storage_map_q;
    bytes32 HOOKd;
    bytes32 HOOKc;
    bytes32 HOOKf;
    mapping(bytes32 => bytes32) storage_map_k;
    bytes32 store_d;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_r;
    bytes32 store_f;
    uint256 public unresolved_3da485da;
    uint256 public unresolved_ffd1d1b4;
    uint256 public unresolved_2ab21849;
    bytes32 store_l;
    bytes32 store_i;
    bytes32 store_g;
    address public HOOK;
    mapping(bytes32 => bytes32) storage_map_o;
    
    event Event_a8b3f25c();
    event Event_55128f34();
    event Event_c91ee39c();
    event Event_282630ad();
    event Event_dfbf8f2c();
    event Event_5b636d26();
    event Bound(address);
    error CustomError_00000000();
    event Claimed(address, address, uint256);
    event Event_babd2d7c();
    
    /// @custom:selector    0x18178358
    /// @custom:signature   poke() public payable
    function poke() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(transient[0x5e], CustomError_ed3ba6a6());
        transient[0x5e] = 0x01;
        require(0 < 0x05);
        require(!0 < 0x05);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            if (!0 - unresolved_2ab21849) {
                unresolved_2ab21849 = 0;
                require((0 - unresolved_2ab21849) > 0);
                require(!0 - unresolved_2ab21849);
                require(!bytes1(store_c >> 0x40));
                require(0 == (!bytes1(store_c >> 0x40)));
                require(bytes1(store_d >> 0x40));
                require(bytes1(store_c >> 0x40));
                require(!bytes1(store_d >> 0x40));
                require(0 - unresolved_2ab21849);
                unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
                require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
                require(!bytes1(store_c >> 0x40));
                transient[0x5e] = 0;
                require(!bytes1(store_d >> 0x40));
                require(!0);
                require(!store_f);
                require(0x0de0b6b3a7640000);
                require(store_f > (store_f + 0x0de0b6b3a7640000));
                require(!store_f + 0x0de0b6b3a7640000);
                store_g = store_g + (0 / (store_f + 0x0de0b6b3a7640000));
                require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))));
                require((0 - (0 / (store_f + 0x0de0b6b3a7640000))) > 0);
                transient[0x5e] = 0;
                transient[0x5e] = 0;
                require(!0 - (0 / (store_f + 0x0de0b6b3a7640000)));
                require(!0);
                require(!store_h);
                require(0x0de0b6b3a7640000);
                require(store_h > (store_h + 0x0de0b6b3a7640000));
                require(!store_h + 0x0de0b6b3a7640000);
                store_i = store_i + (0 / (store_h + 0x0de0b6b3a7640000));
                require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
                require((0 - (0 / (store_h + 0x0de0b6b3a7640000))) > 0);
            }
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
            require((0 - unresolved_2ab21849) > 0);
            require(((0 - unresolved_2ab21849) - 0) > (0 - unresolved_2ab21849));
            require(!bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
        }
        require(!(!(0 - unresolved_2ab21849) - 0) | (0x1388 == ((((0 - unresolved_2ab21849) - 0) * 0x1388) / ((0 - unresolved_2ab21849) - 0))));
        require(0 > (0 + ((((0 - unresolved_2ab21849) - 0) * 0x1388) / 0x251c)));
        require(((0 - unresolved_2ab21849) - 0) - ((((0 - unresolved_2ab21849) - 0) * 0x1388) / 0x251c) > ((0 - unresolved_2ab21849) - 0));
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        transient[0x5e] = 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        require(!0 < 0x05);
        require(0 < 0x04);
        require(!(uint48(store_j >> 0xa0)) < (store_j >> 0xd0));
        var_a = uint48(store_j >> 0xa0);
        require(uint48(storage_map_k[var_a] >> 0xa0) > (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.number < (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        require(!0 < 0x05);
        require(!0 == 0x01);
        require(!0 == 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            require(!0 - unresolved_2ab21849);
            unresolved_2ab21849 = 0;
            require(!bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(0 == (!bytes1(store_c >> 0x40)));
            require(bytes1(store_d >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0 - unresolved_2ab21849);
            require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
            unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
            require(!bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_d + 0x0200) > 0xffffffffffffffff) | ((var_d + 0x0200) < var_d));
            var_d = var_d + 0x0200;
            require(uint64(store_l) > (var_u >> 0xe0));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_d + 0x0200) > 0xffffffffffffffff) | ((var_d + 0x0200) < var_d));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_d = var_d + 0x0200;
            require(uint64(storage_map_m[var_a]) > (var_u >> 0xe0));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(!(((store_n * 0x0de0b6b3a7640000) / store_n) == 0x0de0b6b3a7640000) | !store_n);
            require(0x01 < (var_d.length >> 0x04));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(storage_map_m[var_a]) > (var_al >> 0xe0));
            require(uint96(var_al >> 0x80) - (uint96(var_u >> 0x80)) > (uint96(var_al >> 0x80)));
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))));
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
            require((0 - unresolved_2ab21849) > 0);
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        require(!0 < 0x03);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if (uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + 0x01)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            store_j = (uint48(((store_j >> 0xa0) + 0x01) << 0xa0)) | (uint208(store_j));
            store_l = (uint192(store_l)) | (uint64(storage_map_m[var_a]));
            if ((uint32(store_l >> 0x48) + 0x01) > 0xffffffff) {
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                store_l = (uint224(store_l)) | (uint32(((store_l >> 0x48) + 0x01) << 0x48));
                emit Event_282630ad(0x40, uint48(store_j >> 0xa0), address(storage_map_k[var_a]), uint64(storage_map_m[var_a]), 0, 0);
                if (0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
                }
            }
        }
    }
    
    /// @custom:selector    0x1e83409a
    /// @custom:signature   claim(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claim(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(transient[0x5e]);
        transient[0x5e] = 0x01;
        require(0 < 0x05);
        require(!0 < 0x05);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        require((0 - unresolved_2ab21849) > 0);
        require(!0 - unresolved_2ab21849);
        unresolved_2ab21849 = 0;
        require(!bytes1(store_c >> 0x40));
        require(bytes1(store_c >> 0x40));
        require(0 == (!bytes1(store_c >> 0x40)));
        require(bytes1(store_d >> 0x40));
        require(bytes1(store_c >> 0x40));
        require(!bytes1(store_d >> 0x40));
        require(0 - unresolved_2ab21849);
        require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
        unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
        require(!bytes1(store_c >> 0x40));
        require(!bytes1(store_d >> 0x40));
        address var_b = address(arg0);
        storage_map_o[var_b] = 0;
        require(!0 < 0x02);
        require(storage_map_o[var_b]);
        require(!address(HOOK).code.length);
        address var_e = address(arg0);
        (bool success, bytes memory ret0) = address(HOOK).Unresolved_c4076876(var_e); // call
        emit Claimed(address(arg0), address(arg0), storage_map_o[var_b]);
        transient[0x5e] = 0;
        return storage_map_o[var_b];
        if (((var_g + 0) > 0xffffffffffffffff) | ((var_g + 0) < var_g)) {
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            uint256 var_g = var_g + 0;
            emit Claimed(address(arg0), address(arg0), storage_map_o[var_b]);
            transient[0x5e] = 0;
            return storage_map_o[var_b];
            emit Claimed(address(arg0), address(arg0), storage_map_o[var_b]);
            transient[0x5e] = 0;
            return storage_map_o[var_b];
            require(((var_g + 0) > 0xffffffffffffffff) | ((var_g + 0) < var_g));
            require(!0 < 0x02);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!((storage_map_o[var_b] * store_p) / storage_map_o[var_b] == store_p) | !storage_map_o[var_b]);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require((!(storage_map_o[var_b] * store_p) < 0) & ((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) < (storage_map_q[var_b])) | (((storage_map_o[var_b] * store_p) < 0) & (!((storage_map_o[var_b] * store_p) + (storage_map_q[var_b])) < (storage_map_q[var_b]))));
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]) < ((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) & (0 > (storage_map_r[var_b])) | (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]) > ((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) & (!0 > (storage_map_r[var_b]))));
            var_b = address(arg0);
            require(((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]) > 0);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_r[var_b] = (storage_map_r[var_b]) + (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]));
            require(storage_map_r[var_b] > (storage_map_r[var_b] + (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]))));
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require((store_s - (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]))) > store_s);
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(!0 < 0x05);
        require(0 < 0x04);
        require(!(uint48(store_j >> 0xa0)) < (store_j >> 0xd0));
        var_b = uint48(store_j >> 0xa0);
        require(uint48(storage_map_o[var_b] >> 0xa0) > (uint48(storage_map_o[var_b] >> 0xa0) + 0x012c));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.number < (uint48(storage_map_o[var_b] >> 0xa0) + 0x012c));
        require(!0 < 0x05);
        require(!0 == 0x01);
        require(!0 == 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            require(!0 - unresolved_2ab21849);
            unresolved_2ab21849 = 0;
            require(!bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(0 == (!bytes1(store_c >> 0x40)));
            require(bytes1(store_d >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0 - unresolved_2ab21849);
            require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
            unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
            require(!bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_g + 0x0200) > 0xffffffffffffffff) | ((var_g + 0x0200) < var_g));
            var_g = var_g + 0x0200;
            require(uint64(store_l) > (var_w >> 0xe0));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_g + 0x0200) > 0xffffffffffffffff) | ((var_g + 0x0200) < var_g));
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_g = var_g + 0x0200;
            require(uint64(storage_map_t[var_b]) > (var_w >> 0xe0));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(!(((store_n * 0x0de0b6b3a7640000) / store_n) == 0x0de0b6b3a7640000) | !store_n);
            require(0x01 < (var_g.length >> 0x04));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(storage_map_t[var_b]) > (var_an >> 0xe0));
            require(uint96(var_an >> 0x80) - (uint96(var_w >> 0x80)) > (uint96(var_an >> 0x80)));
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))));
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
            require((0 - unresolved_2ab21849) > 0);
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(!0 < 0x03);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        require(uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + 0x01), CustomError_ed3ba6a6());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_j = (uint48(((store_j >> 0xa0) + 0x01) << 0xa0)) | (uint208(store_j));
        store_l = (uint192(store_l)) | (uint64(storage_map_t[var_b]));
        require((uint32(store_l >> 0x48) + 0x01) > 0xffffffff, CustomError_ed3ba6a6());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_l = (uint224(store_l)) | (uint32(((store_l >> 0x48) + 0x01) << 0x48));
        emit Event_282630ad(0x40, uint48(store_j >> 0xa0), address(storage_map_o[var_b]), uint64(storage_map_t[var_b]), 0, 0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_ed3ba6a6());
    }
    
    /// @custom:selector    0x4098544b
    /// @custom:signature   roundNow() public view returns (uint256)
    function roundNow() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (block.timestamp < 0x64e62127) {
            return 0;
            if ((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) > block.timestamp) {
                if (((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) > (((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) + 0x01)) {
                    return ((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) + 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0xd4c11c13
    /// @custom:signature   Unresolved_d4c11c13(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d4c11c13(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (uint16(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(transient[0x5e], CustomError_e1b27939());
        transient[0x5e] = 0x01;
        require(uint16(arg0) == 0x40, CustomError_e1b27939());
        require(!(0 < 0x05), CustomError_e1b27939());
        require(bytes1(store_l >> 0x40), CustomError_e1b27939());
        require(!(0 < 0x05), CustomError_7dc6505a());
        require(0 < 0x04, CustomError_7dc6505a());
        require(!(arg1 < (uint48(store_j >> 0xa0))), CustomError_7dc6505a());
        require(arg1 < (uint48(store_j >> 0xa0)), CustomError_7dc6505a());
        var_a = arg1;
        require(uint48(storage_map_k[var_a] >> 0xa0) > (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c), CustomError_2b11bdc2());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(block.number < (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c)), CustomError_2b11bdc2());
        require(arg1 > (uint48(store_j >> 0xa0)), CustomError_c64352d6());
        var_a = uint48(store_j >> 0xa0);
        require(uint48(storage_map_k[var_a] >> 0xa0) > (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c), CustomError_c64352d6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(block.number < (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c)), CustomError_c64352d6());
        require(uint16(arg0) - (uint16(arg0)), CustomError_baf482d5());
        require(arg2 == (uint24(arg0 << 0x01)), CustomError_baf482d5());
        require(!(arg2 == (uint24(arg0 << 0x01))), CustomError_baf482d5());
        var_d = msg.data[36:36];
        require(((var_h + (uint248((((var_h + (arg2)) + (arg3) + 0x20) - var_h) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((((var_h + (arg2)) + (arg3) + 0x20) - var_h) + 0x1f))) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_h = var_h + (uint248((((var_h + (arg2)) + (arg3) + 0x20) - var_h) + 0x1f));
        require(storage_map_u[var_a] - (keccak256(var_d)));
        uint16 var_i = uint16(arg0);
        (bool success, bytes memory ret0) = address(0x0ff4fadd1db11e26c2827a856d9eaec09aaf5687).Unresolved_acd2768e(var_i); // staticcall
        require(0);
        require(uint64(storage_map_m[var_a]) == 0);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            if (!0 - unresolved_2ab21849) {
                unresolved_2ab21849 = 0;
                if (!store_c >> 0x40) {
                    if (store_c >> 0x40) {
                        require((0 - unresolved_2ab21849) > 0, CustomError_85637c14());
                        require(!(0 - unresolved_2ab21849), CustomError_85637c14());
                        require(!(bytes1(store_c >> 0x40)), CustomError_85637c14());
                        require(0 == (!bytes1(store_c >> 0x40)), CustomError_85637c14());
                        require(!(!bytes1(store_d >> 0x40)), CustomError_85637c14());
                        require(!(!bytes1(store_c >> 0x40)), CustomError_85637c14());
                        unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
                        require(!(bytes1(store_d >> 0x40)), CustomError_85637c14());
                        require(0 - unresolved_2ab21849, CustomError_85637c14());
                        store_j = (uint48(store_j << 0x30)) | (uint208(store_j));
                        store_l = 0x010000000000000000 | (uint248(store_l));
                        require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)), CustomError_85637c14());
                        require(!(bytes1(store_c >> 0x40)), CustomError_85637c14());
                        require(!(bytes1(store_d >> 0x40)), CustomError_85637c14());
                        require(!(0 == 0x01), CustomError_85637c14());
                        store_n = 0;
                        require(0 == 0x01, CustomError_85637c14());
                        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0, CustomError_85637c14());
                        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02), CustomError_85637c14());
                        require(0x03 > 0x03, CustomError_85637c14());
                        require(!(0x03 < 0x05), CustomError_85637c14());
                        emit Event_5b636d26(uint16(arg0), arg1, msg.sender);
                        transient[0x5e] = 0;
                        require(bytes1(store_v >> 0x40), CustomError_85637c14());
                        require(0x02 > 0x01, CustomError_85637c14());
                        require(!(0x02 < 0x02), CustomError_85637c14());
                        require(!0, CustomError_85637c14());
                        require(!store_f, CustomError_85637c14());
                        require(0x0de0b6b3a7640000, CustomError_85637c14());
                        store_g = store_g + (0 / (store_f + 0x0de0b6b3a7640000));
                        require(store_f > (store_f + 0x0de0b6b3a7640000), CustomError_85637c14());
                        require(!(store_f + 0x0de0b6b3a7640000), CustomError_85637c14());
                    }
                    require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))), CustomError_85637c14());
                    require((0 - (0 / (store_f + 0x0de0b6b3a7640000))) > 0, CustomError_85637c14());
                    require(!0, CustomError_85637c14());
                    require(!store_h, CustomError_85637c14());
                    require(0x0de0b6b3a7640000, CustomError_85637c14());
                    require(store_h > (store_h + 0x0de0b6b3a7640000), CustomError_85637c14());
                    store_i = store_i + (0 / (store_h + 0x0de0b6b3a7640000));
                    require(!(store_h + 0x0de0b6b3a7640000), CustomError_85637c14());
                    require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))), CustomError_85637c14());
                }
                require((0 - (0 / (store_h + 0x0de0b6b3a7640000))) > 0, CustomError_85637c14());
                require(0 == (0x4563918244f40000 > unresolved_3da485da), CustomError_85637c14());
                require((0 - unresolved_2ab21849) > 0, CustomError_85637c14());
                require(((0 - unresolved_2ab21849) - 0) > (0 - unresolved_2ab21849), CustomError_85637c14());
                require(!(bytes1(store_c >> 0x40)), CustomError_85637c14());
                require(!(!bytes1(store_c >> 0x40)), CustomError_85637c14());
            }
            require(!(!bytes1(store_c >> 0x40)), CustomError_85637c14());
            require(!((!(0 - unresolved_2ab21849) - 0) | (0x1388 == ((((0 - unresolved_2ab21849) - 0) * 0x1388) / ((0 - unresolved_2ab21849) - 0)))), CustomError_85637c14());
            require(0 > (0 + ((((0 - unresolved_2ab21849) - 0) * 0x1388) / 0x251c)), CustomError_85637c14());
            require(((0 - unresolved_2ab21849) - 0) - ((((0 - unresolved_2ab21849) - 0) * 0x1388) / 0x251c) > ((0 - unresolved_2ab21849) - 0), CustomError_85637c14());
            require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000, CustomError_85637c14());
            require(!((!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849)))), CustomError_85637c14());
            require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)), CustomError_85637c14());
            require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)), CustomError_85637c14());
        }
        require(0, CustomError_85637c14());
        if (0x40 > ret0.length) {
        }
        require(!(arg1 < (store_j >> 0xd0)), CustomError_7dc6505a());
        require(!(uint48(store_j >> 0xa0)) < (store_j >> 0xd0));
        var_a = uint48(store_j >> 0xa0);
        require(uint48(storage_map_k[var_a] >> 0xa0) > (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.number < (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        require(!0 < 0x05);
        require(!0 == 0x01);
        require(!0 == 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            require(!0 - unresolved_2ab21849);
            unresolved_2ab21849 = 0;
            require(!bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(0 == (!bytes1(store_c >> 0x40)));
            require(bytes1(store_d >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0 - unresolved_2ab21849);
            require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
            unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
            require(!bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_h + 0x0200) > 0xffffffffffffffff) | ((var_h + 0x0200) < var_h));
            var_h = var_h + 0x0200;
            require(uint64(store_l) > (var_d >> 0xe0));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_h + 0x0200) > 0xffffffffffffffff) | ((var_h + 0x0200) < var_h));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_h = var_h + 0x0200;
            require(uint64(storage_map_m[var_a]) > (var_d >> 0xe0));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(!(((store_n * 0x0de0b6b3a7640000) / store_n) == 0x0de0b6b3a7640000) | !store_n);
            require(0x01 < (var_h.length >> 0x04));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(storage_map_m[var_a]) > (var_av >> 0xe0));
            require(uint96(var_av >> 0x80) - (uint96(var_d >> 0x80)) > (uint96(var_av >> 0x80)));
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))));
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
            require((0 - unresolved_2ab21849) > 0);
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(0 < 0x03, CustomError_38948608());
        require(uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + 0x01), CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_j = (uint48(((store_j >> 0xa0) + 0x01) << 0xa0)) | (uint208(store_j));
        store_l = (uint192(store_l)) | (uint64(storage_map_m[var_a]));
        require((uint32(store_l >> 0x48) + 0x01) > 0xffffffff, CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_l = (uint224(store_l)) | (uint32(((store_l >> 0x48) + 0x01) << 0x48));
        emit Event_282630ad(0x40, uint48(store_j >> 0xa0), address(storage_map_k[var_a]), uint64(storage_map_m[var_a]), 0, 0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_38948608());
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0xd7bd4ff4
    /// @custom:signature   Unresolved_d7bd4ff4(uint16 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d7bd4ff4(uint16 arg0, uint256 arg1) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint16(arg0)));
        if (uint16(arg0) == 0x40) {
            require(uint16(arg0) == 0x40, CustomError_38948608());
            require(!(0 == 0x01), CustomError_38948608());
            require(!(0 == 0x01), CustomError_38948608());
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0, CustomError_38948608());
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_38948608());
            uint256 var_c = var_c + 0x0200;
            require(((var_c + 0x0200) > 0xffffffffffffffff) | ((var_c + 0x0200) < var_c), CustomError_38948608());
            return 0;
            require(arg1 > (var_u >> 0xe0), CustomError_38948608());
            return uint96(var_u >> 0x80);
            require(0x01 < (var_c.length >> 0x04), CustomError_38948608());
            require(arg1 > (var_v >> 0xe0), CustomError_38948608());
            return 0;
            require(uint96(var_v >> 0x80) - (uint96(var_u >> 0x80)) > (uint96(var_v >> 0x80)), CustomError_38948608());
            require(uint16(arg0) == 0x80, CustomError_38948608());
            require(!(0x01 == 0x01), CustomError_38948608());
            return 0;
            require(!(0x01 == 0x01), CustomError_38948608());
            require(0 > 0x01, CustomError_38948608());
        }
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x54a97f97
    /// @custom:signature   Unresolved_54a97f97(bool arg0) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_54a97f97(bool arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        require(!arg0 < 0x04);
        return store_x;
    }
    
    /// @custom:selector    0x7c1ad5fc
    /// @custom:signature   sharesOf(uint16 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function sharesOf(uint16 arg0, address arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint16(arg0)));
        require(arg1 - (address(arg1)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0, CustomError_38948608());
        require(!(0x02 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), CustomError_38948608());
        address var_a = address(arg1);
        return storage_map_k[var_a];
        return 0;
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        return 0;
        require(0 > 0x01, CustomError_38948608());
        require(!(0x02 > 0), CustomError_38948608());
        var_a = address(arg1);
        return storage_map_k[var_a];
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0xe49070ca
    /// @custom:signature   finalize(uint16 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function finalize(uint16 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(transient[0x5e], CustomError_896187de());
        transient[0x5e] = 0x01;
        require(uint16(arg0) == 0x40, CustomError_896187de());
        require(!(0 < 0x05), CustomError_896187de());
        require(0 < 0x04, CustomError_896187de());
        require(!0, CustomError_896187de());
        transient[0x5e] = 0;
        return 0;
        require(!(uint48(store_j >> 0xa0)) < (store_j >> 0xd0));
        var_a = uint48(store_j >> 0xa0);
        require(uint48(storage_map_k[var_a] >> 0xa0) > (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.number < (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        require(!0 < 0x05);
        require(!0 == 0x01);
        require(!0 == 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            require(!0 - unresolved_2ab21849);
            unresolved_2ab21849 = 0;
            require(!bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(0 == (!bytes1(store_c >> 0x40)));
            require(bytes1(store_d >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0 - unresolved_2ab21849);
            require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
            unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
            require(!bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_e + 0x0200) > 0xffffffffffffffff) | ((var_e + 0x0200) < var_e));
            uint256 var_e = var_e + 0x0200;
            require(uint64(store_l) > (var_u >> 0xe0));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_e + 0x0200) > 0xffffffffffffffff) | ((var_e + 0x0200) < var_e));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_e = var_e + 0x0200;
            require(uint64(storage_map_m[var_a]) > (var_u >> 0xe0));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(!(((store_n * 0x0de0b6b3a7640000) / store_n) == 0x0de0b6b3a7640000) | !store_n);
            require(0x01 < (var_e.length >> 0x04));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(storage_map_m[var_a]) > (var_al >> 0xe0));
            require(uint96(var_al >> 0x80) - (uint96(var_u >> 0x80)) > (uint96(var_al >> 0x80)));
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))));
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
            require((0 - unresolved_2ab21849) > 0);
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(0 < 0x03, CustomError_38948608());
        require(uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + 0x01), CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_j = (uint48(((store_j >> 0xa0) + 0x01) << 0xa0)) | (uint208(store_j));
        store_l = (uint192(store_l)) | (uint64(storage_map_m[var_a]));
        require((uint32(store_l >> 0x48) + 0x01) > 0xffffffff, CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_l = (uint224(store_l)) | (uint32(((store_l >> 0x48) + 0x01) << 0x48));
        emit Event_282630ad(0x40, uint48(store_j >> 0xa0), address(storage_map_k[var_a]), uint64(storage_map_m[var_a]), 0, 0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_38948608());
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x402914f5
    /// @custom:signature   claimable(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claimable(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(0 < 0x02);
        return storage_map_k[var_a];
        require(!0 < 0x02);
        var_a = address(arg0);
        require(!((storage_map_k[var_a] * store_p) / storage_map_k[var_a] == store_p) | !storage_map_k[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((!(storage_map_k[var_a] * store_p) < 0) & ((storage_map_k[var_a] * store_p) + (storage_map_z[var_a]) < (storage_map_z[var_a])) | (((storage_map_k[var_a] * store_p) < 0) & (!((storage_map_k[var_a] * store_p) + (storage_map_z[var_a])) < (storage_map_z[var_a]))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((storage_map_k[var_a] * store_p) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_u[var_a]) < ((storage_map_k[var_a] * store_p) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) & (0 > (storage_map_u[var_a])) | (((storage_map_k[var_a] * store_p) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_u[var_a]) > ((storage_map_k[var_a] * store_p) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) & (!0 > (storage_map_u[var_a]))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((storage_map_k[var_a] * store_p) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_u[var_a]) > 0);
        require(storage_map_k[var_a] > (storage_map_k[var_a] + (((storage_map_k[var_a] * store_p) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_u[var_a]))));
    }
    
    /// @custom:selector    0x559c1906
    /// @custom:signature   repin() public payable
    function repin() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(uint64(HOOK >> 0xa0)), CustomError_98a838c8());
        require(uint64(HOOKa), CustomError_98a838c8());
        require((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (uint64(HOOK >> 0xa0)), CustomError_736473ba());
        require(!((!(uint64(HOOK >> 0xa0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) | (0x03 == (((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03) / (uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)))), CustomError_736473ba());
        require(0x64e62127 > (0x64e62127 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)), CustomError_736473ba());
        require((0x64e62127 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)) > (0x64ef5ba7 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)), CustomError_736473ba());
        require(block.timestamp < (0x64ef5ba7 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)), CustomError_736473ba());
        require(block.timestamp < 0x64e62127, CustomError_25356491());
        require(0 > 0x14, CustomError_25356491());
        HOOK = 0x140000000000000000000000000000000000000000 | (uint192(HOOK));
        emit Event_babd2d7c(0x14);
        require((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) > block.timestamp, CustomError_25356491());
        require(((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) > (((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) + 0x01), CustomError_25356491());
    }
    
    /// @custom:selector    0xf56b2353
    /// @custom:signature   Unresolved_f56b2353(uint16 arg0) public view returns (uint64)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_f56b2353(uint16 arg0) public view returns (uint64) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 < 0x05), CustomError_38948608());
        require(0 == ((store_j >> 0xd0) > (uint48(store_j >> 0xa0))), CustomError_38948608());
        require((uint48(store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffffffff, CustomError_38948608());
        var_a = uint48((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        return uint64(storage_map_z[var_a]);
        return uint64(store_l);
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x95572bcc
    /// @custom:signature   Unresolved_95572bcc(uint16 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_95572bcc(uint16 arg0, address arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint16(arg0)));
        require(arg1 - (address(arg1)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0, CustomError_38948608());
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02), CustomError_38948608());
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02), CustomError_38948608());
        var_a = address(arg1);
        require(!(((storage_map_k[var_a] * store_v) / storage_map_k[var_a] == store_v) | !storage_map_k[var_a]), CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((!(storage_map_k[var_a] * store_v) < 0) & ((storage_map_k[var_a] * store_v) + (storage_map_z[var_a]) < (storage_map_z[var_a])) | (((storage_map_k[var_a] * store_v) < 0) & (!((storage_map_k[var_a] * store_v) + (storage_map_z[var_a])) < (storage_map_z[var_a]))), CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((storage_map_k[var_a] * store_v) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_u[var_a]) < ((storage_map_k[var_a] * store_v) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) & (0 > (storage_map_u[var_a])) | (((storage_map_k[var_a] * store_v) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_u[var_a]) > ((storage_map_k[var_a] * store_v) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) & (!0 > (storage_map_u[var_a]))), CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(storage_map_k[var_a], storage_map_z[var_a], storage_map_u[var_a], ((storage_map_k[var_a] * store_v) + (storage_map_z[var_a]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_u[var_a]));
        return abi.encodePacked(0, 0, 0, 0);
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        return abi.encodePacked(0, 0, 0, 0);
        require(0 > 0x01, CustomError_38948608());
        require(!(0 < 0x02), CustomError_38948608());
        require(!(0 < 0x02), CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x5102b5a5
    /// @custom:signature   Unresolved_5102b5a5(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_5102b5a5(bool arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        return (bytes1(HOOKb >> (arg0))) == 0x01;
    }
    
    /// @custom:selector    0xf2f03877
    /// @custom:signature   Unresolved_f2f03877(uint16 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f2f03877(uint16 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, CustomError_c72cfc38());
        require(msg.sender - (address(HOOK)), CustomError_c72cfc38());
        require(arg0 == 0x40, CustomError_e1b27939());
        require(!(0 < 0x05), CustomError_e1b27939());
        require(!(address(store_j)), CustomError_e1b27939());
        require(bytes1(store_l >> 0x40), CustomError_e1b27939());
        uint256 var_a = arg1;
        require(uint64(storage_map_k[var_a] >> 0x40), CustomError_6358fa6c());
        require(uint64(unresolved_e5bac265) == 0xffffffffffffffff, CustomError_6358fa6c());
        unresolved_e5bac265 = (uint192(unresolved_e5bac265)) | (uint64(unresolved_e5bac265 + 0x01));
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d), CustomError_6358fa6c());
        uint256 var_d = var_d + 0x40;
        var_a = arg1;
        storage_map_k[var_a] = (uint64(var_g << 0x40)) | (uint64(var_d.length) | (address(storage_map_k[var_a])));
        emit Event_dfbf8f2c(uint16(arg0), arg1, uint64(unresolved_e5bac265 + 0x01), uint64(block.number));
        require(arg0 == 0x80, CustomError_38948608());
        require(arg0 == 0x0100, CustomError_38948608());
        require(arg0 == 0x0200, CustomError_38948608());
        require(0x0400 == arg0, CustomError_38948608());
    }
    
    /// @custom:selector    0xe790ac28
    /// @custom:signature   Unresolved_e790ac28(uint16 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_e790ac28(uint16 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0, CustomError_38948608());
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02), CustomError_38948608());
        return abi.encodePacked(store_n, store_v, HOOKc, HOOKd, HOOKe);
        return abi.encodePacked(0, 0, 0, 0, 0);
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        return abi.encodePacked(0, 0, 0, 0, 0);
        require(0 > 0x01, CustomError_38948608());
        require(!(0 < 0x02), CustomError_38948608());
        return abi.encodePacked(store_i, store_p, HOOKf, store_h, store_s);
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0xb0fb5363
    /// @custom:signature   Unresolved_b0fb5363(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b0fb5363(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(!(uint64(HOOK >> 0xa0)), CustomError_98a838c8());
        require(uint64(HOOKa), CustomError_98a838c8());
        require((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (uint64(HOOK >> 0xa0)), CustomError_08e96f42());
        require(!((!(uint64(HOOK >> 0xa0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) | (0x03 == (((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03) / (uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)))), CustomError_08e96f42());
        require(0x64e62127 > (0x64e62127 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)), CustomError_08e96f42());
        require(block.timestamp < (0x64e62127 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)), CustomError_08e96f42());
        require((0x64e62127 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)) > (0x64ef5ba7 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)));
        require(!block.timestamp < (0x64ef5ba7 + ((uint64(HOOK >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) * 0x03)));
        uint64 var_d = uint64(HOOK >> 0xa0);
        (bool success, bytes memory ret0) = address(0x693cdb922c25202a6e0c5e80c98ce7b0f40671bd).Unresolved_85852ce4(var_d); // staticcall
        require(!0, CustomError_5cd5d233());
        require(((var_o + (uint248((((var_o + (arg0)) - var_o) + 0x8d) + 0x1f))) > 0xffffffffffffffff) | ((var_o + (uint248((((var_o + (arg0)) - var_o) + 0x8d) + 0x1f))) < var_o), CustomError_5cd5d233());
        uint256 var_o = var_o + (uint248((((var_o + (arg0)) - var_o) + 0x8d) + 0x1f));
        unresolved_ffd1d1b4 = keccak256(var_p);
        HOOKa = (uint192(HOOKa)) | (uint64(block.number));
        emit Event_c91ee39c(uint64(HOOK >> 0xa0), 0x60, keccak256(var_p), (arg0));
        require(0x20 > ret0.length);
        require(((var_o + 0x20) > 0xffffffffffffffff) | ((var_o + 0x20) < var_o));
        var_o = var_o + 0x20;
        require(((var_o + 0x20) - var_o) < 0x20);
        require(var_o.length - var_o.length, CustomError_5cd5d233());
        require(!var_o.length, CustomError_5cd5d233());
    }
    
    /// @custom:selector    0x87974332
    /// @custom:signature   Unresolved_87974332(uint16 arg0) public payable returns (address)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_87974332(uint16 arg0) public payable returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(transient[0x5e], CustomError_5a6ca5a3());
        transient[0x5e] = 0x01;
        require(uint16(arg0) == 0x40, CustomError_5a6ca5a3());
        require(!(uint64(HOOKa)), CustomError_5a6ca5a3());
        require(!(block.number > (uint64(HOOKa))), CustomError_5a6ca5a3());
        require(!(0 < 0x05), CustomError_02cdfdfe());
        require(address(store_j), CustomError_02cdfdfe());
        if (((var_j + 0xe0) > 0xffffffffffffffff) | ((var_j + 0xe0) < var_j)) {
            uint256 var_j = var_j + 0xe0;
            if (uint16(arg0) - (uint16(arg0))) {
                if ((uint16(arg0 >> 0x03) + 0x10) < (uint16(arg0 >> 0x03))) {
                    if (0 < (uint16(arg0))) {
                        require(((var_j + 0xe0) > 0xffffffffffffffff) | ((var_j + 0xe0) < var_j), CustomError_b4f54111());
                        require(uint16(arg0) - (uint16(arg0)), CustomError_b4f54111());
                        require((uint16(arg0 >> 0x03) + 0x10) < (uint16(arg0 >> 0x03)), CustomError_b4f54111());
                        require(0 < (uint16(arg0)), CustomError_b4f54111());
                        require(!(0 < (uint16(arg0 >> 0x03) + 0x10)), CustomError_b4f54111());
                    }
                    require(0, CustomError_b4f54111());
                    require(0x01 < (uint16(arg0)), CustomError_b4f54111());
                }
                require(0 & (uint16(arg0 >> 0x01)), CustomError_b4f54111());
                require(0x3000 / (uint24(arg0 << 0x01)), CustomError_b4f54111());
                require(0x2fff, CustomError_b4f54111());
                require(!(0x02 > (uint16(arg0))), CustomError_b4f54111());
            }
            require(uint16(arg0) / 0x02, CustomError_b4f54111());
            require(0 < (uint16(arg0)), CustomError_b4f54111());
            require((var_j + 0) < ((var_j + 0) + 0x20), CustomError_b4f54111());
        }
        require(0x2fff, CustomError_b4f54111());
        require(0 < (uint16(arg0)), CustomError_b4f54111());
        var_j = 0x4b + ((var_j + (uint16(arg0 << 0x05))) + (uint24(arg0 << 0x01)));
        require(!0, CustomError_b4f54111());
        assembly { addr := create(0, 0x20 + (var_j + (uint16(arg0 << 0x05))), var_o) }
        require(!(address(240)), CustomError_b4f54111());
        store_j = (uint96(store_j)) | (address(240));
        emit Event_a8b3f25c(uint16(arg0), address(240));
        transient[0x5e] = 0;
        return address(240);
        if (0x01) {
        }
        if (0x01) {
        }
        require(!0, CustomError_a3310bb7());
        if ((0 < 0x10) & (0 < (uint16(arg0)))) {
            require((0 < 0x10) & (0 < (uint16(arg0))), CustomError_a3310bb7());
        }
        require(0 < (uint16(arg0)), CustomError_a3310bb7());
        require(0x01, CustomError_a3310bb7());
        require(!0x01, CustomError_a3310bb7());
        require(uint16(arg0) == 0x80, CustomError_5a6ca5a3());
        require(uint16(arg0) == 0x0100, CustomError_5a6ca5a3());
        require(!(uint64(HOOKa)), CustomError_5a6ca5a3());
        require(!(block.number > (uint64(HOOKa))), CustomError_5a6ca5a3());
        require(uint16(arg0) == 0x0200, CustomError_5a6ca5a3());
        require(!(uint64(HOOKa)), CustomError_5a6ca5a3());
        require(!(block.number > (uint64(HOOKa))), CustomError_5a6ca5a3());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x320f0341
    /// @custom:signature   Unresolved_320f0341(uint16 arg0) public view returns (address)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_320f0341(uint16 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 < 0x05), CustomError_38948608());
        return address(store_j);
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x6454563c
    /// @custom:signature   Unresolved_6454563c(uint16 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6454563c(uint16 arg0, uint256 arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (uint16(arg0)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        var_a = arg1;
        require(!(0 < 0x05), CustomError_38948608());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 == (arg1 < (uint48(store_j >> 0xa0))), CustomError_38948608());
        return abi.encodePacked(address(storage_map_k[var_a]), uint64(storage_map_z[var_a]), uint64(storage_map_z[var_a] >> 0x40), storage_map_k[var_a] >> 0xd0, uint48(storage_map_k[var_a] >> 0xa0), storage_map_u[var_a], 0x02, uint48(storage_map_z[var_a] >> 0x80));
        require(!((store_j >> 0xd0) > arg1), CustomError_38948608());
        return abi.encodePacked(address(storage_map_k[var_a]), uint64(storage_map_z[var_a]), uint64(storage_map_z[var_a] >> 0x40), storage_map_k[var_a] >> 0xd0, uint48(storage_map_k[var_a] >> 0xa0), storage_map_u[var_a], 0x01, uint48(storage_map_z[var_a] >> 0x80));
        require(bytes1(store_l >> 0x40), CustomError_38948608());
        require(!(!address(storage_map_k[var_a])), CustomError_38948608());
        return abi.encodePacked(address(storage_map_k[var_a]), uint64(storage_map_z[var_a]), uint64(storage_map_z[var_a] >> 0x40), storage_map_k[var_a] >> 0xd0, uint48(storage_map_k[var_a] >> 0xa0), storage_map_u[var_a], 0x03, uint48(storage_map_z[var_a] >> 0x80));
        return abi.encodePacked(address(storage_map_k[var_a]), uint64(storage_map_z[var_a]), uint64(storage_map_z[var_a] >> 0x40), storage_map_k[var_a] >> 0xd0, uint48(storage_map_k[var_a] >> 0xa0), storage_map_u[var_a], 0, uint48(storage_map_z[var_a] >> 0x80));
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x2eda6b9d
    /// @custom:signature   Unresolved_2eda6b9d(uint16 arg0) public view returns (bool)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_2eda6b9d(uint16 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 < 0x05), CustomError_38948608());
        require(uint48(store_j >> 0xa0), CustomError_38948608());
        require((uint48(store_j >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xffffffffffff, CustomError_38948608());
        var_a = uint48((store_j >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        return abi.encodePacked(address(store_j), uint48(store_j >> 0xa0), store_j >> 0xd0, uint64(store_l), !(!bytes1(store_l >> 0x40)), uint32(store_l >> 0x48), address(storage_map_k[var_a]));
        return abi.encodePacked(address(store_j), uint48(store_j >> 0xa0), store_j >> 0xd0, uint64(store_l), !(!bytes1(store_l >> 0x40)), uint32(store_l >> 0x48), 0);
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0xfb536de0
    /// @custom:signature   Unresolved_fb536de0(uint16 arg0) public view returns (uint256)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_fb536de0(uint16 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(!(0 == 0x01), CustomError_38948608());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0, CustomError_38948608());
        require(!(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02), CustomError_38948608());
        return store_n;
        return 0;
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        require(!(0x01 == 0x01), CustomError_38948608());
        return 0;
        require(0 > 0x01, CustomError_38948608());
        require(!(0 < 0x02), CustomError_38948608());
        return store_i;
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0xac0eb248
    /// @custom:signature   Unresolved_ac0eb248(uint16 arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint48)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ac0eb248(uint16 arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint48) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (uint16(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(transient[0x5e], CustomError_e1b27939());
        transient[0x5e] = 0x01;
        require(uint16(arg0) == 0x40, CustomError_e1b27939());
        require(!(0 < 0x05), CustomError_e1b27939());
        require(!(address(store_j)), CustomError_e1b27939());
        require(bytes1(store_l >> 0x40), CustomError_e1b27939());
        require(!0 < 0x05);
        require(0 < 0x04);
        uint16 var_d = uint16(arg0);
        (bool success, bytes memory ret0) = address(0x0ff4fadd1db11e26c2827a856d9eaec09aaf5687).Unresolved_d7849844(var_d); // staticcall
        require(!0, CustomError_eaf5444f());
        require(((var_v + 0x0120) > 0xffffffffffffffff) | ((var_v + 0x0120) < var_v), CustomError_eaf5444f());
        uint256 var_v = var_v + 0x0120;
        require(((var_v + 0x40) > 0xffffffffffffffff) | ((var_v + 0x40) < var_v), CustomError_eaf5444f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_v = var_v + 0x40;
        require(!(uint64(storage_map_k[var_a] >> 0x40)), CustomError_eaf5444f());
        require(!(block.number > (uint64(var_w))), CustomError_eaf5444f());
        require(!(0 < 0x05), CustomError_5ce6843c());
        require(0 == ((store_j >> 0xd0) > (uint48(store_j >> 0xa0))), CustomError_5ce6843c());
        require(((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (store_j >> 0xd0), CustomError_5ce6843c());
        var_a = (store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        require(!((!uint64(storage_map_z[var_a])) | (0x62 == ((uint64(storage_map_z[var_a]) * 0x62) / (uint64(storage_map_z[var_a]))))), CustomError_5ce6843c());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0 > ((uint64(storage_map_z[var_a]) * 0x62) / 0x64)), CustomError_5ce6843c());
        require((store_j >> 0xd0) == (uint48(store_j >> 0xa0)), CustomError_5ce6843c());
        require(((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (store_j >> 0xd0), CustomError_5ce6843c());
        require(uint48(store_j >> 0xa0) < ((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), CustomError_5ce6843c());
        require(uint48(store_j >> 0xa0) - (uint48(store_j >> 0xa0)), CustomError_5ce6843c());
        require((uint48(store_j >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (uint48(store_j >> 0xa0)), CustomError_5ce6843c());
        var_a = (uint48(store_j >> 0xa0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        require(!((!uint64(storage_map_z[var_a])) | (0x62 == ((uint64(storage_map_z[var_a]) * 0x62) / (uint64(storage_map_z[var_a]))))), CustomError_5ce6843c());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 > ((uint64(storage_map_z[var_a]) * 0x62) / 0x64), CustomError_5ce6843c());
        require(uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + 0x01), CustomError_532dc3());
        require((uint48(store_j >> 0xa0) + 0x01) < (store_j >> 0xd0), CustomError_532dc3());
        var_a = (uint48(store_j >> 0xa0)) + 0x01;
        require(!(0 > (uint64(storage_map_z[var_a]))), CustomError_532dc3());
        var_a = uint48(store_j >> 0xa0);
        require(uint48(storage_map_z[var_a] >> 0x80) > (uint48(storage_map_z[var_a] >> 0x80) + 0x012c), CustomError_532dc3());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(block.number < (uint48(storage_map_z[var_a] >> 0x80) + 0x012c)), CustomError_532dc3());
        var_a = 0x532dc300000000000000000000000000000000000000000000000000000000;
        require(0 == (uint64(storage_map_z[var_a] >> 0x40) > (uint64(var_v.length))), CustomError_f1978e46());
        require(0 > (uint64(storage_map_z[var_a])), CustomError_f1978e46());
        require(!(!0 | (0x62 == 0)), CustomError_f1978e46());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 < (uint64(storage_map_z[var_a])), CustomError_f1978e46());
        require((storage_map_k[var_a] >> 0xd0) > ((storage_map_k[var_a] >> 0xd0) + 0x19), CustomError_f1978e46());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.number > ((storage_map_k[var_a] >> 0xd0) + 0x19), CustomError_f1978e46());
        var_a = uint48(store_j >> 0xa0);
        storage_map_k[var_a] = (uint96(storage_map_k[var_a])) | (address(arg1));
        storage_map_k[var_a] = (uint208(storage_map_k[var_a])) | (uint48(block.number << 0xa0));
        storage_map_k[var_a] = (uint48(var_w << 0xd0)) | (uint208(storage_map_k[var_a]));
        storage_map_z[var_a] = (uint64(var_v.length << 0x40)) | (0 | (address(storage_map_z[var_a])));
        require(!0x01, CustomError_f1978e46());
        storage_map_z[var_a] = (uint48(block.number << 0x80)) | (uint208(storage_map_z[var_a]));
        storage_map_u[var_a] = 0;
        emit Event_55128f34(uint16(arg0), uint48(store_j >> 0xa0), address(arg1), 0, 0, 0x01);
        transient[0x5e] = 0;
        return uint48(store_j >> 0xa0);
        storage_map_u[var_a] = 0;
        emit Event_55128f34(uint16(arg0), uint48(store_j >> 0xa0), address(arg1), 0, 0, 0x01);
        transient[0x5e] = 0;
        return uint48(store_j >> 0xa0);
        require(!(0 < (uint64(storage_map_z[var_a]))), CustomError_f1978e46());
        var_a = 0xf1978e4600000000000000000000000000000000000000000000000000000000;
        require(!(0 < (uint64(storage_map_z[var_a]))), CustomError_7f5ee2b5());
        require(uint64(var_w) > (uint64(var_w) + 0x19), CustomError_7f5ee2b5());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint48(storage_map_k[var_a] >> 0xa0) > (uint64(var_w) + 0x19), CustomError_7f5ee2b5());
        require((uint48(store_j >> 0xa0) + 0x01) < (store_j >> 0xd0), CustomError_5ce6843c());
        require(uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + ((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)), CustomError_5ce6843c());
        var_a = (uint48(store_j >> 0xa0) + ((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff)) >> 0x01;
        require(!((!uint64(storage_map_z[var_a])) | (0x62 == ((uint64(storage_map_z[var_a]) * 0x62) / (uint64(storage_map_z[var_a]))))), CustomError_5ce6843c());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 == (((uint64(storage_map_z[var_a]) * 0x62) / 0x64) < 0), CustomError_5ce6843c());
        require((uint48(store_j >> 0xa0) + ((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >> 0x01) > ((uint48(store_j >> 0xa0) + ((store_j >> 0xd0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) >> 0x01) + 0x01), CustomError_5ce6843c());
        require((store_j >> 0xd0) > ((store_j >> 0xd0) + 0x01), CustomError_d1544b7c());
        store_j = (uint48(((store_j >> 0xd0) + 0x01) << 0xd0)) | (uint208(store_j));
        var_a = store_j >> 0xd0;
        storage_map_k[var_a] = (uint96(storage_map_k[var_a])) | (address(arg1));
        storage_map_k[var_a] = (uint208(storage_map_k[var_a])) | (uint48(block.number << 0xa0));
        storage_map_k[var_a] = (uint48(var_w << 0xd0)) | (uint208(storage_map_k[var_a]));
        storage_map_z[var_a] = (uint64(var_v.length << 0x40)) | (0 | (address(storage_map_z[var_a])));
        require(!0, CustomError_d1544b7c());
        storage_map_u[var_a] = 0;
        emit Event_55128f34(uint16(arg0), store_j >> 0xd0, address(arg1), 0, 0, 0);
        transient[0x5e] = 0;
        return store_j >> 0xd0;
        storage_map_z[var_a] = (uint48(block.number << 0x80)) | (uint208(storage_map_z[var_a]));
        storage_map_u[var_a] = 0;
        emit Event_55128f34(uint16(arg0), store_j >> 0xd0, address(arg1), 0, 0, 0);
        transient[0x5e] = 0;
        return store_j >> 0xd0;
        require(0x40 > ret0.length);
        require(((var_v + 0x40) > 0xffffffffffffffff) | ((var_v + 0x40) < var_v));
        var_v = var_v + 0x40;
        require(((var_v + 0x40) - var_v) < 0x40);
        require(!var_v.length, CustomError_442dd415());
        require(!(uint48(store_j >> 0xa0)) < (store_j >> 0xd0));
        var_a = uint48(store_j >> 0xa0);
        require(uint48(storage_map_k[var_a] >> 0xa0) > (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.number < (uint48(storage_map_k[var_a] >> 0xa0) + 0x012c));
        require(!0 < 0x05);
        require(!0 == 0x01);
        require(!0 == 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            require(!0 - unresolved_2ab21849);
            unresolved_2ab21849 = 0;
            require(!bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(0 == (!bytes1(store_c >> 0x40)));
            require(bytes1(store_d >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0 - unresolved_2ab21849);
            require(!bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_v + 0x0200) > 0xffffffffffffffff) | ((var_v + 0x0200) < var_v));
            var_v = var_v + 0x0200;
            require(uint64(store_l) > (var_w >> 0xe0));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_v + 0x0200) > 0xffffffffffffffff) | ((var_v + 0x0200) < var_v));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_v = var_v + 0x0200;
            require(uint64(storage_map_m[var_a]) > (var_w >> 0xe0));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(!(((store_n * 0x0de0b6b3a7640000) / store_n) == 0x0de0b6b3a7640000) | !store_n);
            require(0x01 < (var_v.length >> 0x04));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(storage_map_m[var_a]) > (var_bc >> 0xe0));
            require(uint96(var_bc >> 0x80) - (uint96(var_w >> 0x80)) > (uint96(var_bc >> 0x80)));
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))));
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
            require((0 - unresolved_2ab21849) > 0);
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_v + 0x20) > 0xffffffffffffffff) | ((var_v + 0x20) < var_v));
        var_v = var_v + 0x20;
        require(((var_v + 0x20) - var_v) < 0x20);
        require(0 < 0x03, CustomError_6358fa6c());
        require(uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + 0x01), CustomError_6358fa6c());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_j = (uint48(((store_j >> 0xa0) + 0x01) << 0xa0)) | (uint208(store_j));
        store_l = (uint192(store_l)) | (uint64(storage_map_m[var_a]));
        require((uint32(store_l >> 0x48) + 0x01) > 0xffffffff, CustomError_6358fa6c());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_l = (uint224(store_l)) | (uint32(((store_l >> 0x48) + 0x01) << 0x48));
        emit Event_282630ad(0x40, uint48(store_j >> 0xa0), address(storage_map_k[var_a]), uint64(storage_map_m[var_a]), 0, 0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_6358fa6c());
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0x47885781
    /// @custom:signature   commits(bytes32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function commits(bytes32 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(uint64(storage_map_k[var_a]), uint64(storage_map_k[var_a] >> 0x40));
    }
    
    /// @custom:selector    0x8334bf7a
    /// @custom:signature   Unresolved_8334bf7a(uint16 arg0) public view returns (uint64)
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_8334bf7a(uint16 arg0) public view returns (uint64) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(uint16(arg0) == 0x40, CustomError_38948608());
        require(!(0 < 0x05), CustomError_38948608());
        return uint64(store_l);
        require(uint16(arg0) == 0x80, CustomError_38948608());
        require(uint16(arg0) == 0x0100, CustomError_38948608());
        require(uint16(arg0) == 0x0200, CustomError_38948608());
        require(0x0400 == (uint16(arg0)), CustomError_38948608());
    }
    
    /// @custom:selector    0xdf18e047
    /// @custom:signature   owed(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function owed(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_k[var_a];
    }
    
    /// @custom:selector    0xa262f5f8
    /// @custom:signature   claimTo(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claimTo(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(transient[0x5e]);
        transient[0x5e] = 0x01;
        require(!address(arg0));
        require(0 < 0x05);
        require(!0 < 0x05);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        require((0 - unresolved_2ab21849) > 0);
        require(!0 - unresolved_2ab21849);
        unresolved_2ab21849 = 0;
        require(!bytes1(store_c >> 0x40));
        require(bytes1(store_c >> 0x40));
        require(0 == (!bytes1(store_c >> 0x40)));
        require(bytes1(store_d >> 0x40));
        require(bytes1(store_c >> 0x40));
        require(!bytes1(store_d >> 0x40));
        require(0 - unresolved_2ab21849);
        require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
        unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
        require(!bytes1(store_c >> 0x40));
        require(!bytes1(store_d >> 0x40));
        address var_b = address(msg.sender);
        storage_map_o[var_b] = 0;
        require(!0 < 0x02);
        require(storage_map_o[var_b]);
        require(!address(HOOK).code.length);
        address var_e = address(arg0);
        (bool success, bytes memory ret0) = address(HOOK).Unresolved_c4076876(var_e); // call
        emit Claimed(address(msg.sender), address(arg0), storage_map_o[var_b]);
        transient[0x5e] = 0;
        return storage_map_o[var_b];
        if (((var_g + 0) > 0xffffffffffffffff) | ((var_g + 0) < var_g)) {
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            uint256 var_g = var_g + 0;
            emit Claimed(address(msg.sender), address(arg0), storage_map_o[var_b]);
            transient[0x5e] = 0;
            return storage_map_o[var_b];
            emit Claimed(address(msg.sender), address(arg0), storage_map_o[var_b]);
            transient[0x5e] = 0;
            return storage_map_o[var_b];
            require(((var_g + 0) > 0xffffffffffffffff) | ((var_g + 0) < var_g));
            require(!0 < 0x02);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!((storage_map_o[var_b] * store_p) / storage_map_o[var_b] == store_p) | !storage_map_o[var_b]);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require((!(storage_map_o[var_b] * store_p) < 0) & ((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) < (storage_map_q[var_b])) | (((storage_map_o[var_b] * store_p) < 0) & (!((storage_map_o[var_b] * store_p) + (storage_map_q[var_b])) < (storage_map_q[var_b]))));
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]) < ((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) & (0 > (storage_map_r[var_b])) | (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]) > ((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) & (!0 > (storage_map_r[var_b]))));
            var_b = address(msg.sender);
            require(((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]) > 0);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_r[var_b] = (storage_map_r[var_b]) + (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]));
            require(storage_map_r[var_b] > (storage_map_r[var_b] + (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]))));
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require((store_s - (((storage_map_o[var_b] * store_p) + (storage_map_q[var_b]) / 0xc097ce7bc90715b34b9f1000000000) - (storage_map_r[var_b]))) > store_s);
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(!0 < 0x05);
        require(0 < 0x04);
        require(!(uint48(store_j >> 0xa0)) < (store_j >> 0xd0));
        var_b = uint48(store_j >> 0xa0);
        require(uint48(storage_map_o[var_b] >> 0xa0) > (uint48(storage_map_o[var_b] >> 0xa0) + 0x012c));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.number < (uint48(storage_map_o[var_b] >> 0xa0) + 0x012c));
        require(!0 < 0x05);
        require(!0 == 0x01);
        require(!0 == 0x01);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        if ((0 - unresolved_2ab21849) > 0) {
            require(!0 - unresolved_2ab21849);
            unresolved_2ab21849 = 0;
            require(!bytes1(store_c >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(0 == (!bytes1(store_c >> 0x40)));
            require(bytes1(store_d >> 0x40));
            require(bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0 - unresolved_2ab21849);
            require(unresolved_3da485da > (unresolved_3da485da + (0 - unresolved_2ab21849)));
            unresolved_3da485da = unresolved_3da485da + (0 - unresolved_2ab21849);
            require(!bytes1(store_c >> 0x40));
            require(!bytes1(store_d >> 0x40));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_g + 0x0200) > 0xffffffffffffffff) | ((var_g + 0x0200) < var_g));
            var_g = var_g + 0x0200;
            require(uint64(store_l) > (var_w >> 0xe0));
            require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(((var_g + 0x0200) > 0xffffffffffffffff) | ((var_g + 0x0200) < var_g));
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_g = var_g + 0x0200;
            require(uint64(storage_map_t[var_b]) > (var_w >> 0xe0));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(0x0de0b6b3a7640000 > 0x0de0b6b3a7640000);
            require(!(((store_n * 0x0de0b6b3a7640000) / store_n) == 0x0de0b6b3a7640000) | !store_n);
            require(0x01 < (var_g.length >> 0x04));
            require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff < 0x02);
            var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(uint64(storage_map_t[var_b]) > (var_an >> 0xe0));
            require(uint96(var_an >> 0x80) - (uint96(var_w >> 0x80)) > (uint96(var_an >> 0x80)));
            require(!0);
            require(!store_f);
            require(0x0de0b6b3a7640000);
            require(store_f > (store_f + 0x0de0b6b3a7640000));
            require(!store_f + 0x0de0b6b3a7640000);
            require(store_g > (store_g + (0 / (store_f + 0x0de0b6b3a7640000))));
            require(!0);
            require(!store_h);
            require(0x0de0b6b3a7640000);
            require(store_h > (store_h + 0x0de0b6b3a7640000));
            require(!store_h + 0x0de0b6b3a7640000);
            require(store_i > (store_i + (0 / (store_h + 0x0de0b6b3a7640000))));
            require(0 == (0x4563918244f40000 > unresolved_3da485da));
            require((0 - unresolved_2ab21849) > 0);
        }
        require((0x4563918244f40000 - unresolved_3da485da) > 0x4563918244f40000);
        require(!(!0 - unresolved_2ab21849) | (0x251c == (((0 - unresolved_2ab21849) * 0x251c) / (0 - unresolved_2ab21849))));
        require(0x1388 - (((0 - unresolved_2ab21849) * 0x1388) / (0 - unresolved_2ab21849)));
        require(0x1194 - (((0 - unresolved_2ab21849) * 0x1194) / (0 - unresolved_2ab21849)));
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(!0 < 0x03);
        (bool success, bytes memory ret0) = address(HOOK).potCum(); // staticcall
        require(uint48(store_j >> 0xa0) > (uint48(store_j >> 0xa0) + 0x01), CustomError_d92e233d());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_j = (uint48(((store_j >> 0xa0) + 0x01) << 0xa0)) | (uint208(store_j));
        store_l = (uint192(store_l)) | (uint64(storage_map_t[var_b]));
        require((uint32(store_l >> 0x48) + 0x01) > 0xffffffff, CustomError_d92e233d());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_l = (uint224(store_l)) | (uint32(((store_l >> 0x48) + 0x01) << 0x48));
        emit Event_282630ad(0x40, uint48(store_j >> 0xa0), address(storage_map_o[var_b]), uint64(storage_map_t[var_b]), 0, 0);
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_d92e233d());
    }
    
    /// @custom:selector    0x765f1942
    /// @custom:signature   pin(uint64 arg0) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function pin(uint64 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint64(arg0)));
        require(msg.sender - (address(HOOK)), CustomError_c72cfc38());
        require(uint64(HOOK >> 0xa0), CustomError_2877f77b());
        require(block.timestamp < 0x64e62127, CustomError_3465522a());
        require(!(uint64(arg0) > 0), CustomError_3465522a());
        HOOK = (uint64(arg0 << 0xa0)) | (uint192(HOOK));
        emit Event_babd2d7c(uint64(arg0));
        require((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) > block.timestamp);
        require(((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) > (((block.timestamp + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff9b19ded9) / 0x03) + 0x01));
    }
    
    /// @custom:selector    0x81bac14f
    /// @custom:signature   bind(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function bind(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - 0x0158cae56eedd0d78663c8e4639f3c4f7ce5d58a, CustomError_682a9065());
        require(address(HOOK), CustomError_682a9065());
        (bool success, bytes memory ret0) = address(arg0).BOOK(); // staticcall
        require(0 - address(this), CustomError_de2bc244());
        (bool success, bytes memory ret0) = address(arg0).OWNER(); // staticcall
        require(0xfffffffffffffffffffffffffea7351a91122f28799c371b9c60c3b0831a2a76);
        (bool success, bytes memory ret0) = address(arg0).POOL_MANAGER(); // staticcall
        require(0xfffffffffffffffffffffffffffffffffffbbbb3a238a34ca7c7f2d1c21f7570, CustomError_8d0e9174());
        HOOK = (address(arg0)) | (uint96(HOOK));
        emit Bound(address(arg0));
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(var_c.length - (address(var_c.length)));
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
}