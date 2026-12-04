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
    uint256 public constant CALL_TYPEHASH = 52686134012613978710968346286138734947363116623846198402452163120895580733669;
    uint256 public constant PROPOSER_MULTICALL = 895156027917620341872145164378420018032426070676;
    bytes public constant unresolved_c6e88d25 = 0xBytes([67, 117, 115, 116, 111, 109, 46, 83, 112, 105, 114, 101, 46, 84, 114, 117, 115, 116, 108, 101, 115, 115, 80, 114, 111, 112, 111, 115, 101, 114, 46, 49, 46, 50, 46, 49]);
    
    address public unresolved_8da5cb5b; // storage slot: 0x02bba64e7430652145930adae881d691326297978bb594a18278514e41bad502
    bytes32 store_f; // storage slot: 0x02bba64e7430652145930adae881d691326297978bb594a18278514e41bad502
    bytes store_c; // storage slot: 0x02bba64e7430652145930adae881d691326297978bb594a18278514e41bad504
    bytes32 store_d; // storage slot: 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (store_c + keccak256(0x02bba64e7430652145930adae881d691326297978bb594a18278514e41bad504))
    bytes32 store_e; // storage slot: 0x46377c52f5b8c7c924f2a98eab3c1767b792a5ab4dea7b4269f0d35515988dbf + store_c
    
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x02bba64e7430652145930adae881d691326297978bb594a18278514e41bad503
    
    error CustomError_00000000();
    event Event_00000000();
    
    /// @custom:selector    0x20a35daa
    /// @custom:signature   Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg1] + (0x04 + arg1)));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (var_e <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    return 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x32a83efd
    /// @custom:signature   Unresolved_32a83efd(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_32a83efd(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg1] + (0x04 + arg1)));
            uint256 var_a = 0x80 + (0x20 + var_a);
            if (0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed != address(this)) {
                if (0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed != address(this)) {
                    uint256 var_a = 0xc0 + var_a;
                }
            } else {
                if (block.chainid != 0x01) {
                    uint256 var_a = 0xc0 + var_a;
                }
            }
            return keccak256(memory[var_a:var_a + 0x42]);
        }
    }
    
    /// @custom:selector    0x3a3d56fa
    /// @custom:signature   Unresolved_3a3d56fa(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3a3d56fa(address arg0, uint256 arg1) public {
        if (!msg.value) {
            require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
            require(arg0, CustomError_d92e233d());
            if (storage_map_b[arg0].field_0 - arg1) {
                storage_map_b[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
                if (!arg1) {
                    if (0 < store_c && (0 < store_c && (store_c - 0x01 <= store_c && (store_c - 0x01 < store_c && 0 < store_c)))) {
                        store_c[0] = store_c[store_c - 0x01].field_0.field_0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c[0];
                        if (store_c) {
                            store_d = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
                            store_c += type(uint256).max;
                        }
                    }
                } else {
                    store_c += 0x01;
                    store_e = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x4bbff0cd
    /// @custom:signature   Unresolved_4bbff0cd() public view returns (bytes memory)
    function Unresolved_4bbff0cd() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   Unresolved_8129fc1c() public
    function Unresolved_8129fc1c() public {
        require(address(this) == msg.sender, CustomError_82b42900());
        require(!unresolved_8da5cb5b, CustomError_0dc149f0());
        store_f = 0x8aa7d02ffd6d540d2f281c60697565b8e9bb9848 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        storage_map_b[0x04598d17aad017bf0734a364c5588b] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[0x04598d17aad017bf0734a364c5588b];
        if (0 < store_c && (store_c - 0x01 <= store_c && (store_c - 0x01 < store_c && 0 < store_c))) {
            store_c[0] = store_c[store_c - 0x01].field_0.field_0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c[0];
        }
        revert CustomError_d92e233d();
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        uint256 var_a = var_a + 0x60;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_n + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_j, var_n, var_n);
    }
    
    /// @custom:selector    0x9e281a98
    /// @custom:signature   Unresolved_9e281a98(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9e281a98(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(unresolved_8da5cb5b); // call
        require(success);
        if (!ret0.length) {
            require(arg0.code.length, CustomError_5274afe7());
        } else {
            require(0x01 == var_i, CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0xab98c5f8
    /// @custom:signature   Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        emit Event_00000000(arg2); // anonymous event
        require(0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 == msg.sender, CustomError_82b42900());
        require(0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 == msg.sender, CustomError_82b42900());
        uint256 var_b = var_b + (0x20 + (0x1f + msg.data[0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]]) / 0x20 * 0x20);
        uint256 var_b = 0x80 + (0x20 + var_b);
        if (0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed == address(this)) {
            uint256 var_b = 0xc0 + var_b;
            if (var_u <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_b = var_b + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    require(0 == address(this), CustomError_37e8456b());
                    require(storage_map_b[arg0].field_0, CustomError_48cbf26d());
                    payable(address(arg0)).transfer(0);
                    require(success, CustomError_93cfa3ee());
                    emit Event_00000000(); // anonymous event
                    return true;
                }
            }
        }
    }
    
    /// @custom:selector    0xb8fe8d5f
    /// @custom:signature   Unresolved_b8fe8d5f(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b8fe8d5f(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
    }
    
    /// @custom:selector    0x91657544
    /// @custom:signature   withdrawGas(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawGas(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        payable(address(unresolved_8da5cb5b)).transfer(arg0);
        require(success, "withdrawGas failed.");
    }
}