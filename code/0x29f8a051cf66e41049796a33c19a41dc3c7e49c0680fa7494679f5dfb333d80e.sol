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
    string public constant CONTRACT_NAME = 0xBytes([69, 84, 72, 50, 87, 65, 88, 32, 66, 82, 73, 68, 71, 69]);
    uint256 public constant MAX_NFT_RELEASE = 20;
    
    bytes32 unresolved_8da5cb5bd; // storage slot: 0x00
    bytes32 store_s; // storage slot: 0x33
    uint8 store_r; // storage slot: 0x33
    address public unresolved_8da5cb5b; // storage slot: 0x97
    bytes32 store_z; // storage slot: 0x97
    address public waxeToken; // storage slot: 0xca
    address public waxeEscrow; // storage slot: 0xcb
    address store_u; // storage slot: 0xcc
    bytes32 store_j; // storage slot: 0xcc
    address unresolved_8da5cb5bh; // storage slot: 0xce
    bytes32 unresolved_8da5cb5be; // storage slot: 0xce
    bytes public unresolved_6c0360eb; // storage slot: 0xcf
    address public erc721Factory; // storage slot: 0xd0
    bytes32 store_y; // storage slot: 0xd0
    address store_d; // storage slot: 0xd1
    bytes store_c; // storage slot: 0xd4
    address public erc721FactoryUpgradeable; // storage slot: 0xd6
    bytes32 unresolved_8da5cb5bf; // storage slot: 0xd6
    bytes32 store_t; // storage slot: 0xd7
    uint256 public maxNftsPerRelease; // storage slot: 0xd9
    address unresolved_8da5cb5bc; // storage slot: keccak256(memory[var_g:var_g + (0x20 + (msg.data[0x04 + arg1] + var_g - var_g))])
    address store_m; // storage slot: keccak256(memory[var_c:var_c + (0x2a + (var_c - var_c))])
    address store_q; // storage slot: keccak256(memory[var_a + 0x20:var_a + 0x20 + (0x20 + var_e)])
    bytes32 unresolved_8da5cb5ba; // storage slot: 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (store_c + keccak256(0xd4))
    bytes32 unresolved_8da5cb5bb; // storage slot: 0x9780e26d96b1f2a9a18ef8fc72d589dbf03ef788137b64f43897e83a91e7feec + store_c
    
    mapping(uint256 => bytes32) storage_map_p; // storage slot: 0xc9
    mapping(address => bytes32) storage_map_l; // storage slot: 0xcd
    mapping(address => uint8) storage_map_g; // storage slot: 0xd2
    mapping(address => bytes32) storage_map_b; // storage slot: 0xd5
    mapping(address => bytes32) storage_map_e; // storage slot: 0xd8
    mapping(address => bytes32) storage_map_f; // storage slot: 0xda
    mapping(address => bytes32) storage_map_o; // storage slot: 0xdb
    mapping(address => mapping(address => bytes32)) storage_map_n; // storage slot: 0xdc
    mapping(address => bytes32) storage_map_v; // storage slot: 0xdd
    
    event BlackListERC721Token(address, bool);
    event Event_8be0079c();
    event RegisteredERC721Collection(address, address, string);
    event TokensTransfer(address, address, uint256, uint256);
    
    /// @custom:selector    0xed29b872
    /// @custom:signature   adminTransfer(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function adminTransfer(address arg0, uint256 arg1, address arg2) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg2, "ERR_INVALID_ADDRESS");
            uint256 var_c = 0x44 + (var_d - var_d);
            uint256 var_d = var_d + 0x64;
            require(0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470 == arg0.codehash, "SafeERC20: call to non-contract");
            require(0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470 != arg0.codehash, "SafeERC20: call to non-contract");
            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ value: 0 }(var_j); // call
            if (ret0.length == 0) {
                require(success, "SafeERC20: low-level call failed");
                if (var_k) {
                    require(var_k >= 0x20);
                    require(var_c, "SafeERC20: ERC20 operation did not succeed");
                }
            } else {
                require(success, "SafeERC20: low-level call failed");
            }
        } else {
            uint256 var_s = var_s;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x6656d736
    /// @custom:signature   approvedERC721(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function approvedERC721(address arg0) public view returns (uint256) {
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0x7e9c228f
    /// @custom:signature   approvedErc721Contracts(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function approvedErc721Contracts(uint256 arg0) public view returns (address) {
        if (arg0 < store_c) {
            return store_c[arg0].field_0.field_0;
        }
    }
    
    /// @custom:selector    0x567309b1
    /// @custom:signature   availableErc721Contracts() public view returns (bytes memory)
    function availableErc721Contracts() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_d);
        return abi.encodePacked(0x20 + (0x20 + var_a) - var_a, 0x20 * var_g + (0x20 + (0x20 + (0x20 + var_a))) - var_a, var_g, var_g);
    }
    
    /// @custom:selector    0x4838d165
    /// @custom:signature   blackList(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function blackList(address arg0) public view returns (bool) {
        return storage_map_e[arg0].field_0;
    }
    
    /// @custom:selector    0x82354dc1
    /// @custom:signature   configTransferLimit(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function configTransferLimit(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            storage_map_f[arg0] = arg1;
            storage_map_f[arg0].field_1 = arg2;
            storage_map_f[arg0].field_2 = arg3;
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xf0eecfc2
    /// @custom:signature   createdERC721(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function createdERC721(address arg0) public view returns (bool) {
        return storage_map_g[arg0].field_0;
    }
    
    /// @custom:selector    0x0908b800
    /// @custom:signature   createdErc721Contracts(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function createdErc721Contracts(uint256 arg0) public view returns (address) {
        if (arg0 < store_d) {
            return store_d[arg0].field_0.field_0;
        }
    }
    
    /// @custom:selector    0x22f3e2d4
    /// @custom:signature   isActive() public view returns (bool)
    function isActive() public view returns (bool) {
        return uint8(store_j / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xba2297c5
    /// @custom:signature   setMaxNftsPerRelease(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxNftsPerRelease(uint256 arg0) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
            require(arg0 > 0, "INVALID_MAX_NFT_RELEASE");
            maxNftsPerRelease = arg0;
        } else {
            uint256 var_e = var_e;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xd454fe9d
    /// @custom:signature   trackedTokens(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function trackedTokens(address arg0) public view returns (bool) {
        return abi.encodePacked(storage_map_l[arg0].field_0, storage_map_l[arg0].field_1, storage_map_l[arg0].field_2);
    }
    
    /// @custom:selector    0x1a27e2e9
    /// @custom:signature   transferCollectionOwnership(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function transferCollectionOwnership(address arg0, address arg1) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg0 == store_m, "only allow bcbrawlers");
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_f2fde38b{ value: 0 }(arg1); // call
            require(success);
        } else {
            uint256 var_g = var_g;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xc36d49f4
    /// @custom:signature   transferDailyTotal(address arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function transferDailyTotal(address arg0, address arg1) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_n[arg0][arg1], storage_map_n[arg0][arg1].field_1);
    }
    
    /// @custom:selector    0xdd4d002a
    /// @custom:signature   transferHourlyTotal(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferHourlyTotal(address arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_o[arg0], storage_map_o[arg0].field_1);
    }
    
    /// @custom:selector    0xb491c635
    /// @custom:signature   transferLimitConfig(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferLimitConfig(address arg0) public view returns (bytes memory) {
        return abi.encodePacked(storage_map_f[arg0], storage_map_f[arg0].field_1, storage_map_f[arg0].field_2);
    }
    
    /// @custom:selector    0x9377d711
    /// @custom:signature   transfers(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function transfers(uint256 arg0) public view returns (bool) {
        return storage_map_p[arg0].field_0;
    }
    
    /// @custom:selector    0x0b58d5d3
    /// @custom:signature   Unresolved_0b58d5d3(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0b58d5d3(uint256 arg0) public view returns (address) {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        return store_q;
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256) {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x353a25c0
    /// @custom:signature   Unresolved_353a25c0(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_353a25c0(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg4]) / 0x20 * 0x20);
        uint256 var_b = msg.data[0x04 + arg4];
        uint256 var_c = msg.data[0x20 + (0x04 + arg4):0x20 + (0x04 + arg4) + msg.data[0x04 + arg4]];
        require(store_r, "ReentrancyGuard: reentrant call");
        store_s = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_s;
        require(arg0, "ERR_INVALID_ADDRESS");
        require(arg1, "ERR_INVALID_ADDRESS");
        require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
        require(storage_map_l[arg0].field_0, "ERR_UNAPPROVED_TOKEN");
        uint256 var_a = var_a + 0xc0;
        require(0x41 == var_o, "ECDSA: invalid signature length");
        require(var_q <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
        require(0x1b == uint8(var_r), "ECDSA: invalid signature 'v' value");
        uint256 var_a = 0x20 + var_a;
        require(memory[0x20]);
        require(address(var_z), "ECDSA: invalid signature");
        require(store_u == address(var_z), "INVALID_SIGNATURE");
        require(!storage_map_p[arg3].field_0, "TX_HASH_ALREADY_EXIST");
        storage_map_p[arg3] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_p[arg3];
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this), var_ab); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        if (storage_map_v[arg0].field_0.field_0) {
            var_aa = storage_map_v[arg0].field_0.field_0;
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_aa, var_ab); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            uint256 var_a = var_a + 0x84;
            require(0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470 == arg0.codehash, "SafeERC20: call to non-contract");
            require(0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470 != arg0.codehash, "SafeERC20: call to non-contract");
            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000{ value: 0 }(var_af); // call
            if (ret0.length == 0) {
                require(success, "SafeERC20: low-level call failed");
                if (var_ag) {
                    require(var_ag >= 0x20);
                    require(var_b, "SafeERC20: ERC20 operation did not succeed");
                }
            } else {
                uint256 var_a = var_a + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(success, "SafeERC20: low-level call failed");
            }
            emit TokensTransfer(arg0, arg1, arg2, arg3);
            store_s = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_s;
        }
    }
    
    /// @custom:selector    0x367f97ce
    /// @custom:signature   Unresolved_367f97ce(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_367f97ce(uint256 arg0, address arg1) public payable {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg1, "ERR_INVALID_ADDRESS");
            unresolved_6c0360eb = 0x01 + (var_f + var_f);
            store_y = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_y;
        } else {
            uint256 var_e = var_e;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x6436b094
    /// @custom:signature   Unresolved_6436b094(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6436b094(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        if (msg.sender == unresolved_8da5cb5b) {
            require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
            if (arg1 >= store_d) {
                unresolved_6c0360eb = 0x01 + (var_f + var_f);
                maxNftsPerRelease = 0x14;
            } else {
                if (arg1 < store_d) {
                    if (!(0x1f & var_f)) {
                        require(store_d[arg1].field_0.field_0.code.length);
                    } else {
                        if (store_d[arg1].field_0.field_0.code.length) {
                            (bool success, bytes memory ret0) = address(store_d[arg1].field_0).Unresolved_7e518ec8{ value: 0 }(0x20); // call
                        }
                        revert();
                    }
                }
            }
        } else {
            uint256 var_e = var_e;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x6c125bbe
    /// @custom:signature   Unresolved_6c125bbe(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6c125bbe(address arg0, uint256 arg1) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            storage_map_e[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[arg0];
            emit BlackListERC721Token(arg0, arg1);
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            emit Event_8be0079c(unresolved_8da5cb5b, 0);
            store_z = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
        } else {
            uint256 var_d = var_d;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x8ebfd9aa
    /// @custom:signature   Unresolved_8ebfd9aa(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8ebfd9aa(address arg0) public view returns (address) {
        return storage_map_v[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x94fbd02b
    /// @custom:signature   Unresolved_94fbd02b(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_94fbd02b(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] > 0x04 + (msg.data.length - 0x04)));
        require(arg1, "ERR_INVALID_ADDRESS");
        require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
        require(!storage_map_p[arg3].field_0, "TX_HASH_ALREADY_EXIST");
        storage_map_p[arg3] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_p[arg3];
        uint256 var_h = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_h)))))) + (0x20 * msg.data[0x04 + arg2] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(0x41 == var_p, "ECDSA: invalid signature length");
        require(var_t <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
        require(0x1b == uint8(var_u), "ECDSA: invalid signature 'v' value");
        uint256 var_h = 0x20 + var_h;
        require(memory[0x20]);
        require(address(var_ab), "ECDSA: invalid signature");
        require(store_u == address(var_ab), "INVALID_SIGNATURE");
        if (!storage_map_b[arg0]) {
            require(storage_map_g[arg0].field_0, "UNAVAILABLE_ERC721_CONTRACT");
            if (0 < msg.data[0x04 + arg2] && 0 < msg.data[0x04 + arg2]) {
                uint256 var_ac = msg.data[0x20 + (0x04 + arg2)];
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).isExist(var_ac); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                if (!var_p) {
                    if (0 < msg.data[0x04 + arg2]) {
                        uint256 var_ad = msg.data[0x20 + (0x04 + arg2)];
                        if (arg0.code.length) {
                            (bool success, bytes memory ret0) = address(arg0).mintTo{ value: 0 }(arg1, var_ad); // call
                        }
                        revert();
                    }
                } else {
                    if (0 < msg.data[0x04 + arg2]) {
                        uint256 var_ac = msg.data[0x20 + (0x04 + arg2)];
                        require(arg0.code.length);
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_6352211e(var_ac, var_ad); // staticcall
                        require(success);
                        require(ret0.length >= 0x20);
                        require(address(this) == address(var_p), "TOKEN_ID_DOES_NOT_EXIST");
                        if (0 < msg.data[0x04 + arg2]) {
                            uint256 var_ae = msg.data[0x20 + (0x04 + arg2)];
                            if (arg0.code.length) {
                                (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(address(this), arg1, var_ae, var_af); // call
                            }
                            revert();
                        }
                    }
                }
            }
        } else {
            if (0 < msg.data[0x04 + arg2] && 0 < msg.data[0x04 + arg2]) {
                uint256 var_ac = msg.data[0x20 + (0x04 + arg2)];
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_6352211e(var_ac, 0x17); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(address(this) == address(var_p), "TOKEN_ID_DOES_NOT_EXIST");
                if (0 < msg.data[0x04 + arg2]) {
                    uint256 var_ae = msg.data[0x20 + (0x04 + arg2)];
                    if (arg0.code.length) {
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_42842e0e{ value: 0 }(address(this), arg1, var_ae, var_af); // call
                    }
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x9a5c56a7
    /// @custom:signature   Unresolved_9a5c56a7(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9a5c56a7(address arg0, uint256 arg1, uint256 arg2) public view {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
        uint256 var_c = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + msg.data[0x04 + arg1]];
        require(0x0c >= var_e, "ERR_INVALID_WAX_ACCOUNT");
        require(0 < var_e, "ERR_INVALID_WAX_ACCOUNT");
    }
    
    /// @custom:selector    0x9d0c780f
    /// @custom:signature   Unresolved_9d0c780f(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9d0c780f(address arg0, uint256 arg1) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(storage_map_b[arg0] != arg1, "ERR_NOTHING_CHANGE");
            if (storage_map_b[arg0]) {
                if (storage_map_b[arg0]) {
                    storage_map_b[arg0] = 0;
                    if (store_c + type(uint256).max < store_c && storage_map_b[arg0] + type(uint256).max < store_c) {
                        store_c[storage_map_b[arg0] + type(uint256).max] = store_c[store_c + type(uint256).max].field_0.field_0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c[storage_map_b[arg0] + type(uint256).max];
                        if (store_c) {
                            unresolved_8da5cb5ba = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_8da5cb5ba;
                            store_c += type(uint256).max;
                            if (store_c) {
                                storage_map_b[store_c[store_c + type(uint256).max].field_0.field_0] = storage_map_b[store_c[store_c + type(uint256).max].field_0.field_0];
                            } else {
                                storage_map_b[store_c[store_c + type(uint256).max].field_0.field_0] = 0;
                            }
                        }
                    }
                } else {
                    store_c += 0x01;
                    unresolved_8da5cb5bb = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_8da5cb5bb;
                    storage_map_b[arg0] = store_c;
                }
            } else {
                store_c += 0x01;
                unresolved_8da5cb5bb = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_8da5cb5bb;
                storage_map_b[arg0] = store_c;
            }
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xa6fcd917
    /// @custom:signature   Unresolved_a6fcd917(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a6fcd917(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (address) {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] > 0x04 + (msg.data.length - 0x04)));
        require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
        if (!arg3) {
            if (arg0 == msg.sender) {
                revert("TX_HASH_ALREADY_EXIST");
            } else {
                revert("COLLECTION_OWNER_ONLY");
            }
        } else {
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_8da5cb5b(0x20); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(address(var_h) == msg.sender, "BRIDGE_OR_ERC721_OWNER_ONLY");
            require(!storage_map_e[arg0].field_0, "ERC721_BLACKLISTED");
            require(!storage_map_p[arg2].field_0, "TX_HASH_ALREADY_EXIST");
            storage_map_p[arg2] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_p[arg2];
            uint256 var_g = var_g + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
            uint256 var_i = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + msg.data[0x04 + arg1]];
            require(0x0c >= var_h, "ERR_INVALID_WAX_COL_ACCOUNT");
            require(0 < var_h, "ERR_INVALID_WAX_COL_ACCOUNT");
        }
    }
    
    /// @custom:selector    0xacec338a
    /// @custom:signature   Unresolved_acec338a(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_acec338a(uint256 arg0) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            store_j = store_j & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff | 0x010000000000000000000000000000000000000000 * arg0;
        } else {
            uint256 var_d = var_d;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xafc5c6e7
    /// @custom:signature   Unresolved_afc5c6e7(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_afc5c6e7(address arg0, address arg1) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg1, "ERR_INVALID_ADDRESS");
            storage_map_v[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_v[arg0];
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xc0c53b8b
    /// @custom:signature   Unresolved_c0c53b8b(address arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c0c53b8b(address arg0, address arg1, address arg2) public payable {
        require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
        require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
        require(arg0, "ERR_INVALID_ADDRESS");
        require(arg1, "ERR_INVALID_ADDRESS");
        require(arg2, "ERR_INVALID_ADDRESS");
        require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
        require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
        require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
        if (uint8(unresolved_8da5cb5bd / 0x0100)) {
            require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
            require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
            store_s = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_s;
            require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
            store_z = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
            emit Event_8be0079c(0, msg.sender);
            require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
            require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
            if (uint8(unresolved_8da5cb5bd / 0x0100)) {
                require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
                require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
                require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
                require(uint8(unresolved_8da5cb5bd / 0x0100), "Contract instance has already been initialized");
                store_z = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
                emit Event_8be0079c(0, msg.sender);
            } else {
                unresolved_8da5cb5bd = 0x01 | (0x0100 | unresolved_8da5cb5bd & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            }
        } else {
            unresolved_8da5cb5bd = 0x01 | (0x0100 | unresolved_8da5cb5bd & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        }
    }
    
    /// @custom:selector    0xc996fe0f
    /// @custom:signature   Unresolved_c996fe0f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c996fe0f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
            require(arg2 >= arg3, "INVALID_DECIMALS");
            storage_map_l[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg0];
            storage_map_l[arg0].field_1 = arg2;
            storage_map_l[arg0].field_2 = arg3;
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg0, "Ownable: new owner is the zero address");
            emit Event_8be0079c(unresolved_8da5cb5b, arg0);
            store_z = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_z;
        } else {
            uint256 var_f = var_f;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        return store_t;
    }
    
    /// @custom:selector    0xfff3a01b
    /// @custom:signature   Unresolved_fff3a01b(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fff3a01b(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] > 0x04 + (msg.data.length - 0x04)));
        require(0x01 == uint8(store_j / 0x010000000000000000000000000000000000000000), "MAINTAINING...");
        require(arg0, "ERR_INVALID_ADDRESS");
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_dd62ed3e(msg.sender); // staticcall
        require(success);
        require(ret0.length >= 0x20);
        require(arg2 <= var_e, "ERR::NOT_ENOUGH_ALLOWANCE");
        require(storage_map_l[arg0].field_0, "ERR_UNAPPROVED_TOKEN");
        uint256 var_h = msg.data[0x20 + (0x04 + arg1):0x20 + (0x04 + arg1) + msg.data[0x04 + arg1]];
        require(0x0c >= var_e, "ERR_INVALID_WCW_WAX_ACCOUNT");
        require(0 < var_e, "ERR_INVALID_WCW_WAX_ACCOUNT");
    }
    
    /// @custom:selector    0x3c716e08
    /// @custom:signature   updateAuthority(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateAuthority(address arg0) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg0, "ERR_INVALID_ADDRESS");
            store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
        } else {
            uint256 var_e = var_e;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xaec8ad83
    /// @custom:signature   upgradeV110(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function upgradeV110(address arg0) public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg0, "ERR_INVALID_ADDRESS");
            unresolved_8da5cb5be = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_8da5cb5be;
        } else {
            uint256 var_e = var_e;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x269461d2
    /// @custom:signature   upgradeV130(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function upgradeV130(address arg0) public payable {
        require(arg0, "ERR_INVALID_ADDRESS");
        if (msg.sender == unresolved_8da5cb5b) {
            unresolved_8da5cb5bf = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & unresolved_8da5cb5bf;
        } else {
            uint256 var_d = var_d;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x3b8cfefe
    /// @custom:signature   upgradeV140() public payable
    function upgradeV140() public payable {
        if (msg.sender == unresolved_8da5cb5b) {
            uint256 var_a = 0x40 + var_a;
            uint256 var_a = var_a + 0xc0;
            store_t = keccak256(memory[var_a + 0x20:var_a + 0x20 + var_l]);
        } else {
            uint256 var_o = var_o;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x39b52adc
    /// @custom:signature   waxAuthority() public view returns (address)
    function waxAuthority() public view returns (address) {
        return store_u;
    }
    
    /// @custom:selector    0x4b57b0be
    /// @custom:signature   wethToken() public view returns (address)
    function wethToken() public view returns (address) {
        return unresolved_8da5cb5bh;
    }
}