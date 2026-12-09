// heimdall 0.9.2 decompile of 0x401e0a0f673488a0ce08d73fa7b43200d33a8e03, runtime code read at block 26590000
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
    uint256 public constant EXECUTE_TYPEHASH = 37866563704624993348020235726653339370032128838659491636089069377964283830466;
    uint256 public constant qx = 159261733632900273940703774524894023243302496525745906342509561807048650299;
    uint256 public constant qy = 12420446396990800906568463508913845070970328983570660354892702997327968643729;
    
    bytes32 store_a; // storage slot: 0x00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x1f3219a0
    /// @custom:signature   Unresolved_1f3219a0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1f3219a0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 >= msg.data[0x04 + arg0]) {
            uint256 var_d = 0x40 + (0x20 + var_d + (msg.data[0x04 + arg0] << 0x05));
            uint256 var_d = 0xe0 + (0x40 + (0x20 + var_d + (msg.data[0x04 + arg0] << 0x05)));
            return keccak256(memory[0x20 + var_d:0x20 + var_d + var_k]);
        } else {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1 + (msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])));
            require(msg.data[msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + 0x20 <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
        }
    }
    
    /// @custom:selector    0x4bb4ff24
    /// @custom:signature   Unresolved_4bb4ff24(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_4bb4ff24(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(block.timestamp <= arg2, CustomError_203d82d8());
        require(arg1 == store_a, CustomError_4bd574ec());
        if (0 >= msg.data[0x04 + arg0]) {
            uint256 var_d = 0x40 + (0x20 + var_d + (msg.data[0x04 + arg0] << 0x05));
            uint256 var_d = 0xe0 + (0x40 + (0x20 + var_d + (msg.data[0x04 + arg0] << 0x05)));
            if (0 >= var_k) {
                bytes var_k = sha256();
                require(memory[0x20]);
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_d + ret0.length - var_d >= 0x20);
                if (arg3 && arg3 >= 0xffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551) {
                    require(arg3 < 0xffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551, CustomError_5cd5d233());
                    (bool success, bytes memory ret0) = address(0x0100).Unresolved_00000000(var_u, var_v, var_w, var_x, var_y); // staticcall
                    if (success) {
                        (bool success, bytes memory ret0) = address(0x0100).Unresolved_bb5a52f4(var_u, var_v, var_w, var_x, var_y); // staticcall
                    }
                }
            }
        } else {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1 + (msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])));
            require(msg.data[msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] <= 0xffffffffffffffff);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + 0x20 <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x40] + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
        }
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        return store_a;
    }
}