// heimdall 0.9.2 decompile of 0x4f9432f0ad3f450d4bf086adfb16b43133ac2531, runtime code at block 26,590,000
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
    uint256 public constant unresolved_21783acf = 200;
    uint256 public constant PAY_DELAY = 3600;
    uint256 public constant totals = 747688663816192459919486093176489617494251162559;
    uint256 public constant unresolved_6e9fc328 = 2000;
    uint256 public constant unresolved_ff600a56 = 600000;
    uint256 public constant MAX_FEE_BPS = 500;
    uint256 public constant VAULT_BPS = 2000;
    uint256 public constant payTo = 1459993104545912358689902347121531632531635824766;
    uint256 public constant unresolved_ced6a088 = 590;
    uint256 public constant unresolved_2941847e = 7200;
    uint256 public constant unresolved_0ed7ee58 = 1;
    uint256 public constant unresolved_cc97051a = 50;
    uint256 public constant unresolved_65f05d69 = 256;
    uint256 public constant token = 653498425337927906209010575673194720347156071987;
    uint256 public constant unresolved_5b668ff0 = 1000;
    uint256 public constant setup = 119670771168245253319333387033877753060164856714;
    uint256 public constant unresolved_eca4b0b2 = 1000;
    uint256 public constant unresolved_4e5ebe65 = 500;
    uint256 public constant unresolved_5fbb2937 = 2;
    uint256 public constant CHECK_BPS = 1500;
    uint256 public constant GENESIS = 1796637600;
    uint256 public constant unresolved_13b5029a = 600000;
    uint256 public constant KIND_WORKER = 0;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_am;
    bytes32 unresolved_c4edcca3b;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_w;
    mapping(bytes32 => bytes32) storage_map_aj;
    bytes32 unresolved_c4edcca3a;
    uint256 public creditCount;
    bytes32 unresolved_c4edcca3d;
    bytes32 unresolved_c4edcca3e;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ak;
    bytes public unresolved_eb9c5d02;
    uint256 public vaultBalance;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_r;
    mapping(bytes32 => bytes32) storage_map_v;
    bytes32 unresolved_c4edcca3c;
    bytes32 unresolved_c4edcca3f;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    bytes32 store_c;
    address public payBook;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_g;
    bytes32 store_k;
    bool public unresolved_c4edcca3;
    address public runs;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public unresolved_f9db9195;
    bytes32 unresolved_c4edcca3g;
    mapping(bytes32 => bytes32) storage_map_o;
    address public unresolved_f957fb66;
    mapping(bytes32 => bytes32) storage_map_ai;
    
    event Event_8587bd0a();
    event Wired(address, address, address);
    event RelayerPaid(address, address, uint256);
    event Event_816e9a3d();
    event Event_ddfe09a3();
    
    /// @custom:selector    0xcc3c0f06
    /// @custom:signature   claimed(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claimed(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0x76e67725
    /// @custom:signature   paidOf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function paidOf(address arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x15646762
    /// @custom:signature   Unresolved_15646762(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_15646762(uint256 arg0, address arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        require(((var_a + 0x60) < var_a) | ((var_a + 0x60) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x3d71a4eb
    /// @custom:signature   Unresolved_3d71a4eb(bool arg0) public payable returns (uint64)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_3d71a4eb(bool arg0) public payable returns (uint64) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!(bytes1(arg0)) < 0x0100);
        require(uint56(store_c >> 0x08) - arg0);
        bool var_a = arg0;
        require(!uint64(storage_map_d[var_a] >> 0x80));
        require(!address(runs));
        var_d = 0xf305b63b00000000000000000000000000000000000000000000000000000000;
        bool var_e = arg0;
        var_f = 0x24;
        require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_e); // staticcall
        require(!ret0.length);
        require(((0x60 + var_h) - 0x60) < 0x40);
        require(var_f - var_f);
        require(!var_f);
        require(0xffffffffffffffff > 0x010000000000000e0f);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_d[var_a] >> 0x80)) > 0x010000000000000e0f);
        return uint64(storage_map_d[var_a] >> 0x80);
        return 0x010000000000000e0f;
        require((var_d - 0x0960) > var_d);
        require(ret0.length > 0xffffffffffffffff);
        require(arg0 > (arg0 + 0x01));
        require(!(!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01))));
        require(0x6b1683a0 > (0x6b1683a0 + ((arg0 + 0x01) * 0x0e10)));
        return 0;
    }
    
    /// @custom:selector    0x3c1bda09
    /// @custom:signature   vaultCap() public payable returns (uint256)
    function vaultCap() public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).totalSupply(); // staticcall
        require(0 | (0x01f4 == 0));
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) < var_d) | ((var_d + 0x20) > 0xffffffffffffffff));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        if (var_d.length | (0x01f4 == ((var_d.length * 0x01f4) / var_d.length))) {
            return (var_d.length * 0x01f4) / 0x2710;
        }
    }
    
    /// @custom:selector    0x0dd1ee42
    /// @custom:signature   Unresolved_0dd1ee42(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0dd1ee42(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x9e94f10c
    /// @custom:signature   Unresolved_9e94f10c(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9e94f10c(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(runs));
        var_a = 0x47760f2200000000000000000000000000000000000000000000000000000000;
        uint256 var_b = arg0;
        var_c = 0x24;
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_47760f22(var_b); // staticcall
        require(!ret0.length);
        require(((0x60 + var_g) - 0x60) < 0x40, "ValueStore: run not over");
        require(var_c - var_c, "ValueStore: run not over");
        require(!var_c, "ValueStore: run not over");
        require((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_a);
        require(((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) > (var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        uint256 var_i = ((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) / 0x0e10;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_i); // staticcall
        if (!(0 == 0x05dc) | !0) {
            return 0;
            require(!(0 == 0x05dc) | !0);
        }
        require(ret0.length > 0xffffffffffffffff);
        uint256 var_l = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_l, var_b); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xc6b61e4c
    /// @custom:signature   epochs(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function epochs(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(storage_map_b[var_a], uint64(storage_map_d[var_a]), uint64(storage_map_d[var_a] >> 0x40));
    }
    
    /// @custom:selector    0x91dfe428
    /// @custom:signature   Unresolved_91dfe428(bool arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_91dfe428(bool arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, "ValueStore: not pay book");
        require(!(msg.sender == (address(payBook))), "ValueStore: not pay book");
        require(!(bytes1(arg0)) < 0x0100);
        require(uint56(store_c >> 0x08) - arg0);
        bool var_e = arg0;
        require(uint64(storage_map_g[var_e] >> 0x80));
        require(!(storage_map_h[var_e]) >> 0x80);
        require(!(storage_map_h[var_e]) >> 0x80);
        require(!(storage_map_h[var_e]) >> 0x80);
        require(storage_map_h[var_e] >> 0x80);
        require(unresolved_f9db9195 > (unresolved_f9db9195 + arg1));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        unresolved_f9db9195 = unresolved_f9db9195 + arg1;
        return ;
        require(address(arg1) + (storage_map_j[var_e] >> 0x80) > 0xffffffffffffffffffffffffffffffff);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_j[var_e] = (address(arg1 + (storage_map_j[var_e] >> 0x80) << 0x80)) | (address(storage_map_j[var_e]));
        return ;
        require(!(bytes1(arg0)) < 0x0100);
        require(uint56(store_c >> 0x08) - arg0);
        var_e = arg0;
        require(!uint64(storage_map_g[var_e] >> 0x80));
        require(!address(runs));
        var_h = 0xf305b63b00000000000000000000000000000000000000000000000000000000;
        bool var_c = arg0;
        var_a = 0x24;
        require(((var_i + 0x60) < var_i) | ((var_i + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_c); // staticcall
        require(!ret0.length);
        if (((0x60 + var_j) - 0x60) < 0x40) {
            require(((0x60 + var_j) - 0x60) < 0x40);
            require(var_a - var_a);
            require(!var_a);
            var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(0xffffffffffffffff > 0x010000000000000e0f);
            require(!(uint64(storage_map_g[var_e] >> 0x80)) > 0x010000000000000e0f);
        }
        require((var_h - 0x0960) > var_h);
        if (ret0.length > 0xffffffffffffffff) {
            if (arg0 > (arg0 + 0x01)) {
                if (!(!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01)))) {
                    require(ret0.length > 0xffffffffffffffff);
                    require(arg0 > (arg0 + 0x01));
                    require(!(!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01))));
                }
            }
            require(0x6b1683a0 > (0x6b1683a0 + ((arg0 + 0x01) * 0x0e10)));
        }
    }
    
    /// @custom:selector    0xa0288c67
    /// @custom:signature   Unresolved_a0288c67(uint256 arg0, uint256 arg1, uint256 arg2, uint64 arg3, uint256 arg4, uint256 arg5) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_a0288c67(uint256 arg0, uint256 arg1, uint256 arg2, uint64 arg3, uint256 arg4, uint256 arg5) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg1 > 0xffffffffffffffff);
        require(arg1  > 0xffffffffffffffff);
        require(arg0 - (uint64(arg0)));
        require(uint64(arg0));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0 - (uint64(arg0)));
        uint256 var_a = uint64(arg0);
        require(uint64(storage_map_d[var_a] >> 0x40));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require((arg0 + 0x60) - (uint64(arg0 + 0x60)));
        require(((var_h + 0xa0) < var_h) | ((var_h + 0xa0) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg0 + (arg0 + 0xa0) > 0xffffffffffffffff);
        require((arg0 + 0x80) < (uint64(storage_map_d[var_a])));
        require(0x01 < (uint64(storage_map_d[var_a])));
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!(arg0 + (arg0 + 0xa0)) == 0);
        require(0);
        var_a = address(arg0 + 0x20);
        require(uint64(storage_map_d[var_a] >> 0x40) > (storage_map_b[var_a] >> 0xc0));
        return abi.encodePacked(address(arg0 + 0x20), 0x01);
        require(!arg1 );
        require(!arg1 );
        require(address(arg0 + 0x20));
        require(address(arg0 + 0x20));
        return abi.encodePacked(address(arg0 + 0x20), 0);
        return abi.encodePacked(address(arg0 + 0x20), 0);
        if (0 < (arg0 + (arg0 + 0xa0))) {
            require(0 < (arg0 + (arg0 + 0xa0)));
            require(0 == (!bytes1((arg0 + 0x80) >> 0)));
            require(!0 < (arg0 + (arg0 + 0xa0)));
            require(!0 < (arg0 + (arg0 + 0xa0)));
        }
        require(!arg1 );
        require(!arg1 );
        return abi.encodePacked(0, 0);
    }
    
    /// @custom:selector    0xb9a994e4
    /// @custom:signature   Unresolved_b9a994e4(uint64 arg0, uint256 arg1, address arg2, uint64 arg3, uint64 arg4, uint64 arg5, address arg6, uint256 arg7) public view returns (bool)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_b9a994e4(uint64 arg0, uint256 arg1, address arg2, uint64 arg3, uint64 arg4, uint64 arg5, address arg6, uint256 arg7) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0100);
        require(0xe0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg7 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg7)) < 0x60);
        require(arg0 - (uint64(arg0)));
        require(!(bytes1(uint64(arg0))) < 0x0100);
        require(uint56(store_k >> 0x08) - (uint64(arg0)));
        uint64 var_a = uint64(arg0);
        require(uint64(storage_map_d[var_a] >> 0x80));
        require(arg7 + (arg7 + 0x20) > 0xffffffffffffffff);
        require(!(bytes1(storage_map_d[var_a])) == (arg7 + (arg7 + 0x20)));
        return 0;
        require(arg0 - (uint64(arg0)));
        require(arg1 - (bytes1(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (uint64(arg3)));
        require(arg4 - (uint64(arg4)));
        require(arg5 - (uint64(arg5)));
        require(arg6 - (address(arg6)));
        var_a = var_a;
        require(((var_m + 0x0120) < var_m) | ((var_m + 0x0120) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!uint64(storage_map_d[var_a] >> 0x80));
        return 0;
    }
    
    /// @custom:selector    0xb98ef011
    /// @custom:signature   Unresolved_b98ef011(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_b98ef011(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(!bytes1(unresolved_c4edcca3 >> 0xa0));
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e).Unresolved_ab98c4c0(var_b); // call
        require(0 < (arg2));
        require(!0 < (arg2));
        require(((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x40) - (address((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x40)));
        require(address((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x40) - (address(arg0)), "ValueStore: not the account's line");
        require(arg1 - (uint64(arg1)));
        require(!uint64(arg1));
        require(arg1 - (uint64(arg1)));
        uint256 var_h = uint64(arg1);
        require(uint64(storage_map_l[var_h] >> 0x40));
        require((arg1 + 0x20) - (address(arg1 + 0x20)));
        require((arg1 + 0x60) - (uint64(arg1 + 0x60)));
        require(((var_o + 0xa0) < var_o) | ((var_o + 0xa0) > 0xffffffffffffffff));
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_o = var_o + 0xa0;
        require(arg1 + (arg1 + 0xa0) > 0xffffffffffffffff);
        require((arg1 + 0x80) < (uint64(storage_map_l[var_h])));
        require(0x01 < (uint64(storage_map_l[var_h])));
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!(arg1 + (arg1 + 0xa0)) == 0);
        require(0);
        require(!0);
        require(((var_o + 0x40) > 0xffffffffffffffff) | ((var_o + 0x40) < var_o));
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_l[var_h] >> 0x40)) > (storage_map_m[var_h] >> 0xc0));
        require(0 > 0);
        require(0);
        address var_s = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_a9059cbb(var_s); // call
        emit RelayerPaid(address(arg0), msg.sender, 0);
        require(0 > 0);
        require(0 > 0);
        var_s = 0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_a9059cbb(var_s); // call
        return ;
        if (0x20 > ret0.length) {
        }
        return ;
        if (0x20 > ret0.length) {
        }
        if (0 < (arg1 + (arg1 + 0xa0))) {
            require(0 < (arg1 + (arg1 + 0xa0)));
            require(0 == (!bytes1((arg1 + 0x80) >> 0)));
            require(!0 < (arg1 + (arg1 + 0xa0)));
            require(!0 < (arg1 + (arg1 + 0xa0)));
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x73a77dee
    /// @custom:signature   Unresolved_73a77dee(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_73a77dee(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: not pay book");
        require(!(msg.sender == (address(payBook))), "ValueStore: not pay book");
        require(!address(arg1));
        uint256 var_e = arg0;
        require(storage_map_o[var_e] > (storage_map_o[var_e] + arg2));
        require(!address(runs));
        var_h = 0x47760f2200000000000000000000000000000000000000000000000000000000;
        uint256 var_c = arg0;
        var_a = 0x24;
        require(((var_i + 0x60) < var_i) | ((var_i + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_47760f22(var_c); // staticcall
        require(!ret0.length);
        require(((0x60 + var_j) - 0x60) < 0x40, "ValueStore: run not over");
        require(var_a - var_a, "ValueStore: run not over");
        require(!var_a, "ValueStore: run not over");
        require((var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_h);
        require(((var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) > (var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        uint256 var_l = ((var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) / 0x0e10;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_l); // staticcall
        require(!((0 == 0x05dc) | !0), "ValueStore: fight costs above half the check money");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((storage_map_o[var_e] + arg2) > 0, "ValueStore: fight costs above half the check money");
        if (0x20 > ret0.length) {
        }
        require(ret0.length > 0xffffffffffffffff);
        uint256 var_b = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_b, var_c); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x60642a1b
    /// @custom:signature   Unresolved_60642a1b(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_60642a1b(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(runs));
        var_a = 0xf305b63b00000000000000000000000000000000000000000000000000000000;
        uint256 var_b = arg0;
        var_c = 0x24;
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_b); // staticcall
        require(!ret0.length);
        require(((0x60 + var_g) - 0x60) < 0x40);
        require(var_c - var_c);
        require(!var_c);
        return 0xffffffffffffffff;
        require((var_a - 0x0960) > var_a);
        return var_a - 0x0960;
        require(ret0.length > 0xffffffffffffffff);
        require(arg0 > (arg0 + 0x01));
        require(!(!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01))));
        require(0x6b1683a0 > (0x6b1683a0 + ((arg0 + 0x01) * 0x0e10)));
        return 0x6b1683a0 + ((arg0 + 0x01) * 0x0e10);
    }
    
    /// @custom:selector    0xec0faa9f
    /// @custom:signature   Unresolved_ec0faa9f(bool arg0) public payable returns (bytes memory)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_ec0faa9f(bool arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!(bytes1(arg0)) < 0x0100);
        require(uint56(store_c >> 0x08) - arg0);
        require(!(bytes1(arg0)) < 0x0100);
        require(uint56(store_c >> 0x08) - arg0);
        var_a = arg0;
        require(!uint64(storage_map_d[var_a] >> 0x80));
        require(!address(runs));
        var_d = 0xf305b63b00000000000000000000000000000000000000000000000000000000;
        bool var_e = arg0;
        var_f = 0x24;
        require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_e); // staticcall
        require(!ret0.length);
        require(((0x60 + var_h) - 0x60) < 0x40);
        require(var_f - var_f);
        require(!var_f);
        require(0xffffffffffffffff > 0x010000000000000e0f);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_d[var_a] >> 0x80)) > 0x010000000000000e0f);
        return abi.encodePacked(storage_map_d[var_a] >> 0xc0, storage_map_b[var_a], bytes1(storage_map_d[var_a]), uint64(storage_map_d[var_a] >> 0x80));
        return abi.encodePacked(storage_map_d[var_a] >> 0xc0, storage_map_b[var_a], bytes1(storage_map_d[var_a]), 0x010000000000000e0f);
        require((var_d - 0x0960) > var_d);
        if (ret0.length > 0xffffffffffffffff) {
            require(ret0.length > 0xffffffffffffffff);
            require(arg0 > (arg0 + 0x01));
            require(!(!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01))));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            return abi.encodePacked(storage_map_d[var_a] >> 0xc0, storage_map_b[var_a], bytes1(storage_map_d[var_a]), 0);
            require(0x6b1683a0 > (0x6b1683a0 + ((arg0 + 0x01) * 0x0e10)));
            require(!(bytes1(arg0)) < 0x0100);
        }
    }
    
    /// @custom:selector    0x89a69b0b
    /// @custom:signature   Unresolved_89a69b0b(bool arg0, bool arg1, address arg2) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_89a69b0b(bool arg0, bool arg1, address arg2) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (bytes1(arg1)));
        require(arg2 - (address(arg2)));
        require(((var_e + 0x80) < var_e) | ((var_e + 0x80) > 0xffffffffffffffff));
        var_f = keccak256(var_h);
        require(bytes1(storage_map_p[var_f]));
        return 0x01;
        require(!(bytes1(arg0)) < 0x0100);
        require(uint56(store_c >> 0x08) - arg0);
        require(!(bytes1(arg1)) == 0x02);
        require(!(bytes1(arg1)) == 0x02);
        return !(bytes1(arg1) == 0x02);
        var_f = address(arg2);
        return !(!(storage_map_p[var_f] >> 0xc0) > (storage_map_q[var_f] >> 0xc0));
        require(uint64(storage_map_q[var_f] >> 0x80));
        var_f = address(arg2);
        return !(!(storage_map_p[var_f] >> 0xc0) > (storage_map_q[var_f] >> 0xc0));
        return !(!uint64(storage_map_q[var_f] >> 0x80));
        require(!(bytes1(arg1)) == 0x02);
        require(!(bytes1(arg1)) == 0x02);
        return !(bytes1(arg1) == 0x02);
        var_f = address(arg2);
        return !(!(storage_map_p[var_f] >> 0xc0) > (store_r >> 0xc0));
    }
    
    /// @custom:selector    0xa9a9f65c
    /// @custom:signature   Unresolved_a9a9f65c(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a9a9f65c(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(runs));
        var_a = 0xf305b63b00000000000000000000000000000000000000000000000000000000;
        uint256 var_b = arg0;
        var_c = 0x24;
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_b); // staticcall
        require(!ret0.length);
        require(((0x60 + var_g) - 0x60) < 0x40);
        require(var_c - var_c);
        require(!var_c);
        require(0xffffffffffffffff > 0x010000000000000e0f);
        require(0x010000000000000e0f > 0x010000000000002a2f);
        return 0x010000000000002a2f;
        require((var_a - 0x0960) > var_a);
        require(ret0.length > 0xffffffffffffffff);
        require(arg0 > (arg0 + 0x01));
        require(!(!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01))));
        require(0x6b1683a0 > (0x6b1683a0 + ((arg0 + 0x01) * 0x0e10)));
    }
    
    /// @custom:selector    0x1a4b6b48
    /// @custom:signature   wire(address arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function wire(address arg0, address arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(!(0x14f63914aac39eefc8184ecc62a2431cdc676b8a == msg.sender), "ValueStore: setup ended");
        require(!(!bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: setup ended");
        require(address(payBook), "ValueStore: already wired");
        require(!(!address(arg0)), "ValueStore: zero address");
        require(!(!address(arg1)), "ValueStore: zero address");
        require(!(address(arg2)), "ValueStore: zero address");
        payBook = (address(arg0)) | (uint96(payBook));
        unresolved_f957fb66 = (address(arg1)) | (uint96(unresolved_f957fb66));
        unresolved_c4edcca3 = (address(arg2)) | (uint96(unresolved_c4edcca3));
        emit Wired(address(arg0), address(arg1), address(arg2));
    }
    
    /// @custom:selector    0x9da29fdd
    /// @custom:signature   Unresolved_9da29fdd(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9da29fdd(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(runs));
        var_a = 0x47760f2200000000000000000000000000000000000000000000000000000000;
        uint256 var_b = arg0;
        var_c = 0x24;
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_47760f22(var_b); // staticcall
        require(!ret0.length);
        require(((0x60 + var_g) - 0x60) < 0x40, "ValueStore: run not over");
        require(var_c - var_c, "ValueStore: run not over");
        require(!var_c, "ValueStore: run not over");
        require((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_a);
        require(((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) > (var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        uint256 var_i = ((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) / 0x0e10;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_i); // staticcall
        if (0 | (0x32 == 0)) {
            return 0;
            require(0 | (0x32 == 0));
        }
        require(ret0.length > 0xffffffffffffffff);
        uint256 var_l = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_l, var_b); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x0a9ce744
    /// @custom:signature   Unresolved_0a9ce744(bool arg0) public view returns (bytes memory)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_0a9ce744(bool arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0x01a0) > 0xffffffffffffffff) | ((var_a + 0x01a0) < var_a));
        uint256 var_a = var_a + 0x01a0;
        require(!(bytes1(arg0)) < 0x0100);
        require(uint56(store_c >> 0x08) - arg0);
        require(((var_a + 0x01a0) > 0xffffffffffffffff) | ((var_a + 0x01a0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x01a0;
        return abi.encodePacked(storage_map_u[var_b], uint64(var_ag), uint64(var_ai), uint64(var_ak), uint64(var_am), address(var_ao), address(var_aq), address(var_as), address(var_au), address(var_aw), address(var_ay), address(var_ba), address(var_bc));
        require(((var_a + 0x01a0) > 0xffffffffffffffff) | ((var_a + 0x01a0) < var_a));
        return abi.encodePacked(unresolved_c4edcca3a, uint64(var_ag), uint64(var_ai), uint64(var_ak), uint64(var_am), address(var_ao), address(var_aq), address(var_as), address(var_au), address(var_aw), address(var_ay), address(var_ba), address(var_bc));
    }
    
    /// @custom:selector    0xc8fbee9f
    /// @custom:signature   Unresolved_c8fbee9f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c8fbee9f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 - (address(arg5)));
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: not the next totals");
        require(msg.sender - 0x82f784ed39789f70fe9d41ede8691dae87884bbf, "ValueStore: not the next totals");
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a), "ValueStore: not the next totals");
        uint256 var_a = var_a + 0x60;
        require(uint64(unresolved_eb9c5d02 >> 0x40) > (uint64(unresolved_eb9c5d02 >> 0x40) + 0x01), "ValueStore: not the next totals");
        require(arg0 == (uint64(unresolved_eb9c5d02 >> 0x40) + 0x01), "ValueStore: not the next totals");
        require(!(arg3 == (uint64(var_a.length))), "ValueStore: not the next totals");
        require(0 < (arg4));
        require(!0 < (arg4));
        require((0 + (arg4 + 0x20)) - (uint64(0 + (arg4 + 0x20))));
        require(!(bytes1(uint64(0 + (arg4 + 0x20))) < 0x0100), "ValueStore: not the next credited run");
        require(uint56(unresolved_c4edcca3g >> 0x08) - (uint64(0 + (arg4 + 0x20))), "ValueStore: not the next credited run");
        uint256 var_b = uint64(0 + (arg4 + 0x20));
        require(!(!uint64(storage_map_v[var_b] >> 0x80)), "ValueStore: not the next credited run");
        require(arg3 > (arg3 + 0), "ValueStore: not the next credited run");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((storage_map_v[var_b] >> 0xc0) == (arg3 + 0)), "ValueStore: not the next credited run");
        require(!((storage_map_w[var_b] >> 0x80) * (address(storage_map_y[var_b])) / (storage_map_w[var_b] >> 0x80) == (address(storage_map_y[var_b])) | (!(storage_map_w[var_b]) >> 0x80)), "ValueStore: not the next credited run");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((storage_map_x[var_b] >> 0x80) > ((storage_map_x[var_b] >> 0x80) + ((storage_map_w[var_b] >> 0x80) * (address(storage_map_y[var_b])) / 0x0927c0)), "ValueStore: not the next credited run");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_v[var_b] >> 0x80)), "ValueStore: not the next credited run");
        require(!(arg0 == (uint64(unresolved_eb9c5d02 >> 0x40) + 0x01)), "ValueStore: not the next totals");
    }
    
    /// @custom:selector    0xd2e6b280
    /// @custom:signature   Unresolved_d2e6b280(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_d2e6b280(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100, "ValueStore: not pay book");
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0xe0, "ValueStore: not pay book");
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: not pay book");
        require(!(msg.sender == (address(payBook))), "ValueStore: not pay book");
        require(arg4 > (arg4 + arg5), "ValueStore: bad shape");
        require(!(arg4 + arg5), "ValueStore: bad shape");
        require(arg3, "ValueStore: bad shape");
        require(!(arg3 > 0xffffffffffffffff), "ValueStore: bad shape");
        require(!(!arg3 > 0xffffffffffffffff), "ValueStore: bad shape");
        require(!((0x0927c0 == ((arg3 * 0x0927c0) / arg3)) | !arg3), "ValueStore: more than one wage a package");
        require(arg4 > (arg3 * 0x0927c0), "ValueStore: more than one wage a package");
        require(!(0xffffffffffffffffffff < arg6), "ValueStore: too many points");
        require(!(!0xffffffffffffffffffff < arg6), "ValueStore: too many points");
        require(!(bytes1(arg0) < 0x0100), "ValueStore: hour credited");
        require(uint56(store_c >> 0x08) - arg0, "ValueStore: hour credited");
        bool var_e = arg0;
        require(uint64(storage_map_g[var_e] >> 0x80), "ValueStore: hour credited");
        require(!(bytes1(arg0)) < 0x0100);
        require(!uint64(store_c >> 0x80));
        require(!(uint64(unresolved_eb9c5d02)) > (store_r >> 0xc0));
        require(((var_i + 0xc0) < var_i) | ((var_i + 0xc0) > 0xffffffffffffffff));
        uint256 var_i = var_i + 0xc0;
        require(0 < 0x06);
        require(0 < 0x06);
        require(((var_i + (uint248((((var_i + 0x20) + 0xc0) - var_i) + 0x1f))) < var_i) | ((var_i + (uint248((((var_i + 0x20) + 0xc0) - var_i) + 0x1f))) > 0xffffffffffffffff));
        require(!address(runs));
        bool var_b = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_b); // staticcall
        require(!(0 == 0x05dc) | !0);
        require(!address(runs));
        var_l = 0x47760f2200000000000000000000000000000000000000000000000000000000;
        bool var_c = arg0;
        var_a = 0x24;
        require(((var_i + 0x60) < var_i) | ((var_i + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_47760f22(var_c); // staticcall
        require(!ret0.length);
        require(((0x60 + var_m) - 0x60) < 0x40, "ValueStore: run not over");
        require(var_a - var_a, "ValueStore: run not over");
        require(!var_a, "ValueStore: run not over");
        require((var_l + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_l);
        require(((var_l + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) > (var_l + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        uint256 var_g = ((var_l + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) / 0x0e10;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_g); // staticcall
        require(!(((arg7 * 0) / arg7) == 0) | !arg7);
        require(!address(runs));
        var_g = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_g); // staticcall
        if (!0) {
            if (0x20 > ret0.length) {
            }
            require(!0);
        }
        require(ret0.length > 0xffffffffffffffff);
        var_b = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_b, var_c); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        require(arg3, "ValueStore: bad shape");
        require(!arg3, "ValueStore: bad shape");
    }
    
    /// @custom:selector    0x955ea367
    /// @custom:signature   Unresolved_955ea367(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_955ea367(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(!bytes1(unresolved_c4edcca3 >> 0xa0));
        require(!arg2);
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e).Unresolved_ab98c4c0(var_b); // call
        require(arg2);
        require(block.timestamp > arg3);
        require(arg1 > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_h) | ((var_h + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_h = var_h + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_h) | ((var_h + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_h = var_h + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(arg1 > 0xffffffffffffffff);
        require(0 < (arg1));
        require(!0 < (arg1));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) - (uint64((arg1 + 0x20) + ((arg1 + 0x20) + 0))));
        require(0 < (arg1), "ValueStore: fee above pay");
        require(0 < arg2, "ValueStore: fee above pay");
        require(!(!arg2 | (0x2710 == ((arg2 * 0x2710) / arg2))), "ValueStore: fee above 5% of the pay");
        require(!(!0 | (0x01f4 == 0)), "ValueStore: fee above 5% of the pay");
        require((arg2 * 0x2710) > 0, "ValueStore: fee above 5% of the pay");
        require(arg2);
        var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).many_msg_babbage(var_b); // call
        emit RelayerPaid(address(arg0), msg.sender, arg2);
        require(0 > arg2);
        require((0 - arg2) > 0);
        var_b = 0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).many_msg_babbage(var_b); // call
        return ;
        if (0x20 > ret0.length) {
        }
        return ;
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x32454345
    /// @custom:signature   mintHourOf(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function mintHourOf(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(runs));
        var_a = 0x47760f2200000000000000000000000000000000000000000000000000000000;
        uint256 var_b = arg0;
        var_c = 0x24;
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_47760f22(var_b); // staticcall
        require(!ret0.length);
        require(((0x60 + var_g) - 0x60) < 0x40, "ValueStore: run not over");
        require(var_c - var_c, "ValueStore: run not over");
        require(!var_c, "ValueStore: run not over");
        require((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_a);
        require(((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) > (var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        return ((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) / 0x0e10;
        require(ret0.length > 0xffffffffffffffff);
        return arg0;
    }
    
    /// @custom:selector    0x8d45e9d3
    /// @custom:signature   Unresolved_8d45e9d3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8d45e9d3(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x0d18724a
    /// @custom:signature   Unresolved_0d18724a(uint64 arg0, bool arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_0d18724a(uint64 arg0, bool arg1, address arg2, uint256 arg3) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0100);
        require(0xe0 > (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc));
        require(arg7 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg7)) < 0x60);
        require(!bytes1(unresolved_c4edcca3 >> 0xa0));
        require(arg1 - (bytes1(arg1)));
        require(bytes1(arg1) > 0x02, "ValueStore: bad kind");
        require(arg0 - (uint64(arg0)));
        require(!(bytes1(uint64(arg0))) < 0x0100);
        require(uint56(store_k >> 0x08) - (uint64(arg0)));
        uint64 var_e = uint64(arg0);
        require(!uint64(storage_map_g[var_e] >> 0x80));
        require(arg0 - (uint64(arg0)));
        require(!(bytes1(uint64(arg0))) < 0x0100);
        require(uint56(store_k >> 0x08) - (uint64(arg0)));
        var_e = uint64(arg0);
        require(!uint64(storage_map_g[var_e] >> 0x80));
        require(!address(runs));
        var_h = 0xf305b63b00000000000000000000000000000000000000000000000000000000;
        uint64 var_c = uint64(arg0);
        var_a = 0x24;
        require(((var_i + 0x60) < var_i) | ((var_i + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_c); // staticcall
        require(!ret0.length);
        require(((0x60 + var_j) - 0x60) < 0x40, "ValueStore: pay locked");
        require(var_a - var_a, "ValueStore: pay locked");
        require(!var_a, "ValueStore: pay locked");
        require(0xffffffffffffffff > 0x010000000000000e0f, "ValueStore: pay locked");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_g[var_e] >> 0x80) > 0x010000000000000e0f), "ValueStore: pay locked");
        require(block.timestamp < (uint64(storage_map_g[var_e] >> 0x80)), "ValueStore: pay locked");
        require(arg6 - (address(arg6)));
        require(!address(arg6));
        require(arg1 - (bytes1(arg1)));
        require(!(bytes1(arg1)) == 0x02);
        require(!(bytes1(arg1)) == 0x02);
        require(arg0 - (uint64(arg0)));
        require(block.timestamp < 0x010000000000000e0f, "ValueStore: pay locked");
        require((var_h - 0x0960) > var_h);
        require(ret0.length > 0xffffffffffffffff, "ValueStore: hour not credited");
        require(uint64(arg0) > (uint64(arg0) + 0x01), "ValueStore: hour not credited");
        require(!((!(uint64(arg0)) + 0x01) | (0x0e10 == (((uint64(arg0) + 0x01) * 0x0e10) / (uint64(arg0) + 0x01)))), "ValueStore: hour not credited");
        require(0x6b1683a0 > (0x6b1683a0 + ((uint64(arg0) + 0x01) * 0x0e10)), "ValueStore: hour not credited");
    }
    
    /// @custom:selector    0xa570aa93
    /// @custom:signature   Unresolved_a570aa93(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a570aa93(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: not fight board");
        require(!(msg.sender == (address(unresolved_f957fb66))), "ValueStore: not fight board");
        require(!(arg0 > 0xffffffffffffffff), "ValueStore: too late to hold");
        require(!(!arg0 > 0xffffffffffffffff), "ValueStore: too late to hold");
        var_d = 0x56616c756553746f72653a20746f6f206c61746520746f20686f6c6400000000;
        require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff), "ValueStore: hold exists");
        uint256 var_g = var_g + 0x60;
        var_h = keccak256(var_j);
        require(uint64(storage_map_m[var_h]), "ValueStore: hold exists");
        storage_map_m[var_h] = (uint64(block.timestamp)) | (uint192(storage_map_m[var_h]));
        emit Event_8587bd0a(arg0, address(arg1));
        return ;
        require(!address(runs));
        var_e = 0xf305b63b00000000000000000000000000000000000000000000000000000000;
        uint256 var_c = arg0;
        var_a = 0x24;
        require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_c, var_d); // staticcall
        require(!ret0.length);
        require(((0x60 + var_p) - 0x60) < 0x40);
        require(var_a - var_a);
        require(!var_a);
        require(0xffffffffffffffff > 0x010000000000000e0f);
        require((var_e - 0x0960) > var_e);
        require(ret0.length > 0xffffffffffffffff, "ValueStore: setup not ended");
        require(arg0 > (arg0 + 0x01), "ValueStore: setup not ended");
        require(!((!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01)))), "ValueStore: setup not ended");
        require(0x6b1683a0 > (0x6b1683a0 + ((arg0 + 0x01) * 0x0e10)), "ValueStore: setup not ended");
    }
    
    /// @custom:selector    0x307a62b2
    /// @custom:signature   Unresolved_307a62b2(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_307a62b2(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: not contest");
        require(msg.sender - (address(unresolved_c4edcca3)), "ValueStore: not contest");
        require(!address(arg0));
        require((vaultBalance - arg1) > vaultBalance);
        vaultBalance = vaultBalance - arg1;
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e).Unresolved_464614c9(var_b); // staticcall
        var_b = 0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_a9059cbb(var_b); // call
        emit Event_ddfe09a3(address(arg0), 0, arg1);
        return 0;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) < var_h) | ((var_h + 0x20) > 0xffffffffffffffff));
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - var_h.length);
        emit Event_ddfe09a3(address(arg0), 0, arg1);
        return 0;
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x06a0760c
    /// @custom:signature   Unresolved_06a0760c(uint64 arg0, bool arg1, address arg2, uint64 arg3, uint64 arg4, uint64 arg5, address arg6) public pure returns (bytes memory)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_06a0760c(uint64 arg0, bool arg1, address arg2, uint64 arg3, uint64 arg4, uint64 arg5, address arg6) public pure returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 - (uint64(arg0)));
        require(arg1 - (bytes1(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 - (uint64(arg3)));
        require(arg4 - (uint64(arg4)));
        require(arg5 - (uint64(arg5)));
        require(arg6 - (address(arg6)));
        var_a = var_a;
        require(((var_k + 0x0120) < var_k) | ((var_k + 0x0120) > 0xffffffffffffffff), "SumTree: field too big");
        require(!(uint64(arg3) > 0xffffffffffffffffffff), "SumTree: field too big");
        require(!(uint64(arg3) > 0xffffffffffffffffffff), "SumTree: field too big");
        require(!(!(uint64(arg3)) > 0xffffffffffffffffffff), "SumTree: field too big");
        return abi.encodePacked(keccak256(var_q), ((uint64(arg3) << 0xa0) | (uint64(arg4) << 0x50)) | (uint64(arg5)));
    }
    
    /// @custom:selector    0xbb3929a8
    /// @custom:signature   Unresolved_bb3929a8(uint256 arg0, address arg1, address arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bb3929a8(uint256 arg0, address arg1, address arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: not fight board");
        require(!(msg.sender == (address(unresolved_f957fb66))), "ValueStore: not fight board");
        uint256 var_e = arg0;
        var_a = 0x40;
        require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff), "ValueStore: no open hold");
        uint256 var_g = var_g + 0x60;
        var_h = keccak256(var_j);
        require(!(!uint64(storage_map_m[var_h])), "ValueStore: no open hold");
        require(!(!bytes1(storage_map_m[var_h] >> 0x40)), "ValueStore: no open hold");
        require(!address(runs));
        uint256 var_n = arg0;
        require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_f305b63b(var_n); // staticcall
        require(!ret0.length);
        require(((0x60 + var_q) - 0x60) < 0x40, "ValueStore: hold lapsed");
        require(var_a - var_a, "ValueStore: hold lapsed");
        require(!var_a, "ValueStore: hold lapsed");
        require(0xffffffffffffffff > 0x010000000000000e0f, "ValueStore: hold lapsed");
        require(0x010000000000000e0f > 0x010000000000002a2f, "ValueStore: hold lapsed");
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp > 0x010000000000002a2f, "ValueStore: hold lapsed");
        storage_map_m[var_h] = 0x010000000000000000 | (address(arg2 << 0x48) | (uint88(storage_map_m[var_h])));
        emit Event_816e9a3d(arg0, address(arg1), address(arg2));
        return ;
        require((var_e - 0x0960) > var_e);
        require((var_e - 0x0960) > ((var_e - 0x0960) + 0x0e10));
        require(ret0.length > 0xffffffffffffffff, "ValueStore: no open hold");
        require(arg0 > (arg0 + 0x01), "ValueStore: no open hold");
        require(!((!arg0 + 0x01) | (0x0e10 == (((arg0 + 0x01) * 0x0e10) / (arg0 + 0x01)))), "ValueStore: no open hold");
        require(0x6b1683a0 > (0x6b1683a0 + ((arg0 + 0x01) * 0x0e10)), "ValueStore: no open hold");
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_m[var_h])), "ValueStore: no open hold");
    }
    
    /// @custom:selector    0x8d75d51b
    /// @custom:signature   Unresolved_8d75d51b(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8d75d51b(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!address(runs));
        var_a = 0x47760f2200000000000000000000000000000000000000000000000000000000;
        uint256 var_b = arg0;
        var_c = 0x24;
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_47760f22(var_b); // staticcall
        require(!ret0.length);
        require(((0x60 + var_g) - 0x60) < 0x40, "ValueStore: run not over");
        require(var_c - var_c, "ValueStore: run not over");
        require(!var_c, "ValueStore: run not over");
        require((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_a);
        require(((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) > (var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        uint256 var_i = ((var_a + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - 0x6b1683a0) / 0x0e10;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_i); // staticcall
        require(!(((arg1 * 0) / arg1) == 0) | !arg1);
        require(!address(runs));
        var_i = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_i); // staticcall
        if (!0) {
            return (arg1 * 0) / 0;
            if (0x20 > ret0.length) {
            }
            require(!0);
        }
        require(ret0.length > 0xffffffffffffffff);
        uint256 var_l = arg0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_91a414bc(var_l, var_b); // staticcall
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xb0462296
    /// @custom:signature   depositToVault(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function depositToVault(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!bytes1(unresolved_c4edcca3 >> 0xa0));
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_23b872dd(var_b); // call
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).totalSupply(); // staticcall
        require(0 | (0x01f4 == 0));
        require(!0 > vaultBalance);
        require((0 - vaultBalance) > 0);
        require(!arg0 < (0 - vaultBalance));
        require(vaultBalance > (vaultBalance + arg0));
        vaultBalance = vaultBalance + arg0;
        require((arg0 - arg0) > arg0);
        require(0x20 > ret0.length);
        require(((var_g + 0x20) < var_g) | ((var_g + 0x20) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        if (var_g.length | (0x01f4 == ((var_g.length * 0x01f4) / var_g.length))) {
            if (!((var_g.length * 0x01f4) / 0x2710) > vaultBalance) {
            }
            require(!(!var_g.length | (0x01f4 == ((var_g.length * 0x01f4) / var_g.length))), "ValueStore: setup not ended");
        }
    }
    
    /// @custom:selector    0xaabe99ff
    /// @custom:signature   Unresolved_aabe99ff(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_aabe99ff(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 - arg4);
        require(!(bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: not the fee desk");
        var_b = 0x04;
        require(((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff), "ValueStore: not the fee desk");
        uint256 var_c = var_c + 0x40;
        (bool success, bytes memory ret0) = address(unresolved_f957fb66).feeDesk(); // staticcall
        require(!ret0.length, "ValueStore: not the fee desk");
        require(msg.sender - 0, "ValueStore: not the fee desk");
        address var_g = address(arg0);
        (bool success, bytes memory ret0) = address(0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e).Unresolved_ab98c4c0(var_g); // call
        require(0 < (arg2));
        require(!0 < (arg2));
        require(((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x40) - (address((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x40)));
        require(address((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x40) - (address(arg0)), "ValueStore: not the account's line");
        require(arg1 - (uint64(arg1)));
        require(!uint64(arg1));
        require(arg1 - (uint64(arg1)));
        uint256 var_d = uint64(arg1);
        require(uint64(storage_map_ai[var_d] >> 0x40));
        require((arg1 + 0x20) - (address(arg1 + 0x20)));
        require((arg1 + 0x60) - (uint64(arg1 + 0x60)));
        require(((var_c + 0xa0) < var_c) | ((var_c + 0xa0) > 0xffffffffffffffff));
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0xa0;
        require(arg1 + (arg1 + 0xa0) > 0xffffffffffffffff);
        require((arg1 + 0x80) < (uint64(storage_map_ai[var_d])));
        require(0x01 < (uint64(storage_map_ai[var_d])));
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!(arg1 + (arg1 + 0xa0)) == 0);
        require(0);
        require(!0);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_ai[var_d] >> 0x40)) > (storage_map_aj[var_d] >> 0xc0));
        require(0 > 0);
        require(arg4);
        require(0 | (0x01f4 == 0));
        require(0);
        address var_u = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_a9059cbb(var_u); // call
        emit RelayerPaid(address(arg0), msg.sender, 0);
        require(0 > 0);
        require(0 > 0);
        var_u = 0;
        (bool success, bytes memory ret0) = address(0x7277e20423d62b5bc0511c2546b168a80c0b4633).Unresolved_a9059cbb(var_u); // call
        return 0;
        if (0x20 > ret0.length) {
        }
        return 0;
        if (0x20 > ret0.length) {
        }
        if (0 < (arg1 + (arg1 + 0xa0))) {
            require(0 < (arg1 + (arg1 + 0xa0)));
            require(0 == (!bytes1((arg1 + 0x80) >> 0)));
            require(!0 < (arg1 + (arg1 + 0xa0)));
            require(!0 < (arg1 + (arg1 + 0xa0)));
        }
        if (0x20 > ret0.length) {
        }
        require(((0x20 + (0x60 + var_y)) - 0x80) < 0x20);
        require(var_b - (address(var_b)));
        require(msg.sender - (address(var_b)), "ValueStore: not the fee desk");
        if (!var_y == 0x20) {
        }
        require(ret0.length > 0xffffffffffffffff, "ValueStore: setup not ended");
    }
    
    /// @custom:selector    0x6f3945b9
    /// @custom:signature   Unresolved_6f3945b9(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6f3945b9(uint256 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0, "ValueStore: not a record that left the ring");
        require(0xe4 > msg.data.length, "ValueStore: not a record that left the ring");
        uint256 var_a = arg0;
        require(storage_map_b[var_a], "ValueStore: not a record that left the ring");
        var_c = msg.data[36:228];
        require(((var_e + 0xe0) < var_e) | ((var_e + 0xe0) > 0xffffffffffffffff), "ValueStore: not a record that left the ring");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(keccak256(var_c) == storage_map_b[var_a]), "ValueStore: not a record that left the ring");
    }
    
    /// @custom:selector    0x645606fd
    /// @custom:signature   Unresolved_645606fd(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_645606fd(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!address(runs));
        var_a = 0x645606fd00000000000000000000000000000000000000000000000000000000;
        uint256 var_b = arg0;
        var_c = 0x24;
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(runs).Unresolved_645606fd(var_b); // staticcall
        require(!ret0.length);
        require(((0x60 + var_g) - 0x60) < 0x40, "ValueStore: run not started");
        require(var_c - var_c, "ValueStore: run not started");
        require(!var_c, "ValueStore: run not started");
        return var_a;
        require(ret0.length > 0xffffffffffffffff);
        return arg0;
    }
    
    /// @custom:selector    0x3b607a12
    /// @custom:signature   Unresolved_3b607a12(uint64 arg0, bool arg1, uint64 arg2, uint64 arg3, uint64 arg4) public view returns (address)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    function Unresolved_3b607a12(uint64 arg0, bool arg1, uint64 arg2, uint64 arg3, uint64 arg4) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 - (uint64(arg0)));
        require(!(bytes1(uint64(arg0))) < 0x0100);
        require(uint56(store_k >> 0x08) - (uint64(arg0)));
        uint64 var_a = uint64(arg0);
        require(!uint64(storage_map_d[var_a] >> 0x80));
        require(arg1 - (bytes1(arg1)));
        require(bytes1(arg1) == 0x01);
        require(address(storage_map_ak[var_a]));
        require(arg5 - (uint64(arg5)));
        require(!((storage_map_al[var_a] >> 0x80) * (uint64(arg5)) / (storage_map_al[var_a] >> 0x80) == (uint64(arg5))) | (!(storage_map_al[var_a]) >> 0x80));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!address(storage_map_ak[var_a]));
        return ((storage_map_al[var_a] >> 0x80) * (uint64(arg5))) / (address(storage_map_ak[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return 0;
        require(address(storage_map_am[var_a]));
        require(arg3 - (uint64(arg3)));
        require(!((storage_map_ak[var_a] >> 0x80) * (uint64(arg3)) / (storage_map_ak[var_a] >> 0x80) == (uint64(arg3))) | (!(storage_map_ak[var_a]) >> 0x80));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!address(storage_map_am[var_a]));
        require(arg4 - (uint64(arg4)));
        return 0;
    }
    
    /// @custom:selector    0x6e98b0ff
    /// @custom:signature   endSetup() public payable
    function endSetup() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(0x14f63914aac39eefc8184ecc62a2431cdc676b8a == msg.sender), "ValueStore: setup ended");
        require(!(!bytes1(unresolved_c4edcca3 >> 0xa0)), "ValueStore: setup ended");
        var_c = 0x17;
        require(!address(payBook));
        var_a = 0x04;
        require(((var_f + 0x40) < var_f) | ((var_f + 0x40) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(payBook).Unresolved_daddb179(var_c); // staticcall
        require(!ret0.length);
        require(((0x20 + (0x60 + var_i)) - 0x80) < 0x20);
        require(var_a - (address(var_a)));
        require(address(var_a).code.length, "ValueStore: the pay book's work log has no run clock");
        require(!(!address(var_a).code.length), "ValueStore: the pay book's work log has no run clock");
        require(!(!address(var_a).code.length), "ValueStore: the pay book's work log has no run clock");
        require(!(!address(var_a).code.length), "ValueStore: the pay book's work log has no run clock");
        require(!(address(var_a).code.length), "ValueStore: the pay book's work log has no run clock");
        require(var_i == 0x20, "ValueStore: the pay book's work log has no run clock");
        require(!(var_i == 0x20), "ValueStore: the pay book's work log has no run clock");
        if (!var_i == 0x20) {
        }
        require(ret0.length > 0xffffffffffffffff, "ValueStore: not wired");
    }
}