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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_l; // storage slot: 0x00
    address public unresolved_41275358; // storage slot: 0x01
    bytes32 store_p; // storage slot: 0x01
    
    mapping(address => mapping(address => uint256)) public makeFees; // storage slot: 0x02
    mapping(address => mapping(address => uint256)) public takeFees; // storage slot: 0x03
    mapping(address => uint256) public depositFees; // storage slot: 0x04
    mapping(address => uint256) public withdrawFees; // storage slot: 0x05
    mapping(address => bytes32) storage_map_g; // storage slot: 0x06
    mapping(address => bytes32) storage_map_j; // storage slot: 0x07
    mapping(address => bytes32) storage_map_k; // storage slot: 0x08
    mapping(address => mapping(address => bytes32)) storage_map_f; // storage slot: 0x09
    mapping(address => mapping(address => uint256)) storage_map_c; // storage slot: 0x0a
    mapping(address => mapping(bytes32 => uint8)) storage_map_b; // storage slot: 0x0b
    mapping(address => mapping(bytes32 => uint256)) storage_map_a; // storage slot: 0x0c
    mapping(address => bytes32) storage_map_m; // storage slot: 0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e3
    
    event Cancel(bytes32);
    event TransferIn(address, address, uint256, uint256);
    event TransferOut(address, address, uint256, uint256);
    event Withdraw(address, address, uint256, uint256, uint256);
    
    /// @custom:selector    0xf57020e8
    /// @custom:signature   amountFilled(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    function amountFilled(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8) public returns (uint256) {
        bytes var_m = sha256(type(uint256).max + 0x0100 ** (0x20 - var_m) & var_n | var_o & ~(type(uint256).max + 0x0100 ** (0x20 - var_m)));
        require(memory[0x20]);
        require(ret0.length >= 0x20);
        return storage_map_a[arg8][var_m];
    }
    
    /// @custom:selector    0x42dca725
    /// @custom:signature   availableVolume(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint8 arg9, bytes32 arg10, bytes32 arg11) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function availableVolume(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint8 arg9, bytes32 arg10, bytes32 arg11) public returns (uint256) {
        uint256 var_k = var_k + 0x0104;
        bytes var_m = sha256(type(uint256).max + 0x0100 ** (0x20 - var_m) & var_n | var_o & ~(type(uint256).max + 0x0100 ** (0x20 - var_m)));
        require(memory[0x20]);
        require(ret0.length >= 0x20);
        if (storage_map_b[arg8][var_m].field_0) {
            if (storage_map_b[arg8][var_m].field_0) {
                if (arg3) {
                    if (storage_map_a[arg8][var_m] <= arg1 && storage_map_c[arg2][arg8] && (storage_map_c[arg2][arg8] && (arg1 * storage_map_c[arg2][arg8] / storage_map_c[arg2][arg8] == arg1 && (arg3 > 0 && arg3)))) {
                        if (arg1 - storage_map_c[arg2][arg8] < arg1 * storage_map_c[arg2][arg8] / arg3) {
                            return arg1 - storage_map_c[arg2][arg8];
                        } else {
                            return arg1 * storage_map_c[arg2][arg8] / arg3;
                        }
                    }
                } else {
                    require(arg2.code.length);
                    (bool success, bytes memory ret0) = address(arg2).Unresolved_37cef791(arg0); // staticcall
                    require(success);
                    require(ret0.length >= 0x20);
                    require(var_m > 0);
                }
            } else {
                return 0;
            }
        } else {
            uint256 var_k = var_k + 0x7c;
            var_v = keccak256(memory[0x20 + var_k:0x20 + var_k + var_m]);
            require(memory[0x20]);
            return 0;
        }
    }
    
    /// @custom:selector    0xd81e78fa
    /// @custom:signature   cancelOrder(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint8 arg8, bytes32 arg9, bytes32 arg10) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function cancelOrder(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint8 arg8, bytes32 arg9, bytes32 arg10) public {
        if (msg.data.length >= 0x0164) {
            uint256 var_k = var_k + 0x0104;
            bytes var_m = sha256(type(uint256).max + 0x0100 ** (0x20 - var_m) & var_n | var_o & ~(type(uint256).max + 0x0100 ** (0x20 - var_m)));
            require(memory[0x20]);
            require(ret0.length >= 0x20);
            if (storage_map_b[msg.sender][var_m].field_0) {
                require(storage_map_b[msg.sender][var_m].field_0);
            } else {
                uint256 var_k = var_k + 0x7c;
                require(memory[0x20]);
                require(address(var_z) == msg.sender);
            }
            storage_map_a[msg.sender][var_m] = arg1;
            emit Cancel(var_m);
        }
    }
    
    /// @custom:selector    0x8f601f66
    /// @custom:signature   deposits(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function deposits(address arg0, address arg1) public view returns (uint256) {
        return storage_map_c[arg0][arg1];
    }
    
    /// @custom:selector    0x8636c1b9
    /// @custom:signature   order(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function order(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7) public view {
        if (msg.data.length >= 0x0104 && arg5 != arg0 && (!storage_map_f[arg2][arg0].field_0 && arg1)) {
            require(!storage_map_g[arg0].field_0);
            if (arg3) {
                require(!storage_map_g[arg2].field_0);
            }
        }
    }
    
    /// @custom:selector    0x63681c48
    /// @custom:signature   setTokenTrades(address[] arg0, address[] arg1, bool[] arg2, uint256[] arg3, uint256[] arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function setTokenTrades(address[] arg0, address[] arg1, bool[] arg2, uint256[] arg3, uint256[] arg4) public view {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] * 0x20 > 0x04 + (msg.data.length - 0x04)));
    }
    
    /// @custom:selector    0x87a42e1a
    /// @custom:signature   setTokenTransfers(address[] arg0, bool[] arg1, bool[] arg2, uint256[] arg3, uint256[] arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function setTokenTransfers(address[] arg0, bool[] arg1, bool[] arg2, uint256[] arg3, uint256[] arg4) public view {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] * 0x20 > 0x04 + (msg.data.length - 0x04)));
    }
    
    /// @custom:selector    0x0369fc8e
    /// @custom:signature   strictTokens(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function strictTokens(address arg0) public view returns (bool) {
        return storage_map_g[arg0].field_0;
    }
    
    /// @custom:selector    0x28d9a78e
    /// @custom:signature   testTrade(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9, uint8 arg10, bytes32 arg11, bytes32 arg12) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function testTrade(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9, uint8 arg10, bytes32 arg11, bytes32 arg12) public view returns (bool) {
        return false;
    }
    
    /// @custom:selector    0xe6074da7
    /// @custom:signature   tokenDeposits(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenDeposits(address arg0) public view returns (bool) {
        return storage_map_j[arg0].field_0;
    }
    
    /// @custom:selector    0x83d4a01b
    /// @custom:signature   tokenTrades(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function tokenTrades(address arg0, address arg1) public view returns (bool) {
        return storage_map_f[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xe9057678
    /// @custom:signature   tokenWithdraws(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenWithdraws(address arg0) public view returns (bool) {
        return storage_map_k[arg0].field_0;
    }
    
    /// @custom:selector    0xfeecfc89
    /// @custom:signature   trade(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9, uint8 arg10, bytes32 arg11, bytes32 arg12) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function trade(address arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9, uint8 arg10, bytes32 arg11, bytes32 arg12) public view {
        require(msg.data.length >= 0x01a4);
        if (arg5 != arg0 && (!storage_map_f[arg2][arg0].field_0 && arg1)) {
            require(!storage_map_g[arg0].field_0);
            if (arg3) {
                require(!storage_map_g[arg2].field_0);
            }
        }
    }
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   Unresolved_13af4035(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_13af4035(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            store_l = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_l;
        }
    }
    
    /// @custom:selector    0x19774d43
    /// @custom:signature   Unresolved_19774d43(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_19774d43(address arg0, uint256 arg1) public view returns (uint256) {
        return storage_map_a[arg0][arg1];
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public {
        if (msg.data.length >= 0x24) {
            require(arg0 <= storage_map_m[msg.sender]);
            if (arg0 && (arg0 && (withdrawFees[0] * arg0 / arg0 == withdrawFees[0] && (0x0de0b6b3a7640000 > 0 && arg0 <= storage_map_c[0][msg.sender])))) {
                storage_map_c[0][msg.sender] -= arg0;
                if (storage_map_c[0][unresolved_41275358] * arg0 / 0x0de0b6b3a7640000 + storage_map_c[0][unresolved_41275358] >= storage_map_c[0][unresolved_41275358]) {
                    storage_map_c[0][unresolved_41275358] += storage_map_c[0][unresolved_41275358] * arg0 / 0x0de0b6b3a7640000;
                    payable(address(msg.sender)).transfer(arg0 - storage_map_c[0][unresolved_41275358] * arg0 / 0x0de0b6b3a7640000);
                    require(success);
                    emit Withdraw(0, msg.sender, arg0, storage_map_m[msg.sender] * arg0 / 0x0de0b6b3a7640000, storage_map_m[msg.sender]);
                }
            }
        }
    }
    
    /// @custom:selector    0x338b5dea
    /// @custom:signature   Unresolved_338b5dea(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_338b5dea(address arg0, uint256 arg1) public {
        if (msg.data.length >= 0x44) {
            require(storage_map_j[arg0].field_0);
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ value: 0 }(msg.sender); // call
            require(success);
            require(ret0.length >= 0x20);
            require(var_h);
        }
    }
    
    /// @custom:selector    0x672d17fc
    /// @custom:signature   Unresolved_672d17fc(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_672d17fc(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        if (msg.sender == unresolved_8da5cb5b) {
            storage_map_f[arg1][arg0] = arg2 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg1][arg0];
            makeFees[arg1][arg0] = arg3;
            takeFees[arg1][arg0] = arg4;
        }
    }
    
    /// @custom:selector    0x8705fcd4
    /// @custom:signature   Unresolved_8705fcd4(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8705fcd4(address arg0) public {
        if (msg.sender == unresolved_8da5cb5b) {
            store_p = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        }
    }
    
    /// @custom:selector    0x9a043468
    /// @custom:signature   Unresolved_9a043468(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9a043468(address arg0, uint256 arg1) public {
        if (msg.sender == unresolved_8da5cb5b) {
            storage_map_g[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_g[arg0];
        }
    }
    
    /// @custom:selector    0x9e281a98
    /// @custom:signature   Unresolved_9e281a98(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9e281a98(address arg0, uint256 arg1) public {
        if (msg.data.length >= 0x44) {
            require(storage_map_k[arg0].field_0);
            require(arg1 <= storage_map_c[arg0][msg.sender]);
            if (arg1 && (arg1 && (withdrawFees[arg0] * arg1 / arg1 == withdrawFees[arg0] && (0x0de0b6b3a7640000 > 0 && arg1 <= storage_map_c[arg0][msg.sender])))) {
                storage_map_c[arg0][msg.sender] -= arg1;
                if (storage_map_c[arg0][unresolved_41275358] * arg1 / 0x0de0b6b3a7640000 + storage_map_c[arg0][unresolved_41275358] >= storage_map_c[arg0][unresolved_41275358]) {
                    storage_map_c[arg0][unresolved_41275358] += storage_map_c[arg0][unresolved_41275358] * arg1 / 0x0de0b6b3a7640000;
                    require(arg0.code.length);
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
                    require(success);
                    require(ret0.length >= 0x20);
                    require(var_g);
                    emit Withdraw(arg0, msg.sender, arg1, storage_map_c[arg0][msg.sender] * arg1 / 0x0de0b6b3a7640000, storage_map_c[arg0][msg.sender]);
                }
            }
        }
    }
    
    /// @custom:selector    0xbb5f4629
    /// @custom:signature   Unresolved_bb5f4629(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bb5f4629(address arg0, uint256 arg1) public view returns (bool) {
        return storage_map_b[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0xbeabacc8
    /// @custom:signature   Unresolved_beabacc8(address arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_beabacc8(address arg0, address arg1, uint256 arg2) public {
        if (msg.sender == unresolved_8da5cb5b) {
            require(arg2 <= storage_map_c[arg0][msg.sender]);
            if (arg2 + storage_map_c[arg0][arg1] >= storage_map_c[arg0][arg1]) {
                storage_map_c[arg0][arg1] += arg2;
                if (arg2 <= storage_map_c[arg0][msg.sender]) {
                    storage_map_c[arg0][msg.sender] -= arg2;
                    emit TransferIn(arg0, arg1, arg2, storage_map_c[arg0][arg1]);
                    emit TransferOut(arg0, msg.sender, arg2, storage_map_c[arg0][msg.sender]);
                }
            }
        }
    }
    
    /// @custom:selector    0xc9d7cf0f
    /// @custom:signature   Unresolved_c9d7cf0f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c9d7cf0f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        if (msg.sender == unresolved_8da5cb5b) {
            storage_map_j[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[arg0] | arg1;
            storage_map_k[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_k[arg0] | arg2;
            depositFees[arg0] = arg3;
            withdrawFees[arg0] = arg4;
        }
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public view
    function Unresolved_d0e30db0() public view {
    }
    
    /// @custom:selector    0xf7888aec
    /// @custom:signature   Unresolved_f7888aec(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f7888aec(address arg0, address arg1) public view returns (uint256) {
        return storage_map_c[arg0][arg1];
    }
}