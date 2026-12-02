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
    uint256 public constant CLAIM_AUTHORIZATION_TYPEHASH = 71045637257142128692028986544367167010843051790724851764617358244604031277712;
    uint256 public constant NATIVE_ASSET = 0;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_j; // storage slot: 0x00
    address store_k; // storage slot: 0x01
    bytes32 store_i; // storage slot: 0x01
    bytes32[] store_m; // storage slot: 0x02
    bytes32 store_h; // storage slot: 0x04
    uint8 store_e; // storage slot: 0x04
    uint256 store_d; // storage slot: 0x05
    
    mapping(uint256 => uint8) storage_map_f; // storage slot: 0x06
    mapping(address => bytes32) storage_map_b; // storage slot: 0x07
    mapping(address => bytes32) storage_map_c; // storage slot: 0x08
    mapping(address => bytes32) storage_map_a; // storage slot: 0x09
    mapping(address => bytes32) storage_map_l; // storage slot: 0x0a
    
    error CustomError_00000000();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_6aba2dfe();
    event Event_79e03e62();
    event Event_8be0079c();
    event OwnershipTransferStarted(address, address);
    event SignerUpdated(address, bool);
    event SupportedAssetUpdated(address, bool);
    
    /// @custom:selector    0x1f24f0b1
    /// @custom:signature   assetPaused(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function assetPaused(address arg0) public view returns (bool) {
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0xb2f398eb
    /// @custom:signature   authorizedSigner(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function authorizedSigner(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0xd82e66fa
    /// @custom:signature   supportedAsset(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function supportedAsset(address arg0) public view returns (bool) {
        require(true);
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x10e9fcc0
    /// @custom:signature   Unresolved_10e9fcc0(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_10e9fcc0(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg5 + 0x1f);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(store_d - 0x02, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!store_e, CustomError_d93c0665());
        require(0x20 >= 0x20);
        require(true);
        require(msg.sender == arg1, CustomError_6dfdc780());
        require(0 - arg3, CustomError_1f2a2005());
        require(block.timestamp <= arg4, CustomError_82a49d9e());
        require(!storage_map_f[arg0].field_0, CustomError_2036f34d());
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        uint256 var_j = 0xc0 + (0x20 + var_j);
        if (0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d == address(this)) {
            uint256 var_j = 0xc0 + var_j;
            uint256 var_j = var_j + 0x20;
            require(memory[0x20]);
            require(0 > 0x03, CustomError_8baa579f());
        }
    }
    
    /// @custom:selector    0x2520ce5a
    /// @custom:signature   Unresolved_2520ce5a(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2520ce5a(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        storage_map_a[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
        emit Event_79e03e62(arg0, arg1);
    }
    
    /// @custom:selector    0x31cb6105
    /// @custom:signature   Unresolved_31cb6105(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_31cb6105(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        storage_map_b[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        emit SignerUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(store_e, CustomError_8dfc202b());
        store_h = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_e;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public returns (uint256) {
        require(true);
        if (arg0) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            return var_e;
        } else {
            return address(this).balance;
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_i = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        store_j = store_j & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == store_k, CustomError_118cdaa7());
        store_i = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        store_j = msg.sender | store_j & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x83859310
    /// @custom:signature   Unresolved_83859310(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_83859310(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        storage_map_l[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg0];
        emit Event_6aba2dfe(arg0, arg1);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(!store_e, CustomError_d93c0665());
        store_h = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_h;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_m & 0x01) - (store_m >> 0x01 < 0x20) && (store_m & 0x01) - (store_m >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x8b75330b
    /// @custom:signature   Unresolved_8b75330b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8b75330b(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xb630b2b9
    /// @custom:signature   Unresolved_b630b2b9(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b630b2b9(address arg0) public view returns (bool) {
        require(true);
        return storage_map_l[arg0].field_0;
    }
    
    /// @custom:selector    0xcb6ff520
    /// @custom:signature   Unresolved_cb6ff520(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_cb6ff520(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        require(0x20 >= 0x20);
        require(true);
        require(0x20 >= 0x20);
        require(true);
        uint256 var_h = 0xc0 + (0x20 + var_h);
        if (0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d != address(this)) {
            if (0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d != address(this)) {
                uint256 var_h = 0xc0 + var_h;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_h = 0xc0 + var_h;
            }
        }
        return keccak256(memory[var_h:var_h + 0x42]);
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_k;
    }
    
    /// @custom:selector    0xef76e2ee
    /// @custom:signature   Unresolved_ef76e2ee(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ef76e2ee(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        storage_map_c[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg0];
        emit SupportedAssetUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_i = arg0 | store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf573dd41
    /// @custom:signature   Unresolved_f573dd41(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f573dd41(uint256 arg0, uint256 arg1, address arg2, address arg3, uint256 arg4, uint256 arg5) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(store_d - 0x02, CustomError_3ee5aeb5());
        store_d = 0x02;
        require(!store_e, CustomError_d93c0665());
        require(msg.data[0x04 + arg0] == msg.data[0x04 + arg1], CustomError_ff633a38());
        if (0 >= msg.data[0x04 + arg0]) {
            store_d = 0x01;
        } else {
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg1]) {
                require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                require(0x20 + (0x04 + arg0) + 0x40 - (0x20 + (0x04 + arg0) + 0x20) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0) + 0x20] == address(msg.data[0x20 + (0x04 + arg0) + 0x20]));
                require(msg.sender == address(msg.data[0x20 + (0x04 + arg0) + 0x20]), CustomError_6dfdc780());
                require(0 - msg.data[0x60 + (0x20 + (0x04 + arg0))], CustomError_1f2a2005());
                require(block.timestamp <= msg.data[0x80 + (0x20 + (0x04 + arg0))], CustomError_82a49d9e());
                require(!storage_map_f[msg.data[0x20 + (0x04 + arg0)]].field_0, CustomError_2036f34d());
                require(0x20 + (0x04 + arg0) + 0x60 - (0x20 + (0x04 + arg0) + 0x40) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0) + 0x40] == address(msg.data[0x20 + (0x04 + arg0) + 0x40]));
                require(0x20 + (0x04 + arg0) + 0x60 - (0x20 + (0x04 + arg0) + 0x40) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0) + 0x40] == address(msg.data[0x20 + (0x04 + arg0) + 0x40]));
                require(0x20 + (0x04 + arg0) + 0x40 - (0x20 + (0x04 + arg0) + 0x20) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0) + 0x20] == address(msg.data[0x20 + (0x04 + arg0) + 0x20]));
                require(0x20 + (0x04 + arg0) + 0x60 - (0x20 + (0x04 + arg0) + 0x40) >= 0x20);
                require(msg.data[0x20 + (0x04 + arg0) + 0x40] == address(msg.data[0x20 + (0x04 + arg0) + 0x40]));
                uint256 var_j = 0xc0 + (0x20 + var_j);
                if (0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d == address(this)) {
                    uint256 var_j = 0xc0 + var_j;
                    uint256 var_j = var_j + 0x20;
                    require(memory[0x20]);
                    require(0 > 0x03, CustomError_8baa579f());
                }
            }
        }
    }
    
    /// @custom:selector    0x6c026d87
    /// @custom:signature   usedClaimId(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedClaimId(bytes32 arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0;
    }
}