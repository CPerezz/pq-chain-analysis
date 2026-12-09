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
    uint256 tstore_a; // storage slot: unknown
    
    mapping(uint256 => bytes32) storage_map_a; // storage slot: 0x00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x9410ae88
    /// @custom:signature   dexCallback(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function dexCallback(address arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender == address(tstore_a), CustomError_16cece48());
        tstore_a = 0;
        if (!(0x020000000000000000000000000000000000000000 & tstore_a)) {
            require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d(arg1); // call
            require(success);
        } else {
            require(address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).code.length);
            (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_d0e30db0{ value: arg1 }(arg1); // call
            require(success);
            if (arg0) {
                if (arg0 != 0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(0x52aa899454998be5b000ad077a46bbe360f4e497); // call
                    if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
                        require(!(!success & 0x01));
                        require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                    } else {
                        var_f = var_f;
                        require(success, CustomError_5274afe7());
                    }
                } else {
                    require(address(this).balance >= arg1, CustomError_cf479181());
                    if (!(var_f + 0x20 > 0xffffffffffffffff | var_f + 0x20 < var_f)) {
                        payable(address(0x52aa899454998be5b000ad077a46bbe360f4e497)).transfer(arg1);
                        if (!success) {
                            require(ret0.length, CustomError_d6bda275());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x08c9fdc9
    /// @custom:signature   Unresolved_08c9fdc9(uint256 arg0, uint0 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_08c9fdc9(uint256 arg0, uint0 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(block.timestamp <= uint48(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xa0), CustomError_24bf66c5());
        require(!(storage_map_a[msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd8] & 0x01 << uint8(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd0)), CustomError_91cab504());
        bytes32 var_a = msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd8;
        storage_map_a[var_a] = storage_map_a[var_a] | 0x01 << uint8(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd0);
        uint256 var_f = msg.data[0:msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc0];
        require((msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0] & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0xd3ff34fbe635e294eb29810a9edbef0bbae52a63 == 0, CustomError_c6cc12ee());
        if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
            uint256 var_e = var_e + ((arg0 >> 0xf8) + 0x01 << 0x05) + 0x20;
            if (0x05 < 0x04 + (msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb0) && 0 != ((arg0 >> 0xf8 & 0x1f) == 0x1f)) {
                require(address(this).balance >= arg0 >> 0x60, CustomError_cf479181());
                uint256 var_m = (arg0 >> 0xe0) + 0x05 - (0x33 + uint8(arg0 >> 0xf0) * 0x0a) + 0x04;
                uint256 var_e = var_e + var_m + 0x20;
                if (0x33 >= 0x33 + uint8(arg0 >> 0xf0) * 0x0a) {
                    if (0 == (arg0 >> 0xfe < 0x02)) {
                        if (0 == (arg0 >> 0xfe == 0x02)) {
                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_(memory[var_e + 0x20:var_e + 0x20 + var_f]); // staticcall
                        } else {
                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_(memory[var_e + 0x20:var_e + 0x20 + var_f]); // delegatecall
                            if (!ret0.length) {
                                if (!success) {
                                    require(var_r, CustomError_d6bda275());
                                }
                            } else {
                                if (ret0.length <= 0xffffffffffffffff && !(var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                                    uint256 var_e = var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                    if (!success) {
                                        require(var_f, CustomError_d6bda275());
                                    }
                                }
                            }
                        }
                    } else {
                        payable(address(arg0 >> 0x60)).transfer(arg0 >> 0x60);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint248 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint248", "bytes31", "int248"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint248 arg2) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if ((msg.data[0x04 + arg1 + 0x20 + 0x20] & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            require(0xd3ff34fbe635e294eb29810a9edbef0bbae52a63 == 0, CustomError_c6cc12ee());
            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        } else {
            uint8 var_e = uint8((msg.data[0x04 + arg1 + 0x20 + 0x20] >> 0xff) + 0x1b);
            uint256 var_f = msg.data[0x04 + arg1 + 0x20];
            bytes32 var_g = msg.data[0x04 + arg1 + 0x20 + 0x20] & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
            revert();
        }
    }
    
    /// @custom:selector    0x61461954
    /// @custom:signature   Unresolved_61461954(uint256 arg0, uint0 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    function Unresolved_61461954(uint256 arg0, uint0 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (msg.sender == 0xd3ff34fbe635e294eb29810a9edbef0bbae52a63) {
            require(0x01, CustomError_16cece48());
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + ((arg0 >> 0xf8) + 0x01 << 0x05) + 0x20;
                if (0x05 < 0x04 + (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) && 0 != ((arg0 >> 0xf8 & 0x1f) == 0x1f)) {
                    require(address(this).balance >= arg0 >> 0x60, CustomError_cf479181());
                    uint256 var_h = (arg0 >> 0xe0) + 0x05 - (0x33 + uint8(arg0 >> 0xf0) * 0x0a) + 0x04;
                    uint256 var_d = var_d + var_h + 0x20;
                    if (0x33 >= 0x33 + uint8(arg0 >> 0xf0) * 0x0a) {
                        if (0 == (arg0 >> 0xfe < 0x02)) {
                            if (0 == (arg0 >> 0xfe == 0x02)) {
                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_(memory[var_d + 0x20:var_d + 0x20 + var_j]); // staticcall
                            } else {
                                (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_(memory[var_d + 0x20:var_d + 0x20 + var_j]); // delegatecall
                                if (!ret0.length) {
                                    if (!success) {
                                        require(var_m, CustomError_d6bda275());
                                    }
                                } else {
                                    if (ret0.length <= 0xffffffffffffffff && (!(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d) && !success)) {
                                        require(var_j, CustomError_d6bda275());
                                    }
                                }
                            }
                        } else {
                            payable(address(arg0 >> 0x60)).transfer(arg0 >> 0x60);
                        }
                    }
                }
            }
        } else {
            require(msg.sender <= 0xd3f81b5960e03e21121da47d618feb7f3e918628, CustomError_16cece48());
        }
    }
    
    /// @custom:selector    0x6a68c718
    /// @custom:signature   Unresolved_6a68c718(uint248 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint248", "bytes31", "int248"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_6a68c718(uint248 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == address(tstore_a), CustomError_16cece48());
        tstore_a = 0;
        (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg3); // staticcall
        require(success);
        require(success, CustomError_2632c9cc());
    }
    
    /// @custom:selector    0x7570ac98
    /// @custom:signature   Unresolved_7570ac98(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_7570ac98(uint256 arg0, uint256 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(block.timestamp <= uint48(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xa0), CustomError_24bf66c5());
        require(!(storage_map_a[msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd8] & 0x01 << uint8(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd0)), CustomError_91cab504());
        bytes32 var_a = msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd8;
        storage_map_a[var_a] = storage_map_a[var_a] | 0x01 << uint8(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd0);
        require((msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0] & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0xd3ff34fbe635e294eb29810a9edbef0bbae52a63 == 0, CustomError_c6cc12ee());
        tstore_a = arg0;
    }
    
    /// @custom:selector    0x8119c065
    /// @custom:signature   Unresolved_8119c065(uint248 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint248", "bytes31", "int248"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_8119c065(uint248 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (msg.sender == 0xd3ff34fbe635e294eb29810a9edbef0bbae52a63) {
            require(0x01, CustomError_16cece48());
            (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c2a40753(arg3); // staticcall
            require(success);
            require(success, CustomError_2632c9cc());
        } else {
            require(msg.sender <= 0xd3f81b5960e03e21121da47d618feb7f3e918628, CustomError_16cece48());
        }
    }
    
    /// @custom:selector    0x91bbdcc7
    /// @custom:signature   Unresolved_91bbdcc7(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_91bbdcc7(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (0 == ((arg0 >> 0xf8 & 0x1f) < 0x04) && 0 != ((arg0 >> 0xf8 & 0x1f) == 0x04) && !(arg0 >= 0 & arg0 + arg1 < arg1 | arg0 < 0 & arg0 + arg1 >= arg1)) {
            require(arg0 >> 0xf8 & 0x80, CustomError_f5717eaf());
            if (arg0 >> 0xf8 & 0x40) {
                if (arg0 + arg1 != 0x8000000000000000000000000000000000000000000000000000000000000000) {
                    return 0 - (0 - (arg0 + arg1));
                }
            } else {
                return arg0 + arg1;
            }
        }
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint0", "bytes0", "int0"]
    function Unresolved_91dd7346(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(msg.sender == 0x04444c5dc75cb358380d2e3de08a90, CustomError_16cece48());
        uint256 var_g = (msg.data[0x04 + arg0 + 0x20 + 0x21] >> 0xf8) + 0x01;
        uint256 var_e = var_e + (var_g << 0x05) + 0x20;
        if (0 != ((msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x04] >> 0xf8 & 0x1f) == 0x1f)) {
            require(address(this).balance >= msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x1a] >> 0x60, CustomError_cf479181());
            uint256 var_i = (msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01] >> 0xe0) + (0x04 + arg0 + 0x20 + 0x21 + 0x01) - (0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x1a + 0x14 + uint8(msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x04] >> 0xf0) * 0x0a) + 0x04;
            uint256 var_e = var_e + var_i + 0x20;
            if (0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x1a + 0x14 >= 0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x1a + 0x14 + uint8(msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x04] >> 0xf0) * 0x0a) {
                if (0 == (msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x04] >> 0xfe < 0x02)) {
                    if (0 == (msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x04] >> 0xfe == 0x02)) {
                        (bool success, bytes memory ret0) = address(msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x06] >> 0x60).Unresolved_(memory[var_e + 0x20:var_e + 0x20 + var_k]); // staticcall
                    } else {
                        (bool success, bytes memory ret0) = address(msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x06] >> 0x60).Unresolved_(memory[var_e + 0x20:var_e + 0x20 + var_k]); // delegatecall
                        if (!ret0.length) {
                            if (!success) {
                                require(var_n, CustomError_d6bda275());
                            }
                        } else {
                            if (ret0.length <= 0xffffffffffffffff && (!(var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e) && !success)) {
                                require(var_k, CustomError_d6bda275());
                            }
                        }
                    }
                } else {
                    payable(address(msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x06] >> 0x60)).transfer(msg.data[0x04 + arg0 + 0x20 + 0x21 + 0x01 + 0x1a] >> 0x60);
                }
            }
        }
    }
    
    /// @custom:selector    0xa2c608ee
    /// @custom:signature   Unresolved_a2c608ee(uint248 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint248", "bytes31", "int248"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg18446744073709551615 ["uint256", "bytes32", "int256"]
    function Unresolved_a2c608ee(uint248 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(block.timestamp <= uint48(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xa0), CustomError_24bf66c5());
        require(!(storage_map_a[msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd8] & 0x01 << uint8(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd0)), CustomError_91cab504());
        bytes32 var_a = msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd8;
        storage_map_a[var_a] = storage_map_a[var_a] | 0x01 << uint8(msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffb4] >> 0xd0);
        require((msg.data[msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0] & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(0xd3ff34fbe635e294eb29810a9edbef0bbae52a63 == 0, CustomError_c6cc12ee());
        (bool success, bytes memory ret0) = address(0x111111125421ca6dc452d289314280a0f8842a65).Unresolved_c6cc12ee(arg3, arg2); // staticcall
        require(success);
        require(success, CustomError_2632c9cc());
    }
    
    /// @custom:selector    0xa8991840
    /// @custom:signature   Unresolved_a8991840(uint256 arg0, uint0 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    function Unresolved_a8991840(uint256 arg0, uint0 arg1) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == address(tstore_a), CustomError_16cece48());
        tstore_a = 0;
        if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
            uint256 var_d = var_d + ((arg0 >> 0xf8) + 0x01 << 0x05) + 0x20;
            if (0x05 < 0x04 + (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) && 0 != ((arg0 >> 0xf8 & 0x1f) == 0x1f)) {
                require(address(this).balance >= arg0 >> 0x60, CustomError_cf479181());
                uint256 var_h = (arg0 >> 0xe0) + 0x05 - (0x33 + uint8(arg0 >> 0xf0) * 0x0a) + 0x04;
                uint256 var_d = var_d + var_h + 0x20;
                if (0x33 >= 0x33 + uint8(arg0 >> 0xf0) * 0x0a) {
                    if (0 == (arg0 >> 0xfe < 0x02)) {
                        if (0 == (arg0 >> 0xfe == 0x02)) {
                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_(memory[var_d + 0x20:var_d + 0x20 + var_j]); // staticcall
                        } else {
                            (bool success, bytes memory ret0) = address(arg0 >> 0x60).Unresolved_(memory[var_d + 0x20:var_d + 0x20 + var_j]); // delegatecall
                            if (!ret0.length) {
                                if (!success) {
                                    require(var_m, CustomError_d6bda275());
                                }
                            } else {
                                if (ret0.length <= 0xffffffffffffffff && (!(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d) && !success)) {
                                    require(var_j, CustomError_d6bda275());
                                }
                            }
                        }
                    } else {
                        payable(address(arg0 >> 0x60)).transfer(arg0 >> 0x60);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xadf38ba1
    /// @custom:signature   Unresolved_adf38ba1(uint256 arg0, uint0 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_adf38ba1(uint256 arg0, uint0 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01e0);
        require(0x0100 <= msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc);
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(!(arg10 - arg10));
        require(arg14 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg14] <= 0xffffffffffffffff);
        require(msg.sender == 0x111111125421ca6dc452d289314280a0f8842a65, CustomError_16cece48());
        require(!(arg10 - address(this)), CustomError_bc8732c5());
    }
    
    /// @custom:selector    0xb1b3d3f6
    /// @custom:signature   Unresolved_b1b3d3f6(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b1b3d3f6(uint256 arg0) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (msg.sender == 0xd3ff34fbe635e294eb29810a9edbef0bbae52a63) {
            require(0x01, CustomError_16cece48());
            tstore_a = arg0;
        } else {
            if (msg.sender > 0xd3f81b5960e03e21121da47d618feb7f3e918628) {
                require(msg.sender == 0xd3fa2be0a8ff12700d150d5b38a2e77e24cb36c2, CustomError_16cece48());
                tstore_a = arg0;
            }
        }
    }
    
    /// @custom:selector    0xb45a3c0e
    /// @custom:signature   Unresolved_b45a3c0e(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint0", "bytes0", "int0"]
    function Unresolved_b45a3c0e(uint256 arg0, uint256 arg1, uint256 arg2, uint0 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(msg.sender == 0xe0e0e08a6a4b9dc7bd67bcb7aade5cf48157d444, CustomError_16cece48());
        uint256 var_e = var_e + ((arg2 >> 0xf8) + 0x01 << 0x05) + 0x20;
        if (0 != ((arg2 >> 0xf8 & 0x1f) == 0x1f)) {
            require(address(this).balance >= arg2 >> 0x60, CustomError_cf479181());
            uint256 var_j = (arg2 >> 0xe0) + 0x46 - (0x74 + uint8(arg2 >> 0xf0) * 0x0a) + 0x04;
            uint256 var_e = var_e + var_j + 0x20;
            if (0x74 >= 0x74 + uint8(arg2 >> 0xf0) * 0x0a) {
                if (0 == (arg2 >> 0xfe < 0x02)) {
                    if (0 == (arg2 >> 0xfe == 0x02)) {
                        (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_(memory[var_e + 0x20:var_e + 0x20 + var_l]); // staticcall
                    } else {
                        (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_(memory[var_e + 0x20:var_e + 0x20 + var_l]); // delegatecall
                        if (!ret0.length) {
                            if (!success) {
                                require(var_o, CustomError_d6bda275());
                            }
                        } else {
                            if (ret0.length <= 0xffffffffffffffff && (!(var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e) && !success)) {
                                require(var_l, CustomError_d6bda275());
                            }
                        }
                    }
                } else {
                    payable(address(arg2 >> 0x60)).transfer(arg2 >> 0x60);
                }
            }
        }
    }
}