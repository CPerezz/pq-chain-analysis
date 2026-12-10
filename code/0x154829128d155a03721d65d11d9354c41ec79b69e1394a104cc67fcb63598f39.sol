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
    bytes public constant fees = 0xBytes([]);
    uint256 public constant MAX_ROYALTY_BPS = 1000;
    uint256 public constant maxTotal = 3333;
    uint256 public constant TICKET_TYPEHASH = 106715686606232284948068900282239402462107037533430253587625658456470203891949;
    bytes public constant unresolved_0d705df6 = caee23ea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001;
    uint256 public constant unresolved_1a6e80d1 = 1111;
    uint256 public constant unresolved_c45a0155 = 1279096364741464089593443490471256748978410169002;
    
    string public unresolved_06fdde03; // storage slot: 0x00
    string public unresolved_95d89b41; // storage slot: 0x01
    uint256 store_i; // storage slot: 0x06
    address public unresolved_8da5cb5b; // storage slot: 0x08
    bytes32 store_y; // storage slot: 0x08
    address store_z; // storage slot: 0x09
    bytes32 store_t; // storage slot: 0x09
    uint8 store_s; // storage slot: 0x09
    bytes32 keepera; // storage slot: 0x0a
    bytes32 keeperb; // storage slot: 0x0b
    address public unresolved_238ac933; // storage slot: 0x0c
    bytes32 store_x; // storage slot: 0x0c
    address public keeper; // storage slot: 0x0d
    bytes32 store_h; // storage slot: 0x0d
    bytes32 store_b; // storage slot: 0x0e
    bytes public unresolved_6c0360eb; // storage slot: 0x13
    address store_n; // storage slot: var_a
    address store_u; // storage slot: var_b
    bytes32 store_w; // storage slot: var_a
    
    mapping(uint256 => bytes32) storage_map_k; // storage slot: 0x02
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_l; // storage slot: 0x04
    mapping(address => mapping(address => bytes32)) storage_map_m; // storage slot: 0x05
    mapping(uint256 => uint96) storage_map_q; // storage slot: 0x07
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x0f
    mapping(uint256 => bytes32) storage_map_e; // storage slot: 0x10
    mapping(uint256 => bytes32) storage_map_d; // storage slot: 0x11
    mapping(uint256 => mapping(uint256 => bytes32)) storage_map_r; // storage slot: 0x12
    mapping(address => bytes32) storage_map_g; // storage slot: 0x71ea871c3caf26bb4cdc7611535688b9005786ae9567b266db0fde0a1b16e203
    
    error NotKeeper();
    event BaseURISet(string);
    event Event_17307eab();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event KeeperSet(address);
    event SignerSet(address);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x4f02c420
    /// @custom:signature   minted() public view returns (uint256)
    function minted() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_b;
    }
    
    /// @custom:selector    0x82b2df83
    /// @custom:signature   mintedOf(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function mintedOf(bytes32 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_c[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x82bf3bc3
    /// @custom:signature   numberOf(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function numberOf(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_d[arg0];
        return var_c;
    }
    
    /// @custom:selector    0xb8f9a738
    /// @custom:signature   pictureOf(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pictureOf(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_e[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x396478d3
    /// @custom:signature   releaseRoyalties(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function releaseRoyalties(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == unresolved_8da5cb5b, CustomError_f512b278());
        require(address(0x495d7d455f0710b2ffb0319abbe08fba902ae469).code.length);
        (bool success, bytes memory ret0) = address(0x495d7d455f0710b2ffb0319abbe08fba902ae469).Unresolved_48b75044(0xe00caa2946fc5919bd8a9accdfa5954640d122aa); // delegatecall
        require(success);
        if (success) {
            if (!(var_e > 0xffffffffffffffff | var_e < var_e)) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xa4cceccc
    /// @custom:signature   remainingOf(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function remainingOf(bytes32 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if (store_b < 0x0d05) {
            if (0x0d05 - store_b <= 0x0d05) {
                if (0 >= 0x0d05 - store_b) {
                    return 0x0d05 - store_b;
                } else {
                    return 0;
                }
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xbd674c4b
    /// @custom:signature   royaltyOwed(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function royaltyOwed(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_g[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x748747e6
    /// @custom:signature   setKeeper(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setKeeper(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | var_c;
        emit KeeperSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0xad0d7f6c00000000000000000000000000000000000000000000000000000000) {
            if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x2a55205a00000000000000000000000000000000000000000000000000000000) {
                if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) != 0x80ac58cd00000000000000000000000000000000000000000000000000000000) {
                    return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
                } else {
                    return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x80ac58cd00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x2a55205a00000000000000000000000000000000000000000000000000000000;
            }
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0xad0d7f6c00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x04634d8d
    /// @custom:signature   Unresolved_04634d8d(address arg0, uint96 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint96", "bytes12", "int96"]
    function Unresolved_04634d8d(address arg0, uint96 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(address(0x495d7d455f0710b2ffb0319abbe08fba902ae469).code.length);
        (bool success, bytes memory ret0) = address(0x495d7d455f0710b2ffb0319abbe08fba902ae469).Unresolved_a3ff39b2(arg0); // delegatecall
        require(success);
        if (!success) {
            require(arg1 <= 0x03e8, CustomError_8f486857());
            if (arg1) {
                require(arg1 <= 0x2710, CustomError_6f483d09());
                require(address(this), CustomError_b6d9900a());
                if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
                    store_i = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & arg1 << 0xa0 | address(this);
                    return ;
                }
            } else {
                store_i = 0;
                return ;
            }
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_k[arg0].field_0, CustomError_7e273289());
        var_d = storage_map_l[arg0].field_0;
        return var_d;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(storage_map_k[arg1].field_0, CustomError_7e273289());
        if (msg.sender != storage_map_k[arg1].field_0.field_0) {
            require(storage_map_m[storage_map_k[arg1].field_0.field_0][msg.sender].field_0, CustomError_a9fbf51f());
            emit Event_8c5be1e5(storage_map_m[storage_map_k[arg1].field_0.field_0][msg.sender].field_0.field_0, arg0, arg1);
        } else {
            require(msg.sender == storage_map_k[arg1].field_0.field_0, CustomError_a9fbf51f());
            emit Event_8c5be1e5(storage_map_k[arg1].field_0.field_0, arg0, arg1);
        }
        storage_map_l[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[arg1];
        return ;
    }
    
    /// @custom:selector    0x098144d4
    /// @custom:signature   Unresolved_098144d4() public view returns (address)
    function Unresolved_098144d4() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_n;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg1, CustomError_64a0ae92());
        if (storage_map_k[arg2].field_0) {
            require(store_n.code.length);
            (bool success, bytes memory ret0) = address(store_n).Unresolved_caee23ea(msg.sender); // staticcall
            require(success);
            if (storage_map_k[arg2].field_0 != msg.sender && storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                if (!storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                    if (0 == !storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                        revert CustomError_177e802f();
                    } else {
                        revert CustomError_7e273289();
                    }
                } else {
                    storage_map_l[arg2] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[arg2];
                    unresolved_70a08231[storage_map_l[arg2].field_0] += type(uint256).max;
                    unresolved_70a08231[arg1] += 0x01;
                    storage_map_k[arg2] = storage_map_k[arg2] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
                    emit Transfer(storage_map_k[arg2].field_0, arg1, arg2);
                    require(!(storage_map_k[arg2].field_0 - arg0), CustomError_64283d7b());
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x2a55205a
    /// @custom:signature   Unresolved_2a55205a(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2a55205a(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        if (!arg1 | arg1 * storage_map_q[arg0].field_160 / arg1 == storage_map_q[arg0].field_160) {
            var_d = storage_map_q[arg0].field_0.field_0;
            uint256 var_e = arg1 * storage_map_q[arg0].field_160 / 0x2710;
            return abi.encodePacked(var_d, var_e);
        }
    }
    
    /// @custom:selector    0x2fbc4802
    /// @custom:signature   Unresolved_2fbc4802(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2fbc4802(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        var_c = storage_map_r[arg0][arg1];
        return var_c;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable returns (uint256)
    function Unresolved_3f4ba83a() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(store_s, CustomError_8dfc202b());
        store_t = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_t;
        emit Event_5db9ee0a(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_42842e0e(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        if (!(var_a + 0x20 > 0xffffffffffffffff | var_a + 0x20 < var_a)) {
            uint256 var_a = var_a + 0x20;
            require(arg1, CustomError_64a0ae92());
            if (storage_map_k[arg2].field_0) {
                require(store_u.code.length);
                (bool success, bytes memory ret0) = address(store_u).Unresolved_caee23ea(msg.sender); // staticcall
                require(success);
                if (storage_map_k[arg2].field_0 != msg.sender && storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                    if (!storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                        if (0 == !storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                            revert CustomError_177e802f();
                        } else {
                            revert CustomError_7e273289();
                        }
                    } else {
                        storage_map_l[arg2] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[arg2];
                        unresolved_70a08231[storage_map_l[arg2].field_0] += type(uint256).max;
                        unresolved_70a08231[arg1] += 0x01;
                        storage_map_k[arg2] = storage_map_k[arg2] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
                        emit Transfer(storage_map_k[arg2].field_0, arg1, arg2);
                        require(!(storage_map_k[arg2].field_0 - arg0), CustomError_64283d7b());
                        if (arg1.code.length) {
                            (bool success, bytes memory ret0) = address(arg1).Unresolved_150b7a02(msg.sender); // call
                            if (success) {
                                if (!(var_a + 0x20 > 0xffffffffffffffff | var_a + 0x20 < var_a)) {
                                    uint256 var_a = var_a + 0x20;
                                    require(var_a + 0x20 - var_a >= 0x20);
                                    require(!(var_n - (var_n & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
                                    require(!(0xeaf485fe00000000000000000000000000000000000000000000000000000000 + (0xffffffff00000000000000000000000000000000000000000000000000000000 & var_n)), CustomError_64a0ae92());
                                    return ;
                                }
                            } else {
                                require(!success, CustomError_64a0ae92());
                                if (!ret0.length) {
                                    require(var_p, CustomError_64a0ae92());
                                }
                            }
                        } else {
                            return ;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x55f804b3
    /// @custom:signature   Unresolved_55f804b3(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_55f804b3(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg0];
            uint256 var_e = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + var_d];
            if (var_g <= 0xffffffffffffffff && unresolved_6c0360eb >> 0x01 < 0x20 != (unresolved_6c0360eb & 0x01)) {
                if (0x01 == (var_g > 0x1f)) {
                    if ((var_g & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g) {
                        store_w = ~(type(uint256).max >> (var_g << 0x03 & 0xf8)) & var_e;
                    }
                    unresolved_6c0360eb = (var_g << 0x01) + 0x01;
                } else {
                    if (var_g) {
                        unresolved_6c0360eb = ~(type(uint256).max >> (var_g << 0x03)) & var_e | var_g << 0x01;
                    } else {
                        unresolved_6c0360eb = ~(type(uint256).max >> (var_g << 0x03)) & 0 | var_g << 0x01;
                    }
                }
                emit BaseURISet(0x20, var_g);
                return ;
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_s;
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_k[arg0].field_0, CustomError_7e273289());
        var_d = storage_map_k[arg0].field_0.field_0;
        return var_d;
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_x = store_x & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | var_c;
        emit SignerSet(arg0);
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_t = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
        store_y = store_y & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        return ;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(store_z - msg.sender), CustomError_118cdaa7());
        store_t = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
        store_y = msg.sender | store_y & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
        return ;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable returns (uint256)
    function Unresolved_8456cb59() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(!store_s, CustomError_d93c0665());
        store_t = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_t;
        emit Event_62e78cea(msg.sender);
        return ;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(0x50757a7a6c65506963747572657300000000000000000000000000000000000e == 0xff, CustomError_b3512b0c());
        if (keepera >> 0x01 < 0x20 != (keepera & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
            if (keeperb >> 0x01 < 0x20 != (keeperb & 0x01) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_j) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_j, var_j, var_j);
                }
            }
        }
    }
    
    /// @custom:selector    0x8d2d7a7a
    /// @custom:signature   Unresolved_8d2d7a7a() public payable returns (uint256)
    function Unresolved_8d2d7a7a() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == unresolved_8da5cb5b, CustomError_f512b278());
        require(address(0x495d7d455f0710b2ffb0319abbe08fba902ae469).code.length);
        (bool success, bytes memory ret0) = address(0x495d7d455f0710b2ffb0319abbe08fba902ae469).TreasuryGroupUpdateFailed(); // delegatecall
        require(success);
        if (success) {
            if (!(var_d > 0xffffffffffffffff | var_d < var_d)) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x9de6e558
    /// @custom:signature   Unresolved_9de6e558(uint256 arg0, uint256 arg1, address arg2, uint64 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_9de6e558(uint256 arg0, uint256 arg1, address arg2, uint64 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(0x80 <= 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(!store_s, CustomError_d93c0665());
        require(!(arg2 - arg2));
        require(arg1, CustomError_58b1509d());
        require(!(arg2 - arg2));
        if (msg.sender - arg2) {
            require(arg2 - arg2, CustomError_ce822f7f());
        } else {
            require(!(arg3 - arg3));
            if (block.timestamp > arg3) {
                require(arg3 - arg3, CustomError_95693653());
            } else {
                require(!(arg2 - arg2));
                require(!(arg3 - arg3));
                if (!(var_i + 0xc0 > 0xffffffffffffffff | var_i + 0xc0 < var_i)) {
                    uint256 var_i = var_i + 0xc0;
                    if (0xf57760c0f36cd701d46baea3c4319a69a7c16df7 == address(this) && (block.chainid != 0x01 && !(var_i + 0xc0 > 0xffffffffffffffff | var_i + 0xc0 < var_i))) {
                        uint256 var_i = var_i + 0xc0;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender, CustomError_a9fbf51f());
        require(arg0, CustomError_5b08ba18());
        storage_map_m[msg.sender][arg0] = uint8(arg1) | storage_map_m[msg.sender][arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_17307eab(msg.sender, arg0, arg1);
        return ;
    }
    
    /// @custom:selector    0xa9fc664e
    /// @custom:signature   Unresolved_a9fc664e(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a9fc664e(address arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(arg0 - store_n), CustomError_7ccd8b2e());
        return ;
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_b88d4fde(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg3 <= 0xffffffffffffffff);
        require(arg3 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg3]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg3];
            require(arg3 + 0x24 + msg.data[0x04 + arg3] <= msg.data.length);
            require(arg1, CustomError_64a0ae92());
            if (storage_map_k[arg2].field_0) {
                require(store_n.code.length);
                (bool success, bytes memory ret0) = address(store_n).Unresolved_caee23ea(msg.sender); // staticcall
                require(success);
                if (storage_map_k[arg2].field_0 != msg.sender && storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                    if (!storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                        if (0 == !storage_map_m[storage_map_k[arg2].field_0][msg.sender].field_0) {
                            revert CustomError_177e802f();
                        } else {
                            revert CustomError_7e273289();
                        }
                    } else {
                        storage_map_l[arg2] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[arg2];
                        unresolved_70a08231[storage_map_l[arg2].field_0] += type(uint256).max;
                        unresolved_70a08231[arg1] += 0x01;
                        storage_map_k[arg2] = storage_map_k[arg2] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
                        emit Transfer(storage_map_k[arg2].field_0, arg1, arg2);
                        require(!(storage_map_k[arg2].field_0 - arg0), CustomError_64283d7b());
                        if (arg1.code.length) {
                            (bool success, bytes memory ret0) = address(arg1).Unresolved_150b7a02(msg.sender); // call
                            if (!success) {
                                require(!success, CustomError_64a0ae92());
                                require(var_q, CustomError_64a0ae92());
                            }
                        } else {
                            return ;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_k[arg0].field_0, CustomError_7e273289());
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_z;
    }
    
    /// @custom:selector    0xe68f7eb0
    /// @custom:signature   Unresolved_e68f7eb0(uint256 arg0, uint256 arg1, address arg2, uint64 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint64", "bytes8", "int64"]
    function Unresolved_e68f7eb0(uint256 arg0, uint256 arg1, address arg2, uint64 arg3) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
            uint256 var_g = var_g + 0xc0;
            if (0xf57760c0f36cd701d46baea3c4319a69a7c16df7 == address(this)) {
                if (block.chainid != 0x01) {
                    if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                        uint256 var_g = var_g + 0xc0;
                        return 0xa0;
                    }
                } else {
                    var_o = keccak256(memory[var_g:var_g + 0x42]);
                    return var_o;
                }
            } else {
                var_o = keccak256(memory[var_g:var_g + 0x42]);
                return var_o;
            }
        }
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0, address arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        var_c = storage_map_m[arg0][arg1].field_0;
        return var_c;
    }
}