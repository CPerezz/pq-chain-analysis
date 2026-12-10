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
    uint256 public constant ENTRY_POINT = 547733466371960611141041528242004465362790066057;
    uint256 public constant fallbackHandler = 1314058394454392312660302535559961539043619690885;
    uint256 public constant unresolved_a600845b = 747405151408484225089543595517260196485848294620;
    uint256 public constant unresolved_b0d691fe = 547733466371960611141041528242004465362790066057;
    
    error CallerIsNotEntryPoint(address);
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (uint32)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (uint32) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)));
        return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[0x04 + arg1];
            uint256 var_e = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + var_d];
            require(var_g >= 0x41, CustomError_5763538a());
            if (var_i > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                if (0x05 > 0x03) {
                    if (0x05 > 0x03) {
                        if (0x05 > 0x03) {
                            require(0x05 <= 0x03, "ECDSA: invalid signature 's' value");
                            revert("ECDSA: invalid signature length");
                        }
                        revert("ECDSA: invalid signature");
                    }
                    if (!0x01) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    }
                }
            } else {
                var_f = keccak256(memory[0:0x3c]);
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0x3a871cdd
    /// @custom:signature   Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0160);
        require(!(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), CustomError_bb587b6e());
        require(msg.data[0x04 + arg0 + 0x0140] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]]);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]] - (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])) >= 0x40);
        require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])] + 0x1f < 0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]]);
        if (msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])]] <= 0xffffffffffffffff && !(var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])]]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])]]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
            uint256 var_e = var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + 0xbb587b6e00000000000000000000000000000000000000000000000000000000) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_a = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])]];
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])] + 0x20 + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])]] <= 0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]]);
            uint256 var_f = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])] + 0x20:0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140])] + 0x20 + var_a];
            require(!(address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + 0x20]) - msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) + 0x20]));
            require(var_e + var_h + 0x20 - (var_e + 0x20) >= 0x40);
            require(var_f <= 0xffffffffffffffff);
            require(var_e + 0x20 + var_f + 0x1f < var_e + var_h + 0x20);
            if (var_i <= 0xffffffffffffffff && !(var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
                uint256 var_e = var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_i) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_e + 0x20 + var_f + var_i + 0x20 <= var_e + var_h + 0x20);
                if (0 >= var_i) {
                    require(var_k > 0xffffffffffffffff);
                }
            }
        }
    }
    
    /// @custom:selector    0x47e1da2a
    /// @custom:signature   Unresolved_47e1da2a(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_47e1da2a(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg1] << 0x05) + (0x04 + arg1) + 0x20 <= msg.data.length);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg2] << 0x05) + (0x04 + arg2) + 0x20 <= msg.data.length);
        require(!(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), CustomError_e6fce6a5());
        require(msg.data[0x04 + arg0], CustomError_470c3557());
        require(msg.data[0x04 + arg0] == msg.data[0x04 + arg1], CustomError_470c3557());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(!(address(msg.data[0x04 + arg0 + 0x20]) - msg.data[0x04 + arg0 + 0x20]));
            if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg2]) {
                require(msg.data[0x04 + arg2 + 0x20] < msg.data.length - (0x04 + arg2 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]) <= msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                if (msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff && !(var_h + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_h + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_h)) {
                    if (0x20 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]) + msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= msg.data.length) {
                        payable(address(msg.data[0x04 + arg0 + 0x20])).transfer(msg.data[0x04 + arg1 + 0x20]);
                    }
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x4a58db19
    /// @custom:signature   Unresolved_4a58db19() public payable returns (uint256)
    function Unresolved_4a58db19() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_b760faf9{ value: msg.value }(address(this)); // call
        require(success);
        if (success) {
            if (var_c <= 0xffffffffffffffff) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x4d44560d
    /// @custom:signature   Unresolved_4d44560d(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4d44560d(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, CustomError_47762421());
        require(msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, CustomError_47762421());
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_205c2878{ value: 0 }(arg0); // call
        require(success);
        if (success && var_d <= 0xffffffffffffffff) {
            var_d = var_d;
            require(var_d - var_d >= 0);
        }
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(arg2 <= 0xffffffffffffffff);
        require(arg2 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg2 + msg.data[0x04 + arg2] + 0x24 <= msg.data.length);
        require(!(msg.sender - 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789), CustomError_e6fce6a5());
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_e + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg2]) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e)) {
            uint256 var_a = msg.data[0x04 + arg2];
            require(arg2 + 0x24 + msg.data[0x04 + arg2] <= msg.data.length);
            payable(address(arg0)).transfer(arg1);
            require(success);
        }
    }
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                return var_g;
            }
        } else {
            return 0;
        }
    }
}