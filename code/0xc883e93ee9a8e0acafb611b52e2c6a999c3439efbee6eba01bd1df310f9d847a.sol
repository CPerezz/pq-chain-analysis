// heimdall 0.9.2 decompile of 0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4, runtime code at block 26,590,000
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
    uint256 public constant unresolved_d18717e0 = 10000000000;
    uint256 public constant unresolved_97ac7a60 = 3600;
    uint256 public constant unresolved_12dfbd58 = 93763818371022219277940670307787674453745871498526359234595769556856505966337;
    uint256 public constant MIN_DEPOSIT = 50000000;
    uint256 public constant REFEREE_ROLE = 79141500673298729279653526491070060775835654750671256814623582876120600211182;
    uint256 public constant exits = 1286966588250697989764656894468038751407323204424;
    uint256 public constant PAYOUT_TYPEHASH = 24274392793066545115917536678111642390275502267499739795990668145446159955901;
    uint256 public constant unresolved_c935f30b = 86400;
    uint256 public constant REQUEST_TYPEHASH = 99879957695811872115718365144156235572230975435395449708227600835236648581874;
    uint256 public constant unresolved_ef75e0c4 = 821229663400563087975768893161456164135490515028;
    uint256 public constant BUYBACK = 240475942036924086556270361029579160912594526208;
    uint256 public constant UNPAUSER_ROLE = 30074624558070476607818296004070047785181448895974747261796945307563200411482;
    uint256 public constant unresolved_c2a397a7 = 50000000000;
    uint256 public constant unresolved_fae9f446 = 88499065447766926040875350770093945220715534857528224707957601574966363883958;
    uint256 public constant unresolved_dd77303c = 250000000000;
    uint256 public constant LP_DELAY = 3600;
    uint256 public constant unresolved_c46cbc87 = 94089546402480946635297960431645422023023909787545877677229820795734284985759;
    uint256 public constant DOOR_ROLE = 55089546241650875925972619036685704497001831991022192466534319667230765090674;
    uint256 public constant unresolved_73192802 = 3000;
    uint256 public constant REFUND_GRACE = 3600;
    uint256 public constant unresolved_e7632b78 = 604800;
    uint256 public constant DEFAULT_POOL_CAP = 25000000000;
    uint256 public constant MAX_FLOAT_BPS = 25;
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    uint256 public constant PAUSER_ROLE = 46064591742365316646970276594743220339571119322154097890182397547851832722986;
    uint256 public constant unresolved_291003d1 = 1000;
    uint256 public constant unresolved_0dffaea6 = 10738520602733598329500003210541658785046053386472500993622416429443030017328;
    uint256 public constant usdc = 917551056842671309452305380979543736893630245704;
    uint256 public constant unresolved_5bd10ee4 = 3600;
    uint256 public constant MAX_BAND_BPS = 300;
    uint256 public constant usdcScale = 1;
    uint256 public constant unresolved_40414e42 = 604800;
    uint256 public constant MAX_OPERATOR_FEE_BPS = 1000;
    uint256 public constant unresolved_e6dd8685 = 1800;
    uint256 public constant KEEP_BPS = 2000;
    uint256 public constant BORROW_CAP = 1000000000;
    uint256 public constant MAX_POT_BPS = 20;
    
    bool public paused;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_z;
    bytes32 store_p;
    uint64 public totalHeld;
    bytes32 store_v;
    bytes32 store_j;
    uint256 public floatLent;
    mapping(bytes32 => bytes32) storage_map_e;
    uint256 store_n;
    uint64 public unresolved_7d35a36c;
    mapping(bytes32 => bytes32) storage_map_q;
    bytes32 store_s;
    mapping(bytes32 => bytes32) storage_map_ae;
    uint64 public tracked;
    uint256 public claimHead;
    address public holdersWallet;
    mapping(bytes32 => bytes32) storage_map_a;
    address public unresolved_83682538;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    bytes32 store_u;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_m;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_ag;
    bytes32 store_k;
    bytes32 store_y;
    bytes32 store_b;
    bool public unresolved_b4dee04f;
    bytes32 store_i;
    uint16 public potBps;
    mapping(bytes32 => bytes32) storage_map_o;
    bytes32 store_t;
    mapping(bytes32 => bytes32) storage_map_ai;
    address public unresolved_48efdadb;
    
    event Event_7f116f6d();
    event RoleRevoked(bytes32, address, address);
    event LpFeeBpsSet(uint16);
    event Event_2e6686b2();
    event LpOpenSet(bool);
    event RoleGranted(bytes32, address, address);
    error CustomError_00000000();
    event Event_6eb57b75();
    
    /// @custom:selector    0xe35abccb
    /// @custom:signature   Unresolved_e35abccb(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e35abccb(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x25dddba4
    /// @custom:signature   feeOf(address arg0) public view returns (uint64)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function feeOf(address arg0) public view returns (uint64) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(storage_map_a[var_a]);
        require(!(storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a]);
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(arg0) == (address(unresolved_83682538)));
        require(address(arg0) == 0x2a1f506e6ec422c71dac772b194a371a22f0e000);
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > ((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) + (uint64(var_h))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(holdersWallet) == (address(arg0)));
        return (storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) + (uint64(var_h));
        require(address(holdersWallet) == (address(arg0)));
        return storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > ((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) + (uint64(store_b))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(arg0) == 0x2a1f506e6ec422c71dac772b194a371a22f0e000);
        require(address(holdersWallet) == (address(arg0)));
        return (storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) + (uint64(store_b));
    }
    
    /// @custom:selector    0x4477e685
    /// @custom:signature   Unresolved_4477e685(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4477e685(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x263af8e8
    /// @custom:signature   routes(uint32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function routes(uint32 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        return abi.encodePacked(address(storage_map_a[var_a]), uint64(storage_map_a[var_a] >> 0xa0), uint64(storage_map_e[var_a]), storage_map_f[var_a]);
    }
    
    /// @custom:selector    0x8334986a
    /// @custom:signature   Unresolved_8334986a(address arg0, uint16 arg1, uint256 arg2, uint64 arg3, uint64 arg4, uint256 arg5, uint256 arg6) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint64", "bytes8", "int64"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_8334986a(address arg0, uint16 arg1, uint256 arg2, uint64 arg3, uint64 arg4, uint256 arg5, uint256 arg6) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(arg0 - (address(arg0)));
        require(arg1 - (uint16(arg1)));
        require(arg3 - (uint64(arg3)));
        require(arg4 - (uint64(arg4)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg6 > 0xffffffffffffffff);
        require(arg6 > 0xffffffffffffffff);
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_2989c191());
        require(!(uint16(arg1) > 0x0bb8), CustomError_2989c191());
        require(!(uint16(arg1) > 0x0bb8), CustomError_2989c191());
        require(uint16(arg1) > 0x0bb8, CustomError_2989c191());
        require(((var_j + 0xe0) > 0xffffffffffffffff) | ((var_j + 0xe0) < var_j), CustomError_bc6a0d7e());
        uint256 var_j = var_j + 0xe0;
        require(!(block.timestamp > (uint64(arg4))), CustomError_bc6a0d7e());
        require(block.timestamp > (block.timestamp + 0x0e10), CustomError_bc6a0d7e());
        require(uint64(arg4) > (block.timestamp + 0x0e10), CustomError_bc6a0d7e());
        require(((var_j + 0xc0) > 0xffffffffffffffff) | ((var_j + 0xc0) < var_j), CustomError_bc6a0d7e());
        require(block.timestamp > (uint64(arg4)), CustomError_bc6a0d7e());
        var_a = address(arg0);
        require(!(arg2 > storage_map_a[var_a]), CustomError_2989c191());
        var_a = 0x2989c19100000000000000000000000000000000000000000000000000000000;
        if (storage_map_e[var_a] >> 0xf8) {
        }
    }
    
    /// @custom:selector    0x95b4e8ce
    /// @custom:signature   Unresolved_95b4e8ce(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_95b4e8ce(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_f3821b68());
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_f3821b68());
        require(0 == arg1, CustomError_f3821b68());
        storage_map_e[var_a] = (bytes1(((0x04 | (storage_map_e[var_a] >> 0xf8)) | 0x02) << 0xf8)) | (uint248(storage_map_e[var_a]));
        emit Event_2e6686b2(address(arg0), arg1);
        storage_map_e[var_a] = (bytes1(((0 | (storage_map_e[var_a] >> 0xf8)) | 0x02) << 0xf8)) | (uint248(storage_map_e[var_a]));
        emit Event_2e6686b2(address(arg0), arg1);
    }
    
    /// @custom:selector    0xa5fb179f
    /// @custom:signature   Unresolved_a5fb179f(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a5fb179f(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x2f58513c
    /// @custom:signature   deferredOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function deferredOf(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xb1b9aa30
    /// @custom:signature   Unresolved_b1b9aa30(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b1b9aa30(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        require(!(0x8fd93633233b7d1a7ee95b1db931960779337054 == msg.sender), CustomError_cf7ca4c2());
        require(!(0x8fd93633233b7d1a7ee95b1db931960779337054 == msg.sender), CustomError_cf7ca4c2());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_cf7ca4c2());
        var_a = address(arg0);
        require(storage_map_a[var_a] > (storage_map_a[var_a] + arg1), CustomError_cf7ca4c2());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((storage_map_a[var_a] + arg1) < arg2), CustomError_cf7ca4c2());
        require(!((storage_map_a[var_a] + arg1) < arg2), CustomError_cf7ca4c2());
        require((storage_map_a[var_a] + arg1) < arg2, CustomError_cf7ca4c2());
        var_a = 0xcf7ca4c200000000000000000000000000000000000000000000000000000000;
        require(((storage_map_a[var_a] + arg1) - arg2) > (storage_map_a[var_a] + arg1), CustomError_cf7ca4c2());
        var_a = address(arg0);
        storage_map_a[var_a] = (storage_map_a[var_a] + arg1) - arg2;
        return ;
        require(!(bytes1(storage_map_o[var_a] >> 0xf8)), CustomError_cf7ca4c2());
        var_a = 0xcf7ca4c200000000000000000000000000000000000000000000000000000000;
        require(((storage_map_a[var_a] + arg1) - arg2) > (storage_map_a[var_a] + arg1), CustomError_f3821b68());
    }
    
    /// @custom:selector    0xedf17a2d
    /// @custom:signature   lpFeesOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function lpFeesOf(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x87ccfe06
    /// @custom:signature   Unresolved_87ccfe06(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_87ccfe06(uint256 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!arg0 < 0x03);
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        require(!(arg0 < 0x03), CustomError_8e290615());
        require(arg0, CustomError_8e290615());
        require(0x01 - arg0, CustomError_8e290615());
        require(!(arg0 < 0x03), CustomError_8e290615());
        require(arg0, CustomError_8e290615());
        require(0x01 - arg0, CustomError_8e290615());
        require(!(address(store_j)), CustomError_8e290615());
        require(!(arg1 > (address(store_j))), CustomError_8e290615());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_8e290615());
        require(!(arg0 < 0x03), CustomError_8e290615());
        require(arg0, CustomError_8e290615());
        require(0x01 - arg0, CustomError_8e290615());
        require(arg1 > 0x3a35294400, CustomError_8e290615());
        require(address(store_j) > 0x3a35294400, CustomError_8e290615());
        require(uint256(address(store_j)) - (address(store_j)), CustomError_8e290615());
        require(!(arg1 > (address(store_j) << 0x01)), CustomError_8e290615());
        require(arg1 > (address(store_j) << 0x01), CustomError_8e290615());
        store_j = (uint64(block.timestamp << 0x80)) | (uint192(store_j));
        store_p = address(store_p);
        require(arg1, CustomError_e2517d3f());
        store_j = (address(store_j)) | (address(arg1));
        emit Event_6eb57b75(arg0, arg1);
        store_j = (address(store_j)) | 0x01;
        emit Event_6eb57b75(arg0, arg1);
        require(uint64(store_j >> 0x80) > (uint64(store_j >> 0x80) + 0x093a80), CustomError_e2517d3f());
        require(0, CustomError_e2517d3f());
        var_a = msg.sender;
        if (!storage_map_a[var_a]) {
            require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        }
        var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        if (!arg0 < 0x03) {
            if (arg0) {
                require(!arg0 < 0x03);
            }
            require(arg0);
            require(!arg0 < 0x03);
            require(arg0);
        }
    }
    
    /// @custom:selector    0xe43d96ec
    /// @custom:signature   Unresolved_e43d96ec(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e43d96ec(address arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!arg1 < storage_map_a[var_a]);
        var_a = keccak256(var_a);
        return storage_map_q[var_a];
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0xa888c2cd
    /// @custom:signature   claims(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function claims(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_s);
        return abi.encodePacked(address(store_t), address(store_u), store_v);
    }
    
    /// @custom:selector    0xc8e031eb
    /// @custom:signature   Unresolved_c8e031eb(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c8e031eb(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xe6983d2c
    /// @custom:signature   Unresolved_e6983d2c(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e6983d2c(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        require(!arg0, CustomError_e2517d3f());
        require(arg0, CustomError_e2517d3f());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        unresolved_b4dee04f = (bytes1(arg0)) | (uint248(unresolved_b4dee04f));
        emit LpOpenSet(arg0);
        return ;
        unresolved_b4dee04f = (bytes1(arg0)) | (uint248(unresolved_b4dee04f));
        emit LpOpenSet(arg0);
        return ;
        var_a = msg.sender;
        require(!bytes1(storage_map_a[var_a]));
        unresolved_b4dee04f = (bytes1(arg0)) | (uint248(unresolved_b4dee04f));
        emit LpOpenSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x3fd08bc1
    /// @custom:signature   Unresolved_3fd08bc1(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3fd08bc1(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x0fe0f70a
    /// @custom:signature   Unresolved_0fe0f70a(address arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint16 arg4, uint64 arg5, bool arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_0fe0f70a(address arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint16 arg4, uint64 arg5, bool arg6, uint256 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(arg0 - (address(arg0)));
        require(arg4 - (uint16(arg4)));
        require(arg5 - (uint64(arg5)));
        require(arg6 - (bytes1(arg6)));
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        var_a = var_a;
        require(transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        require(bytes1(paused), CustomError_d93c0665());
        require(!(bytes1(arg6)), CustomError_2989c191());
        require(!(!bytes1(arg6)), CustomError_2989c191());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_2989c191());
        require(!(bytes1(unresolved_b4dee04f)), CustomError_2989c191());
        require(bytes1(storage_map_e[var_a] >> 0xf8), CustomError_2989c191());
        require(!(bytes1(storage_map_e[var_a] >> 0xf8)), CustomError_2989c191());
        address var_d = address(arg0);
        var_e = 0x24;
        require(((var_f + 0x60) > 0xffffffffffffffff) | ((var_f + 0x60) < var_f), CustomError_2989c191());
        (bool success, bytes memory ret0) = address(0x8fd93633233b7d1a7ee95b1db931960779337054).Unresolved_9f382f6a(var_d); // staticcall
        require(!ret0.length, CustomError_2989c191());
        require(!0, CustomError_2989c191());
        require(!(arg1 < 0x02faf080), CustomError_2989c191());
        require(arg2, CustomError_2989c191());
        require(arg3, CustomError_2989c191());
        require(uint16(arg4) > 0x012c, CustomError_2989c191());
        require(block.timestamp > (block.timestamp + 0x0708), CustomError_bc6a0d7e());
        require(!(uint64(arg5) < (block.timestamp + 0x0708)), CustomError_bc6a0d7e());
        require(block.timestamp > (block.timestamp + 0x015180), CustomError_bc6a0d7e());
        require(uint64(arg5) > (block.timestamp + 0x015180), CustomError_bc6a0d7e());
        require(!(arg1 > 0xffffffffffffffffffffffff), CustomError_2989c191());
        require(!(arg1 > 0xffffffffffffffffffffffff), CustomError_2989c191());
        require(arg1 > 0xffffffffffffffffffffffff, CustomError_2989c191());
        require(!(((arg1 * 0x01) / arg1) == 0x01) | !arg1);
        address var_i = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_i); // staticcall
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_g = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).gasprice_bit_ether(var_g); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_f = var_f;
        var_i = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_i); // staticcall
        require(0 > 0, CustomError_6b3ae8b2());
        require(0 - (arg1 * 0x01), CustomError_6b3ae8b2());
        require(arg1 > 0xffffffffffffffff, CustomError_6dfcc650());
        require(uint64(tracked) + (uint64(arg1)) > 0xffffffffffffffff, CustomError_6dfcc650());
        tracked = (uint192(tracked)) | (uint64(tracked + (arg1)));
        require(arg1 > 0xffffffffffffffff, CustomError_6dfcc650());
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(bytes1(!success));
        var_f = var_f;
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        var_g = address(msg.sender);
        var_j = address(this);
        var_k = arg1 * 0x01;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).transferFrom(var_g, var_j, var_k); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_f = var_f;
        address var_n = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_n); // staticcall
        require((0 - var_f.length) > 0, CustomError_6b3ae8b2());
        require((0 - var_f.length) - (arg1 * 0x01), CustomError_6b3ae8b2());
        if (0x20 > ret0.length) {
        }
        require(bytes1(!success));
        var_l = 0;
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(uint64(arg5) < (block.timestamp + 0x0708), CustomError_bc6a0d7e());
        require(!arg3, CustomError_2989c191());
        require(((0x60 + var_l) - 0x60) < 0x40);
        require(var_e - var_e);
        if (var_l < 0x40) {
        }
        require(ret0.length > 0xffffffffffffffff, CustomError_8ff7203c());
        (bool success, bytes memory ret0) = address(0x8fd93633233b7d1a7ee95b1db931960779337054).buyback(); // staticcall
        if (0xe0 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit RoleGranted(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x54c95086
    /// @custom:signature   Unresolved_54c95086(bool arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_54c95086(bool arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_2989c191());
        require(bytes1(arg0) > 0x01, CustomError_2989c191());
        unresolved_b4dee04f = (bytes1(arg0 << 0xd8)) | (uint248(unresolved_b4dee04f));
        emit Event_7f116f6d(bytes1(arg0));
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   hasRole(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasRole(bytes32 arg0, address arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x990bd71c
    /// @custom:signature   Unresolved_990bd71c(address arg0, address arg1) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_990bd71c(address arg0, address arg1) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e));
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x2d48bc05
    /// @custom:signature   onFees(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function onFees(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        var_a = var_a;
        require(transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        address var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]));
        require(bytes1(storage_map_o[var_a] >> 0xf8));
        require(address(storage_map_a[var_a]));
        require(!0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48 == (address(arg1)));
        require(!0x01);
        require(!arg2 % 0x01);
        require(arg2 % 0x01);
        var_a = var_a;
        transient[var_a] = 0;
        address var_e = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_e); // staticcall
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_c = address(msg.sender);
        uint256 var_g = arg2;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).gasprice_bit_ether(var_c); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_h = var_h;
        var_e = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_e); // staticcall
        require(0 > 0, CustomError_6b3ae8b2());
        require(0 - arg2, CustomError_6b3ae8b2());
        require(!0x01, CustomError_6dfcc650());
        require((arg2 / 0x01) > 0xffffffffffffffff, CustomError_6dfcc650());
        require(uint64(tracked) + (uint64(arg2 / 0x01)) > 0xffffffffffffffff, CustomError_6dfcc650());
        tracked = (uint192(tracked)) | (uint64(tracked + (arg2 / 0x01)));
        require((arg2 / 0x01) > 0xffffffffffffffff, CustomError_6dfcc650());
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(bytes1(!success));
        var_h = var_h;
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        var_c = address(msg.sender);
        var_f = address(this);
        var_g = arg2;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).transferFrom(var_c, var_f, var_g); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_h = var_h;
        address var_k = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_k); // staticcall
        require((0 - var_h.length) > 0, CustomError_6b3ae8b2());
        require((0 - var_h.length) - arg2, CustomError_6b3ae8b2());
        if (0x20 > ret0.length) {
        }
        require(bytes1(!success));
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        var_e = address(arg0);
        var_k = address(arg1);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_e6a43905(var_e, var_k); // staticcall
        if (0x20 > ret0.length) {
        }
        var_a = var_a;
        transient[var_a] = 0;
    }
    
    /// @custom:selector    0x1823b151
    /// @custom:signature   Unresolved_1823b151(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1823b151(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_daedd969());
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        var_a = var_a;
        require(transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        require(!(arg0 < store_y), CustomError_2989c191());
        var_a = 0x2a;
        require(bytes1(storage_map_z[(arg0 * 0x05) + keccak256(var_a)] >> 0xf0) == 0x01, CustomError_2989c191());
        require(uint64(storage_map_z[(arg0 * 0x05) + keccak256(var_a)] >> 0xa0) > (uint64(storage_map_z[(arg0 * 0x05) + keccak256(var_a)] >> 0xa0) + 0x0e10), CustomError_2989c191());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(block.timestamp > (uint64(storage_map_z[(arg0 * 0x05) + keccak256(var_a)] >> 0xa0) + 0x0e10)), CustomError_2989c191());
        var_a = 0x2989c19100000000000000000000000000000000000000000000000000000000;
        storage_map_z[(arg0 * 0x05) + keccak256(var_a)] = 0x03000000000000000000000000000000000000000000000000000000000000 | (uint248(storage_map_z[(arg0 * 0x05) + keccak256(var_a)]));
        require(uint96(storage_map_aa[(arg0 * 0x05) + keccak256(var_a)]) > 0xffffffffffffffff, CustomError_6dfcc650());
        var_a = 0x6dfcc65000000000000000000000000000000000000000000000000000000000;
        require(uint64(floatLent >> 0x40) - (uint64(uint96(storage_map_aa[(arg0 * 0x05) + keccak256(var_a)]))) > 0xffffffffffffffff, CustomError_6dfcc650());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        floatLent = (uint192(floatLent)) | (uint64((floatLent >> 0x40) - (uint96(storage_map_aa[(arg0 * 0x05) + keccak256(var_a)])) << 0x40));
        require((store_n - (uint96(storage_map_aa[(arg0 * 0x05) + keccak256(var_a)]))) > store_n, CustomError_6dfcc650());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_n = store_n - (uint96(storage_map_aa[(arg0 * 0x05) + keccak256(var_a)]));
        require(uint96(storage_map_aa[(arg0 * 0x05) + keccak256(var_a)]) > 0xffffffffffffffff, CustomError_6dfcc650());
        var_a = 0x6dfcc65000000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_z[(arg0 * 0x05) + keccak256(var_a)] >> 0xf0) == 0x01), CustomError_2989c191());
    }
    
    /// @custom:selector    0x0c1d5a46
    /// @custom:signature   heldFor(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function heldFor(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x9abe0173
    /// @custom:signature   Unresolved_9abe0173(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9abe0173(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < 0x03);
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_2989c191());
        require(!(arg0 < 0x03), CustomError_2989c191());
        require(arg0, CustomError_2989c191());
        require(0x01 - arg0, CustomError_2989c191());
        require(!(address(store_p)), CustomError_2989c191());
        store_p = address(store_p);
        store_j = (address(store_j)) | (address(store_p));
        emit Event_6eb57b75(arg0, address(store_p));
        var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
    }
    
    /// @custom:selector    0xd7b6e8b2
    /// @custom:signature   Unresolved_d7b6e8b2(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint64 arg6, uint64 arg7, uint256 arg8, uint256 arg9) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint64", "bytes8", "int64"]
    /// @param              arg7 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_d7b6e8b2(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint64 arg6, uint64 arg7, uint256 arg8, uint256 arg9) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140);
        require(0x0100 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(arg8 > 0xffffffffffffffff);
        require(arg8 > 0xffffffffffffffff);
        require(arg9 > 0xffffffffffffffff);
        require(arg9 > 0xffffffffffffffff);
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        var_a = var_a;
        require(transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        require(bytes1(paused), CustomError_d93c0665());
        require(!arg0 < store_y);
        var_a = 0x2a;
        require(bytes1(storage_map_z[(arg0 * 0x05) + keccak256(var_a)] >> 0xf0) - 0x01);
        require(arg6 - (uint64(arg6)));
        require(arg7 - (uint64(arg7)));
        require(((var_n + 0x0180) > 0xffffffffffffffff) | ((var_n + 0x0180) < var_n), CustomError_2989c191());
    }
    
    /// @custom:selector    0x8fd7cfb9
    /// @custom:signature   Unresolved_8fd7cfb9(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8fd7cfb9(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x10fe2623
    /// @custom:signature   Unresolved_10fe2623(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_10fe2623(uint256 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        require(!arg0 < store_y);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(address(storage_map_ae[arg0 * 0x05]), address(var_z), uint64(var_ab), uint16(var_ad), bytes1(var_af), bytes1(var_ah), uint96(var_aj), address(var_al), address(var_an), var_ap);
    }
    
    /// @custom:selector    0x7be37c1a
    /// @custom:signature   Unresolved_7be37c1a(address arg0) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7be37c1a(address arg0) public payable returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(bytes1(storage_map_o[var_a] >> 0xf8));
        return !(!bytes1(storage_map_o[var_a] >> 0xf8));
        (bool success, bytes memory ret0) = address(0x8fd93633233b7d1a7ee95b1db931960779337054).buyback(); // staticcall
        return !(0 == (address(arg0)));
        require(0xe0 > ret0.length);
        require(((var_d + 0xe0) > 0xffffffffffffffff) | ((var_d + 0xe0) < var_d));
        uint256 var_d = var_d + 0xe0;
        require(((var_d + 0xe0) - var_d) < 0xe0);
        require(var_d.length - (address(var_d.length)));
        require(var_f - (uint64(var_f)));
    }
    
    /// @custom:selector    0xbe5dac92
    /// @custom:signature   Unresolved_be5dac92(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_be5dac92(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xc2f5494b
    /// @custom:signature   Unresolved_c2f5494b(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c2f5494b(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a] >> 0xf0;
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0xc7934300
    /// @custom:signature   Unresolved_c7934300(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c7934300(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_e[var_a] >> 0xf8));
    }
    
    /// @custom:selector    0xda1abfa9
    /// @custom:signature   Unresolved_da1abfa9(address arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint16 arg4, uint64 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    function Unresolved_da1abfa9(address arg0, uint64 arg1, uint256 arg2, uint256 arg3, uint16 arg4, uint64 arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg4 - (uint16(arg4)));
        require(arg5 - (uint64(arg5)));
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        var_a = var_a;
        require(transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        require(bytes1(paused), CustomError_d93c0665());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_2989c191());
        require(!(bytes1(unresolved_b4dee04f)), CustomError_2989c191());
        require(bytes1(storage_map_e[var_a] >> 0xf8), CustomError_2989c191());
        require(!(bytes1(storage_map_e[var_a] >> 0xf8)), CustomError_2989c191());
        address var_d = address(arg0);
        var_e = 0x24;
        require(((var_f + 0x60) > 0xffffffffffffffff) | ((var_f + 0x60) < var_f), CustomError_2989c191());
        (bool success, bytes memory ret0) = address(0x8fd93633233b7d1a7ee95b1db931960779337054).Unresolved_9f382f6a(var_d); // staticcall
        require(!ret0.length, CustomError_2989c191());
        require(!0, CustomError_2989c191());
        require(!(arg1 < 0x02faf080), CustomError_2989c191());
        require(arg2, CustomError_2989c191());
        require(arg3, CustomError_2989c191());
        require(uint16(arg4) > 0x012c, CustomError_2989c191());
        require(block.timestamp > (block.timestamp + 0x0708), CustomError_bc6a0d7e());
        require(!(uint64(arg5) < (block.timestamp + 0x0708)), CustomError_bc6a0d7e());
        require(block.timestamp > (block.timestamp + 0x015180), CustomError_bc6a0d7e());
        require(uint64(arg5) > (block.timestamp + 0x015180), CustomError_bc6a0d7e());
        require(!(arg1 > 0xffffffffffffffffffffffff), CustomError_2989c191());
        require(!(arg1 > 0xffffffffffffffffffffffff), CustomError_2989c191());
        require(arg1 > 0xffffffffffffffffffffffff, CustomError_2989c191());
        require(!(((arg1 * 0x01) / arg1) == 0x01) | !arg1);
        address var_i = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_i); // staticcall
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_g = address(msg.sender);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).gasprice_bit_ether(var_g); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_f = var_f;
        var_i = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_i); // staticcall
        require(0 > 0, CustomError_6b3ae8b2());
        require(0 - (arg1 * 0x01), CustomError_6b3ae8b2());
        require(arg1 > 0xffffffffffffffff, CustomError_6dfcc650());
        require(uint64(tracked) + (uint64(arg1)) > 0xffffffffffffffff, CustomError_6dfcc650());
        tracked = (uint192(tracked)) | (uint64(tracked + (arg1)));
        require(arg1 > 0xffffffffffffffff, CustomError_6dfcc650());
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(bytes1(!success));
        var_f = var_f;
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        var_g = address(msg.sender);
        var_j = address(this);
        var_k = arg1 * 0x01;
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).transferFrom(var_g, var_j, var_k); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_f = var_f;
        address var_n = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_n); // staticcall
        require((0 - var_f.length) > 0, CustomError_6b3ae8b2());
        require((0 - var_f.length) - (arg1 * 0x01), CustomError_6b3ae8b2());
        if (0x20 > ret0.length) {
        }
        require(bytes1(!success));
        var_l = 0;
        require(!((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length) & (success)), CustomError_5274afe7());
        require(uint64(arg5) < (block.timestamp + 0x0708), CustomError_bc6a0d7e());
        require(!arg3, CustomError_2989c191());
        require(((0x60 + var_l) - 0x60) < 0x40);
        require(var_e - var_e);
        if (var_l < 0x40) {
        }
        require(ret0.length > 0xffffffffffffffff, CustomError_8ff7203c());
        (bool success, bytes memory ret0) = address(0x8fd93633233b7d1a7ee95b1db931960779337054).buyback(); // staticcall
        if (0xe0 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xd146e476
    /// @custom:signature   setLpFeeBps(uint16 arg0) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function setLpFeeBps(uint16 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint16(arg0)));
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_2989c191());
        require(uint16(arg0) > 0x1388, CustomError_2989c191());
        unresolved_b4dee04f = (uint16(arg0 << 0xc8)) | (uint240(unresolved_b4dee04f));
        emit LpFeeBpsSet(uint16(arg0));
    }
    
    /// @custom:selector    0x52f7d68b
    /// @custom:signature   Unresolved_52f7d68b(address arg0, address arg1, uint256 arg2, uint64 arg3, uint256 arg4) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_52f7d68b(address arg0, address arg1, uint256 arg2, uint64 arg3, uint256 arg4) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 - (uint64(arg3)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(0xb4ea1188df710cbcc3a6ced49c674345fb0d21f4 == address(this), CustomError_daedd969());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_d0929646());
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_d0929646());
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a])), CustomError_d0929646());
        require(bytes1((storage_map_e[var_a] >> 0xf8) | (storage_map_e[var_a] >> 0xf8)), CustomError_d0929646());
        require(!(bytes1(storage_map_e[var_a] >> 0xf8)), CustomError_d0929646());
        var_a = 0xd092964600000000000000000000000000000000000000000000000000000000;
        require(address(storage_map_e[var_a] >> 0x78) > (address(storage_map_e[var_a] >> 0x78) + (uint64(storage_map_f[var_a] >> 0x80))), CustomError_f3821b68());
        var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_b65478a8());
        require(block.timestamp > (uint64(arg3)), CustomError_b65478a8());
        require(((var_j + 0xc0) > 0xffffffffffffffff) | ((var_j + 0xc0) < var_j), CustomError_b65478a8());
        uint256 var_j = var_j + 0xc0;
        require(((var_j + 0xc0) > 0xffffffffffffffff) | ((var_j + 0xc0) < var_j), CustomError_b65478a8());
    }
    
    /// @custom:selector    0x33ec3f82
    /// @custom:signature   faceOf(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function faceOf(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0xcc81fae2
    /// @custom:signature   Unresolved_cc81fae2(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cc81fae2(uint256 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_g + 0xc0) > 0xffffffffffffffff) | ((var_g + 0xc0) < var_g));
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   renounceRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function renounceRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(address(arg1) - msg.sender, CustomError_6697b232());
        var_a = address(arg1);
        require(!bytes1(storage_map_a[var_a]));
        var_a = address(arg1);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
}