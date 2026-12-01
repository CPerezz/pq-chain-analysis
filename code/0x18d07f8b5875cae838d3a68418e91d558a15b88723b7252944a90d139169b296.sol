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
    uint256 public constant unresolved_3fc8cef3 = 1097077688018008265106216665536940668749033598146;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x06bb5402
    /// @custom:signature   Unresolved_06bb5402(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_06bb5402(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(msg.sender == 0x55dcad916750c19c4ec69d65ff0317767b36ce90, CustomError_5fc483c5());
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_d + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (0x20 + (0x5fc483c500000000000000000000000000000000000000000000000000000000 << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_a = msg.data[0x04 + arg1];
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff) {
                if (0 < msg.data[0x04 + arg1]) {
                    if (0 < msg.data[0x04 + arg1]) {
                        require(!(msg.data[0x04 + arg1 + 0x20] - address(msg.data[0x04 + arg1 + 0x20])));
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg1 + 0x20])).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                        if (success && !(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                            uint256 var_d = var_d + 0x20;
                            require(var_d + 0x20 - var_d < 0x20);
                        }
                    }
                } else {
                    payable(address(0xa88800cd213da5ae406ce248380802bd53b47647)).transfer(0);
                    if (!ret0.length) {
                        require(success);
                        if (arg3) {
                            require(!(msg.data[0x04 + arg2] - msg.data[0x04 + arg1]), CustomError_a43dbeb2());
                            if ((gasleft() - gasleft()) * tx.gasprice / (gasleft() - gasleft()) == tx.gasprice | !(gasleft() - gasleft()) && arg3 <= arg3 + (gasleft() - gasleft()) * tx.gasprice) {
                                require(arg3 + (gasleft() - gasleft()) * tx.gasprice <= 0, CustomError_3b5c3088());
                                return ;
                            }
                        } else {
                            return ;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0x41 == msg.data[0x04 + arg1] && !var_b) {
            if (0 != 0x55dcad916750c19c4ec69d65ff0317767b36ce90) {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            } else {
                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x1944799f
    /// @custom:signature   Unresolved_1944799f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1944799f(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - 0xa88800cd213da5ae406ce248380802bd53b47647), CustomError_15b31976());
        require(!(arg0 - address(this)), CustomError_77c6cb1f());
        if (0 < msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]] / 0x14) {
            require(0 <= msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]]);
            if (msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]] < 0x14) {
                if (0 < msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40]]) {
                    require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20] < msg.data.length - (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20]) <= msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20]]);
                    payable(address((0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 << (0x14 - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20]] << 0x03) & msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20] + var_h] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)).transfer(0);
                }
            } else {
                if (0 < msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40]]) {
                    require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20] < msg.data.length - (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20]) <= msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20 + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x40] + 0x20]]);
                    payable(address((msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20 + 0x20] + var_h] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)).transfer(0);
                    require(ret0.length);
                }
            }
        } else {
            if (0 >= msg.data[0x04 + arg1] >> 0x06) {
                return ;
            }
        }
    }
    
    /// @custom:selector    0x1f3177ba
    /// @custom:signature   Unresolved_1f3177ba(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1f3177ba(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(msg.sender == 0x55dcad916750c19c4ec69d65ff0317767b36ce90, CustomError_5fc483c5());
        require(!(msg.data[0x04 + arg0] - msg.data[0x04 + arg1]), CustomError_ff633a38());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(!(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20])));
                if (0 < msg.data[0x04 + arg1]) {
                    require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]) <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                    payable(address(msg.data[0x04 + arg0 + 0x20])).transfer(0);
                    if (!ret0.length) {
                        require(success);
                    }
                }
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public pure returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public pure returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        if (arg0 != 0x55dcad916750c19c4ec69d65ff0317767b36ce90) {
            return 0x1d80acdcae2257329557ae12c1d1fc21361def30 == arg0;
        } else {
            return arg0 == 0x55dcad916750c19c4ec69d65ff0317767b36ce90;
        }
    }
    
    /// @custom:selector    0x7e5465ba
    /// @custom:signature   Unresolved_7e5465ba(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7e5465ba(address arg0, address arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(msg.sender == 0x55dcad916750c19c4ec69d65ff0317767b36ce90, CustomError_5fc483c5());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3{ value: 0 }(arg1); // call
        if (!success && !success) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3{ value: 0 }(arg1); // call
            if (success) {
                require(ret0.length > 0x1f & var_d == 0x01, CustomError_19be9a90());
            } else {
                require(success, CustomError_19be9a90());
            }
        }
        return ;
    }
    
    /// @custom:selector    0xc12ea3ca
    /// @custom:signature   Unresolved_c12ea3ca(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c12ea3ca(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender == 0x55dcad916750c19c4ec69d65ff0317767b36ce90, CustomError_5fc483c5());
        (bool success, bytes memory ret0) = address(0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2).Unresolved_2e1a7d4d{ value: 0 }(arg1); // call
        require(success);
        if (arg0 - address(this)) {
            payable(address(arg0)).transfer(arg1);
            require(success);
        }
        return ;
    }
    
    /// @custom:selector    0xd824d791
    /// @custom:signature   Unresolved_d824d791(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d824d791(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(msg.sender == 0x55dcad916750c19c4ec69d65ff0317767b36ce90, CustomError_5fc483c5());
        if (0 < msg.data[0x04 + arg0]) {
            if (0 < msg.data[0x04 + arg0]) {
                require(!(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20])));
                if (0 < msg.data[0x04 + arg0]) {
                    require(!(msg.data[0x04 + arg0 + 0x20] - address(msg.data[0x04 + arg0 + 0x20])));
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_70a08231(address(this)); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                            uint256 var_e = var_e + 0x20;
                            require(var_e + 0x20 - var_e < 0x20);
                        }
                    } else {
                        (bool success, bytes memory ret0) = address(msg.data[0x04 + arg0 + 0x20]).Unresolved_a9059cbb{ value: 0 }(msg.sender); // call
                        revert CustomError_fb7f5079();
                    }
                }
            }
        } else {
            return ;
        }
    }
}