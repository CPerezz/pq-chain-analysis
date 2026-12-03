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
    uint256 public constant QUOTE_TYPEHASH = 94769975390553017056455666983905497122998431120530544866026851963615615813171;
    uint256 public constant unresolved_174b2ffb = 822291337650735814848589760912749869912345848641;
    uint256 public constant unresolved_51d1f33f = 1;
    uint256 public constant unresolved_58e9ea7c = 1000;
    bytes public constant unresolved_84b0196e = 0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000009577261784d616b65720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000132000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    uint256 public constant unresolved_a07707d1 = 2;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_s; // storage slot: 0x00
    address store_t; // storage slot: 0x01
    bytes32 store_r; // storage slot: 0x01
    address public unresolved_238ac933; // storage slot: 0x04
    bytes32 store_q; // storage slot: 0x04
    address store_p; // storage slot: 0x05
    bytes32 store_c; // storage slot: 0x05
    bytes store_k; // storage slot: 0x06
    uint24 store_h; // storage slot: 0x06
    uint32 store_i; // storage slot: 0x06
    uint56 store_f; // storage slot: 0x06
    uint56 store_g; // storage slot: 0x06
    uint56 store_j; // storage slot: 0x06
    uint8 store_e; // storage slot: 0x06
    uint256 tunresolved_8da5cb5b; // storage slot: unknown
    
    mapping(address => uint8) storage_map_d; // storage slot: 0x07
    mapping(address => bytes32) storage_map_l; // storage slot: 0x08
    mapping(address => bytes32) storage_map_n; // storage slot: 0x09
    mapping(address => bytes32) storage_map_o; // storage slot: 0x0a
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x0b
    
    error CustomError_00000000();
    event Event_2113bff9();
    event Event_3f55de12();
    event Event_62e78cea();
    event Event_7b09c29f();
    event Event_82838371();
    event Event_8be0079c();
    event Event_cd5c35b1();
    event Event_cedfa442();
    event NoncesInvalidated(uint256, uint256);
    event OperatorSet(address);
    event OwnershipTransferStarted(address, address);
    event SignerSet(address);
    event Unpaused();
    
    /// @custom:selector    0x2bce68d2
    /// @custom:signature   invalidateNonces(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function invalidateNonces(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(msg.sender == unresolved_8da5cb5b, CustomError_7c214f04());
        storage_map_b[arg0] = storage_map_b[arg0] | arg1;
        emit NoncesInvalidated(arg0, arg1);
    }
    
    /// @custom:selector    0xb3ab15fb
    /// @custom:signature   setOperator(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOperator(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_c = store_c & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | var_c;
        emit OperatorSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x62c06767
    /// @custom:signature   sweep(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function sweep(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg1, CustomError_d92e233d());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_e); // call
        if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
            require(!(!success & 0x01));
            require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
        } else {
            require(success, CustomError_5274afe7());
        }
        emit Event_7b09c29f(arg0, arg1, arg2);
        return ;
    }
    
    /// @custom:selector    0x010db42c
    /// @custom:signature   Unresolved_010db42c(address arg0) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_010db42c(address arg0) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (!(var_c + 0xc0 > 0xffffffffffffffff | var_c + 0xc0 < var_c)) {
            uint256 var_c = var_c + 0xc0;
            var_j = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_72;
            if (!storage_map_d[arg0].field_72) {
                return abi.encodePacked(0x0de0b6b3a7640000, 0);
            } else {
                (bool success, bytes memory ret0) = address(var_j).Unresolved_feaf968c(var_m); // staticcall
                require(success);
                if (success) {
                    if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                        uint256 var_c = var_c + 0xa0;
                        require(var_c + 0xa0 - var_c >= 0xa0);
                        require(!(var_n - uint80(var_n)));
                        require(var_o - uint80(var_o));
                    }
                } else {
                    if (0 > 0) {
                        if (0x12 - uint8(var_o) <= 0x12 && (0x12 - uint8(var_o) <= 0x4d && 0 * 0x0a ** (0x12 - uint8(var_o)) / 0 == 0x0a ** (0x12 - uint8(var_o)) | !0)) {
                            return abi.encodePacked(0 * 0x0a ** (0x12 - uint8(var_o)), 0);
                        }
                    } else {
                        return abi.encodePacked(0, 0);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x0fb65d45
    /// @custom:signature   Unresolved_0fb65d45(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0fb65d45(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - arg4));
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        if (!(var_b + 0xe0 > 0xffffffffffffffff | var_b + 0xe0 < var_b)) {
            uint256 var_b = var_b + 0xe0;
            require(!var_k, CustomError_1309a563());
            require(msg.sender, CustomError_a31b3822());
            require(storage_map_l[tx.origin].field_0, CustomError_d140b6bf());
            require(arg2, CustomError_b4c5f223());
            require(arg4, CustomError_d92e233d());
            require(arg1 != arg0, CustomError_201b580a());
            if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                uint256 var_b = var_b + 0xc0;
                var_m = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0;
                var_n = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_8;
                var_o = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_16;
                var_p = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_32;
                var_q = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_64;
                var_r = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_72;
                if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                    uint256 var_b = var_b + 0xc0;
                    require(storage_map_d[arg1].field_0, CustomError_1931ea85());
                    (bool success, bytes memory ret0) = address(address(var_z)).Unresolved_feaf968c(var_aa); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_b + 0xa0 > 0xffffffffffffffff | var_b + 0xa0 < var_b)) {
                            uint256 var_b = var_b + 0xa0;
                            require(var_b + 0xa0 - var_b >= 0xa0);
                            require(!(var_k - uint80(var_k)));
                            require(var_ab - uint80(var_ab));
                        }
                    } else {
                        require(0 > 0, CustomError_b0171a5d());
                        if (0 <= uint32(var_ac)) {
                            require(block.timestamp <= uint32(var_ac), CustomError_19abf40e());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x275b67b2
    /// @custom:signature   Unresolved_275b67b2(address arg0, uint256 arg1, uint16 arg2, uint32 arg3, address arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint16", "bytes2", "int16"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_275b67b2(address arg0, uint256 arg1, uint16 arg2, uint32 arg3, address arg4) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(!(arg4 - arg4));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        require(arg2 <= 0x03e8, CustomError_9e277b52());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_313ce567(var_d); // staticcall
        require(success);
        if (!success) {
            require(0 <= 0x12, CustomError_8ad8cb20());
            require(arg4, CustomError_b0171a5d());
            require(arg3, CustomError_b0171a5d());
            (bool success, bytes memory ret0) = address(var_k).Unresolved_313ce567(var_d); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e >= 0x20);
                    require(var_f - uint8(var_f));
                }
            } else {
                require(0 <= 0x12, CustomError_b0171a5d());
                if (!(var_e + 0xc0 > 0xffffffffffffffff | var_e + 0xc0 < var_e)) {
                    storage_map_d[arg0] = uint8(var_f) | storage_map_d[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                    storage_map_d[arg0] = ((0xffffffffffffffffffffffffffffffffffffffffffffffff00000000000000ff & storage_map_d[arg0] | var_m << 0x08 & 0xff00) & 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff | var_n << 0x10 & 0xffff0000) & 0xffffff0000000000000000000000000000000000000000ffffffffffffffffff | var_o << 0x20 & 0xffffffff00000000 | var_p << 0x40 & 0xff0000000000000000 | var_q << 0x48 & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000;
                    emit Event_cd5c35b1(arg0, arg1, 0, arg2, arg3, arg4, 0);
                }
            }
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d == address(this)) {
            if (block.chainid != 0x01) {
                if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                    uint256 var_g = var_g + 0xc0;
                    return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
                }
            } else {
                return 0xf653331a3c7d6f7f9e52c9081d025392cda43a69308d577b0495747a092f7b12;
            }
        } else {
            return 0xf653331a3c7d6f7f9e52c9081d025392cda43a69308d577b0495747a092f7b12;
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_k = store_k & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Unpaused();
    }
    
    /// @custom:selector    0x476a415a
    /// @custom:signature   Unresolved_476a415a(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_476a415a(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        storage_map_n[var_d] = uint8(arg1) | storage_map_n[var_d] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_3f55de12(arg0, arg1);
    }
    
    /// @custom:selector    0x56242fad
    /// @custom:signature   Unresolved_56242fad(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_56242fad(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!(arg4 - arg4));
        require(!(arg5 - arg5));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        require(msg.sender == unresolved_8da5cb5b, CustomError_7c214f04());
        if (!(var_b + 0xe0 > 0xffffffffffffffff | var_b + 0xe0 < var_b)) {
            uint256 var_b = var_b + 0xe0;
            require(!var_k, CustomError_1309a563());
            require(storage_map_n[arg4].field_0, CustomError_9c105e3e());
            require(storage_map_o[arg5].field_0, CustomError_48cbf26d());
            require(arg1, CustomError_b4c5f223());
            require(arg0 != arg2, CustomError_201b580a());
            if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                uint256 var_b = var_b + 0xc0;
                var_m = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_0;
                var_n = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_8;
                var_o = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_16;
                var_p = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_32;
                var_q = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_64;
                var_r = storage_map_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_72;
                if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                    uint256 var_b = var_b + 0xc0;
                    require(storage_map_d[arg0].field_0, CustomError_1931ea85());
                    (bool success, bytes memory ret0) = address(address(var_z)).Unresolved_feaf968c(var_aa); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_b + 0xa0 > 0xffffffffffffffff | var_b + 0xa0 < var_b)) {
                            uint256 var_b = var_b + 0xa0;
                            require(var_b + 0xa0 - var_b >= 0xa0);
                            require(!(var_k - uint80(var_k)));
                            require(var_ab - uint80(var_ab));
                        }
                    } else {
                        require(0 > 0, CustomError_b0171a5d());
                        if (0 <= uint32(var_ac)) {
                            require(block.timestamp <= uint32(var_ac), CustomError_19abf40e());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x570ca735
    /// @custom:signature   Unresolved_570ca735() public view returns (address)
    function Unresolved_570ca735() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_p;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_e;
    }
    
    /// @custom:selector    0x5d00bb12
    /// @custom:signature   Unresolved_5d00bb12(bool arg0) public view returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_5d00bb12(bool arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        bytes32 var_c = 0x01 << uint8(arg0) & storage_map_b[arg0 >> 0x08];
        return var_c;
    }
    
    /// @custom:selector    0x63043d32
    /// @custom:signature   Unresolved_63043d32(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_63043d32(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_n[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_q = var_c | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
        emit SignerSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_r = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
        store_s = store_s & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        return ;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(store_t - msg.sender), CustomError_118cdaa7());
        store_r = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
        store_s = msg.sender | store_s & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
        return ;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable returns (uint256)
    function Unresolved_8456cb59() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == unresolved_8da5cb5b, CustomError_7c214f04());
        store_k = store_k & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x85ea8366
    /// @custom:signature   Unresolved_85ea8366(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_85ea8366(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        storage_map_o[var_d] = uint8(arg1) | storage_map_o[var_d] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_cedfa442(arg0, arg1);
        return ;
    }
    
    /// @custom:selector    0x860aefcf
    /// @custom:signature   Unresolved_860aefcf() public view returns (bytes memory)
    function Unresolved_860aefcf() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_a + 0xe0 > 0xffffffffffffffff | var_a + 0xe0 < var_a) && (!uint56(var_k) | 0xe8d4a51000 == uint56(var_k) * 0xe8d4a51000 / uint56(var_k) && (!uint56(var_l) | 0xe8d4a51000 == uint56(var_l) * 0xe8d4a51000 / uint56(var_l) && !uint24(var_m) | 0xe8d4a51000 == uint24(var_m) * 0xe8d4a51000 / uint24(var_m)))) {
            return abi.encodePacked(uint56(var_k) * 0xe8d4a51000, uint56(var_l) * 0xe8d4a51000, uint24(var_q), uint24(var_m) * 0xe8d4a51000);
        }
    }
    
    /// @custom:selector    0x9537bee2
    /// @custom:signature   Unresolved_9537bee2(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9537bee2(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_b[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xa2610d93
    /// @custom:signature   Unresolved_a2610d93(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a2610d93(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_l[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xb10bf6d7
    /// @custom:signature   Unresolved_b10bf6d7(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_b10bf6d7(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - arg4));
        require(!(arg5 - arg5));
        if (!(var_l + 0x0160 > 0xffffffffffffffff | var_l + 0x0160 < var_l)) {
            uint256 var_l = var_l + 0x0160;
            if (0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d == address(this)) {
                if (block.chainid != 0x01) {
                    if (!(var_l + 0xc0 > 0xffffffffffffffff | var_l + 0xc0 < var_l)) {
                        uint256 var_l = var_l + 0xc0;
                        return 0xa0;
                    }
                } else {
                    var_t = keccak256(memory[var_l:var_l + 0x42]);
                    return var_t;
                }
            } else {
                var_t = keccak256(memory[var_l:var_l + 0x42]);
                return var_t;
            }
        }
    }
    
    /// @custom:selector    0xb8631e7c
    /// @custom:signature   Unresolved_b8631e7c(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, bool arg7, uint0 arg8, uint256 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint0", "bytes0", "int0"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_b8631e7c(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, bool arg7, uint0 arg8, uint256 arg9, uint256 arg10) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0160);
        require(0x0120 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length);
        require(arg9 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg9] <= 0xffffffffffffffff);
        require(!tunresolved_8da5cb5b, CustomError_3ee5aeb5());
        tunresolved_8da5cb5b = 0x01;
        if (!(var_b + 0xe0 > 0xffffffffffffffff | var_b + 0xe0 < var_b)) {
            uint256 var_b = var_b + 0xe0;
            require(!var_k, CustomError_1309a563());
            require(block.timestamp <= arg6, CustomError_203d82d8());
            require(!(arg4 - arg4));
            require(!(msg.sender - arg4), CustomError_9ce45e3c());
            require(!(arg5 - arg5));
            require(arg5, CustomError_d92e233d());
            require(arg8 & 0x01, CustomError_d140b6bf());
            require(storage_map_l[tx.origin].field_0, CustomError_d140b6bf());
            require(arg10, CustomError_b4c5f223());
            require(arg10 <= arg2, CustomError_b4c5f223());
            require(arg10 == arg2, CustomError_b4c5f223());
            require(!(arg0 - address(arg0)));
            require(!(arg1 - arg1));
            require(!(arg4 - arg4));
            require(!(arg5 - arg5));
            if (!(var_b + 0x0160 > 0xffffffffffffffff | var_b + 0x0160 < var_b)) {
                uint256 var_b = var_b + 0x0160;
                if (0x1a6a47f4080eaa48ee66aaa8893c3ae9edd0553d == address(this)) {
                    if (block.chainid != 0x01) {
                        if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                            uint256 var_b = var_b + 0xc0;
                            if (!unresolved_238ac933) {
                                require(unresolved_238ac933, CustomError_5cd5d233());
                                require(!(storage_map_b[arg7 >> 0x08] & 0x01 << uint8(arg7)), CustomError_1f6d5aef());
                                storage_map_b[arg7 >> 0x08] = storage_map_b[arg7 >> 0x08] | 0x01 << uint8(arg7);
                                if (0 == (arg10 == arg2)) {
                                    if (arg3 * arg10 % type(uint256).max - arg3 * arg10 == (arg3 * arg10 % type(uint256).max < arg3 * arg10) && arg2) {
                                        require(!(arg0 - address(arg0)));
                                        require(!(arg1 - arg1));
                                        require(arg1 != address(arg0), CustomError_201b580a());
                                        if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                                            uint256 var_b = var_b + 0xc0;
                                            if (!(var_b + 0xc0 > 0xffffffffffffffff | var_b + 0xc0 < var_b)) {
                                                uint256 var_b = var_b + 0xc0;
                                                require(storage_map_d[arg1].field_0, CustomError_1931ea85());
                                                (bool success, bytes memory ret0) = address(address(var_as)).Unresolved_feaf968c(var_at); // staticcall
                                                require(success);
                                                if (success) {
                                                    if (!(var_b + 0xa0 > 0xffffffffffffffff | var_b + 0xa0 < var_b)) {
                                                        uint256 var_b = var_b + 0xa0;
                                                        require(var_b + 0xa0 - var_b >= 0xa0);
                                                        require(!(var_k - uint80(var_k)));
                                                        require(var_au - uint80(var_au));
                                                    }
                                                } else {
                                                    require(0 > 0, CustomError_b0171a5d());
                                                    if (0 <= uint32(var_av)) {
                                                        require(block.timestamp <= uint32(var_av), CustomError_19abf40e());
                                                    }
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    require(!(arg0 - address(arg0)));
                                    require(arg1 - arg1, CustomError_201b580a());
                                }
                            }
                        }
                    } else {
                        if (!unresolved_238ac933) {
                            require(unresolved_238ac933, CustomError_5cd5d233());
                            require(!(storage_map_b[arg7 >> 0x08] & 0x01 << uint8(arg7)), CustomError_1f6d5aef());
                            bytes32 var_a = arg7 >> 0x08;
                            storage_map_b[var_a] = storage_map_b[var_a] | 0x01 << uint8(arg7);
                            if (0 == (arg10 == arg2)) {
                                if (arg3 * arg10 % type(uint256).max - arg3 * arg10 == (arg3 * arg10 % type(uint256).max < arg3 * arg10) && arg2) {
                                    require(!(arg0 - address(arg0)));
                                    require(arg1 - arg1, CustomError_201b580a());
                                }
                            } else {
                                require(!(arg0 - address(arg0)));
                                require(arg1 - arg1, CustomError_201b580a());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe2898eae
    /// @custom:signature   Unresolved_e2898eae(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e2898eae(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_o[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_t;
    }
    
    /// @custom:selector    0xe5f87878
    /// @custom:signature   Unresolved_e5f87878(address arg0, uint96 arg1, uint32 arg2, uint64 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["uint96", "bytes12", "int96"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    function Unresolved_e5f87878(address arg0, uint96 arg1, uint32 arg2, uint64 arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        if (!(var_c + 0x80 > 0xffffffffffffffff | var_c + 0x80 < var_c)) {
            uint256 var_c = var_c + 0x80;
            require(!(arg0 - uint128(arg0)));
            require(!(arg1 - arg1));
            require(!(arg2 - arg2));
            require(!(arg3 - arg3));
            if (uint32(var_h)) {
                require(uint32(var_h) > 0xffffff, CustomError_2111a9e0());
                require(uint32(var_h) <= 0xffffff, CustomError_2111a9e0());
                if (!(var_c + 0xe0 > 0xffffffffffffffff | var_c + 0xe0 < var_c)) {
                    store_k = uint8(var_r) | store_k & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                    store_k = 0xffffff0000000000000000000000000000000000000000000000000000000000 & uint64(var_q) / 0xe8d4a51000 << 0xe8 | (0xffffffffffffff00000000000000000000000000000000000000000000 & var_s << 0xb0 | (0xffffffff000000000000000000000000000000000000 & var_t << 0x90 | (0xffffff000000000000000000000000000000 & var_h << 0x78 | (0xffffffffffffff0000000000000000 & uint96(var_p) / 0xe8d4a51000 << 0x40 | (0xffffffffffffff00 & uint128(arg0) / 0xe8d4a51000 << 0x08 | store_k)))));
                    if (0xe8d4a51000 == uint128(arg0) / 0xe8d4a51000 * 0xe8d4a51000 / (uint128(arg0) / 0xe8d4a51000) | !(uint128(arg0) / 0xe8d4a51000) && (!(uint96(var_p) / 0xe8d4a51000) | 0xe8d4a51000 == uint96(var_p) / 0xe8d4a51000 * 0xe8d4a51000 / (uint96(var_p) / 0xe8d4a51000) && !(uint64(var_q) / 0xe8d4a51000) | 0xe8d4a51000 == uint64(var_q) / 0xe8d4a51000 * 0xe8d4a51000 / (uint64(var_q) / 0xe8d4a51000))) {
                        emit Event_82838371(uint128(uint128(arg0) / 0xe8d4a51000 * 0xe8d4a51000), uint96(uint96(var_p) / 0xe8d4a51000 * 0xe8d4a51000), uint32(var_h), uint64(uint64(var_q) / 0xe8d4a51000 * 0xe8d4a51000));
                        return ;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_r = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_r;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
        return ;
    }
    
    /// @custom:selector    0xf6d21fef
    /// @custom:signature   Unresolved_f6d21fef(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f6d21fef(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        storage_map_l[var_d] = uint8(arg1) | storage_map_l[var_d] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_2113bff9(arg0, arg1);
        return ;
    }
    
    /// @custom:selector    0xfa8e85ce
    /// @custom:signature   Unresolved_fa8e85ce() public view returns (bytes memory)
    function Unresolved_fa8e85ce() public view returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (!(var_a + 0xe0 > 0xffffffffffffffff | var_a + 0xe0 < var_a) && !uint56(var_k) | 0xe8d4a51000 == uint56(var_k) * 0xe8d4a51000 / uint56(var_k)) {
            return abi.encodePacked(uint32(var_m), uint56(var_k) * 0xe8d4a51000);
        }
    }
    
    /// @custom:selector    0xfe136c4e
    /// @custom:signature   Unresolved_fe136c4e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fe136c4e(address arg0) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
    }
}