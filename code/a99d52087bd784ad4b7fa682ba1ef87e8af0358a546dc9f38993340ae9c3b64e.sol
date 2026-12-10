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
/// @custom:address   0xc46098db9f3639315d524e1dda5d21f3d3a1913e
/// @custom:block     26590000
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant SETTLEMENT_DOMAIN_SEPARATOR = 87057803784670656687742095656538913416980422307986353626885464867152244672835;
    uint256 public constant INBOX_DOMAIN_SEPARATOR = 90148189725896734141800073878492223214201116098814786656496367616336253625468;
    uint256 public constant SETTLEMENT = 822291337650735814848589760912749869912345848641;
    uint256 public constant BENEFICIARY = 1232936524743265823013778800803438592506565371876;
    uint256 public constant OPERATOR = 922281423717616608786998442983229237534743045451;
    
    error SafeERC20FailedOperation(address);
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 < 0x01c1);
        require(0x41 > (arg1));
        require(arg1 > (arg1));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + (arg1)) > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + (arg1)) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + (arg1)) + 0x1f)) + 0x1f))) < var_a));
    }
    
    /// @custom:selector    0xec6cb13f
    /// @custom:signature   Unresolved_ec6cb13f(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ec6cb13f(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 - arg1);
        require(!msg.sender == 0xd7f6c92f653afa916fc89523d5870d8e2fa627e4);
        require(!address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).code.length);
        var_b = 0x40;
        (bool success, bytes memory ret0) = address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).Unresolved_ec6cb13f(var_b); // call
        require(((var_g + 0) > 0xffffffffffffffff) | ((var_g + 0) < var_g));
        uint256 var_g = var_g + 0;
        require((var_g - var_g) < 0);
    }
    
    /// @custom:selector    0x08f6403e
    /// @custom:signature   callVaultRepay(address arg0, address arg1, uint256 arg2, address arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function callVaultRepay(address arg0, address arg1, uint256 arg2, address arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 - (address(arg3)));
        require(!(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender), CustomError_5274afe7());
        require(!(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_095ea7b3(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_b = address(arg0);
        var_c = 0;
        (bool success, bytes memory ret0) = address(arg1).Unresolved_095ea7b3(var_b, var_c); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_b = address(arg0);
        var_c = arg2;
        (bool success, bytes memory ret0) = address(arg1).Unresolved_095ea7b3(var_b, var_c); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_d = var_d;
        uint256 var_f = arg2;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_acb70815(var_f); // call
        return 0;
        require(0x20 > ret0.length);
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d));
        uint256 var_d = var_d + 0x20;
        require(((var_d + 0x20) - var_d) < 0x20);
        return var_d.length;
        require(bytes1(!success));
        require(!((!ret0.length) & (address(arg1).code.length) & (success)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(arg1).code.length) & (success)), CustomError_5274afe7());
        if (!((!ret0.length) & (address(arg1).code.length)) & (success)) {
        }
    }
    
    /// @custom:selector    0x686dc359
    /// @custom:signature   callTransfer(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function callTransfer(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender), CustomError_5274afe7());
        require(!(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender), CustomError_5274afe7());
        var_a = 0xa9059cbb00000000000000000000000000000000000000000000000000000000;
        address var_b = address(arg1);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((address(arg0).code.length) & (!ret0.length) & (success)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0x05971f9e
    /// @custom:signature   callApprove(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function callApprove(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender), CustomError_5274afe7());
        require(!(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        address var_b = address(arg1);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(var_b); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_b = address(arg1);
        var_c = 0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(var_b, var_c); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_b = address(arg1);
        var_c = arg2;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(var_b, var_c); // call
        require(!(success & (var_a == 0x01)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(arg0).code.length) & (success)), CustomError_5274afe7());
        require(bytes1(!success));
        require(!((!ret0.length) & (address(arg0).code.length) & (success)), CustomError_5274afe7());
        require(!((!ret0.length) & (address(arg0).code.length) & (success)), CustomError_8e4a23d6());
    }
}