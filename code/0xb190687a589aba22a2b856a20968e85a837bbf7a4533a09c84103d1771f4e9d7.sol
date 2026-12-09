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
    bytes public constant unresolved_54fd4d50 = 0xBytes([50, 46, 48, 46, 48, 45, 98, 101, 116, 97, 46, 49]);
    
    address public unresolved_8da5cb5b; // storage slot: 0x33
    bytes32 store_i; // storage slot: 0x33
    address public verifier; // storage slot: 0x65
    bytes32 store_a; // storage slot: 0x66
    bytes32 store_f; // storage slot: 0x67
    bytes32 store_b; // storage slot: 0x68
    bytes32 store_g; // storage slot: 0x69
    bytes public unresolved_dfb86f3b; // storage slot: 0x6b
    
    mapping(uint256 => address) storage_map_c; // storage slot: 0x6a
    mapping(uint256 => bytes32) storage_map_d; // storage slot: 0x6c
    
    error CustomError_00000000();
    event Event_8be0079c();
    
    /// @custom:selector    0x95aa79ca
    /// @custom:signature   attestValiditySeconds() public view returns (uint256)
    function attestValiditySeconds() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xadc879e9
    /// @custom:signature   chainID() public view returns (uint256)
    function chainID() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0xb93fe0c7
    /// @custom:signature   checkProver(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function checkProver(uint256 arg0, address arg1) public view {
        require(true);
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = 0x40 + var_a;
        require(0 - arg0, CustomError_318640a0());
        require(arg1, CustomError_d51f8177());
        uint256 var_a = 0x40 + var_a;
        if (storage_map_c[arg0].field_1.field_0 <= 0x02 && (storage_map_c[arg0].field_1.field_0 <= 0x02 && (uint8(storage_map_c[arg0].field_1 / 0x0100) <= 0x02 && uint8(storage_map_c[arg0].field_1 / 0x0100) <= 0x02))) {
            require(address(var_v) == arg1, CustomError_bbda25cb());
            require(uint64(var_w) >= block.timestamp, CustomError_4c3013ee());
            if (storage_map_d[var_x].field_0 <= 0x02 && (storage_map_d[var_x].field_0 <= 0x02 && (uint8(storage_map_d[var_x] / 0x0100) <= 0x02 && (uint8(storage_map_d[var_x] / 0x0100) <= 0x02 && (uint8(storage_map_d[var_x] / 0x010000) <= 0x02 && (uint8(storage_map_d[var_x] / 0x010000) <= 0x02 && (storage_map_d[var_x].field_1 & 0x01) - (storage_map_d[var_x].field_1 >> 0x01 < 0x20))))))) {
                uint256 var_a = var_a + (0x20 + (0x1f + (storage_map_d[var_x].field_1 >> 0x01)) / 0x20 * 0x20);
                if ((storage_map_d[var_x].field_1 & 0x01) - (storage_map_d[var_x].field_1 >> 0x01 < 0x20) && (0 <= 0x02 && var_ae <= 0x02)) {
                    require(var_ae, CustomError_7888b7ae());
                }
            }
        }
    }
    
    /// @custom:selector    0xce8dd88a
    /// @custom:signature   deregisterGoldenMeasurement(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deregisterGoldenMeasurement(bytes32 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        storage_map_d[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000 & storage_map_d[arg0];
        if ((storage_map_d[arg0].field_1 & 0x01) - (storage_map_d[arg0].field_1 >> 0x01 < 0x20)) {
            storage_map_d[arg0].field_1 = 0;
        }
    }
    
    /// @custom:selector    0xfeb1cb80
    /// @custom:signature   maxBlockNumberDiff() public view returns (uint256)
    function maxBlockNumberDiff() public view returns (uint256) {
        return store_f;
    }
    
    /// @custom:selector    0xee45abb0
    /// @custom:signature   nextInstanceId() public view returns (uint256)
    function nextInstanceId() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0x0c6dc467
    /// @custom:signature   Unresolved_0c6dc467(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0c6dc467(uint256 arg0) public view {
    }
    
    /// @custom:selector    0x3d5f6fe1
    /// @custom:signature   Unresolved_3d5f6fe1(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d5f6fe1(uint256 arg0) public view {
    }
    
    /// @custom:selector    0x4c3ff301
    /// @custom:signature   Unresolved_4c3ff301(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_4c3ff301(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0xa0] < block.number, CustomError_26dc884d());
        if (block.number >= msg.data[0x04 + arg0 + 0xa0]) {
            require(block.number - msg.data[0x04 + arg0 + 0xa0] < store_f, CustomError_01a98165());
            require(blockhash(msg.data[0x04 + arg0 + 0xa0]) == msg.data[0x04 + arg0 + 0xc0], CustomError_69dea963());
            require(msg.data[0x04 + arg0] < 0x03);
        }
    }
    
    /// @custom:selector    0x5aa4613a
    /// @custom:signature   Unresolved_5aa4613a(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5aa4613a(uint256 arg0) public view {
        require(arg0 < unresolved_dfb86f3b);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x979bebf7
    /// @custom:signature   Unresolved_979bebf7(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_979bebf7(uint256 arg0, uint256 arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + 0x60;
            if (0 >= msg.data[0x04 + arg0]) {
                if (0 >= var_f) {
                    unresolved_dfb86f3b = 0;
                    if (0 < var_f && 0 < var_f) {
                        unresolved_dfb86f3b += 0x01;
                        if (var_i <= 0x02) {
                            unresolved_dfb86f3b[unresolved_dfb86f3b] = var_i | unresolved_dfb86f3b[unresolved_dfb86f3b] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                        }
                    }
                } else {
                    if (0 < var_f) {
                        if (0 - uint8(var_k)) {
                            if (0 < var_f && (var_i <= 0x02 && (0 < var_f && (var_i <= 0x02 && (0 < var_f && (var_i <= 0x02 && 0 < var_f)))))) {
                                require(var_l > 0x02, CustomError_f06c2b38());
                            }
                        } else {
                            if (0 < var_f && (var_i <= 0x02 && 0 < var_f)) {
                                require(var_l > 0x02, CustomError_b970a295());
                            }
                        }
                    }
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(0x20 + (0x04 + arg0) + (msg.data.length - (0x20 + (0x04 + arg0))) - (0x20 + (0x04 + arg0)) >= 0x60);
                    if (!(var_b + 0x60 > 0xffffffffffffffff | var_b + 0x60 < var_b)) {
                        require(msg.data[0x20 + (0x04 + arg0)] < 0x03);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xaadd7f10
    /// @custom:signature   Unresolved_aadd7f10(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_aadd7f10(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public view {
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        if (0 >= unresolved_dfb86f3b) {
            require(0 - var_c, CustomError_d4a12d3c());
            if (0 >= var_c) {
                require(msg.data[0x04 + arg3] >= 0, CustomError_3f5169a7());
                if (var_c <= 0xffffffffffffffff && (msg.data[0x04 + arg3] <= 0xffffffffffffffff && msg.data[0x04 + arg3] <= 0xffffffffffffffff)) {
                    uint256 var_a = 0x40 + var_a;
                    if (0 < msg.data[0x04 + arg3]) {
                        require(msg.data[0x04 + arg3 + 0x20] < msg.data.length - (0x04 + arg3 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) <= msg.data.length - msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]);
                        require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] - (0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20])) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20])] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] - (0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20])]) >= 0x0180);
                        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
                            uint256 var_a = var_a + 0x60;
                            require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]] - (0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20])]) >= 0x0140);
                            if (!(var_a + 0x0140 < var_a | var_a + 0x0140 > 0xffffffffffffffff)) {
                                uint256 var_a = var_a + 0x0140;
                                require(msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20])] + 0x0160] <= 0xffffffffffffffff);
                                require(0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20])] + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20])] + 0x0160] + 0x1f < 0x20 + (0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]) + msg.data[0x04 + arg3 + 0x20 + msg.data[0x04 + arg3 + 0x20]]);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd4c23859
    /// @custom:signature   Unresolved_d4c23859(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_d4c23859(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            if (!(var_a + 0x0140 < var_a | var_a + 0x0140 > 0xffffffffffffffff)) {
                uint256 var_a = var_a + 0x0140;
                require(msg.data[0x04 + arg0 + 0x0160] <= 0xffffffffffffffff);
                if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0160]] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0160]]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0160]]) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0160]]) + 0x1f);
                    uint256 var_o = msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0160] + 0x20:0x04 + arg0 + msg.data[0x04 + arg0 + 0x0160] + 0x20 + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0160]]];
                    uint256 var_a = 0x40 + var_a;
                    if (0 >= var_u) {
                        if (var_av <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                            uint256 var_a = var_a + 0x20;
                            require(memory[0x20]);
                        } else {
                            if (0x03 <= 0x04 && (0x03 <= 0x04 && 0x03 <= 0x04)) {
                                require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xda39a661
    /// @custom:signature   Unresolved_da39a661(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_da39a661(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public view {
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_i = arg0 | store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf3a75479
    /// @custom:signature   Unresolved_f3a75479(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f3a75479(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf7cb4c7f
    /// @custom:signature   Unresolved_f7cb4c7f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_f7cb4c7f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(0x04 + arg1 + 0x60 - (0x04 + arg1 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg1 + 0x40] < 0x03);
        if (msg.data[0x04 + arg1 + 0x40] <= 0x02) {
            require(msg.data[0x04 + arg1 + 0x60] < msg.data.length - (0x04 + arg1) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x60]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg1 + msg.data[0x04 + arg1 + 0x60]) <= msg.data.length - msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0x60]]);
        }
    }
}