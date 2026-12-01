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
    address public unresolved_238ac933; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x01
    uint256 store_d; // storage slot: 0x02
    
    error RPD(uint256);
    event Event_8be0079c();
    
    /// @custom:selector    0x01e33667
    /// @custom:signature   Unresolved_01e33667(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_01e33667(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(true);
    }
    
    /// @custom:selector    0x061e37a3
    /// @custom:signature   Unresolved_061e37a3(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_061e37a3(uint256 arg0, address arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            if (0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20 && msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20])) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_70a08231(address(this)); // staticcall
                if (success) {
                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (var_c + ret0.length - var_c >= 0x20) {
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_a9059cbb{ value: 0 }(arg1); // call
                        require(success);
                        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_c + ret0.length - var_c < 0x20, "Transaction failed");
                    }
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
    }
    
    /// @custom:selector    0x8119c065
    /// @custom:signature   Unresolved_8119c065(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_8119c065(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        address var_b = ecrecover(keccak256(memory[0x20:0x20 + (msg.data.length - 0x45)]), arg2 >> 0xf8);
        require(memory[0x20], CustomError_898477d6());
        require(var_b == store_c, CustomError_898477d6());
        require(block.timestamp <= arg2 >> 0xe0, CustomError_898477d6());
        require(msg.sender == arg2 >> 0x60, CustomError_898477d6());
        if (0x5d >= msg.data.length) {
            if (msg.value > 0) {
                (bool success, bytes memory ret0) = address(block.coinbase).Unresolved_00000000{ value: msg.value }(var_e); // call
            }
        } else {
            if (arg2 >> 0xf8 == 0x65) {
                (bool success, bytes memory ret0) = address(0).Unresolved_0902f1ac(var_e); // staticcall
                require(success, CustomError_898477d6());
                require(arg4 >> 0xf8 == 0x01, CustomError_898477d6());
                uint256 var_a = 0 * (arg4 >> 0xe0) * 0x0902f1ac00000000000000000000000000000000000000000000000000000000 / (var_a * (arg4 >> 0xe0) + 0 * (arg4 >> 0xe0));
                require(0 * (arg4 >> 0xe0) * 0x0902f1ac00000000000000000000000000000000000000000000000000000000 / (var_a * (arg4 >> 0xe0) + 0 * (arg4 >> 0xe0)) >= arg2, CustomError_898477d6());
                (bool success, bytes memory ret0) = address(0).Unresolved_022c0d9f{ value: 0 }(var_a); // call
                revert();
            } else {
                if (arg2 >> 0xf8 == 0x6f) {
                    (bool success, bytes memory ret0) = address(arg5 >> 0x60).Unresolved_095ea7b3{ value: 0 }(arg6 >> 0x60, 0, var_j); // call
                    if (success) {
                        (bool success, bytes memory ret0) = address(arg6 >> 0x60).Unresolved_52bbbe29{ value: 0 }(0xe0); // call
                    }
                    revert();
                } else {
                    if (arg2 >> 0xf8 == 0x7a) {
                        store_d = (arg5 >> 0x60) + 0x1000000000000000000000000000000000000000000000000000000000000000 * (arg4 >> 0xf8);
                        bytes32 var_a = arg3 >> 0x60;
                        if (arg4 >> 0xf8 >= 0x01) {
                            (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_128acb08{ value: 0 }(var_a); // call
                            require(!success, CustomError_898477d6());
                        } else {
                            (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_128acb08{ value: 0 }(var_a); // call
                            require(success);
                        }
                    } else {
                        if (arg2 >> 0xf8 == 0x66) {
                            (bool success, bytes memory ret0) = address(arg5 >> 0x60).Unresolved_095ea7b3{ value: 0 }(arg2 >> 0x60, 0, var_j); // call
                            if (success) {
                                (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_38ed1739{ value: 0 }(0); // call
                            }
                            revert();
                        } else {
                            if (arg2 >> 0xf8 == 0x67) {
                                (bool success, bytes memory ret0) = address(0).Unresolved_f140a35a(0); // staticcall
                                require(success, CustomError_898477d6());
                                require(0x095ea7b300000000000000000000000000000000000000000000000000000000 >= arg2, CustomError_898477d6());
                                require(arg4 >> 0xf8 == 0x01, CustomError_898477d6());
                                (bool success, bytes memory ret0) = address(0).Unresolved_022c0d9f{ value: 0 }(0x095ea7b300000000000000000000000000000000000000000000000000000000); // call
                                revert();
                            } else {
                                if (arg2 >> 0xf8 == 0x0b) {
                                    (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_a9059cbb{ value: 0 }(arg3 >> 0x60); // call
                                    revert();
                                } else {
                                    if (arg2 >> 0xf8 == 0x15) {
                                        (bool success, bytes memory ret0) = address(arg2 >> 0x60).Unresolved_70a08231(address(this), 0); // staticcall
                                        revert();
                                    } else {
                                        require(arg2 >> 0xf8 == 0x16, CustomError_898477d6());
                                        (bool success, bytes memory ret0) = address(0).Unresolved_70a08231(address(this), 0); // staticcall
                                        require(!success, CustomError_898477d6());
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_e = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf3fef3a3
    /// @custom:signature   Unresolved_f3fef3a3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fef3a3(address arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        payable(address(arg0)).transfer(arg1);
        require(success);
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(uint256 arg0) public pure {
        revert();
    }
}