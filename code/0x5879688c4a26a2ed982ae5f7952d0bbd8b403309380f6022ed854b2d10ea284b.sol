// heimdall 0.9.2; decompiled from the runtime code of 0x0x3c04183a959bcc35823421c6e0be1783d5b74ce2, read at block 26590000.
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
    uint256 public constant MAGIC_VALUE = 10019309979067222254582373821846632475949454479833780424560900009889672200192;
    uint256 public constant unresolved_daf9c35e = 115792089210356248756420345214020892766250353992003419616917011526809519390720;
    
    
    /// @custom:selector    0x97aba7f9
    /// @custom:signature   Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1  > 0xffffffffffffffff);
        require(((arg1 + (arg1 )) + 0x24) > msg.data.length);
        require(arg1  > 0xffffffffffffffff);
        require(((var_c + (uint248(0x3f + (arg1  + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg1  + 0x1f)))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248(0x3f + (arg1  + 0x1f)));
        require((arg1 + 0x24) + (arg1 ) > msg.data.length);
        var_e = msg.data[36:36];
        require(var_c.length - 0x41);
        require(var_g > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0x03 < 0x04);
        require(0x03);
        return 0;
        return 0;
        address var_a = ecrecover(arg0, bytes1(var_i), var_e, var_g);
        require(!var_l);
        if (!address(var_a)) {
        }
    }
}