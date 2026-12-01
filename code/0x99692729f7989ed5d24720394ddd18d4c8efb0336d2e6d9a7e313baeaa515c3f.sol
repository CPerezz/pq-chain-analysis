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
    uint256 public constant MAX_OWNER_COUNT = 9;
    
    bytes store_b; // storage slot: 0x01
    bytes32 store_a; // storage slot: 0x02
    bytes32 store_c; // storage slot: 0x03
    
    
    /// @custom:selector    0x1398a5f6
    /// @custom:signature   getRequired() public view returns (uint256)
    function getRequired() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x01173672
    /// @custom:signature   Unresolved_01173672(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_01173672(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        if (!msg.value) {
            require(arg0 != address(this), "Not allow sending to yourself");
            require(arg2 > 0, "Erc20 spend value invalid");
            uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg5]);
            uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + 0x20 * msg.data[0x04 + arg5]];
            require(var_f <= store_b);
            require(var_f >= store_a);
            require(arg0 != address(this));
            uint256 var_a = var_a + 0x40;
            if (var_f < 0x20) {
                uint256 var_c = this.code[this.code.length:this.code.length + var_f * 0x20];
                if (0 >= var_f) {
                    require(var_f <= store_b);
                    require(0 < var_f);
                } else {
                    if (0 < var_f && (0 < var_f && 0 < var_f)) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[(memory[0x40] - 0x20)]);
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x85b2566a
    /// @custom:signature   Unresolved_85b2566a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_85b2566a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        if (!msg.value) {
            require(arg0 != address(this), "Not allow sending to yourself");
            require(address(this).balance < arg1, "balance or spend value invalid");
            require(address(this).balance >= arg1, "balance or spend value invalid");
            uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg4]);
            uint256 var_c = msg.data[0x20 + (0x04 + arg4):0x20 + (0x04 + arg4) + 0x20 * msg.data[0x04 + arg4]];
            require(var_f <= store_b);
            require(var_f >= store_a);
            require(arg0 != address(this));
            uint256 var_a = var_a + 0x40;
            if (var_f < 0x20) {
                uint256 var_c = this.code[this.code.length:this.code.length + var_f * 0x20];
                if (0 >= var_f) {
                    require(var_f <= store_b);
                    require(0 < var_f);
                } else {
                    if (0 < var_f && (0 < var_f && 0 < var_f)) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[(memory[0x40] - 0x20)]);
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_b);
        return abi.encodePacked(0x20 + var_a - var_a, var_f);
    }
    
    /// @custom:selector    0xb7d5e564
    /// @custom:signature   Unresolved_b7d5e564(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_b7d5e564(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        if (!msg.value) {
            require(arg0 != address(this), "Not allow sending to yourself");
            uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg4]);
            uint256 var_c = msg.data[0x20 + (0x04 + arg4):0x20 + (0x04 + arg4) + 0x20 * msg.data[0x04 + arg4]];
            require(var_g <= store_b);
            require(var_g >= store_a);
            require(arg0 != address(this));
            uint256 var_a = var_a + 0x40;
            if (var_g < 0x20) {
                uint256 var_c = this.code[this.code.length:this.code.length + var_g * 0x20];
                if (0 >= var_g) {
                    require(var_g <= store_b);
                    require(0 < var_g);
                } else {
                    if (0 < var_g && (0 < var_g && 0 < var_g)) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[(memory[0x40] - 0x20)]);
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xc6a2a9f1
    /// @custom:signature   Unresolved_c6a2a9f1() public view returns (uint256)
    function Unresolved_c6a2a9f1() public view returns (uint256) {
        return store_c;
    }
}