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
    mapping(uint256 => uint8) storage_map_a; // storage slot: 0x00
    
    error InvalidExtraDataLength(bytes32);
    
    /// @custom:selector    0x2e778efc
    /// @custom:signature   getSeaportMetadata() public
    function getSeaportMetadata() public {
        uint256 var_b = 0x40 + var_b;
        uint256 var_b = 0x40 + var_b;
        if (0 < var_h) {
            if (block.chainid == 0x01) {
                (bool success, bytes memory ret0) = address(0x52ab955817116ac51ccb2179d92ada4d672717a2).Unresolved_04789c98(address(this)); // staticcall
                require(success);
                uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                require(var_b + ret0.length - var_b >= 0xa0);
                require(var_k <= 0xffffffffffffffff);
            } else {
                (bool success, bytes memory ret0) = address(0x52ab955817116ac51ccb2179d92ada4d672717a2).Unresolved_04789c98(address(this)); // staticcall
                require(success);
                uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                require(var_b + ret0.length - var_b >= 0xa0);
                require(var_k <= 0xffffffffffffffff);
                require(var_b + var_k + 0x1f < var_b + ret0.length);
                if (var_o <= 0xffffffffffffffff && !(var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_o + 0x1f) + 0x1f) < var_b | var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_o + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_b = var_b + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_o + 0x1f) + 0x1f);
                    require(var_b + var_k + var_o + 0x20 <= var_b + ret0.length);
                    if (0 < var_o) {
                        require(var_r <= 0xffffffffffffffff);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x01e4d72a
    /// @custom:signature   Unresolved_01e4d72a(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_01e4d72a(uint256 arg0) public pure returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        return 0x01e4d72a00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x17b1f942
    /// @custom:signature   Unresolved_17b1f942(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_17b1f942(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 == 0x20, CustomError_46d5d895());
        require(msg.data[0x04 + arg0 + 0xa0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
        require(msg.data[arg6 + 0x24] == 0x7e, CustomError_d232fd2c());
        require(!(msg.data[arg6 + 0x24 + 0x20] >> 0xf8), CustomError_64115774());
        require(!(msg.data[arg6 + 0x24 + 0x7d] >> 0xf8), CustomError_26787999());
        if (msg.data[0x35 + (arg6 + 0x24)] >> 0xc0 >= block.timestamp) {
            require(msg.data[0x24 + arg5], CustomError_2be76224());
            require(0x1d <= 0x5d);
            require(0x5d <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
            require(0x5d <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
            if (!(msg.data[arg6 + 0x45] >> 0x60 & msg.data[arg6 + 0x45] >> 0x60 != arg2)) {
                if (msg.data[0xa2 + arg6] == msg.data[0x84 + arg5]) {
                    uint256 var_b = msg.data[0x5d + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0])):0x5d + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0])) + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] - 0x5d)];
                    uint256 var_a = 0xa0 + (0x20 + var_a);
                    if (block.chainid != 0x01) {
                        uint256 var_a = var_a;
                        if (0x41 - var_b > 0x01) {
                            require(storage_map_a[0].field_0, CustomError_17c30089());
                            return 0x17b1f94200000000000000000000000000000000000000000000000000000000;
                        }
                    }
                } else {
                    uint256 var_p = msg.data[0xa2 + arg6];
                    revert CustomError_b36c03e8();
                }
            } else {
                bytes32 var_p = msg.data[arg6 + 0x45] >> 0x60;
                revert CustomError_1bcf9bb7();
            }
        } else {
            bytes32 var_p = msg.data[0x35 + (arg6 + 0x24)] >> 0xc0;
            revert CustomError_16546071();
        }
    }
}