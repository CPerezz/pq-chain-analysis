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
    uint256 public constant FEE_ADMIN_ROLE = 23801060684095730248265748891670362594278272541825455049054214273955157371927;
    uint256 public constant FEE_DENOMINATOR = 10000;
    uint256 public constant governance = 1449380575951009384456495912267928151373136866489;
    uint256 public constant MAX_FEE_BPS = 500;
    uint256 public constant SIGNATURE_THRESHOLD = 2;
    uint256 public constant sourceChainId = 1;
    uint256 public constant targetChainId = 222;
    uint256 public constant TOKEN_ADMIN_ROLE = 71532888794053288639982088523111775067443131397366182201595979797974663126998;
    uint256 public constant unresolved_31f7d964 = 1364068194842176056990105843868530818345537040110;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_e63ab1e9 = 46064591742365316646970276594743220339571119322154097890182397547851832722986;
    uint256 public constant VALIDATOR_COUNT = 3;
    
    uint8 store_d; // storage slot: 0x01
    bytes store_e; // storage slot: 0x02
    bytes32[] store_o; // storage slot: 0x03
    address store_k; // storage slot: 0x05
    address store_m; // storage slot: 0x05
    uint256 public validatorSetNonce; // storage slot: 0x09
    bytes store_c; // storage slot: 0x0a
    uint16 public defaultFeeBps; // storage slot: 0x0a
    bytes store_g; // storage slot: 0x0c
    uint8 store_f; // storage slot: 0xf63bf8c33116066940e0e13c302d833daba2ae522b6052c5518ac6a5827a54e6
    
    mapping(uint256 => mapping(address => uint8)) storage_map_j; // storage slot: 0x00
    mapping(bytes32 => bytes32) storage_map_l; // storage slot: 0x08
    mapping(uint256 => bytes) storage_map_h; // storage slot: 0x0b
    mapping(address => bytes32) storage_map_i; // storage slot: 0x0d
    mapping(uint256 => uint8) storage_map_p; // storage slot: 0x0e
    mapping(uint256 => bytes32) storage_map_n; // storage slot: 0x0f
    
    error CustomError_00000000();
    event Event_05c1a30a();
    event Event_0e22461e();
    event Event_1778ecee();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_d9a35fd4();
    event FeeConfigUpdated(uint256, uint16, address);
    event TokenEnabled(address, bool);
    
    /// @custom:selector    0xcfbf3884
    /// @custom:signature   authorizationDigest(bytes32 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function authorizationDigest(bytes32 arg0, uint256 arg1) public view returns (uint256) {
        uint256 var_f = 0xa0 + var_f;
        if (0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678 != address(this)) {
            if (0xbffd79740f9dbb1db94f53bc4c7f8e6ae67b2678 != address(this)) {
                uint256 var_f = 0xc0 + var_f;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_f = 0xc0 + var_f;
            }
        }
        return keccak256(memory[var_f:var_f + 0x42]);
    }
    
    /// @custom:selector    0x4e3fe278
    /// @custom:signature   defaultFeeRecipient() public view returns (address)
    function defaultFeeRecipient() public view returns (address) {
        return address(store_c / 0x010000);
    }
    
    /// @custom:selector    0x33bb7f91
    /// @custom:signature   depositNative(address arg0) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function depositNative(address arg0) public payable returns (bytes memory) {
        require(true);
        require(!store_d, CustomError_d93c0665());
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        require(store_f, CustomError_d334e6bd());
        require(arg0, CustomError_1e4ec46b());
        require(0 - msg.value, CustomError_2c5211c6());
        if (store_g + 0x01) {
            store_g += 0x01;
            uint256 var_c = var_c + 0xe0;
            if (0 < 0x02) {
                uint256 var_c = 0x20 + var_c + 0x0100;
                emit Event_d9a35fd4(0x01 + store_g, 0x01, 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee, keccak256(memory[0x20 + var_c:0x20 + var_c + var_m]), msg.sender, arg0, msg.value, 0xde);
                store_e = 0x01;
                return abi.encodePacked(0x01 + store_g, keccak256(memory[0x20 + var_c:0x20 + var_c + var_m]));
            }
        }
    }
    
    /// @custom:selector    0xc8b7cdb5
    /// @custom:signature   getFeeConfig(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getFeeConfig(uint256 arg0) public view returns (bytes memory) {
        if (!uint8(storage_map_h[arg0] / 0x0100000000000000000000000000000000000000000000)) {
            return abi.encodePacked(store_c, address(store_c / 0x010000));
        } else {
            return abi.encodePacked(uint16(var_i), address(var_j));
        }
    }
    
    /// @custom:selector    0x748538d9
    /// @custom:signature   isTokenEnabled(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isTokenEnabled(address arg0) public view returns (bool) {
        require(true);
        return storage_map_i[arg0].field_0;
    }
    
    /// @custom:selector    0x93757526
    /// @custom:signature   nonces() public view returns (uint256)
    function nonces() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0x3d0c45c6
    /// @custom:signature   quoteFee(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function quoteFee(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        if (0 - (arg1 * uint16(var_g) % type(uint256).max - uint16(var_g) * arg1 - (arg1 * uint16(var_g) % type(uint256).max < uint16(var_g) * arg1)) && (0x2710 > arg1 * uint16(var_g) % type(uint256).max - uint16(var_g) * arg1 - (arg1 * uint16(var_g) % type(uint256).max < uint16(var_g) * arg1) && arg1 - ((uint16(var_g) * arg1 - arg1 * uint16(var_g) % 0x2710) / 0x10 | (arg1 * uint16(var_g) % type(uint256).max - uint16(var_g) * arg1 - (arg1 * uint16(var_g) % type(uint256).max < uint16(var_g) * arg1) - (arg1 * uint16(var_g) % 0x2710 > uint16(var_g) * arg1)) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91 <= arg1)) {
            return abi.encodePacked(((uint16(var_g) * arg1 - arg1 * uint16(var_g) % 0x2710) / 0x10 | (arg1 * uint16(var_g) % type(uint256).max - uint16(var_g) * arg1 - (arg1 * uint16(var_g) % type(uint256).max < uint16(var_g) * arg1) - (arg1 * uint16(var_g) % 0x2710 > uint16(var_g) * arg1)) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91, arg1 - ((uint16(var_g) * arg1 - arg1 * uint16(var_g) % 0x2710) / 0x10 | (arg1 * uint16(var_g) % type(uint256).max - uint16(var_g) * arg1 - (arg1 * uint16(var_g) % type(uint256).max < uint16(var_g) * arg1) - (arg1 * uint16(var_g) % 0x2710 > uint16(var_g) * arg1)) * 0x1000000000000000000000000000000000000000000000000000000000000000) * 0xbc01a36e2eb1c432ca57a786c226809d495182a9930be0ded288ce703afb7e91, address(var_k));
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x18dfbdce
    /// @custom:signature   Unresolved_18dfbdce(uint256 arg0, uint16 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_18dfbdce(uint256 arg0, uint16 arg1, address arg2) public {
        require(true);
        require(storage_map_j[var_k][msg.sender].field_0, CustomError_e2517d3f());
        require(store_d, CustomError_8dfc202b());
        require(0 - arg0, CustomError_ca4ca710());
        require(arg1 <= 0x01f4, CustomError_3329f932());
        require(address(this) != arg2, CustomError_768dc598());
        storage_map_h[arg0] = (uint16(var_g) | storage_map_h[arg0] & 0xffffffffffffffffffff00000000000000000000000000000000000000000000 | 0x010000 * address(var_h)) & 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff | 0x0100000000000000000000000000000000000000000000 * var_i;
        emit FeeConfigUpdated(arg0, arg2, arg1);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_j[arg0].field_1;
    }
    
    /// @custom:selector    0x2f29d581
    /// @custom:signature   Unresolved_2f29d581() public
    function Unresolved_2f29d581() public {
        require(0x64 <= msg.data.length);
        require(storage_map_j[0][msg.sender].field_0, CustomError_e2517d3f());
        require(store_d, CustomError_8dfc202b());
        uint256 var_d = msg.data[0x04:0x04 + 0x60];
        if (0 >= 0x03) {
            if (0 >= 0x03) {
                if (0 >= 0x03) {
                    validatorSetNonce += 0x01;
                    emit Event_05c1a30a(0x01 + validatorSetNonce, 0);
                } else {
                    if (0 < 0x03 && 0 < 0x03) {
                        store_k = var_g | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
                        if (0 < 0x03) {
                            storage_map_l[var_g] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[var_g];
                        }
                    }
                }
            } else {
                if (0 < 0x03) {
                    storage_map_l[store_m] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[store_m];
                }
            }
        } else {
            if (0 < 0x03) {
                require(address(var_d), CustomError_11d5c560());
                if (0 < 0x03) {
                    require(address(var_d) - address(var_d), CustomError_41fe18cc());
                }
            }
        }
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public pure {
        require(false, CustomError_2e6b8d0b());
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public pure {
        require(false, CustomError_2e6b8d0b());
    }
    
    /// @custom:selector    0x3a9fb75c
    /// @custom:signature   Unresolved_3a9fb75c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3a9fb75c(uint256 arg0) public {
        require(storage_map_j[var_d][msg.sender].field_0, CustomError_e2517d3f());
        require(store_d, CustomError_8dfc202b());
        require(0 - arg0, CustomError_ca4ca710());
        storage_map_h[arg0] = 0xffffffffffffffffff0000000000000000000000000000000000000000000000 & storage_map_h[arg0];
        emit Event_0e22461e(arg0);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(storage_map_j[0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a][msg.sender].field_0, CustomError_e2517d3f());
        require(store_d, CustomError_8dfc202b());
        store_d = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
        emit Event_5db9ee0a(var_d);
    }
    
    /// @custom:selector    0x580e20e2
    /// @custom:signature   Unresolved_580e20e2(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_580e20e2(uint256 arg0) public view returns (uint256) {
        return storage_map_n[arg0];
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_d;
    }
    
    /// @custom:selector    0x7570bbc6
    /// @custom:signature   Unresolved_7570bbc6(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7570bbc6(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(storage_map_j[0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a][msg.sender].field_0, CustomError_e2517d3f());
        require(!store_d, CustomError_d93c0665());
        store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
        emit Event_62e78cea(var_d);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_o & 0x01) - (store_o >> 0x01 < 0x20) && (store_o & 0x01) - (store_o >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x8bb8a54a
    /// @custom:signature   Unresolved_8bb8a54a(uint16 arg0, address arg1) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8bb8a54a(uint16 arg0, address arg1) public {
        require(true);
        address var_a = var_d;
        require(storage_map_j[var_a][msg.sender].field_0, CustomError_e2517d3f());
        require(store_d, CustomError_8dfc202b());
        require(arg0 <= 0x01f4, CustomError_3329f932());
        require(address(this) != arg1, CustomError_768dc598());
        store_c = arg1 * 0x010000 | (arg0 | store_c & 0xffffffffffffffffffff00000000000000000000000000000000000000000000);
        emit Event_1778ecee(arg1, arg0);
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_j[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xbebe34b4
    /// @custom:signature   Unresolved_bebe34b4(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bebe34b4(uint256 arg0) public view returns (bool) {
        return storage_map_p[arg0].field_0;
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public pure {
        require(false, CustomError_2e6b8d0b());
    }
    
    /// @custom:selector    0xe6a25846
    /// @custom:signature   Unresolved_e6a25846(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e6a25846(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xeaac2925
    /// @custom:signature   Unresolved_eaac2925(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eaac2925(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xfacd743b
    /// @custom:signature   Unresolved_facd743b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_facd743b(address arg0) public view returns (bool) {
        require(true);
        return storage_map_l[arg0].field_0;
    }
    
    /// @custom:selector    0xfeaef9bd
    /// @custom:signature   Unresolved_feaef9bd(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_feaef9bd(address arg0, uint256 arg1) public {
        require(true);
        require(storage_map_j[0x9e262e26e9d5bf97da5c389e15529a31bb2b13d89967a4f6eab01792567d5fd6][msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, CustomError_d92e233d());
        storage_map_i[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_i[arg0];
        emit TokenEnabled(arg0, arg1);
    }
    
    /// @custom:selector    0xca1e7819
    /// @custom:signature   validators() public view returns (bytes memory)
    function validators() public view returns (bytes memory) {
        return ;
    }
}