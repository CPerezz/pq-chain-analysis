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
    address store_d; // storage slot: 0x00
    bytes store_b; // storage slot: 0x00
    uint256 store_h; // storage slot: keccak256(keccak256(address(address(arg0)), 0x02)) + (storage_map_a[address(address(arg0))] & 0x0100 * !(storage_map_a[address(address(arg0))] & 0x01) - 0x01) / 0x02 / 0x20 + 0x01
    
    mapping(uint16 => bytes32) storage_map_c; // storage slot: 0x01
    mapping(address => bytes) storage_map_a; // storage slot: 0x02
    mapping(address => mapping(uint16 => mapping(uint64 => mapping(uint32 => bytes32)))) storage_map_g; // storage slot: 0x03
    mapping(uint16 => bytes32) storage_map_f; // storage slot: 0x04
    mapping(uint16 => bytes32) storage_map_e; // storage slot: 0x05
    
    error CustomError_00000000();
    event Event_62f539fd();
    event Event_7c6947eb();
    event Event_86185c63();
    event Event_87a48f79();
    event Event_8be0079c();
    event Event_b6602b0a();
    event Event_d09f686f();
    event Event_f6dd8be1();
    event Event_fb7de062();
    
    /// @custom:selector    0x7ea10e79
    /// @custom:signature   addSupportedAsset(address arg0, uint8 arg1) public returns (uint16)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function addSupportedAsset(address arg0, uint8 arg1) public returns (uint16) {
        if (0x01 <= 0x01) {
            require(0x01 <= 0x01, "Invalid whitelist type");
            if (0x01 <= 0x01 && 0 < (0x0100 * !(0x01 & storage_map_a[msg.sender]) - 0x01 & storage_map_a[msg.sender]) / 0x02) {
                require(uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[msg.sender][0] >> 0xf8 & 0x02) > 0, "Not a whitelist admin");
                require(uint16(0x01 + uint16(store_b / 0x010000000000000000000000000000000000000000000000)) < 0xffff, "Asset id space exhausted");
                store_b = store_b & 0xffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffffffff | 0x010000000000000000000000000000000000000000000000 * uint16(0x01 + uint16(store_b / 0x010000000000000000000000000000000000000000000000));
                storage_map_c[uint16(store_b / 0x010000000000000000000000000000000000000000000000)] = storage_map_c[uint16(store_b / 0x010000000000000000000000000000000000000000000000)] & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | uint168(uint8(arg1) << 0xa0 & 0xff0000000000000000000000000000000000000000 | arg0);
                return uint16(uint16(store_b / 0x010000000000000000000000000000000000000000000000) + type(uint256).max);
            }
        }
    }
    
    /// @custom:selector    0x7362d9c8
    /// @custom:signature   addWhitelistAdmin(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addWhitelistAdmin(address arg0) public {
        if (msg.sender == store_d) {
            if ((!(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max & storage_map_a[arg0]) / 0x02) {
                if (0x01 <= 0x01 && (0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02 && 0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02)) {
                    if (!(0x01 & storage_map_a[arg0])) {
                        storage_map_a[arg0] = (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0] | (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 | 0x02) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0].field_0;
                    } else {
                        storage_map_a[arg0][0] = (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] | (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 | 0x02) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0][0].field_0;
                    }
                    emit Event_f6dd8be1(arg0);
                }
            } else {
                if (0x01 <= 0x01) {
                    if ((storage_map_a[arg0] & 0x3f) == 0x3e) {
                        var_a = keccak256(arg0, 0x02);
                        storage_map_a[var_a][0] = storage_map_a[var_a] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                        storage_map_a[var_a] = 0x41;
                    } else {
                        storage_map_a[var_a] += 0x02;
                    }
                }
            }
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xffd2a7d3
    /// @custom:signature   getContractBalances() public view returns (bytes memory)
    function getContractBalances() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x6897e974
    /// @custom:signature   removeWhitelistAdmin(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeWhitelistAdmin(address arg0) public {
        if (msg.sender == store_b) {
            if ((!(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max & storage_map_a[arg0]) / 0x02) {
                if (0x01 <= 0x01 && (0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02 && 0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02)) {
                    if (!(0x01 & storage_map_a[arg0])) {
                        storage_map_a[arg0] = ((0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 & 0xfd) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0].field_0;
                    } else {
                        storage_map_a[arg0][0] = ((0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 & 0xfd) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0][0].field_0;
                    }
                    emit Event_62f539fd(arg0);
                }
            } else {
                emit Event_62f539fd(arg0);
            }
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x1d8794e0
    /// @custom:signature   Unresolved_1d8794e0(address arg0, bool arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_1d8794e0(address arg0, bool arg1) public view returns (bool) {
        if (uint8(arg1) <= 0x01) {
            require(uint8(arg1) <= 0x01, "Invalid whitelist type");
            if ((!(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max & storage_map_a[arg0]) / 0x02) {
                if (uint8(arg1) <= 0x01 && 0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02) {
                    if (!(0x01 & storage_map_a[arg0])) {
                        return uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0] >> 0xf8 & 0x02 ** uint8(arg1)) > 0;
                    } else {
                        return uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 & 0x02 ** uint8(arg1)) > 0;
                    }
                }
            } else {
                return false;
            }
        }
    }
    
    /// @custom:selector    0x2091d079
    /// @custom:signature   Unresolved_2091d079(uint256 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_2091d079(uint256 arg0, address arg1, uint256 arg2) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg2]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg2):0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]];
        if (0 <= 0x01) {
            require(0 <= 0x01, "Invalid whitelist type");
            if (0 <= 0x01 && 0 < (0x0100 * !(0x01 & storage_map_a[arg1]) - 0x01 & storage_map_a[arg1]) / 0x02) {
                require(uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg1][0] >> 0xf8 & 0x01) > 0, "Invalid matching engine signature");
                if (0 <= 0x03) {
                    uint256 var_a = 0x14 + (var_l + (0x01 + (0x20 + var_a)));
                    if (uint8(var_q) >= 0x1b) {
                        uint256 var_a = var_a + 0x20;
                        var_s = keccak256(memory[0x20 + var_a:0x20 + var_a + var_l]);
                        require(memory[0x20]);
                        require(address(var_z) == arg1, "Invalid matching engine signature");
                        if (0 >= var_l / 0x63) {
                            uint256 var_s = 0x20 + var_a - var_a;
                            if (!(0x1f & var_l)) {
                                emit Event_87a48f79(0x20 + var_a - var_a, var_l);
                            } else {
                                emit Event_87a48f79(0x20 + var_a - var_a, var_l, ~(0x0100 ** (0x20 - (0x1f & var_l)) - 0x01) & var_aa);
                            }
                        } else {
                            require(var_l >= 0x22);
                            uint256 var_a = var_a + 0x20;
                            uint256 var_a = var_l + (0x01 + (0x20 + var_a));
                            if (uint8(var_ag) >= 0x1b) {
                                uint256 var_a = var_a + 0x20;
                                require(memory[0x20]);
                                require(address(var_ao) == address(var_ap), CustomError_ac33ff75());
                                require(0 >= uint16(((storage_map_a[address(var_ap)] & !(storage_map_a[address(var_ap)] & 0x01) * 0x0100 + type(uint256).max) / 0x02 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9) / 0x0e), CustomError_0());
                                uint256 var_a = var_a + 0x80;
                                require(11 <= storage_map_e[uint16(var_ax)].field_0, CustomError_0());
                                require(uint32(var_az) > uint32(var_c), CustomError_0());
                                require(uint16(var_ax) < uint16(store_b / 0x010000000000000000000000000000000000000000000000), CustomError_0());
                                if (!var_bb) {
                                    uint256 var_a = var_a + 0x2e;
                                    if ((storage_map_a[address(var_ap)] & type(uint256).max + 0x0100 * !(storage_map_a[address(var_ap)] & 0x01)) / 0x02) {
                                        uint256 var_a = var_l + (0x06 + (0x20 + var_a));
                                        if (((storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02 < 0x20) + ((storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02 + var_l < 0x20) == 0x01) {
                                            storage_map_a[address(var_ap)] = ((storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02 + var_l) * 0x02 + 0x01;
                                            storage_map_a[address(var_ap)][(storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02 / 0x20] = (storage_map_a[address(var_ap)] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00) + (var_bm & 0x0100 ** (0x20 - (storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02) - 0x01);
                                        } else {
                                            storage_map_a[address(var_ap)] = ((storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02 + var_l) * 0x02 + 0x01;
                                            storage_map_a[address(var_ap)][(storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02 / 0x20] += var_bn & 0x0100 ** (0x20 - (storage_map_a[address(var_ap)] & 0x0100 * !(storage_map_a[address(var_ap)] & 0x01) - 0x01) / 0x02 % 0x20) - 0x01;
                                        }
                                    }
                                } else {
                                    uint256 var_a = 0x04 + (0x08 + (0x20 + var_a));
                                }
                            } else {
                                uint256 var_a = var_a + 0x20;
                                revert();
                            }
                        }
                    } else {
                        uint256 var_a = var_a + 0x20;
                        var_s = keccak256(memory[0x20 + var_a:0x20 + var_a + var_l]);
                        revert();
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x35107cd7
    /// @custom:signature   Unresolved_35107cd7(address arg0, uint16 arg1, uint64 arg2, uint32 arg3, address arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_35107cd7(address arg0, uint16 arg1, uint64 arg2, uint32 arg3, address arg4, uint256 arg5, uint256 arg6) public {
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        require(arg6 <= 0x0100000000);
        require(0x04 + arg6 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg6] > 0x0100000000 | 0x20 + (0x04 + arg6) + msg.data[0x04 + arg6] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg6]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg6):0x20 + (0x04 + arg6) + msg.data[0x04 + arg6]];
        require(!uint8(store_b / 0x010000000000000000000000000000000000000000), "Smart contract functioned called from locked state");
        store_b = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
        require(arg1 < uint16((0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b) / 0x010000000000000000000000000000000000000000000000), "Invalid asset");
        require(arg0 == msg.sender, "Function must be called by user withdrawing funds");
        require(arg4 == arg0, "Function must be signed by user withdrawing funds");
        uint256 var_a = var_a + 0x42;
        if (0x03 <= 0x03 && var_k < 0x20) {
            uint256 var_a = 0x14 + (var_k + (0x01 + (0x20 + var_a)));
            if (uint8(var_s) >= 0x1b) {
                uint256 var_a = var_a + 0x20;
                require(!memory[0x20], "Invalid signature");
            } else {
                uint256 var_a = var_a + 0x20;
                revert();
            }
        }
    }
    
    /// @custom:selector    0x390dcbf7
    /// @custom:signature   Unresolved_390dcbf7(address arg0, uint64 arg1, uint64 arg2, uint32 arg3, address arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint64 arg8, uint64 arg9) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg8 ["uint64", "bytes8", "int64"]
    /// @param              arg9 ["uint32", "bytes4", "int32"]
    /// @param              arg10 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint64", "bytes8", "int64"]
    /// @param              arg14 ["uint64", "bytes8", "int64"]
    /// @param              arg15 ["uint64", "bytes8", "int64"]
    function Unresolved_390dcbf7(address arg0, uint64 arg1, uint64 arg2, uint32 arg3, address arg4, uint256 arg5, uint256 arg6, uint64 arg7, uint64 arg8, uint64 arg9) public {
        uint256 var_b = msg.data[0xc4:0xc4 + 0x40];
        require(arg11 <= 0x0100000000);
        require(0x04 + arg11 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg11] > 0x0100000000 | 0x20 + (0x04 + arg11) + msg.data[0x04 + arg11] > 0x04 + (msg.data.length - 0x04)));
        require(arg12 <= 0x0100000000);
        require(0x04 + arg12 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg12] > 0x0100000000 | 0x20 + (0x04 + arg12) + msg.data[0x04 + arg12] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg12]) / 0x20 * 0x20);
        uint256 var_f = msg.data[0x20 + (0x04 + arg12):0x20 + (0x04 + arg12) + msg.data[0x04 + arg12]];
        require(arg13 <= arg5, "Transaction exceeds allowed amount");
        require(arg14 >= uint64(var_b), "Transaction under minimum allowed exchange rate");
        require(arg14 <= uint64(var_f), "Transaction exceeds maximum allowed exchange rate");
        require(arg15 <= arg8, "Transaction fee exceeds maximum fee");
        uint256 var_a = 0x40 + var_a;
        if (var_b < 0x20) {
            uint256 var_a = 0x20 + var_a + var_b + 0x24;
            if (0 <= 0x01) {
                require(0 <= 0x01, "Invalid whitelist type");
                if (0 <= 0x01 && 0 < (0x0100 * !(0x01 & storage_map_a[arg10]) - 0x01 & storage_map_a[arg10]) / 0x02) {
                    require(uint8(0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg10][0] >> 0xf8 & 0x01) > 0, "Invalid signature");
                    if (0x01 <= 0x03) {
                        uint256 var_a = 0x14 + (0x14 + (var_b + (0x01 + (0x20 + var_a))));
                        if (uint8(var_af) >= 0x1b) {
                            uint256 var_a = var_a + 0x20;
                            require(memory[0x20]);
                            require(address(var_ao) == arg0, "Invalid signature");
                            require(uint16(var_b) < uint16(store_b / 0x010000000000000000000000000000000000000000000000), "Invalid asset id");
                            if (0 >= uint16(((storage_map_a[arg0] & !(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max) / 0x02 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9) / 0x0e)) {
                                uint256 var_a = var_a + 0x80;
                                require(uint64(uint32(var_b)) == uint32(var_f), "Asset nonce does not equal signed nonce");
                                require(arg13 >= 11, "Updated order small than previous version");
                                require(0, "Insufficient funds");
                                require(storage_map_e[uint16(var_b)].field_0 >= uint64(arg13 - 11), "Not enough assets left in buffer");
                                storage_map_f[uint16(var_b)] = 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_f[uint16(var_b)] | uint64(arg13 - 11 + storage_map_f[uint16(var_b)].field_0);
                                storage_map_e[uint16(var_b)] = 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & storage_map_e[uint16(var_b)] | uint64(storage_map_e[uint16(var_b)].field_0 - (arg13 - 11));
                                storage_map_g[arg0][uint16(var_b)][uint64(uint32(var_b))][arg9] = storage_map_g[arg0][uint16(var_b)][uint64(uint32(var_b))][arg9] & 0xffffffffffffffffffffffffffffffffffffffffffffff000000000000000000 | uint72(11);
                                if (!var_bb) {
                                    uint256 var_a = var_a + 0x2e;
                                    if ((storage_map_a[arg0] & type(uint256).max + 0x0100 * !(storage_map_a[arg0] & 0x01)) / 0x02) {
                                        uint256 var_a = var_b + (0x06 + (0x20 + var_a));
                                        if (((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 < 0x20) + ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_b < 0x20) == 0x01) {
                                            storage_map_a[arg0] = ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_b) * 0x02 + 0x01;
                                            storage_map_a[arg0][(storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 / 0x20] = (storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00) + (var_bm & 0x0100 ** (0x20 - (storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02) - 0x01);
                                        } else {
                                            storage_map_a[arg0] = ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_b) * 0x02 + 0x01;
                                            storage_map_a[arg0][(storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 / 0x20] += var_bn & 0x0100 ** (0x20 - (storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 % 0x20) - 0x01;
                                        }
                                    }
                                }
                            }
                        } else {
                            uint256 var_a = var_a + 0x20;
                            revert();
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4dbda955
    /// @custom:signature   Unresolved_4dbda955() public view returns (uint16)
    function Unresolved_4dbda955() public view returns (uint16) {
        return uint16(store_b / 0x01000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x5239413b
    /// @custom:signature   Unresolved_5239413b(uint16 arg0) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_5239413b(uint16 arg0) public {
        if (msg.sender == store_b) {
            store_b = store_b & 0xffffffffffffffffff0000ffffffffffffffffffffffffffffffffffffffffff | 0x01000000000000000000000000000000000000000000 * arg0;
        } else {
            uint256 var_d = var_d;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x54ba6951
    /// @custom:signature   Unresolved_54ba6951() public view returns (bytes memory)
    function Unresolved_54ba6951() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x5b3a48bb
    /// @custom:signature   Unresolved_5b3a48bb(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5b3a48bb(address arg0) public {
        require(msg.sender == arg0, "Address does not match sender");
        uint256 var_c = var_c + 0x26;
        if ((storage_map_a[arg0] & !(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max) / 0x02 >= 0x07) {
            if (0 >= 0x06) {
                emit Event_7c6947eb(arg0);
            }
        } else {
            if ((!(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max & storage_map_a[arg0]) / 0x02) {
                if (((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 < 0x20) + ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_g < 0x20) == 0x02) {
                    storage_map_a[arg0] += var_h / 0x0100 ** (0x20 - var_g) * 0x0100 ** (0x20 - ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_g)) + var_g * 0x02;
                    emit Event_7c6947eb(arg0);
                } else {
                    if (((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 < 0x20) + ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_g < 0x20) == 0x01) {
                        var_d = keccak256(arg0, 0x02);
                        storage_map_a[var_d] = ((storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02 + var_g) * 0x02 + 0x01;
                        storage_map_a[var_d][(storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02 / 0x20] = (storage_map_a[var_d] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00) + (var_i & 0x0100 ** (0x20 - (storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02) - 0x01);
                        store_h = var_j / 0x0100 ** (var_c + (0x20 - (storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02) + 0x20 - (var_c + var_g)) * 0x0100 ** (var_c + (0x20 - (storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02) + 0x20 - (var_c + var_g));
                    } else {
                        var_d = keccak256(arg0, 0x02);
                        storage_map_a[var_d] = ((storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02 + var_g) * 0x02 + 0x01;
                        storage_map_a[var_d][(storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02 / 0x20] += var_k & 0x0100 ** (0x20 - (storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02 % 0x20) - 0x01;
                        store_h = var_l / 0x0100 ** (var_c + (0x20 - (storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02 % 0x20) + 0x20 - (var_c + var_g)) * 0x0100 ** (var_c + (0x20 - (storage_map_a[var_d] & 0x0100 * !(storage_map_a[var_d] & 0x01) - 0x01) / 0x02 % 0x20) + 0x20 - (var_c + var_g));
                    }
                    emit Event_7c6947eb(var_d);
                }
            } else {
                if (0x1f < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02 && 0x1f < 0x01 + (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02) {
                    storage_map_a[arg0] = 0x01 + (0x01 + (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02 + (0x01 + (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02));
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        if (msg.sender == store_b) {
            emit Event_8be0079c(store_b, 0);
            store_b = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        } else {
            uint256 var_d = var_d;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x723b60d7
    /// @custom:signature   Unresolved_723b60d7(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_723b60d7(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + 0x20 * var_e);
        uint256 var_c = this.code[this.code.length:this.code.length + var_e * 0x20];
        if (0 >= var_e) {
            emit Event_fb7de062(arg0, 0x20 + (0x20 + (0x20 + var_a)) - var_a, 0x20 * var_e + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, var_e, var_e);
            return abi.encodePacked(0x20, var_e);
        }
    }
    
    /// @custom:selector    0x79a9ce36
    /// @custom:signature   Unresolved_79a9ce36(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_79a9ce36(address arg0) public {
        if (msg.sender == store_b) {
            if ((!(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max & storage_map_a[arg0]) / 0x02) {
                if (0 <= 0x01 && (0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02 && 0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02)) {
                    if (!(0x01 & storage_map_a[arg0])) {
                        storage_map_a[arg0] = (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0] | (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 | 0x01) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0].field_0;
                    } else {
                        storage_map_a[arg0][0] = (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] | (0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 | 0x01) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0][0].field_0;
                    }
                    emit Event_86185c63(arg0);
                }
            } else {
                if (0 <= 0x01) {
                    if ((storage_map_a[arg0] & 0x3f) == 0x3e) {
                        var_a = keccak256(arg0, 0x02);
                        storage_map_a[var_a][0] = storage_map_a[var_a] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                        storage_map_a[var_a] = 0x41;
                    } else {
                        storage_map_a[var_a] += 0x02;
                    }
                }
            }
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_b;
    }
    
    /// @custom:selector    0x8f32d59b
    /// @custom:signature   Unresolved_8f32d59b() public view returns (bool)
    function Unresolved_8f32d59b() public view returns (bool) {
        return msg.sender == store_b;
    }
    
    /// @custom:selector    0x929a0be6
    /// @custom:signature   Unresolved_929a0be6(address arg0, uint16 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function Unresolved_929a0be6(address arg0, uint16 arg1) public {
        require(!uint8(store_b / 0x010000000000000000000000000000000000000000), "Smart contract functioned called from locked state");
        store_b = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
        require(uint48(var_f), "Not enough blocks have passed since withdrawal initiation");
        require(block.number >= uint48(var_f + uint16(store_b / 0x01000000000000000000000000000000000000000000)), "Not enough blocks have passed since withdrawal initiation");
        require(msg.sender == arg0, "Address does not match sender");
        require(arg1 < uint16(store_b / 0x010000000000000000000000000000000000000000000000), "Invalid asset");
        if (0 >= uint16(((storage_map_a[arg0] & !(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max) / 0x02 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9) / 0x0e)) {
            uint256 var_c = var_c + 0x80;
            require(uint64(var_u), "No funds");
            storage_map_f[arg1] = storage_map_f[arg1] & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(storage_map_f[arg1].field_0 - var_u);
            if (!var_v) {
                uint256 var_c = var_c + 0x2e;
                if ((storage_map_a[arg0] & type(uint256).max + 0x0100 * !(storage_map_a[arg0] & 0x01)) / 0x02) {
                    uint256 var_c = var_u + (0x06 + (0x20 + var_c));
                    if (((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 < 0x20) + ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_u < 0x20) == 0x01) {
                        storage_map_a[arg0] = ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_u) * 0x02 + 0x01;
                        storage_map_a[arg0][(storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 / 0x20] = (storage_map_a[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00) + (var_aj & 0x0100 ** (0x20 - (storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02) - 0x01);
                    } else {
                        storage_map_a[arg0] = ((storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 + var_u) * 0x02 + 0x01;
                        storage_map_a[arg0][(storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 / 0x20] += var_ak & 0x0100 ** (0x20 - (storage_map_a[arg0] & 0x0100 * !(storage_map_a[arg0] & 0x01) - 0x01) / 0x02 % 0x20) - 0x01;
                    }
                }
            } else {
                if (0 >= 0x0c) {
                    if (arg1) {
                        if (uint8(storage_map_c[arg1] << 0x58) >= 0x08) {
                            if (uint8(storage_map_c[arg1] << 0x58) <= 0x08) {
                                require(storage_map_c[arg1].field_0.field_0.field_0.code.length);
                                (bool success, bytes memory ret0) = address(storage_map_c[arg1].field_0.field_0).Unresolved_a9059cbb{ value: 0 }(arg0); // call
                                require(success);
                                require(ret0.length >= 0x20);
                            } else {
                                require(storage_map_c[arg1].field_0.field_0.field_0.code.length);
                                (bool success, bytes memory ret0) = address(storage_map_c[arg1].field_0.field_0).Unresolved_a9059cbb{ value: 0 }(arg0); // call
                                require(success);
                                require(ret0.length >= 0x20);
                                require(var_u, "Could not transfer funds");
                                emit Event_b6602b0a(arg0, arg1, uint64(var_u), uint32(var_aa));
                                store_b = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
                            }
                        }
                    } else {
                        payable(address(arg0)).transfer(uint64(var_u) * 0x02540be400);
                        require(success);
                        emit Event_b6602b0a(arg0, arg1, uint64(var_u), uint32(var_aa));
                        store_b = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
                    }
                }
            }
        } else {
            uint256 var_c = 0x80 + var_c;
            require(var_az, "No funds");
            storage_map_f[arg1] = storage_map_f[arg1] & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 | uint64(storage_map_f[arg1].field_0 - var_u);
            uint256 var_c = var_c + 0x2e;
        }
    }
    
    /// @custom:selector    0xc0a0dce3
    /// @custom:signature   Unresolved_c0a0dce3(address arg0, uint16 arg1, uint64 arg2, uint32 arg3, address arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint64", "bytes8", "int64"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_c0a0dce3(address arg0, uint16 arg1, uint64 arg2, uint32 arg3, address arg4, uint256 arg5, uint256 arg6) public payable {
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        require(arg6 <= 0x0100000000);
        require(0x04 + arg6 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg6] > 0x0100000000 | 0x20 + (0x04 + arg6) + msg.data[0x04 + arg6] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg6]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg6):0x20 + (0x04 + arg6) + msg.data[0x04 + arg6]];
        require(!uint8(store_b / 0x010000000000000000000000000000000000000000), "Smart contract functioned called from locked state");
        store_b = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b;
        require(arg1 < uint16((0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_b) / 0x010000000000000000000000000000000000000000000000), "Invalid asset");
        require(arg0 == msg.sender, "Function must be called by user depositing funds");
        require(arg4 == arg0, "Function must be signed by user depositing funds");
        uint256 var_a = var_a + 0x42;
        if (0x02 <= 0x03 && var_k < 0x20) {
            uint256 var_a = 0x14 + (var_k + (0x01 + (0x20 + var_a)));
            if (uint8(var_s) >= 0x1b) {
                uint256 var_a = var_a + 0x20;
                require(!memory[0x20], "Invalid signature");
            } else {
                uint256 var_a = var_a + 0x20;
                revert();
            }
        }
    }
    
    /// @custom:selector    0xc23c033c
    /// @custom:signature   Unresolved_c23c033c(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c23c033c(address arg0) public {
        if (msg.sender == store_b) {
            if ((!(storage_map_a[arg0] & 0x01) * 0x0100 + type(uint256).max & storage_map_a[arg0]) / 0x02) {
                if (0 <= 0x01 && (0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02 && 0 < (0x0100 * !(0x01 & storage_map_a[arg0]) - 0x01 & storage_map_a[arg0]) / 0x02)) {
                    if (!(0x01 & storage_map_a[arg0])) {
                        storage_map_a[arg0] = ((0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 & 0xfe) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0].field_0;
                    } else {
                        storage_map_a[arg0][0] = ((0x0100000000000000000000000000000000000000000000000000000000000000 * storage_map_a[arg0][0] >> 0xf8 & 0xfe) << 0xf8) / 0x0100000000000000000000000000000000000000000000000000000000000000 * 0x0100000000000000000000000000000000000000000000000000000000000000 | storage_map_a[arg0][0].field_0;
                    }
                    emit Event_d09f686f(arg0);
                }
            } else {
                emit Event_d09f686f(arg0);
            }
        } else {
            address var_a = var_a;
            revert("Ownable: caller is not the owner");
        }
    }
    
    /// @custom:selector    0xcf309012
    /// @custom:signature   Unresolved_cf309012() public view returns (bool)
    function Unresolved_cf309012() public view returns (bool) {
        return uint8(store_b / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        if (msg.sender == store_b) {
            require(arg0, "Ownable: new owner is the zero address");
            emit Event_8be0079c(store_b, arg0);
            store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        } else {
            uint256 var_f = var_f;
            revert("Ownable: caller is not the owner");
        }
    }
}