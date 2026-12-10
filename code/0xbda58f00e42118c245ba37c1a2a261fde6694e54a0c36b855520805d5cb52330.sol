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
    address public unresolved_f851a440; // storage slot: 0x00
    bytes32 store_i; // storage slot: 0x00
    address public unresolved_65e17c9d; // storage slot: 0x01
    bytes32 store_g; // storage slot: 0x01
    address public accountLevelsAddr; // storage slot: 0x02
    bytes32 store_j; // storage slot: 0x02
    uint256 public unresolved_57786394; // storage slot: 0x03
    uint256 public unresolved_c281309e; // storage slot: 0x04
    
    mapping(address => uint256) storage_map_b; // storage slot: 0x05
    mapping(address => mapping(bytes32 => uint256)) storage_map_c; // storage slot: 0x06
    
    event Event_0c49bbbc();
    event Event_dcbc1c05();
    event Transfer(address, address, uint256, uint256, uint256);
    event Withdraw(address, address, uint256, uint256);
    
    /// @custom:selector    0xb760faf9
    /// @custom:signature   depositTo(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function depositTo(address arg0) public payable {
        require(storage_map_b[arg0] + msg.value >= storage_map_b[arg0]);
        storage_map_b[arg0] += msg.value;
        emit Event_dcbc1c05(msg.sender, arg0, msg.value, storage_map_b[arg0]);
    }
    
    /// @custom:selector    0xb7760c8f
    /// @custom:signature   transfer(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function transfer(uint256 arg0, address arg1) public {
        require(storage_map_b[msg.sender] >= arg0);
        require(arg0 <= storage_map_b[msg.sender]);
        storage_map_b[msg.sender] -= arg0;
        require(storage_map_b[arg1] + arg0 >= storage_map_b[arg1]);
        storage_map_b[arg1] += arg0;
        emit Transfer(msg.sender, arg1, arg0, storage_map_b[arg1], storage_map_b[arg1]);
    }
    
    /// @custom:selector    0x19774d43
    /// @custom:signature   Unresolved_19774d43(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_19774d43(address arg0, uint256 arg1) public view returns (uint256) {
        return storage_map_c[arg0][arg1];
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public {
        require(storage_map_b[msg.sender] >= arg0);
        require(arg0 <= storage_map_b[msg.sender]);
        storage_map_b[msg.sender] -= arg0;
        payable(address(msg.sender)).transfer(arg0);
        require(success);
        emit Withdraw(msg.sender, msg.sender, arg0, storage_map_b[msg.sender]);
    }
    
    /// @custom:selector    0x54d03b5c
    /// @custom:signature   Unresolved_54d03b5c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_54d03b5c(uint256 arg0) public {
        require(msg.sender == unresolved_f851a440);
        require(arg0 <= unresolved_57786394);
        unresolved_57786394 = arg0;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0x71ffcb16
    /// @custom:signature   Unresolved_71ffcb16(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_71ffcb16(address arg0) public {
        require(msg.sender == unresolved_f851a440);
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
    }
    
    /// @custom:selector    0x7d8d326e
    /// @custom:signature   Unresolved_7d8d326e(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, uint256 arg7, uint256 arg8) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_7d8d326e(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6, uint256 arg7, uint256 arg8) public {
        bytes var_j = sha256(0x01000000000000000000000000 * address(this), 0);
        require(memory[memory[0x40]]);
        if (0 >= 0x20) {
            uint256 var_i = 0x20 + var_i;
            address var_t = ecrecover(keccak256(memory[var_i:var_i + (var_j + (0x1c + var_i) - var_i)]), uint8(arg6), arg7, arg8);
            require(memory[(memory[0x40] - 0x20)]);
            require(address(var_t) == msg.sender);
            storage_map_c[msg.sender][var_j] = arg1;
            emit Event_0c49bbbc(arg0, arg1, arg2, arg3, arg4, arg5, msg.sender, uint8(arg6), arg7, arg8);
        }
    }
    
    /// @custom:selector    0x8823a9c0
    /// @custom:signature   Unresolved_8823a9c0(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8823a9c0(uint256 arg0) public {
        require(msg.sender == unresolved_f851a440);
        require(arg0 <= unresolved_c281309e);
        unresolved_c281309e = arg0;
    }
    
    /// @custom:selector    0x8f283970
    /// @custom:signature   Unresolved_8f283970(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8f283970(address arg0) public {
        require(msg.sender == unresolved_f851a440);
        store_i = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
    }
    
    /// @custom:selector    0xb193b516
    /// @custom:signature   Unresolved_b193b516(uint256 arg0, bool arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_b193b516(uint256 arg0, bool arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public {
        uint256 var_c = msg.data[0x20 + (0x04 + arg12):0x20 + (0x04 + arg12) + 0x20 * msg.data[0x04 + arg12]];
        if (0 < uint8(arg1) && (0 < var_l && (0 < var_l && (0 < var_l && 0 < var_l)))) {
            bytes var_l = sha256(0x01000000000000000000000000 * address(this), 0);
            require(memory[memory[0x40]]);
            if (0 < var_l && (0 >= 0x20 && (0 < var_l && (0 < var_l && 0 < var_l)))) {
                uint256 var_a = 0x20 + var_a;
                address var_ac = ecrecover(keccak256(memory[var_a:var_a + (var_l + (0x1c + var_a) - var_a)]), uint8(var_c), var_c, var_c);
                require(memory[(memory[0x40] - 0x20)]);
                if (address(var_ac) != address(var_c)) {
                    if (address(var_ac) != address(var_c)) {
                        require(address(var_ac) == address(var_c));
                        if (0 < var_l && (0 < var_l && (0 < var_l && 0 < var_l))) {
                            require(arg2 != 0);
                            require(arg4 == 0);
                            if (var_c) {
                                require(var_c * var_c / var_c == var_c);
                            }
                        }
                    }
                } else {
                    if (0 < var_l && block.number <= var_c) {
                        require(block.number <= var_c);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable
    function Unresolved_d0e30db0() public payable {
        require(storage_map_b[msg.sender] + msg.value >= storage_map_b[msg.sender]);
        storage_map_b[msg.sender] += msg.value;
        emit Event_dcbc1c05(msg.sender, msg.sender, msg.value, storage_map_b[msg.sender]);
    }
    
    /// @custom:selector    0xd13c22ca
    /// @custom:signature   Unresolved_d13c22ca(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_d13c22ca(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9) public returns (uint256) {
        bytes var_j = sha256(0x01000000000000000000000000 * address(this), 0);
        require(memory[memory[0x40]]);
        if (0 >= 0x20) {
            uint256 var_i = 0x20 + var_i;
            address var_t = ecrecover(keccak256(memory[var_i:var_i + (var_j + (0x1c + var_i) - var_i)]), uint8(arg7), arg8, arg9);
            require(memory[(memory[0x40] - 0x20)]);
            if (address(var_t) != arg6) {
                if (address(var_t) == arg6) {
                    require(storage_map_c[arg6][var_j] <= arg1);
                    if (arg2 != 0) {
                        require(arg2.code.length);
                        (bool success, bytes memory ret0) = address(arg2).Unresolved_70a08231{ gas: gasleft() - 0x02c6, value: 0 }(var_j, var_x); // call
                        require(success);
                        if (var_j == 0) {
                            require(var_j == 0);
                            if (arg3) {
                                if (arg1 - storage_map_c[arg6][var_j] >= var_j * arg1 / arg3) {
                                    return var_j * arg1 / arg3;
                                } else {
                                    return arg1 - storage_map_c[var_j][var_j];
                                }
                            }
                        } else {
                            if (var_j) {
                                require(var_j * arg1 / var_j == arg1);
                            }
                        }
                    }
                } else {
                    return 0;
                }
            } else {
                return 0;
            }
        }
    }
    
    /// @custom:selector    0xe4860339
    /// @custom:signature   Unresolved_e4860339(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e4860339(address arg0) public view returns (uint256) {
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0xe52642af
    /// @custom:signature   Unresolved_e52642af(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_e52642af(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9) public returns (uint256) {
        bytes var_j = sha256(0x01000000000000000000000000 * address(this), 0);
        require(memory[memory[0x40]]);
        return storage_map_c[arg6][var_j];
    }
    
    /// @custom:selector    0xe8f6bc2e
    /// @custom:signature   Unresolved_e8f6bc2e(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e8f6bc2e(address arg0) public {
        require(msg.sender == unresolved_f851a440);
        store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
    }
    
    /// @custom:selector    0xfd56796c
    /// @custom:signature   Unresolved_fd56796c(bool arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, address arg12) public returns (bool)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fd56796c(bool arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, address arg12) public returns (bool) {
        uint256 var_c = msg.data[0x20 + (0x04 + arg11):0x20 + (0x04 + arg11) + 0x20 * msg.data[0x04 + arg11]];
        if (0 >= uint8(arg0)) {
            return true;
        } else {
            if (arg1 != 0) {
                if (0 < var_m) {
                    require(arg1.code.length);
                    (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231{ gas: gasleft() - 0x02c6, value: 0 }(arg12, var_p); // call
                    require(success);
                    if (var_m < var_c) {
                        return false;
                    } else {
                        if (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && 0 < var_m)))))))) {
                            bytes var_m = sha256(0x01000000000000000000000000 * address(this), 0);
                            require(memory[memory[0x40]]);
                            if (0 >= 0x20) {
                                uint256 var_a = 0x20 + var_a;
                                address var_ae = ecrecover(keccak256(memory[var_a:var_a + (var_m + (0x1c + var_a) - var_a)]), uint8(var_c), var_c, var_c);
                                require(memory[(memory[0x40] - 0x20)]);
                                if (address(var_ae) != address(var_c)) {
                                    if (address(var_ae) == address(var_c)) {
                                        require(storage_map_c[address(var_c)][var_m] <= var_c);
                                        if (arg3 != 0) {
                                            require(arg3.code.length);
                                            (bool success, bytes memory ret0) = address(arg3).Unresolved_70a08231{ gas: gasleft() - 0x02c6, value: 0 }(address(var_c), var_ai); // call
                                            require(success);
                                            if (var_m == 0) {
                                                require(var_m == 0);
                                            } else {
                                                if (var_m) {
                                                    require(var_m * var_c / var_m == var_c);
                                                }
                                            }
                                        }
                                    } else {
                                        return false;
                                    }
                                }
                            }
                        }
                    }
                }
            } else {
                if (0 < var_m) {
                    if (storage_map_b[arg12] < var_c) {
                        return false;
                    } else {
                        if (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && (0 < var_m && 0 < var_m)))))))) {
                            require(memory[memory[0x40]]);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xc86283c8
    /// @custom:signature   withdrawTo(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function withdrawTo(uint256 arg0, address arg1) public {
        require(storage_map_b[msg.sender] >= arg0);
        require(arg0 <= storage_map_b[msg.sender]);
        storage_map_b[msg.sender] -= arg0;
        payable(address(arg1)).transfer(arg0);
        require(success);
        emit Withdraw(msg.sender, arg1, arg0, storage_map_b[msg.sender]);
    }
}