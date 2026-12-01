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
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    bytes32 store_a; // storage slot: 0x01
    address[] public unresolved_aa5df9e2; // storage slot: 0x03
    bytes32 store_c; // storage slot: 0x04
    
    mapping(address => uint8) storage_map_d; // storage slot: 0x02
    
    event Withdrawal(address, uint256);
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xa0ab9653
    /// @custom:signature   Unresolved_a0ab9653(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a0ab9653(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public {
        if (!msg.value && (arg0 <= 0x0100000000 && (0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04) && (!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)) && (arg1 <= 0x0100000000 && (0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04) && (!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)) && (arg2 <= 0x0100000000 && (0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04) && (!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)) && (arg5 <= 0x0100000000 && (0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04) && !(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)))))))))))))) {
            uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
            uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
            if (var_h == store_a) {
                require(arg6 == 0);
                uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))));
                if (0 >= store_a) {
                    unresolved_affed0e0 += 0x01;
                    payable(address(arg3)).transfer(arg4);
                    require(success);
                    if (arg4 > 0) {
                        emit Withdrawal(arg3, arg4);
                    }
                } else {
                    if (0 < var_h && (0 < var_h && 0 < var_h)) {
                        uint256 var_a = 0x20 + var_a;
                        address var_y = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_h]), uint8(var_c), var_c, var_c);
                        require(memory[0x20]);
                        if (storage_map_d[address(var_y)].field_0) {
                            if (address(var_y) > 0) {
                                require(storage_map_d[address(var_y)].field_0);
                            }
                        } else {
                            if (0 < var_h && (0 < var_h && 0 < var_h)) {
                                uint256 var_a = 0x20 + var_a;
                                revert();
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
}