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
    uint256 public constant RELAYER_REGISTRY = 1377117134880048609289112805914972884858502614159;
    uint256 public constant unresolved_1e6a0c1d = 581619335172361731085963606147163256535193854080;
    
    bytes32 store_b; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x01
    
    mapping(uint256 => bytes32) storage_map_a; // storage slot: var_a
    
    error CustomError_00000000();
    event NonceCancelled(uint256);
    
    /// @custom:selector    0xcfdd7aea
    /// @custom:signature   cancelNonce(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancelNonce(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - address(this)), CustomError_82b42900());
        uint256 var_a = var_a;
        storage_map_a[var_a] = storage_map_a[var_a] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit NonceCancelled(arg0);
    }
    
    /// @custom:selector    0x141a468c
    /// @custom:signature   Unresolved_141a468c(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_141a468c(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        uint256 var_a = var_a;
        var_c = storage_map_a[var_a].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + msg.data[0x04 + arg1] + 0x24 <= msg.data.length);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg1];
            require(0x24 + arg1 + msg.data[0x04 + arg1] <= msg.data.length);
            uint256 var_e = msg.data[0x24 + arg1:0x24 + arg1 + var_d];
            if (var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                if (0x04 > 0x03 && !0x03) {
                    if (address(this) == 0) {
                        if (!0x01) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        if (!0) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                        }
                    }
                }
            } else {
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0x4ab13716
    /// @custom:signature   Unresolved_4ab13716(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_4ab13716(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
        require(!(msg.sender - address(this)), CustomError_82b42900());
        if (arg1 < msg.data[0x04 + arg0] && arg1 < msg.data[0x04 + arg0]) {
            require(msg.data[arg0 + 0x24 + (arg1 << 0x05)] < msg.data.length - (arg0 + 0x24) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(!(address(msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)]]) - msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)]]));
            require(msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + 0x40] < msg.data.length - (arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + 0x40]] <= 0xffffffffffffffff);
            require(0x20 + (arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + 0x40]) <= msg.data.length - msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + 0x40]]);
            payable(address(address(this))).transfer(msg.data[arg0 + 0x24 + msg.data[arg0 + 0x24 + (arg1 << 0x05)] + 0x20]);
            require(ret0.length, CustomError_3f9a3b48());
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if ((store_b & 0x01) != (store_b >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3500000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if ((store_c & 0x01) != (store_c >> 0x01 < 0x20) && !(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                    uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                        uint256 var_d = var_d + 0x20;
                        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_d + 0xe0) + 0x20 - var_d, block.chainid, address(this), 0, (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_d + 0xe0) + 0x20) + 0x20 - var_d, var_k, var_k, var_k);
                    }
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0xd03c7914
    /// @custom:signature   Unresolved_d03c7914(uint256 arg0) public pure returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d03c7914(uint256 arg0) public pure returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        if ((arg0 >> 0xb0 & 0xffff00000000ffffffff) == 0x01000000000000000000 && 0x04 > 0x01) {
            return true;
        }
    }
}