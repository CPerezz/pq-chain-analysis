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
    uint256 public unresolved_c19d93fb; // storage slot: 0x00
    bytes32 store_c; // storage slot: var_f
    bytes32 store_e; // storage slot: var_e
    uint256 store_a; // storage slot: arg0
    uint256 store_b; // storage slot: arg1
    
    
    /// @custom:selector    0x173825d9
    /// @custom:signature   Unresolved_173825d9(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_173825d9(uint256 arg0) public payable {
        if (!(msg.sender != address(this) | store_a != 0x01)) {
            store_a = 0;
        }
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2f54bf6e(uint256 arg0) public view returns (uint256) {
        return store_a == 0x01;
    }
    
    /// @custom:selector    0x7065cb48
    /// @custom:signature   Unresolved_7065cb48(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7065cb48(uint256 arg0) public payable {
        if (!(msg.sender != address(this) | store_a != 0)) {
            store_a = 0x01;
        }
    }
    
    /// @custom:selector    0x7fb372b0
    /// @custom:signature   Unresolved_7fb372b0(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7fb372b0(uint256 arg0, uint256 arg1) public payable {
        if (!(msg.sender != address(this) | store_a != 0x03 | store_b != 0)) {
            store_a = 0;
            store_b = 0x03;
        }
    }
    
    /// @custom:selector    0x9d55b53f
    /// @custom:signature   Unresolved_9d55b53f(uint72 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable
    /// @param              arg0 ["uint72", "bytes9", "int72"]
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
    function Unresolved_9d55b53f(uint72 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10) public payable {
        if (!(0x0140 != arg3 | arg10 > 0xffff)) {
            address var_f = ecrecover(keccak256(memory[0x80:0x80 + (0x86 + arg10)]), arg4 + 0x1b, arg5, arg6);
            if (memory[0x20] && !(!var_f | !store_c)) {
                address var_f = ecrecover(keccak256(memory[0x80:0x80 + (0x86 + arg10)]), arg7 + 0x1b, arg8, arg9);
                if (memory[0x20] && (!(!var_f | store_c != 0x03) && !((unresolved_c19d93fb & 0xfffffffffffffffffff000000000000000000000000000000000000000000000) != (arg0 & 0xfffffffffffffffffff000000000000000000000000000000000000000000000) | uint8(arg0) > 0x09 | (arg0 / 0x0100 & 0x03ffff) * 0x02 ** (uint8(arg0) * 0x12) <= (unresolved_c19d93fb & 0x03ffff * 0x02 ** (uint8(arg0) * 0x12)) | block.timestamp > (0x0fffffffffffffffffffffffffffffffffffffffffffff & arg0 / 0x04000000)))) {
                    unresolved_c19d93fb = unresolved_c19d93fb - (unresolved_c19d93fb & 0x03ffff * 0x02 ** (uint8(arg0) * 0x12)) + (arg0 / 0x0100 & 0x03ffff) * 0x02 ** (uint8(arg0) * 0x12);
                    payable(address(arg1)).transfer(arg2);
                }
            }
        }
    }
    
    /// @custom:selector    0xf063042d
    /// @custom:signature   Unresolved_f063042d(uint72 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17) public payable
    /// @param              arg0 ["uint72", "bytes9", "int72"]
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
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_f063042d(uint72 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17) public payable {
        address var_e = ecrecover(keccak256(memory[0x80:0x80 + 0xc6]), arg9 + 0x1b, arg10, arg11);
        if (memory[0x20] && !(!var_e | !store_e)) {
            address var_e = ecrecover(keccak256(memory[0x80:0x80 + 0x0146]), arg15 + 0x1b, arg16, arg17);
            if (memory[0x20] && (!(!var_e | store_e != 0x03) && !((unresolved_c19d93fb & 0xfffffffffffffffffff000000000000000000000000000000000000000000000) != (arg0 & 0xfffffffffffffffffff000000000000000000000000000000000000000000000) | uint8(arg0) > 0x09 | (arg0 / 0x0100 & 0x03ffff) * 0x02 ** (uint8(arg0) * 0x12) <= (unresolved_c19d93fb & 0x03ffff * 0x02 ** (uint8(arg0) * 0x12)) | block.timestamp > (0x0fffffffffffffffffffffffffffffffffffffffffffff & arg0 / 0x04000000)))) {
                unresolved_c19d93fb = unresolved_c19d93fb - (unresolved_c19d93fb & 0x03ffff * 0x02 ** (uint8(arg0) * 0x12)) + (arg0 / 0x0100 & 0x03ffff) * 0x02 ** (uint8(arg0) * 0x12);
                if (arg5 && memory[0x20]) {
                    (bool success, bytes memory ret0) = address(arg2).Unresolved_(memory[0x1c:0x1c + 0x24]); // staticcall
                    if (success && (0x01 == 0x2f54bf6e && arg6 <= arg3)) {
                        payable(address(arg1)).transfer(0);
                        if (success && (!(ret0.length & (0xa9059cbb != 0x01 | ret0.length != 0x20)) && (arg7 <= arg4 && arg7))) {
                            payable(address(arg1)).transfer(0);
                        }
                    }
                }
            }
        }
    }
}