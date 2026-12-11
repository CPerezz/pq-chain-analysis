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
/// @custom:address   0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant SETTLEMENT_DOMAIN_SEPARATOR = 4242108803956126288310631826100123990714320093642831512438764251019289736774;
    uint256 public constant INBOX_DOMAIN_SEPARATOR = 61970208126766702926188386123225308969643258638435780904110321407254332468359;
    uint256 public constant SETTLEMENT = 1400571869980669961421894191378747343377495411475;
    uint256 public constant BENEFICIARY = 599583118933889069737601519633803302077896291505;
    uint256 public constant OPERATOR = 359343545698052545822398399322516869618312859201;
    
    error ECDSAInvalidSignatureS(bytes32);
    
    /// @custom:selector    0xec6cb13f
    /// @custom:signature   Unresolved_ec6cb13f(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ec6cb13f(uint256 arg0, uint256 arg1) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(arg1 == arg1);
        require(msg.sender == 0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1);
        var_b = 0x40;
        require(address(0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13).code.length);
        (bool success, bytes memory ret0) = address(0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13).Unresolved_ec6cb13f(var_b); // call
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!(arg1) < 0x01c1);
        require(!0x41 > (arg1));
        require(!(arg1) > (arg1));
        uint256 var_a = var_a + (0x20 + (((0x1f + (arg1 - 0x41)) / 0x20) * 0x20));
        var_e = 0x1901000000000000000000000000000000000000000000000000000000000000;
        require(keccak256(var_k) == arg0);
        require(!0 > 0x41);
        require(!(0x41 > (arg1)), CustomError_1000902a());
        var_a = var_a + 0x80;
        require(0x41 - var_a.length, CustomError_1000902a());
        require(!(0x02 > 0x03), CustomError_1000902a());
        require(0x02, CustomError_1000902a());
        require(0 == 0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1, CustomError_1000902a());
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(!(0x02 > 0x03), CustomError_f645eedf());
        require(0x01, CustomError_f645eedf());
        require(!(0x02 > 0x03), CustomError_d78bce0c());
        require(0, CustomError_d78bce0c());
        require(!(0x02 > 0x03), CustomError_d78bce0c());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_d78bce0c());
        require(!(var_r) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(var_e);
        if (address(var_y)) {
        }
    }
    
    /// @custom:selector    0x686dc359
    /// @custom:signature   Unresolved_686dc359(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_686dc359(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x05971f9e
    /// @custom:signature   Unresolved_05971f9e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_05971f9e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}