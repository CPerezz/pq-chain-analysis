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
    uint256 public constant CLAIM_BATCH_TYPEHASH = 102252696060248785319411755860617152814887814457354231839203091458301654192854;
    uint256 public constant CLAIM_TYPEHASH = 38150331867173979234318769667551287605561567153852945453662073152347090290823;
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant SIGNER_ROLE = 102655434171155357625921223596128619834448582336474538707449181985608080842608;
    uint256 public constant unresolved_a217fddf = 0;
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    
    bytes32 store_e; // storage slot: 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d100
    bytes32 store_h; // storage slot: var_e
    uint64 store_f; // storage slot: var_a
    uint8 store_b; // storage slot: var_a
    uint8 store_g; // storage slot: var_a
    
    mapping(uint256 => uint256) public unresolved_b9c486e2; // storage slot: 0x00
    mapping(address => uint8) storage_map_a; // storage slot: 0xb7db2dd08fcb62d0c9e08c51941cae53c267786a0b75803fb7960902fc8ef97d
    mapping(uint256 => bytes32) store_d; // storage slot: var_a
    
    error CustomError_00000000();
    event Event_2f878811();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_bc7cd75a();
    event Event_f6391f5c();
    
    /// @custom:selector    0x6ff1c9bc
    /// @custom:signature   emergencyWithdraw(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function emergencyWithdraw(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(storage_map_a[msg.sender].field_0, CustomError_e2517d3f());
        if (arg0) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                    uint256 var_g = var_g + 0x20;
                    require(var_g + 0x20 - var_g >= 0x20);
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
                    require(success);
                }
            } else {
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(msg.sender, 0); // call
                require(success);
                if (success && !(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                    uint256 var_g = var_g + 0x20;
                    require(var_g + 0x20 - var_g >= 0x20);
                    require(!(var_k - var_k));
                }
            }
        } else {
            payable(address(msg.sender)).transfer(address(this).balance);
            require(success);
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x5a05180f00000000000000000000000000000000000000000000000000000000) {
            if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x7965db0b00000000000000000000000000000000000000000000000000000000) {
                return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x7965db0b00000000000000000000000000000000000000000000000000000000;
            }
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x5a05180f00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x23f03c26
    /// @custom:signature   Unresolved_23f03c26(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_23f03c26(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg2 - arg2));
        require(!(arg4 - arg4));
        require(arg6 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg6] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg6]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg6]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg6];
            require(!store_b, CustomError_d93c0665());
            require(arg0, "Invalid user id");
            require(arg1, "Invalid claim id");
            require(arg4, "Invalid recipient");
            require(arg3, "Invalid amount");
            require(block.timestamp < arg5, "Claim expired");
            require(!unresolved_b9c486e2[arg1], "Claim already claimed");
            unresolved_b9c486e2[arg1] = arg0;
            if (!(var_c + 0x0100 > 0xffffffffffffffff | var_c + 0x0100 < var_c)) {
                uint256 var_c = var_c + 0x0100;
                if (store_d >> 0x01 < 0x20 != (store_d & 0x01) && !(var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                    uint256 var_c = var_c + (var_c + 0x20 - var_c + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            }
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = store_d[var_a].field_1;
        return var_c;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_d[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (!store_d[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_d[arg1][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d[arg1][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
            uint256 var_a = var_a;
        }
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(arg1 - msg.sender), CustomError_6697b232());
        uint256 var_a = var_a;
        if (store_d[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_d[arg1][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d[arg1][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            uint256 var_a = var_a;
            uint256 var_b = keccak256(arg1, arg1) + 0x01;
            if (0 != store_d[arg1].field_1[arg1] && (store_d[arg1].field_1[arg1] + type(uint256).max <= store_d[arg1].field_1[arg1] && (store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1] + type(uint256).max <= store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1] && store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1] + type(uint256).max < store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1]))) {
                var_a = keccak256(arg1, var_b);
                if (store_d[var_a].field_1[arg1] + type(uint256).max < store_d[var_a].field_1[arg1]) {
                    var_a = keccak256(arg1, var_b);
                    store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max] = 0 & store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max] | store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max];
                    var_a = store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max];
                    store_d[var_a].field_1[arg1].field_1[var_a] = store_d[var_a].field_1[arg1].field_1[var_a];
                }
            }
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_a[msg.sender].field_0, CustomError_e2517d3f());
        require(store_b, CustomError_8dfc202b());
        store_d = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg1];
            require(0x1a1423ec086f0097fa322247c5c136cfd0a54355 == address(this), CustomError_e07c8dba());
            require(0x1a1423ec086f0097fa322247c5c136cfd0a54355 != address(this), CustomError_e07c8dba());
            require(storage_map_a[msg.sender].field_0, CustomError_e2517d3f());
            (bool success, bytes memory ret0) = address(msg.sender).proxiableUUID(); // staticcall
            if (success) {
                if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                    uint256 var_c = var_c + 0x20;
                    require(var_c + 0x20 - var_c < 0x20, CustomError_4c9c8ce3());
                }
            } else {
                require(success, CustomError_4c9c8ce3());
                uint256 var_a = var_a;
                require(!(0 - var_a), CustomError_aa1d49a4());
                require(arg0.code.length, CustomError_4c9c8ce3());
                store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                emit Event_bc7cd75a(arg0);
                if (var_i) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_i]); // delegatecall
                    if (!ret0.length) {
                        if (success) {
                            if (!var_j) {
                                require(arg0.code.length, CustomError_9996b315());
                            } else {
                                require(var_j, CustomError_9996b315());
                            }
                        } else {
                            require(var_j, CustomError_d6bda275());
                        }
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                            if (success) {
                                require(arg0.code.length, CustomError_9996b315());
                            } else {
                                require(var_i, CustomError_d6bda275());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   Unresolved_8129fc1c() public payable
    function Unresolved_8129fc1c() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(store_f, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        store_d = 0x01 | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
        require(store_g, CustomError_d7e6bcf8());
        require(store_g, CustomError_d7e6bcf8());
        require(store_g, CustomError_d7e6bcf8());
        if (!(var_b + 0x40 > 0xffffffffffffffff | var_b + 0x40 < var_b)) {
            uint256 var_b = var_b + 0x40;
            if (!(var_b + 0x40 > 0xffffffffffffffff | var_b + 0x40 < var_b)) {
                require(store_g, CustomError_d7e6bcf8());
                require(store_g, CustomError_d7e6bcf8());
                if (var_h <= 0xffffffffffffffff && (store_d >> 0x01 < 0x20 != (store_d & 0x01) && 0x01 == (var_h > 0x1f))) {
                    store_d = (var_h << 0x01) + 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(storage_map_a[msg.sender].field_0, CustomError_e2517d3f());
        require(!store_b, CustomError_d93c0665());
        store_d = store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!store_e, "EIP712: Uninitialized");
        if (store_h >> 0x01 < 0x20 != (store_h & 0x01) && !(var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            uint256 var_g = var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (store_h >> 0x01 < 0x20 != (store_h & 0x01) && !(var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_g = var_g + (var_g + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            }
        }
    }
    
    /// @custom:selector    0x9010d07c
    /// @custom:signature   Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9010d07c(uint256 arg0, uint256 arg1) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        uint256 var_a = var_a;
        if (arg1 < store_d[var_a]) {
            var_a = keccak256(var_a, var_a);
            var_d = store_d[var_a][arg1].field_0;
            return var_d;
        }
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        var_c = store_d[arg1][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xa3246ad3
    /// @custom:signature   Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a3246ad3(uint256 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            return abi.encodePacked(0x20, var_h);
        }
    }
    
    /// @custom:selector    0xca15c873
    /// @custom:signature   Unresolved_ca15c873(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ca15c873(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = store_d[var_a];
        return var_c;
    }
    
    /// @custom:selector    0xd32f9a94
    /// @custom:signature   Unresolved_d32f9a94(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d32f9a94(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg0];
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && 0 >= msg.data[0x04 + arg0]) {
                (bool success, bytes memory ret0) = address(0x64).arbBlockNumber(); // staticcall
                require(success);
                if (success) {
                    if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                        uint256 var_c = var_c + 0x20;
                        require(var_c + 0x20 - var_c < 0x20);
                    }
                } else {
                    return abi.encodePacked(0x40, 0, var_i);
                }
            }
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        uint256 var_a = var_a;
        uint256 var_a = var_a;
        require(store_d[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        uint256 var_a = var_a;
        if (store_d[arg1][arg1].field_0) {
            uint256 var_a = var_a;
            store_d[arg1][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d[arg1][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
            uint256 var_a = var_a;
            uint256 var_b = keccak256(arg1, arg1) + 0x01;
            if (0 != store_d[arg1].field_1[arg1] && (store_d[arg1].field_1[arg1] + type(uint256).max <= store_d[arg1].field_1[arg1] && (store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1] + type(uint256).max <= store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1] && store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1] + type(uint256).max < store_d[0x4e487b7100000000000000000000000000000000000000000000000000000000].field_1[arg1]))) {
                var_a = keccak256(arg1, var_b);
                if (store_d[var_a].field_1[arg1] + type(uint256).max < store_d[var_a].field_1[arg1]) {
                    var_a = keccak256(arg1, var_b);
                    store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max] = 0 & store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max] | store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max];
                    var_a = store_d[var_a].field_1[arg1][store_d[var_a].field_1[arg1] + type(uint256).max];
                    store_d[var_a].field_1[arg1].field_1[var_a] = store_d[var_a].field_1[arg1].field_1[var_a];
                }
            }
        }
    }
    
    /// @custom:selector    0xf92970eb
    /// @custom:signature   Unresolved_f92970eb(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_f92970eb(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg3] << 0x05) + (0x04 + arg3) + 0x20 <= msg.data.length);
        require(!(arg4 - arg4));
        require(arg6 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg6] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg6]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg6]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg6];
            require(!store_b, CustomError_d93c0665());
            require(arg0, "Invalid user id");
            require(arg1, "Invalid claim id");
            require(arg4, "Invalid recipient");
            require(msg.data[0x04 + arg2], "Invalid tokens");
            require(block.timestamp < arg5, "Claim expired");
            require(!unresolved_b9c486e2[arg1], "Claim already claimed");
            unresolved_b9c486e2[arg1] = arg0;
            if (0 >= msg.data[0x04 + arg2]) {
                require(msg.data[0x04 + arg2 + 0x20] - address(msg.data[0x04 + arg2 + 0x20]));
            }
        }
    }
}