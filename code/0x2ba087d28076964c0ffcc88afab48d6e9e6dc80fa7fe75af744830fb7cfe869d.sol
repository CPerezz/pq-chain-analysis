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
    uint256 public constant CLAIM_TYPEHASH = 81199664313356862891130119774829833605474418122776527627187786452639281413331;
    uint256 public constant DEAD_ADDRESS = 57005;
    uint256 public constant DEPOSIT_TYPEHASH = 52129367055084027293317537410128935858510544848648225198689171412889872694858;
    uint256 public constant PRECISION = 1000000000000000000;
    uint256 public constant PRICE_PAIR = 1;
    uint256 public constant REINVEST_TYPEHASH = 23642256662855748700737966226094947064629888265048346100874851949471944284139;
    uint256 public constant unresolved_343df745 = 20152390119434810300818619979516386382290764382547300805666085081872026438583;
    uint256 public constant unresolved_7be872e2 = 2;
    uint256 public constant unresolved_edea07f8 = 0;
    uint256 public constant WITHDRAW_TYPEHASH = 49887876320565265797114273992258472825957084267942492408283321423120134942783;
    
    bytes32[] store_s; // storage slot: 0x00
    address public unresolved_8da5cb5b; // storage slot: 0x02
    bytes32 store_h; // storage slot: 0x02
    uint256 public priceStaleness; // storage slot: 0x03
    address public usdtAddress; // storage slot: 0x04
    address public taAddress; // storage slot: 0x05
    address store_n; // storage slot: 0x06
    bytes32 store_g; // storage slot: 0x06
    address public unresolved_238ac933; // storage slot: 0x07
    bytes32 store_q; // storage slot: 0x07
    uint256 public unresolved_a22d5f2a; // storage slot: 0x08
    uint256 public nextStakeId; // storage slot: 0x09
    uint256 store_i; // storage slot: var_a
    
    mapping(bytes32 => bytes32) storage_map_c; // storage slot: 0x0a
    mapping(bytes32 => bytes32) storage_map_l; // storage slot: 0x0b
    mapping(bytes32 => bytes32) storage_map_t; // storage slot: 0x0c
    mapping(address => bytes32) storage_map_k; // storage slot: 0x0d
    mapping(address => uint256) public claimNonces; // storage slot: 0x0e
    mapping(address => uint256) public unresolved_83d55f84; // storage slot: 0x0f
    mapping(address => uint256) public unresolved_ae403149; // storage slot: 0x10
    
    error CustomError_00000000();
    event Deposit(address, uint256, address, uint256, uint256);
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_6e452f8f();
    event Event_872713cb();
    event Event_8be0079c();
    event Event_ae503bcc();
    event Event_b61ea196();
    event Event_c66badbc();
    
    /// @custom:selector    0xd02641a0
    /// @custom:signature   getTokenPrice(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getTokenPrice(address arg0) public returns (uint256) {
        require(true);
        if (arg0 - usdtAddress) {
            if (uint8(storage_map_c[arg0] / 0x0100) + type(uint256).max) {
                if (uint8(storage_map_c[arg0] / 0x0100) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe) {
                    return storage_map_c[arg0].field_1;
                } else {
                    require(address(storage_map_c[arg0] / 0x010000), "No feed");
                    (bool success, bytes memory ret0) = address(address(storage_map_c[arg0] / 0x010000)).Unresolved_feaf968c(var_d); // staticcall
                    if (!success) {
                        if (!success) {
                            require(storage_map_c[arg0].field_1 > 0, "No price available");
                            return storage_map_c[arg0].field_1;
                        }
                    } else {
                        uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                        require(var_h + ret0.length - var_h >= 0xa0);
                        require(var_i == uint80(var_i));
                        require(var_j == uint80(var_j));
                        if (!0x01) {
                            require(var_k > 0, "No price available");
                        }
                    }
                }
            } else {
                require(address(storage_map_c[arg0] / 0x010000), "No pair");
                (bool success, bytes memory ret0) = address(address(storage_map_c[arg0] / 0x010000)).Unresolved_0902f1ac(0x20); // staticcall
                require(success);
                uint256 var_h = var_h + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_h + ret0.length - var_h >= 0x60);
                require(var_i == uint112(var_i));
                require(var_n == uint112(var_n));
                require(var_o == uint32(var_o));
                (bool success, bytes memory ret0) = address(address(storage_map_c[arg0] / 0x010000)).Unresolved_0dfe1681(0x07); // staticcall
                require(success);
                uint256 var_h = var_h + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_h + ret0.length - var_h >= 0x20);
                require(var_i == address(var_i));
            }
        } else {
            return 0x0de0b6b3a7640000;
        }
    }
    
    /// @custom:selector    0x3b8ef58d
    /// @custom:signature   setPriceStaleness(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setPriceStaleness(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        priceStaleness = arg0;
    }
    
    /// @custom:selector    0xa96e2423
    /// @custom:signature   setWethAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWethAddress(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, "Invalid WETH");
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
    }
    
    /// @custom:selector    0xd004f0f7
    /// @custom:signature   swap(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function swap(address arg0, uint256 arg1) public {
        require(true);
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(usdtAddress == arg0, "Invalid token");
        if (taAddress - usdtAddress) {
            if (uint8(storage_map_c[taAddress] / 0x0100) + type(uint256).max) {
                require(address(storage_map_c[taAddress] / 0x010000), "No feed");
                (bool success, bytes memory ret0) = address(address(storage_map_c[taAddress] / 0x010000)).Unresolved_feaf968c(var_d); // staticcall
                if (!success) {
                    if (!success) {
                        require(storage_map_c[taAddress].field_1 > 0, "No price available");
                        require(storage_map_c[taAddress].field_1 > 0, "TA price not set");
                    }
                } else {
                    uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    require(var_h + ret0.length - var_h >= 0xa0);
                    require(var_i == uint80(var_i));
                    require(var_j == uint80(var_j));
                    if (!0x01) {
                        require(var_k > 0, "No price available");
                    }
                }
            } else {
                require(address(storage_map_c[taAddress] / 0x010000), "No pair");
                (bool success, bytes memory ret0) = address(address(storage_map_c[taAddress] / 0x010000)).Unresolved_0902f1ac(0x20); // staticcall
                require(success);
                uint256 var_h = var_h + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_h + ret0.length - var_h >= 0x60);
                require(var_i == uint112(var_i));
                require(var_n == uint112(var_n));
                require(var_o == uint32(var_o));
                (bool success, bytes memory ret0) = address(address(storage_map_c[taAddress] / 0x010000)).Unresolved_0dfe1681(0x07); // staticcall
                require(success);
                uint256 var_h = var_h + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_h + ret0.length - var_h >= 0x20);
                require(var_i == address(var_i));
            }
        } else {
            require(0x0de0b6b3a7640000 > 0, "TA price not set");
        }
    }
    
    /// @custom:selector    0xba46ae72
    /// @custom:signature   tokenInfos(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenInfos(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(storage_map_c[arg0].field_0.field_0, uint8(storage_map_c[arg0] / 0x0100), address(storage_map_c[arg0] / 0x010000), storage_map_c[arg0].field_1);
    }
    
    /// @custom:selector    0x18daad3b
    /// @custom:signature   Unresolved_18daad3b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_18daad3b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(block.timestamp <= arg3, "Signature expired");
        require(arg2 == storage_map_k[msg.sender], "Invalid nonce");
        require(msg.sender == storage_map_l[arg0].field_0, "Not order owner");
        require(!storage_map_l[arg0].field_3.field_0, "Already withdrawn");
        uint256 var_j = 0xc0 + (0x20 + var_j);
        if (0x24e830d3205e08bc124d8de8a3cfea28cab8a313 == address(this)) {
            uint256 var_j = 0xc0 + var_j;
            uint256 var_u = msg.data[0x04 + arg4 + 0x20:0x04 + arg4 + 0x20 + msg.data[0x04 + arg4]];
            if (var_w <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_j = var_j + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == unresolved_238ac933, "Invalid signature");
                    if (storage_map_k[msg.sender] + 0x01) {
                        storage_map_k[msg.sender] += 0x01;
                        storage_map_k[msg.sender].field_3 = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[msg.sender].field_3;
                        (bool success, bytes memory ret0) = address(taAddress).Unresolved_23b872dd(msg.sender, 0xdead, arg1); // call
                        if (success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01) {
                            require(success, CustomError_5274afe7());
                            if (storage_map_k[msg.sender].field_1.field_0 - store_n) {
                                var_af = storage_map_k[msg.sender].field_2;
                                (bool success, bytes memory ret0) = address(storage_map_k[msg.sender].field_1.field_0.field_0).Unresolved_a9059cbb(msg.sender, var_af, arg1); // call
                                if (success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01) {
                                    require(success, CustomError_5274afe7());
                                } else {
                                    require(!(!success & 0x01));
                                    require(success & (!ret0.length & storage_map_k[msg.sender].field_1.field_0.field_0.field_0.code.length > 0), CustomError_5274afe7());
                                }
                            } else {
                                var_ad = storage_map_k[msg.sender].field_2;
                                require(store_n.code.length);
                                (bool success, bytes memory ret0) = address(store_n).Unresolved_2e1a7d4d(var_ad, var_ai); // call
                                require(success);
                                payable(address(msg.sender)).transfer(storage_map_k[msg.sender].field_2);
                                require(success, "ETH transfer failed");
                            }
                            emit Event_6e452f8f(msg.sender, arg0, storage_map_k[msg.sender].field_1.field_0.field_0, storage_map_k[msg.sender].field_2, arg1);
                            store_i = 0x01;
                        } else {
                            require(!success & 0x01, CustomError_5274afe7());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x327b7c22
    /// @custom:signature   Unresolved_327b7c22(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_327b7c22(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        unresolved_a22d5f2a = arg0;
        storage_map_c[taAddress].field_1 = arg0;
        emit Event_872713cb(unresolved_a22d5f2a, arg0);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_8dfc202b());
        store_h = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_h;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x415b43ac
    /// @custom:signature   Unresolved_415b43ac(address arg0, bool arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_415b43ac(address arg0, bool arg1) public pure {
        require(true);
        require(arg1 == uint8(arg1));
    }
    
    /// @custom:selector    0x5bb16e70
    /// @custom:signature   Unresolved_5bb16e70(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5bb16e70(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg1 <= unresolved_ae403149[arg0], "Insufficient swap pool");
        if (unresolved_ae403149[arg0] - arg1 <= unresolved_ae403149[arg0]) {
            unresolved_ae403149[arg0] -= arg1;
            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(msg.sender, arg1); // call
            if (success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01) {
                require(success, CustomError_5274afe7());
            } else {
                require(!(!success & 0x01));
                require(success & (!ret0.length & arg0.code.length > 0), CustomError_5274afe7());
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_h / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x6260326b
    /// @custom:signature   Unresolved_6260326b(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6260326b(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(msg.sender); // call
        if (success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01) {
            require(success, CustomError_5274afe7());
            if (unresolved_ae403149[arg0] <= arg1 + unresolved_ae403149[arg0]) {
                unresolved_ae403149[arg0] += arg1;
            }
        } else {
            require(!success & 0x01, CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, "Invalid signer");
        store_q = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_q;
    }
    
    /// @custom:selector    0x7023f0c6
    /// @custom:signature   Unresolved_7023f0c6(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7023f0c6(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(msg.sender); // call
        if (success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01) {
            require(success, CustomError_5274afe7());
        } else {
            require(!(!success & 0x01));
            require(success & (!ret0.length & arg0.code.length > 0), CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x77ef602e
    /// @custom:signature   Unresolved_77ef602e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_77ef602e(uint256 arg0) public view returns (bool) {
        return abi.encodePacked(storage_map_l[arg0].field_0.field_0, storage_map_l[arg0].field_1.field_0.field_0, storage_map_l[arg0].field_2, storage_map_l[arg0].field_3.field_0);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        store_h = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_h;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_s & 0x01) - (store_s >> 0x01 < 0x20) && (store_s & 0x01) - (store_s >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_k + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0xa24aed11
    /// @custom:signature   Unresolved_a24aed11(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a24aed11(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(store_n, "WETH not configured");
        require(msg.value > 0, "No ETH sent");
        require(block.timestamp <= arg1, "Signature expired");
        uint256 var_c = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
        require(!storage_map_t[keccak256(memory[var_b:var_b + (msg.data[0x04 + arg2] + var_b - var_b)])].field_0, "Signature already used");
        storage_map_t[keccak256(memory[var_b:var_b + (msg.data[0x04 + arg2] + var_b - var_b)])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_t[keccak256(memory[var_b:var_b + (msg.data[0x04 + arg2] + var_b - var_b)])];
        uint256 var_b = var_b + 0xe0;
        if (0x24e830d3205e08bc124d8de8a3cfea28cab8a313 == address(this)) {
            uint256 var_b = 0xc0 + var_b;
            uint256 var_u = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
            if (var_w <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_b = var_b + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == unresolved_238ac933, "Invalid signature");
                    require(store_n.code.length);
                    (bool success, bytes memory ret0) = address(store_n).Unresolved_d0e30db0{ value: msg.value }(var_w); // call
                    require(success);
                    if (nextStakeId + 0x01) {
                        nextStakeId += 0x01;
                        storage_map_l[nextStakeId] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[nextStakeId] | address(var_c);
                        storage_map_l[nextStakeId].field_1 = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[nextStakeId].field_1 | address(var_u);
                        storage_map_l[nextStakeId].field_2 = var_af;
                        storage_map_l[nextStakeId].field_3 = storage_map_l[nextStakeId].field_3 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | var_z;
                        emit Deposit(msg.sender, nextStakeId, store_n, msg.value, arg0);
                        store_i = 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb8b39c1d
    /// @custom:signature   Unresolved_b8b39c1d(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_b8b39c1d(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(block.timestamp <= arg3, "Signature expired");
        uint256 var_c = msg.data[0x04 + arg4 + 0x20:0x04 + arg4 + 0x20 + msg.data[0x04 + arg4]];
        require(!storage_map_t[keccak256(memory[var_b:var_b + (msg.data[0x04 + arg4] + var_b - var_b)])].field_0, "Signature already used");
        storage_map_t[keccak256(memory[var_b:var_b + (msg.data[0x04 + arg4] + var_b - var_b)])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_t[keccak256(memory[var_b:var_b + (msg.data[0x04 + arg4] + var_b - var_b)])];
        uint256 var_b = 0xe0 + var_b;
        if (0x24e830d3205e08bc124d8de8a3cfea28cab8a313 == address(this)) {
            uint256 var_b = 0xc0 + var_b;
            uint256 var_u = msg.data[0x04 + arg4 + 0x20:0x04 + arg4 + 0x20 + msg.data[0x04 + arg4]];
            if (var_w <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_b = var_b + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == unresolved_238ac933, "Invalid signature");
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(msg.sender, address(this), arg1); // call
                    if (success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01) {
                        require(success, CustomError_5274afe7());
                        if (nextStakeId + 0x01) {
                            nextStakeId += 0x01;
                            storage_map_l[nextStakeId] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[nextStakeId] | address(var_c);
                            storage_map_l[nextStakeId].field_1 = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[nextStakeId].field_1 | address(var_u);
                            storage_map_l[nextStakeId].field_2 = var_ai;
                            storage_map_l[nextStakeId].field_3 = storage_map_l[nextStakeId].field_3 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | var_z;
                            emit Deposit(msg.sender, nextStakeId, arg0, arg1, arg2);
                            store_i = 0x01;
                        }
                    } else {
                        require(!success & 0x01, CustomError_5274afe7());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd5fa19a9
    /// @custom:signature   Unresolved_d5fa19a9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d5fa19a9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(block.timestamp <= arg3, "Signature expired");
        require(arg2 == claimNonces[msg.sender], "Invalid nonce");
        uint256 var_j = 0xc0 + (0x20 + var_j);
        if (0x24e830d3205e08bc124d8de8a3cfea28cab8a313 == address(this)) {
            uint256 var_j = 0xc0 + var_j;
            uint256 var_u = msg.data[0x04 + arg4 + 0x20:0x04 + arg4 + 0x20 + msg.data[0x04 + arg4]];
            if (var_w <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_j = var_j + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == unresolved_238ac933, "Invalid signature");
                    if (claimNonces[msg.sender] + 0x01) {
                        claimNonces[msg.sender] += 0x01;
                        (bool success, bytes memory ret0) = address(usdtAddress).Unresolved_a9059cbb(msg.sender, arg0, var_ag); // call
                        if (success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01) {
                            require(success, CustomError_5274afe7());
                            if (arg1) {
                                (bool success, bytes memory ret0) = address(taAddress).Unresolved_23b872dd(msg.sender, 0xdead, arg1); // call
                                if (success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01) {
                                    require(success, CustomError_5274afe7());
                                } else {
                                    require(!(!success & 0x01));
                                    require(success & (!ret0.length & taAddress.code.length > 0), CustomError_5274afe7());
                                }
                            }
                            emit Event_b61ea196(msg.sender, arg0, arg1, arg2);
                            store_i = 0x01;
                        } else {
                            require(!success & 0x01, CustomError_5274afe7());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf0b272c1
    /// @custom:signature   Unresolved_f0b272c1(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f0b272c1(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(block.timestamp <= arg2, "Signature expired");
        require(arg1 == unresolved_83d55f84[msg.sender], "Invalid nonce");
        uint256 var_i = 0xc0 + var_i;
        if (0x24e830d3205e08bc124d8de8a3cfea28cab8a313 == address(this)) {
            uint256 var_i = 0xc0 + var_i;
            uint256 var_t = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            if (var_v <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_i = var_i + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == unresolved_238ac933, "Invalid signature");
                    if (unresolved_83d55f84[msg.sender] + 0x01) {
                        unresolved_83d55f84[msg.sender] += 0x01;
                        (bool success, bytes memory ret0) = address(taAddress).Unresolved_a9059cbb(msg.sender, arg0, var_af); // call
                        if (success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01) {
                            require(success, CustomError_5274afe7());
                        } else {
                            require(!(!success & 0x01));
                            require(success & (!ret0.length & taAddress.code.length > 0), CustomError_5274afe7());
                        }
                        emit Event_c66badbc(msg.sender, arg0, arg1);
                        store_i = 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf72b09a6
    /// @custom:signature   Unresolved_f72b09a6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f72b09a6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!uint8(store_h / 0x010000000000000000000000000000000000000000), CustomError_d93c0665());
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(block.timestamp <= arg3, "Signature expired");
        require(arg2 == claimNonces[msg.sender], "Invalid nonce");
        uint256 var_j = 0xc0 + (0x20 + var_j);
        if (0x24e830d3205e08bc124d8de8a3cfea28cab8a313 == address(this)) {
            uint256 var_j = 0xc0 + var_j;
            uint256 var_u = msg.data[0x04 + arg4 + 0x20:0x04 + arg4 + 0x20 + msg.data[0x04 + arg4]];
            if (var_w <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_j = var_j + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == unresolved_238ac933, "Invalid signature");
                    if (claimNonces[msg.sender] + 0x01) {
                        claimNonces[msg.sender] += 0x01;
                        if (nextStakeId + 0x01) {
                            nextStakeId += 0x01;
                            storage_map_l[nextStakeId] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[nextStakeId] | address(var_s);
                            storage_map_l[nextStakeId].field_1 = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[nextStakeId].field_1 | address(var_u);
                            storage_map_l[nextStakeId].field_2 = var_af;
                            storage_map_l[nextStakeId].field_3 = storage_map_l[nextStakeId].field_3 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | var_z;
                            emit Deposit(msg.sender, nextStakeId, usdtAddress, arg0, arg1);
                            emit Event_ae503bcc(msg.sender, nextStakeId, arg0, arg1, arg2);
                            store_i = 0x01;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf978fd61
    /// @custom:signature   usedSignatures(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedSignatures(bytes32 arg0) public view returns (bool) {
        return storage_map_t[arg0].field_0;
    }
    
    /// @custom:selector    0x4f0e0ef3
    /// @custom:signature   wethAddress() public view returns (address)
    function wethAddress() public view returns (address) {
        return store_n;
    }
    
    /// @custom:selector    0xf5aa42bb
    /// @custom:signature   withdrawNonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawNonces(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_k[arg0];
    }
    
    /// @custom:selector    0x7c4304ff
    /// @custom:signature   withdrawPool(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawPool(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(msg.sender); // call
        if (success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01) {
            require(success, CustomError_5274afe7());
        } else {
            require(!(!success & 0x01));
            require(success & (!ret0.length & arg0.code.length > 0), CustomError_5274afe7());
        }
    }
}