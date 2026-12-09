// heimdall 0.9.2 decompile of 0x82339f7bcf6312407b33bcdb5989058447ac7b9a, runtime code read at block 26,588,000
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
    uint256 public constant DRAND_DELAY = 60;
    uint256 public constant K = 16;
    uint256 public constant MASQ = 172734706710194251822411769912115057140974709476;
    uint256 public constant MAX_POST = 560;
    uint256 public constant TIP_CAP = 100000000;
    uint256 public constant unresolved_979c80df = 10000000000000000000000;
    uint256 public constant STAMP = 4000000000000000;
    uint256 public constant DENOM_1 = 1000000000000000000000000;
    uint256 public constant unresolved_04a84666 = 14344222610835545397569701678919156845479383663599983737830771869811609566871;
    uint256 public constant BEACON = 722010153662635073232189250734582565378730803397;
    uint256 public constant MAX_LETTER = 608;
    uint256 public constant unresolved_967fdfe7 = 12000;
    uint256 public constant KIND_POST = 1;
    uint256 public constant unresolved_1b88705d = 2;
    uint256 public constant WALK = 256;
    uint256 public constant unresolved_c013b189 = 2592000;
    uint256 public constant SQUARE = 1346098897007844799048438356909071684233988651271;
    uint256 public constant KIND_LETTER = 3;
    
    uint256 public unresolved_f8881c45;
    mapping(bytes32 => bytes32) storage_map_i;
    uint256 public unresolved_2ab1e02b;
    mapping(bytes32 => bytes32) storage_map_j;
    bytes32 store_m;
    uint256 public unresolved_e726e3bb;
    bytes32 store_a;
    uint256 public refunded;
    bytes32 store_b;
    bytes32 store_h;
    bytes1 storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03];
    uint256 store_g;
    bytes32 store_l;
    mapping(bytes32 => bytes32) storage_map_d;
    uint256 public burned;
    bytes1 storage_map_j[bytes1(storage_map_d[var_a] >> 0xa0)];
    
    event Event_6f414b43();
    event Event_f72f40f0();
    error BadLength();
    event Event_78ad27b6();
    event Finalized(uint256, uint256, uint256, uint256);
    event Withdrawn(bytes32, address);
    
    /// @custom:selector    0xc1da4e4a
    /// @custom:signature   stranded() public view returns (uint256)
    function stranded() public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (store_a > (store_a + store_b)) {
            if (!(!store_a + store_b) | (0x0e35fa931a0000 == (((store_a + store_b) * 0x0e35fa931a0000) / (store_a + store_b)))) {
                if (((store_a + store_b) * 0x0e35fa931a0000) > (((store_a + store_b) * 0x0e35fa931a0000) + unresolved_f8881c45)) {
                    if (!address(this).balance > (((store_a + store_b) * 0x0e35fa931a0000) + unresolved_f8881c45)) {
                        return 0;
                        if (address(this).balance - (((store_a + store_b) * 0x0e35fa931a0000) + unresolved_f8881c45) > address(this).balance) {
                            return address(this).balance - (((store_a + store_b) * 0x0e35fa931a0000) + unresolved_f8881c45);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x0c2e63f4
    /// @custom:signature   Unresolved_0c2e63f4(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0c2e63f4(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x63798fe1
    /// @custom:signature   member(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function member(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        var_a = arg1;
        var_a = arg2;
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x6d94e87e
    /// @custom:signature   Unresolved_6d94e87e(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6d94e87e(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg2 > 0xffffffffffffffff);
        require(!(arg2 + 0x23) < msg.data.length);
        require(arg2 > 0xffffffffffffffff);
        require(((arg2 + (arg2)) + 0x24) > msg.data.length);
        var_a = arg1;
        require(bytes1(storage_map_d[var_a] >> 0x80) - 0x01);
        require(uint40(storage_map_d[var_a] >> 0x58) > (uint40(storage_map_d[var_a] >> 0x58) + 0x278d00));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp > (uint40(storage_map_d[var_a] >> 0x58) + 0x278d00));
        var_a = arg1;
        require(!bytes1(storage_map_d[var_a] >> 0x80));
        require(uint40(storage_map_d[var_a] >> 0x58) > (uint40(storage_map_d[var_a] >> 0x58) + 0x3c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_e = (uint40(storage_map_d[var_a] >> 0x58)) + 0x3c;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).Unresolved_0e5a4ff3(var_e); // staticcall
        var_e = 0;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).Unresolved_062af405(var_e); // staticcall
        var_e = 0;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).Unresolved_51eef2d6(var_e); // staticcall
        if (((var_n + 0xa0) > 0xffffffffffffffff) | ((var_n + 0xa0) < var_n)) {
            uint256 var_n = var_n + 0xa0;
            var_a = arg1;
            storage_map_d[var_a] = keccak256(var_o);
            storage_map_d[var_a] = (uint248(storage_map_d[var_a])) | 0x0200000000000000000000000000000000;
            emit Finalized(arg0, arg1, uint48(storage_map_d[var_a]), keccak256(var_o));
            return ;
            require(((var_n + 0xa0) > 0xffffffffffffffff) | ((var_n + 0xa0) < var_n));
        }
        require(0x20 > ret0.length);
        require(((var_n + 0x20) > 0xffffffffffffffff) | ((var_n + 0x20) < var_n));
        var_n = var_n + 0x20;
        require(((var_n + 0x20) - var_n) < 0x20);
        uint256 var_f = 0;
        var_g = 0x40;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).randomness(var_f, var_g); // staticcall
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x88ec0651
    /// @custom:signature   roundOf(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function roundOf(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        var_a = arg1;
        require(!bytes1(storage_map_d[var_a] >> 0x80));
        require(uint40(storage_map_d[var_a] >> 0x58) > (uint40(storage_map_d[var_a] >> 0x58) + 0x3c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_e = (uint40(storage_map_d[var_a] >> 0x58)) + 0x3c;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).Unresolved_0e5a4ff3(var_e); // staticcall
        var_e = 0;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).Unresolved_062af405(var_e); // staticcall
        return abi.encodePacked(0, 0);
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        return abi.encodePacked(0, var_g.length);
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xa733caae
    /// @custom:signature   Unresolved_a733caae(uint256 arg0, uint256 arg1, uint0 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    function Unresolved_a733caae(uint256 arg0, uint256 arg1, uint0 arg2) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60, CustomError_abf0f034());
        require(0x01 < arg1, CustomError_abf0f034());
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_abf0f034());
        require(0x02 < arg1, CustomError_abf0f034());
        require(0x01 == 0x01, CustomError_abf0f034());
        require(0 > 0x01, CustomError_abf0f034());
        require(0 < 0x0100, CustomError_abf0f034());
        if (0 < 0x04) {
            require(0 < 0x04);
            return ((arg2 >> 0) << 0) | (0 & (arg2));
            require(((arg2 >> 0) << 0) | (0 & (arg2)) < arg1);
            require(((var_g + (uint248((((var_g + 0x20) + 0x60) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((((var_g + 0x20) + 0x60) - var_g) + 0x1f))) < var_g));
        }
    }
    
    /// @custom:selector    0xb07c411f
    /// @custom:signature   used(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function used(bytes32 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_d[var_a]));
    }
    
    /// @custom:selector    0xce46e936
    /// @custom:signature   Unresolved_ce46e936(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_ce46e936(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(0xa4 > msg.data.length);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(0x0104 > msg.data.length, CustomError_b5dfd9e5());
        require(transient[0], CustomError_b5dfd9e5());
        transient[0] = 0x01;
        require(!arg0, CustomError_e3d0c239());
        require(0x01 == arg0, CustomError_e3d0c239());
        require(msg.value - 0x0e35fa931a0000, CustomError_e3d0c239());
        var_a = var_a;
        require(arg1 < var_a, CustomError_e3d0c239());
        require(!(!arg1 < var_a), CustomError_e3d0c239());
        require(!(arg1 < var_a), CustomError_e3d0c239());
        require(!0, CustomError_e3d0c239());
        require(arg5 < 0x40, CustomError_e3d0c239());
        require(!(!(arg5) < 0x40), CustomError_e3d0c239());
        require(!(arg5 < 0x40), CustomError_e3d0c239());
        require(!0, CustomError_e3d0c239());
        var_a = var_a;
        require(arg6 < var_a, CustomError_e3d0c239());
        require(!(arg6 < var_a), CustomError_e3d0c239());
        require(!0, CustomError_e3d0c239());
        require(((var_g + (uint248((((var_g + 0x20) + 0x80) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((((var_g + 0x20) + 0x80) - var_g) + 0x1f))) < var_g), CustomError_e3d0c239());
        uint248 var_g = var_g + (uint248((((var_g + 0x20) + 0x80) - var_g) + 0x1f));
        var_a = keccak256(var_i);
        require(storage_map_d[var_a], CustomError_e3d0c239());
        require(!arg0 < 0x02);
        var_a = uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03));
        require(!(uint48(storage_map_d[var_a])) < 0x10);
        require(!(block.timestamp / 0x015180) > (uint40(storage_map_d[var_a] >> 0x30) / 0x015180));
        var_a = uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03));
        require(uint48(storage_map_d[var_a]) > (uint48(storage_map_d[var_a]) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = (uint40(block.timestamp << 0x30)) | (uint48(storage_map_d[var_a] + 0x01) | (uint168(storage_map_d[var_a])));
        var_a = uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03));
        var_a = uint48(storage_map_d[var_a]);
        storage_map_d[var_a] = keccak256(var_i);
        var_a = keccak256(var_i);
        storage_map_d[var_a] = 0x01000000000000000000000000000000000000000000 | ((uint48(storage_map_d[var_a]) << 0xd0) | ((uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)) << 0xb0) | (msg.sender | (arg0 << 0xa0))));
        unresolved_2ab1e02b = unresolved_2ab1e02b + 0x0e35fa931a0000;
        require(!arg0 < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_h = 0x01 + (store_h);
        address var_l = msg.sender;
        (bool success, bytes memory ret0) = address(0x1e41b12fd26afdb9b0fe208e87d495f56e8b6ae4).Unresolved_23b872dd(var_l); // call
        emit Event_78ad27b6(arg0, uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)), msg.sender, uint48(storage_map_d[var_a]));
        transient[0] = 0;
        return ;
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - var_g.length);
        emit Event_78ad27b6(arg0, uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)), msg.sender, uint48(storage_map_d[var_a]));
        transient[0] = 0;
        return ;
        require((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) > ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!(uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) | (0x015180 == ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) / ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = 0x0100000000000000000000000000000000 | (uint40(((((storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) << 0x58) | (uint208(storage_map_d[var_a])));
        require(uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)) > (uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)) + 0x01));
        require(!arg0 < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_g = (~(0xffffffff << (bytes1(arg0 << 0x02) << 0x03)) & (store_g)) | (uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03) + 0x01) << (bytes1(arg0 << 0x02) << 0x03));
        require((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) > ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_l = (((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).roundAt(var_l); // staticcall
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - (uint64(var_g.length)));
        if (uint48(storage_map_d[var_a]) < 0x10) {
        }
        var_a = var_a;
        require((var_a - arg6) > var_a, CustomError_84e81692());
        (bool success, bytes memory ret0) = address(0x07).adfepixw(); // staticcall
        if (arg1) {
            require(arg1, CustomError_0e8d5acd());
        }
        if (msg.value - 0x0e35fa931a0000) {
            require(msg.value - 0x0e35fa931a0000, CustomError_0e8d5acd());
        }
    }
    
    /// @custom:selector    0x5525f5d4
    /// @custom:signature   Unresolved_5525f5d4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5525f5d4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80, CustomError_b5dfd9e5());
        require(0x84 > msg.data.length, CustomError_b5dfd9e5());
        require(transient[0], CustomError_b5dfd9e5());
        transient[0] = 0x01;
        require(((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) < var_g), CustomError_6fba4e92());
        uint248 var_g = var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f));
        var_a = keccak256(var_i);
        require(address(storage_map_d[var_a]) == msg.sender, CustomError_6fba4e92());
        require(!(address(storage_map_d[var_a]) == msg.sender), CustomError_6fba4e92());
        var_a = 0x6fba4e9200000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_d[var_a] >> 0xa0) < 0x02), CustomError_abf0f034());
        var_a = uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03));
        require(!(uint48(storage_map_d[var_a]) < 0x10), CustomError_abf0f034());
        require(!((block.timestamp / 0x015180) > (uint40(storage_map_d[var_a] >> 0x30) / 0x015180)), CustomError_abf0f034());
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        require(0 == (!bytes1(storage_map_d[var_a] >> 0x80)), CustomError_abf0f034());
        require(0x02 - (bytes1(storage_map_d[var_a] >> 0x80)), CustomError_abf0f034());
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        require(0x01 < (uint48(storage_map_d[var_a])), CustomError_abf0f034());
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_abf0f034());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x02 < (uint48(storage_map_d[var_a])), CustomError_abf0f034());
        require(0x01 == 0x01, CustomError_abf0f034());
        require(0 > 0x01, CustomError_abf0f034());
        require(0 < 0x0100, CustomError_abf0f034());
        var_a = 0xabf0f03400000000000000000000000000000000000000000000000000000000;
        require(0 < 0x04, CustomError_28c5214b());
        require((((storage_map_d[var_a] >> 0xd0) >> 0) << 0) | (0 & (storage_map_d[var_a] >> 0xd0)) < (uint48(storage_map_d[var_a])), CustomError_28c5214b());
        require(!((uint40(storage_map_d[var_a]) / (uint48(storage_map_d[var_a] >> 0x04)) == 0x10) | (!uint48(storage_map_d[var_a] >> 0x04))), CustomError_28c5214b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((((storage_map_d[var_a] >> 0xd0) >> 0) << 0) | (0 & (storage_map_d[var_a] >> 0xd0)) < (uint40(storage_map_d[var_a]))), CustomError_28c5214b());
        var_a = keccak256(var_i);
        storage_map_d[var_a] = ((bytes1(storage_map_d[var_a] >> 0xa0) << 0xa0) | (address(storage_map_d[var_a])) | (uint32(storage_map_d[var_a] >> 0xb0) << 0xb0) | ((storage_map_d[var_a] >> 0xd0) << 0xd0)) | 0x02000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_d[var_a] >> 0xa0)) < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_j[bytes1(storage_map_d[var_a] >> 0xa0)] = (storage_map_j[bytes1(storage_map_d[var_a] >> 0xa0)]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        unresolved_e726e3bb = unresolved_e726e3bb + 0x0e35fa931a0000;
        require(!bytes1(storage_map_d[var_a] >> 0xa0));
        require(0x01 == (bytes1(storage_map_d[var_a] >> 0xa0)));
        address var_l = msg.sender;
        (bool success, bytes memory ret0) = address(0x1e41b12fd26afdb9b0fe208e87d495f56e8b6ae4).Unresolved_a9059cbb(var_l); // call
        (bool success, bytes memory ret0) = address(msg.sender).transfer(0x0e35fa931a0000);
        if (!ret0.length) {
            require(!ret0.length, CustomError_a0599bc2());
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_d[var_a] = storage_map_d[var_a] + 0x0e35fa931a0000;
            require(storage_map_d[var_a] > (storage_map_d[var_a] + 0x0e35fa931a0000), CustomError_a0599bc2());
            unresolved_f8881c45 = unresolved_f8881c45 + 0x0e35fa931a0000;
            emit Withdrawn(keccak256(var_i), msg.sender);
            transient[0] = 0;
            return ;
            emit Withdrawn(keccak256(var_i), msg.sender);
            transient[0] = 0;
            return ;
            require(unresolved_f8881c45 > (unresolved_f8881c45 + 0x0e35fa931a0000), CustomError_a0599bc2());
            require(ret0.length > 0xffffffffffffffff, CustomError_a0599bc2());
            require(((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_g), CustomError_a0599bc2());
        }
        var_a = 0xa0599bc200000000000000000000000000000000000000000000000000000000;
        if (((var_g + (uint248((((var_g + 0x20) + 0x60) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((((var_g + 0x20) + 0x60) - var_g) + 0x1f))) < var_g)) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(((var_g + (uint248((((var_g + 0x20) + 0x60) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248((((var_g + 0x20) + 0x60) - var_g) + 0x1f))) < var_g), CustomError_28c5214b());
        }
        require(uint40(storage_map_d[var_a] >> 0x58) > (uint40(storage_map_d[var_a] >> 0x58) + 0x278d00), CustomError_28c5214b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp > (uint40(storage_map_d[var_a] >> 0x58) + 0x278d00), CustomError_28c5214b());
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        if ((uint48(storage_map_d[var_a]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (uint48(storage_map_d[var_a]))) {
            require((uint48(storage_map_d[var_a]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (uint48(storage_map_d[var_a])));
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) > ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!(uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) | (0x015180 == ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) / ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = 0x0100000000000000000000000000000000 | (uint40(((((storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) << 0x58) | (uint208(storage_map_d[var_a])));
        require(uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)) > (uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_d[var_a] >> 0xa0)) < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] = (~(0xffffffff << (bytes1((storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)) & (storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03])) | (uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03) + 0x01) << (bytes1((storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03));
        require((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) > ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_l = (((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).roundAt(var_l); // staticcall
        emit Event_f72f40f0(bytes1(storage_map_d[var_a] >> 0xa0), uint32(store_l >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)), uint48(storage_map_d[var_a]), ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180, 0);
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        if (0 == (!storage_map_d[var_a] >> 0x80)) {
        }
        if (0x20 > ret0.length) {
        }
        if (uint48(storage_map_d[var_a]) < 0x10) {
        }
        require(!(bytes1(storage_map_d[var_a] >> 0xa8) == 0x01), CustomError_6fba4e92());
    }
    
    /// @custom:selector    0xa06c5549
    /// @custom:signature   Unresolved_a06c5549(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a06c5549(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x6bfebf90
    /// @custom:signature   Unresolved_6bfebf90(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6bfebf90(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(transient[0], CustomError_b5dfd9e5());
        transient[0] = 0x01;
        var_a = msg.sender;
        storage_map_d[var_a] = 0;
        require((unresolved_f8881c45 - storage_map_d[var_a]) > unresolved_f8881c45, CustomError_197121f5());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        unresolved_f8881c45 = unresolved_f8881c45 - storage_map_d[var_a];
        (bool success, bytes memory ret0) = address(arg0).transfer(storage_map_d[var_a]);
        require(!ret0.length, CustomError_197121f5());
        transient[0] = 0;
        return ;
        require(ret0.length > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d));
    }
    
    /// @custom:selector    0x1328004c
    /// @custom:signature   Unresolved_1328004c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint256 arg6, uint256 arg7) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint32", "bytes4", "int32"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_1328004c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint32 arg5, uint256 arg6, uint256 arg7) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0120);
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(((arg3 + (arg3 << 0x07)) + 0x24) > msg.data.length);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(0x0104 > msg.data.length);
        require(arg8 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg8)) < 0xc0, CustomError_b5dfd9e5());
        require(transient[0], CustomError_b5dfd9e5());
        transient[0] = 0x01;
        require(msg.data[arg8 + 0x84] - (uint40(msg.data[arg8 + 0x84])));
        require(block.timestamp < (uint40(msg.data[arg8 + 0x84])), CustomError_0d3f7776());
        require(msg.data[arg8 + 0xa4] - (uint32(msg.data[arg8 + 0xa4])));
        require((block.timestamp / 0x015180) > (uint32(msg.data[arg8 + 0xa4])), CustomError_2338e1cc());
        require(((var_e + 0x60) > 0xffffffffffffffff) | ((var_e + 0x60) < var_e), CustomError_2338e1cc());
        var_a = keccak256(var_g);
        require(bytes1(storage_map_d[var_a]), CustomError_2338e1cc());
        var_a = var_a;
        require(arg5 < var_a);
        require(arg5 < var_a);
        require(!arg5 < var_a);
        require(!0);
        require(msg.data[0x64 + arg8] - (address(msg.data[0x64 + arg8])));
        require(!(!address(msg.data[0x64 + arg8])), CustomError_c64891a5());
        require(!(!address(msg.data[0x64 + arg8])), CustomError_c64891a5());
        require(arg8 + (msg.data[arg8 + 0x44]) > 0xffffffffffffffff);
        require(arg8 - (bytes1(arg8)));
        require(bytes1(arg8) - 0x01, CustomError_c5d67502());
        require(!(!(arg8) + (msg.data[arg8 + 0x44])), CustomError_c5d67502());
        require(arg8 + (msg.data[arg8 + 0x44]) > 0x0230, CustomError_c5d67502());
        if (arg8 + (msg.data[arg8 + 0x44]) > (arg8 + (msg.data[arg8 + 0x44]) + 0x1f)) {
            require(arg8 + (msg.data[arg8 + 0x44]) > (arg8 + (msg.data[arg8 + 0x44]) + 0x1f), CustomError_5419227d());
            require(0x62 > (0x62 + ((arg8 + (msg.data[arg8 + 0x44]) + 0x1f) >> 0x05)), CustomError_5419227d());
            require((0x62 + ((arg8 + (msg.data[arg8 + 0x44]) + 0x1f) >> 0x05)) - (uint256(0x62 + ((arg8 + (msg.data[arg8 + 0x44]) + 0x1f) >> 0x05))), CustomError_5419227d());
            require(0x04 > (0x04 + ((0x62 + ((arg8 + (msg.data[arg8 + 0x44]) + 0x1f) >> 0x05)) << 0x05)), CustomError_5419227d());
            require(arg3 == 0x10, CustomError_5419227d());
            var_a = arg1;
            require(!(arg4 == 0x10), CustomError_5419227d());
            require(bytes1(storage_map_d[var_a] >> 0x80) - 0x02, CustomError_5419227d());
            require(!(arg2 < (uint48(storage_map_d[var_a] >> 0x04))), CustomError_5419227d());
            var_e = var_e + 0x0200;
            require(((var_e + 0x0200) > 0xffffffffffffffff) | ((var_e + 0x0200) < var_e), CustomError_5419227d());
            require(!(0 < 0x10), CustomError_5419227d());
        }
        require(!(0 < (arg3)), CustomError_5419227d());
        require(!(0 < (arg3)), CustomError_5419227d());
        require(!(0 < (arg3)), CustomError_5419227d());
        require(!(arg8 + (msg.data[arg8 + 0x44])), CustomError_c5d67502());
        require(arg8 - (bytes1(arg8)));
        require(bytes1(arg8) - 0x02, CustomError_c5d67502());
        require(arg8 + (msg.data[arg8 + 0x44]), CustomError_c5d67502());
        require(arg8 - (bytes1(arg8)));
        require(bytes1(arg8) - 0x03, CustomError_c5d67502());
        require(!(!(arg8) + (msg.data[arg8 + 0x44])), CustomError_c5d67502());
        require(!(arg8 + (msg.data[arg8 + 0x44])), CustomError_c5d67502());
        if (arg5) {
            require(arg5, CustomError_203d82d8());
        }
    }
    
    /// @custom:selector    0xec163f2b
    /// @custom:signature   openEpoch(uint256 arg0) public view returns (uint0)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function openEpoch(uint256 arg0) public view returns (uint0) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < 0x02);
        require(!arg0 < 0x02);
        return uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03));
    }
    
    /// @custom:selector    0xfe548514
    /// @custom:signature   Unresolved_fe548514(uint256 arg0, uint256 arg1, uint0 arg2) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint0", "bytes0", "int0"]
    function Unresolved_fe548514(uint256 arg0, uint256 arg1, uint0 arg2) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60, CustomError_abf0f034());
        var_a = arg1;
        require(bytes1(storage_map_d[var_a] >> 0x80) - 0x02, CustomError_abf0f034());
        var_a = arg1;
        var_a = arg1;
        require(0x01 < (uint48(storage_map_d[var_a])), CustomError_abf0f034());
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_abf0f034());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x02 < (uint48(storage_map_d[var_a])), CustomError_abf0f034());
        require(0x01 == 0x01, CustomError_abf0f034());
        require(0 > 0x01, CustomError_abf0f034());
        require(0 < 0x0100, CustomError_abf0f034());
        var_a = 0xabf0f03400000000000000000000000000000000000000000000000000000000;
        if (0 < 0x04) {
            require(0 < 0x04, CustomError_d7c25c79());
            return abi.encodePacked(((arg2 >> 0) << 0) | (0 & (arg2)), (((arg2 >> 0) << 0) | (0 & (arg2))) >> 0x04);
            require(((arg2 >> 0) << 0) | (0 & (arg2)) < (uint48(storage_map_d[var_a])), CustomError_d7c25c79());
            require(((var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((((var_h + 0x20) + 0x60) - var_h) + 0x1f))) < var_h), CustomError_d7c25c79());
        }
    }
    
    /// @custom:selector    0x8d07d3c0
    /// @custom:signature   Unresolved_8d07d3c0(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8d07d3c0(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > (arg0 + 0x1f));
        require(0x62 > (0x62 + ((arg0 + 0x1f) >> 0x05)));
        require((0x62 + ((arg0 + 0x1f) >> 0x05)) - (uint256(0x62 + ((arg0 + 0x1f) >> 0x05))));
        require(0x04 > (0x04 + ((0x62 + ((arg0 + 0x1f) >> 0x05)) << 0x05)));
        return 0x04 + ((0x62 + ((arg0 + 0x1f) >> 0x05)) << 0x05);
    }
    
    /// @custom:selector    0x22dfc0ca
    /// @custom:signature   Unresolved_22dfc0ca(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_22dfc0ca(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_a0599bc2());
        require(!arg0, CustomError_a0599bc2());
        require(0x01 == arg0, CustomError_a0599bc2());
        return 0xd3c21bcecceda1000000;
        return 0x021e19e0c9bab2400000;
    }
    
    /// @custom:selector    0xc5260882
    /// @custom:signature   live(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function live(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < 0x02);
        return store_m;
    }
    
    /// @custom:selector    0x692ee8cc
    /// @custom:signature   Unresolved_692ee8cc(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_692ee8cc(uint256 arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0180);
        require(0xa4 > msg.data.length);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(0x0104 > msg.data.length);
        require(arg9 - (bytes1(arg9)));
        require(!arg0);
        require(0x01 == arg0);
        require(!address(0x1e41b12fd26afdb9b0fe208e87d495f56e8b6ae4).code.length);
        address var_b = msg.sender;
        (bool success, bytes memory ret0) = address(0x1e41b12fd26afdb9b0fe208e87d495f56e8b6ae4).Unresolved_d505accf(var_b); // call
        require(transient[0], CustomError_b5dfd9e5());
        require(((var_j + 0) > 0xffffffffffffffff) | ((var_j + 0) < var_j));
        require(0);
        require(!address(0x1e41b12fd26afdb9b0fe208e87d495f56e8b6ae4).code.length);
    }
    
    /// @custom:selector    0x90f7b6c5
    /// @custom:signature   Unresolved_90f7b6c5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_90f7b6c5(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80, CustomError_b5dfd9e5());
        require(0x84 > msg.data.length, CustomError_b5dfd9e5());
        require(transient[0], CustomError_b5dfd9e5());
        transient[0] = 0x01;
        require(((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) > 0xffffffffffffffff) | ((var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f))) < var_g), CustomError_6fba4e92());
        uint248 var_g = var_g + (uint248(((var_g + 0xa0) - var_g) + 0x1f));
        var_a = keccak256(var_i);
        require(msg.sender == (address(storage_map_d[var_a])), CustomError_6fba4e92());
        require(!(msg.sender == (address(storage_map_d[var_a]))), CustomError_6fba4e92());
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        require(bytes1(storage_map_d[var_a] >> 0x80) == 0x02, CustomError_abf0f034());
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        var_a = uint32(storage_map_d[var_a] >> 0xb0);
        require(0x01 < (uint48(storage_map_d[var_a])), CustomError_abf0f034());
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_abf0f034());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x02 < (uint48(storage_map_d[var_a])), CustomError_abf0f034());
        require(0x01 == 0x01, CustomError_abf0f034());
        require(0 > 0x01, CustomError_abf0f034());
        require(0 < 0x0100, CustomError_abf0f034());
        var_a = 0xabf0f03400000000000000000000000000000000000000000000000000000000;
        require(0 < 0x04, CustomError_a7d029dd());
        require((((storage_map_d[var_a] >> 0xd0) >> 0) << 0) | (0 & (storage_map_d[var_a] >> 0xd0)) < (uint48(storage_map_d[var_a])), CustomError_a7d029dd());
        require(!((uint40(storage_map_d[var_a]) / (uint48(storage_map_d[var_a] >> 0x04)) == 0x10) | (!uint48(storage_map_d[var_a] >> 0x04))), CustomError_a7d029dd());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!((((storage_map_d[var_a] >> 0xd0) >> 0) << 0) | (0 & (storage_map_d[var_a] >> 0xd0))) < (uint40(storage_map_d[var_a]))), CustomError_a7d029dd());
        var_a = 0xa7d029dd00000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_d[var_a] >> 0xa0)) < 0x02);
        var_a = uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03));
        require(!(uint48(storage_map_d[var_a])) < 0x10);
        require(!(block.timestamp / 0x015180) > (uint40(storage_map_d[var_a] >> 0x30) / 0x015180));
        var_a = uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03));
        require(uint48(storage_map_d[var_a]) > (uint48(storage_map_d[var_a]) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = (uint40(block.timestamp << 0x30)) | (uint48(storage_map_d[var_a] + 0x01) | (uint168(storage_map_d[var_a])));
        var_a = uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03));
        var_a = uint48(storage_map_d[var_a]);
        storage_map_d[var_a] = keccak256(var_i);
        var_a = keccak256(var_i);
        storage_map_d[var_a] = (address(storage_map_d[var_a]) | (bytes1(storage_map_d[var_a] >> 0xa0) << 0xa0) | (uint32(store_l >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)) << 0xb0) | (uint48(storage_map_d[var_a]) << 0xd0)) | 0x01000000000000000000000000000000000000000000;
        emit Event_6f414b43(keccak256(var_i), uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)), uint48(storage_map_d[var_a]));
        transient[0] = 0;
        return ;
        require((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) > ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!(uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) | (0x015180 == ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) / ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = 0x0100000000000000000000000000000000 | (uint40(((((storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) << 0x58) | (uint208(storage_map_d[var_a])));
        require(uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)) > (uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_d[var_a] >> 0xa0)) < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] = (~(0xffffffff << (bytes1((storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03)) & (storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03])) | (uint32(storage_map_i[bytes1(storage_map_d[var_a] >> 0xa0) >> 0x03] >> (bytes1(bytes1(storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03) + 0x01) << (bytes1((storage_map_d[var_a] >> 0xa0) << 0x02) << 0x03));
        require((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) > ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        bytes1 var_m = (((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).roundAt(var_m); // staticcall
        require(0x20 > ret0.length);
        require(((var_g + 0x20) > 0xffffffffffffffff) | ((var_g + 0x20) < var_g));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(var_g.length - (uint64(var_g.length)));
        if (uint48(storage_map_d[var_a]) < 0x10) {
        }
        if (0 == 0x01) {
        }
        require(!(bytes1(storage_map_d[var_a] >> 0x80) == 0x02), CustomError_a7d029dd());
        var_a = 0xa7d029dd00000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_d[var_a] >> 0xa8) == 0x01), CustomError_6fba4e92());
    }
    
    /// @custom:selector    0xdf78bce2
    /// @custom:signature   keyOf(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function keyOf(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_d[var_a];
    }
    
    /// @custom:selector    0x86fe212d
    /// @custom:signature   seal(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function seal(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0);
        require(0x01 == arg0);
        require(!arg0 < 0x02);
        var_a = uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03));
        require(!(uint48(storage_map_d[var_a])) < 0x10);
        require(!(block.timestamp / 0x015180) > (uint40(storage_map_d[var_a] >> 0x30) / 0x015180));
        return ;
        require((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) > ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!(uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) | (0x015180 == ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) / ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = 0x0100000000000000000000000000000000 | (uint40(((((storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) << 0x58) | (uint208(storage_map_d[var_a])));
        require(uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)) > (uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)) + 0x01));
        require(!arg0 < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        store_g = (~(0xffffffff << (bytes1(arg0 << 0x02) << 0x03)) & (store_g)) | (uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03) + 0x01) << (bytes1(arg0 << 0x02) << 0x03));
        require((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) > ((((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_e = (((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180) + 0x3c;
        (bool success, bytes memory ret0) = address(0x7e780e162ab9d682429eb3920c339491cfa8c0c5).Unresolved_0e5a4ff3(var_e); // staticcall
        emit Event_f72f40f0(arg0, uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)), uint48(storage_map_d[var_a]), ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180, 0);
        return ;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) > 0xffffffffffffffff) | ((var_h + 0x20) < var_h));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        require(var_h.length - (uint64(var_h.length)));
        emit Event_f72f40f0(arg0, uint32(store_g >> (bytes1(arg0 << 0x02) << 0x03)), uint48(storage_map_d[var_a]), ((uint40(storage_map_d[var_a] >> 0x30) / 0x015180) + 0x01) * 0x015180, uint64(var_h.length));
        return ;
        require(uint48(storage_map_d[var_a]) < 0x10, CustomError_a0599bc2());
        return ;
    }
    
    /// @custom:selector    0x0a88bd04
    /// @custom:signature   epochs(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function epochs(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        var_a = arg1;
        return abi.encodePacked(uint48(storage_map_d[var_a]), uint40(storage_map_d[var_a] >> 0x30), uint40(storage_map_d[var_a] >> 0x58), bytes1(storage_map_d[var_a] >> 0x80));
    }
    
    /// @custom:selector    0x6db82588
    /// @custom:signature   seedOf(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function seedOf(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        var_a = arg1;
        return storage_map_d[var_a];
    }
}