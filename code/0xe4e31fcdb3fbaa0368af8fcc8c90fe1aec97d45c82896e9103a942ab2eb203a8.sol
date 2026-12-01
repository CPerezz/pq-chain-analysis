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
    address[] public unresolved_2079fb9a; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x01
    uint8 store_c; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x02
    
    event Event_0909e8f7();
    
    /// @custom:selector    0x1af70723
    /// @custom:signature   Unresolved_1af70723(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1af70723(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg5 + 0x1f);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(!(var_a + (0x20 * msg.data[0x04 + arg5] + 0x20) < var_a | var_a + (0x20 * msg.data[0x04 + arg5] + 0x20) > 0xffffffffffffffff));
        if (0 >= msg.data[0x04 + arg5]) {
            require(0 < unresolved_2079fb9a);
            if (0 < unresolved_2079fb9a) {
                if (0 < var_d) {
                    require(0x41 == var_l);
                    if (uint8(var_m) > 0x23) {
                        uint256 var_a = 0x20 + var_a;
                        require(memory[(memory[0x40] - 0x20)]);
                        require(0 < unresolved_2079fb9a);
                        if (0 < unresolved_2079fb9a) {
                            require(arg3 >= block.timestamp);
                            require(0 < unresolved_2079fb9a);
                            if (0 < unresolved_2079fb9a) {
                                if (0 >= 0x0a) {
                                    if (0 < 0x0a) {
                                        require(arg4 >= store_b);
                                        if (0 < 0x0a) {
                                            require(arg4 <= 0x2710 + store_b);
                                        }
                                    }
                                } else {
                                    if (0 < 0x0a) {
                                        require(store_b != arg4);
                                    }
                                }
                                revert();
                            }
                            revert();
                        }
                    }
                }
                revert();
            }
        } else {
            require(msg.data.length > 0x20 + (0x04 + arg5) + msg.data[0x20 + (0x04 + arg5)] + 0x1f);
            require(msg.data[0x20 + (0x04 + arg5) + msg.data[0x20 + (0x04 + arg5)]] <= 0xffffffffffffffff);
            require(!(var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg5) + msg.data[0x20 + (0x04 + arg5)]]) + 0x20) < var_a | var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg5) + msg.data[0x20 + (0x04 + arg5)]]) + 0x20) > 0xffffffffffffffff));
        }
    }
    
    /// @custom:selector    0x2da03409
    /// @custom:signature   Unresolved_2da03409(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2da03409(address arg0, address arg1) public {
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            require(arg0.code.length);
            (bool success, bytes memory ret0) = address(arg0).Unresolved_3ef13367{ value: 0 }(arg1); // call
            require(success);
        }
    }
    
    /// @custom:selector    0x687be797
    /// @custom:signature   Unresolved_687be797(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_687be797(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg2 + 0x1f);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x20) < var_a | var_a + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x20) > 0xffffffffffffffff));
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg5 + 0x1f);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        if (0 >= unresolved_2079fb9a) {
            return false;
        } else {
            if (0 < unresolved_2079fb9a) {
                return true;
            }
        }
    }
    
    /// @custom:selector    0xa0b7967b
    /// @custom:signature   Unresolved_a0b7967b() public view returns (uint256)
    function Unresolved_a0b7967b() public view returns (uint256) {
        if (0 >= 0x0a) {
            return 0x01;
        }
    }
    
    /// @custom:selector    0xa68a76cc
    /// @custom:signature   Unresolved_a68a76cc() public returns (address)
    function Unresolved_a68a76cc() public returns (address) {
        assembly { addr := create(0, var_a, 0x04c1 + var_a - var_a) }
        require(240);
        return address(240);
    }
    
    /// @custom:selector    0xabe3219c
    /// @custom:signature   Unresolved_abe3219c() public view returns (bool)
    function Unresolved_abe3219c() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0xfc0f392d
    /// @custom:signature   Unresolved_fc0f392d() public
    function Unresolved_fc0f392d() public {
        require(0 < unresolved_2079fb9a);
        if (0 < unresolved_2079fb9a) {
            store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
            emit Event_0909e8f7(msg.sender);
        }
    }
}