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
    
    address store_a; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x02
    uint256 public unresolved_c6a2a9f1; // storage slot: 0x03
    
    mapping(address => uint8) storage_map_d; // storage slot: 0x00
    
    event Event_05374c4f();
    event Spent(address, uint256);
    
    /// @custom:selector    0xc26e69ca
    /// @custom:signature   compoundAction(address arg0, address arg1, uint256 arg2, uint8[] arg3, bytes32[] arg4, bytes32[] arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function compoundAction(address arg0, address arg1, uint256 arg2, uint8[] arg3, bytes32[] arg4, bytes32[] arg5) public {
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + 0x20 * msg.data[0x04 + arg5]];
        if (arg1 != 0x01) {
            if (arg1 != 0x03) {
                if (arg1 != 0x04) {
                    if (arg1 == 0x05) {
                        require(var_f <= store_a);
                        require(var_f >= store_b);
                        require(arg0 != address(this));
                        revert();
                    }
                } else {
                    require(var_f <= store_a);
                    require(var_f >= store_b);
                    require(arg0 != address(this));
                    uint256 var_a = var_a + 0x40;
                    revert();
                }
            } else {
                require(var_f <= store_a);
                require(var_f >= store_b);
                require(arg0 != address(this));
                uint256 var_a = var_a + 0x40;
                revert();
            }
        } else {
            require(var_f <= store_a);
            require(var_f >= store_b);
            require(arg0 != address(this));
            uint256 var_a = var_a + 0x40;
            uint256 var_c = this.code[this.code.length:this.code.length + var_f * 0x20];
            if (0 >= var_f) {
                require(var_f <= store_a);
                if (0 >= var_f) {
                    unresolved_c6a2a9f1 += 0x01;
                    require(arg0.code.length);
                    (bool success, bytes memory ret0) = address(arg0).mint{ gas: 0x03d090, value: arg2 }(); // call
                    require(success);
                } else {
                    if (0 < var_f) {
                        require(storage_map_d[address(var_c)].field_0);
                        if (0 < var_f) {
                            require(0 >= var_f);
                        }
                    }
                }
            } else {
                if (0 < var_f && (0 < var_f && 0 < var_f)) {
                    uint256 var_a = 0x20 + var_a;
                    require(memory[(memory[0x40] - 0x20)]);
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0xda1a35d5
    /// @custom:signature   generateMessageToSign(address arg0, address arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function generateMessageToSign(address arg0, address arg1, uint256 arg2) public view returns (uint256) {
        require(arg1 != address(this));
        return keccak256(memory[var_f:var_f + (0x20 + (0x20 + (0x14 + (0x14 + (0x14 + var_f)))) - var_f)]);
    }
    
    /// @custom:selector    0x1398a5f6
    /// @custom:signature   getRequired() public view returns (uint256)
    function getRequired() public view returns (uint256) {
        return store_b;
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
            uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + 0x20 * msg.data[0x04 + arg5]];
            require(var_f <= store_a);
            require(var_f >= store_b);
            require(arg0 != address(this));
            uint256 var_a = var_a + 0x40;
            uint256 var_c = this.code[this.code.length:this.code.length + var_f * 0x20];
            if (0 >= var_f) {
                require(var_f <= store_a);
                if (0 >= var_f) {
                    unresolved_c6a2a9f1 += 0x01;
                    require(arg1.code.length);
                    (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb{ value: 0 }(arg0); // call
                    require(success);
                    emit Event_05374c4f(arg1, arg0, arg2);
                } else {
                    if (0 < var_f) {
                        require(storage_map_d[address(var_c)].field_0);
                        if (0 < var_f) {
                            require(0 >= var_f);
                        }
                    }
                }
            } else {
                if (0 < var_f && (0 < var_f && 0 < var_f)) {
                    uint256 var_a = 0x20 + var_a;
                    require(memory[(memory[0x40] - 0x20)]);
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
            uint256 var_c = msg.data[0x20 + (0x04 + arg4):0x20 + (0x04 + arg4) + 0x20 * msg.data[0x04 + arg4]];
            if (address(this).balance >= arg1) {
                require(var_f <= store_a);
                require(var_f >= store_b);
                require(arg0 != address(this));
                uint256 var_a = var_a + 0x40;
                uint256 var_c = this.code[this.code.length:this.code.length + var_f * 0x20];
                if (0 >= var_f) {
                    require(var_f <= store_a);
                    if (0 >= var_f) {
                        unresolved_c6a2a9f1 += 0x01;
                        payable(address(arg0)).transfer(arg1);
                        require(success);
                        emit Spent(arg0, arg1);
                    } else {
                        if (0 < var_f) {
                            require(storage_map_d[address(var_c)].field_0);
                            if (0 < var_f) {
                                require(0 >= var_f);
                            }
                        }
                    }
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
        uint256 var_a = var_a + (0x20 + 0x20 * store_a);
        return abi.encodePacked(0x20 + var_a - var_a, var_f);
    }
}