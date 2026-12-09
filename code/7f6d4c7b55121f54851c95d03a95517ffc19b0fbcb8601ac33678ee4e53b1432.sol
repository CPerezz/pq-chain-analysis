// heimdall 0.9.2 (decompile), runtime code of 0xaad30a8204e9662582a0d28a8e3b27684d0af68e, read at block 26,590,000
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
    uint256 public unresolved_affed0e0; // storage slot: 0x01
    
    error CustomError_00000000();
    
    /// @custom:selector    0x2a292601
    /// @custom:signature   mevBuy(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function mevBuy(address arg0) public returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_30cd7471());
        require(msg.value, CustomError_c2caa2a6());
        if (!(var_b + 0x60 > 0xffffffffffffffff | var_b + 0x60 < var_b)) {
            uint256 var_b = var_b + 0x60;
            if (var_f && (0x01 < var_f && block.timestamp + 0x3c >= block.timestamp)) {
                require(address(0x7a250d5630b4cf539739df2c5dacb4c659f2488d).code.length);
                (bool success, bytes memory ret0) = address(0x7a250d5630b4cf539739df2c5dacb4c659f2488d).Unresolved_b6f9de95{ value: msg.value }(0); // call
                require(success);
                if (success) {
                    if (var_b <= 0xffffffffffffffff) {
                        return ;
                    }
                } else {
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0x039b768b
    /// @custom:signature   mevSell(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function mevSell(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_30cd7471());
        (bool success, bytes memory ret0) = address(var_i).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (!success) {
            require(0, CustomError_c2caa2a6());
            (bool success, bytes memory ret0) = address(var_i).Unresolved_095ea7b3{ value: 0 }(0x7a250d5630b4cf539739df2c5dacb4c659f2488d); // call
            require(success);
            if (success) {
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    require(var_d + 0x20 - var_d >= 0x20);
                    require(var_g - var_g);
                }
            } else {
                if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                    uint256 var_d = var_d + 0x60;
                    if (var_g && (0x01 < var_g && block.timestamp <= block.timestamp + 0x3c)) {
                        require(address(0x7a250d5630b4cf539739df2c5dacb4c659f2488d).code.length);
                        (bool success, bytes memory ret0) = address(0x7a250d5630b4cf539739df2c5dacb4c659f2488d).Unresolved_791ac947{ value: 0 }(0); // call
                        require(success);
                        if (success) {
                            if (var_d <= 0xffffffffffffffff) {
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
    
    /// @custom:selector    0x4fdf5d1d
    /// @custom:signature   rescue(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function rescue(address arg0, address arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_30cd7471());
        if (arg0) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                    uint256 var_c = var_c + 0x20;
                    require(var_c + 0x20 - var_c >= 0x20);
                    if (!var_f) {
                        return ;
                    } else {
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(address(this)); // call
                        require(success);
                        if (!success) {
                            return ;
                        }
                    }
                }
            } else {
                if (!0) {
                    return ;
                } else {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(arg1, 0); // call
                    require(success);
                    if (success) {
                        if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                            uint256 var_c = var_c + 0x20;
                            require(var_c + 0x20 - var_c >= 0x20);
                            require(!(var_f - var_f));
                            return ;
                        }
                    } else {
                        return ;
                    }
                }
            }
        } else {
            if (!address(this).balance) {
                return ;
            } else {
                payable(address(arg1)).transfer(address(this).balance);
                if (!ret0.length) {
                    require(success, CustomError_90b8ec18());
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0xad5c5581
    /// @custom:signature   Unresolved_ad5c5581(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_ad5c5581(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(arg4 <= 0xffffffffffffffff);
        require(arg4 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(arg4 + msg.data[0x04 + arg4] + 0x24 <= msg.data.length);
        require(!(arg3 - unresolved_affed0e0), CustomError_756688fe());
        if (!(var_g + 0xa0 > 0xffffffffffffffff | var_g + 0xa0 < var_g)) {
            uint256 var_g = var_g + 0xa0;
            if (msg.data[0x04 + arg4] <= 0xffffffffffffffff && !(var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                uint256 var_g = var_g + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_l) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                uint256 var_l = msg.data[0x04 + arg4];
                if (var_o > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(0x03 >= 0x04, CustomError_d78bce0c());
                } else {
                    var_n = keccak256(memory[0:0x3c]);
                    require(memory[0x20]);
                }
            }
        }
    }
}