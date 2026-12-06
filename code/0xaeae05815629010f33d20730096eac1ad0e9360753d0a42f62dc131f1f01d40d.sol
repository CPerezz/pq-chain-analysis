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
    bytes32 store_e; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x03
    
    mapping(address => uint256) storage_map_a; // storage slot: 0x01
    mapping(address => bytes32) storage_map_f; // storage slot: 0x02
    mapping(bytes32 => bytes32) storage_map_c; // storage slot: 0x04
    
    event DepositEvent(address, address, uint256, string);
    event Event_8be0079c();
    event WithdrawEvent(bytes20, address, address, uint256);
    
    /// @custom:selector    0xb99152d0
    /// @custom:signature   balanceOfToken(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOfToken(address arg0) public view returns (uint256) {
        return storage_map_a[arg0];
    }
    
    /// @custom:selector    0xe5188f55
    /// @custom:signature   totalVoteWeight() public view returns (uint256)
    function totalVoteWeight() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x9cf40c0b
    /// @custom:signature   transactions(bytes20 arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transactions(bytes20 arg0) public view returns (bool) {
        return storage_map_c[0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & arg0].field_0;
    }
    
    /// @custom:selector    0x061aad6e
    /// @custom:signature   Unresolved_061aad6e(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_061aad6e(address arg0, uint256 arg1, uint256 arg2) public {
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_95d89b41{ value: 0 }(var_f); // call
        require(success);
        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(ret0.length >= 0x20);
        require(var_g <= 0x0100000000);
        require(var_g + var_a + 0x20 <= var_a + ret0.length);
        require(!(var_h > 0x0100000000 | var_g + var_a + 0x20 + var_h > var_a + ret0.length));
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_06fdde03{ value: 0 }(var_j); // call
        require(success);
        uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(ret0.length >= 0x20);
        require(var_g <= 0x0100000000);
        require(var_g + var_a + 0x20 <= var_a + ret0.length);
        require(!(var_h > 0x0100000000 | var_g + var_a + 0x20 + var_h > var_a + ret0.length));
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_313ce567{ value: 0 }(var_l); // call
        require(success);
        require(ret0.length >= 0x20);
    }
    
    /// @custom:selector    0xa10d0960
    /// @custom:signature   Unresolved_a10d0960(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a10d0960(address arg0, uint256 arg1, uint256 arg2) public {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg2]) / 0x20 * 0x20);
        require(arg0 > 0);
        require(arg1 > 0);
        require(arg0.code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this)); // call
        require(success);
        if (ret0.length == 0) {
            if (storage_map_a[arg0] + arg1 >= storage_map_a[arg0]) {
                storage_map_a[arg0] += arg1;
                if (!(0x1f & var_n)) {
                    emit DepositEvent(arg0, msg.sender, arg1, 0x20 + (0x20 + (0x20 + (0x20 + var_a))) - var_a, var_n);
                } else {
                    emit DepositEvent(arg0, msg.sender, arg1, 0x20 + (0x20 + (0x20 + (0x20 + var_a))) - var_a, var_n, ~(0x0100 ** (0x20 - (0x1f & var_n)) - 0x01) & var_p);
                }
            }
        } else {
            require(ret0.length == 0x20);
        }
    }
    
    /// @custom:selector    0xa26e1186
    /// @custom:signature   Unresolved_a26e1186(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a26e1186(uint256 arg0) public payable {
        uint256 var_a = var_a + (0x20 + (0x1f + var_b) / 0x20 * 0x20);
        uint256 var_b = msg.data[0x04 + arg0];
        require(msg.value > 0);
        if (storage_map_a[0] + msg.value >= storage_map_a[0]) {
            storage_map_a[0] += msg.value;
            if (!(0x1f & var_k)) {
                emit DepositEvent(0, msg.sender, msg.value, 0x20 + (0x20 + (0x20 + (0x20 + var_a))) - var_a, var_k);
            } else {
                emit DepositEvent(0, msg.sender, msg.value, 0x20 + (0x20 + (0x20 + (0x20 + var_a))) - var_a, var_k, ~(0x0100 ** (0x20 - (0x1f & var_k)) - 0x01) & var_m);
            }
        }
    }
    
    /// @custom:selector    0xe4860339
    /// @custom:signature   Unresolved_e4860339(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e4860339(address arg0) public view returns (uint256) {
        return storage_map_a[arg0];
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(msg.sender == unresolved_8da5cb5b);
        require(arg0 != 0);
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_e = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
    }
    
    /// @custom:selector    0x7eadebfe
    /// @custom:signature   voteWeight(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function voteWeight(address arg0) public view returns (uint256) {
        return storage_map_f[arg0];
    }
    
    /// @custom:selector    0x7fb8b61e
    /// @custom:signature   voteWeightOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function voteWeightOf(address arg0) public view returns (uint256) {
        return storage_map_f[arg0];
    }
    
    /// @custom:selector    0x3dc17a52
    /// @custom:signature   withdrawBySigns(bytes20 arg0, address arg1, address arg2, uint256 arg3, address[] arg4, bytes32[] arg5, bytes32[] arg6, uint8[] arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function withdrawBySigns(bytes20 arg0, address arg1, address arg2, uint256 arg3, address[] arg4, bytes32[] arg5, bytes32[] arg6, uint8[] arg7) public payable {
        uint256 var_b = msg.data[0x04 + arg4];
        uint256 var_d = msg.data[0x04 + arg5];
        uint256 var_e = msg.data[0x04 + arg6];
        uint256 var_a = var_a + (0x20 + 0x20 * var_f);
        uint256 var_f = msg.data[0x04 + arg7];
        uint256 var_c = msg.data[0x20 + (0x04 + arg7):0x20 + (0x04 + arg7) + 0x20 * var_f];
        require(arg1 != address(this));
        require(arg3 > 0);
        require(storage_map_c[0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & (0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & (0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & arg0))].field_0 == 0);
        require(msg.sender == arg2);
        if (0 >= var_i) {
            if (0 >= var_i) {
                if (0 >= var_i && 0 <= store_b) {
                    storage_map_c[var_j] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[var_j];
                    if (0 > store_b / 0x02 && (arg1 != 0 && (arg1 != 0 && (storage_map_a[arg1] >= arg3 && arg3 <= storage_map_a[arg1])))) {
                        storage_map_a[arg1] -= arg3;
                        require(arg1.code.length);
                        (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb{ value: 0 }(arg2); // call
                        require(success);
                        if (ret0.length == 0) {
                            emit WithdrawEvent(0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & (0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & (0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & arg0)), arg1, arg2, arg3);
                        } else {
                            require(ret0.length == 0x20);
                            if (arg1) {
                                emit WithdrawEvent(0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & (0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & (0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & arg0)), arg1, arg2, arg3);
                            }
                        }
                    }
                }
            } else {
                if (0 < var_i && (0 < var_i && 0 < var_i)) {
                    uint256 var_a = 0x20 + var_a;
                    require(memory[(memory[0x40] - 0x20)]);
                }
            }
        }
    }
}