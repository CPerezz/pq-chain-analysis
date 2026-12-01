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
    uint256 public constant BENEFICIARY = 1186876850231835001954992216581316381209041759368;
    uint256 public constant INBOX_DOMAIN_SEPARATOR = 55132531687420230094068964205681951515593358398906359142173387081596083225776;
    uint256 public constant OPERATOR = 922281423717616608786998442983229237534743045451;
    uint256 public constant SETTLEMENT = 822291337650735814848589760912749869912345848641;
    uint256 public constant SETTLEMENT_DOMAIN_SEPARATOR = 87057803784670656687742095656538913416980422307986353626885464867152244672835;
    
    error Unauthorized(address);
    
    /// @custom:selector    0x05971f9e
    /// @custom:signature   callApprove(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function callApprove(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender, CustomError_8e4a23d6());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(arg1); // call
        if (success & 0x095ea7b300000000000000000000000000000000000000000000000000000000 == 0x01 && !success) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(arg1, 0); // call
            if (!(success & 0x095ea7b300000000000000000000000000000000000000000000000000000000 == 0x01)) {
                require(!success & 0x01, CustomError_5274afe7());
            } else {
                require(success, CustomError_5274afe7());
                (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(arg1, arg2); // call
                if (!(success & 0x095ea7b300000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!(!success & 0x01));
                    require(!ret0.length & arg0.code.length & success, CustomError_5274afe7());
                } else {
                    require(success, CustomError_5274afe7());
                }
            }
        }
    }
    
    /// @custom:selector    0x686dc359
    /// @custom:signature   callTransfer(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function callTransfer(address arg0, address arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender, CustomError_8e4a23d6());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg1); // call
        if (!(success & 0xa9059cbb00000000000000000000000000000000000000000000000000000000 == 0x01)) {
            require(!(!success & 0x01));
            require(arg0.code.length & !ret0.length & success, CustomError_5274afe7());
        } else {
            require(success, CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0x08f6403e
    /// @custom:signature   callVaultRepay(address arg0, address arg1, uint256 arg2, address arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function callVaultRepay(address arg0, address arg1, uint256 arg2, address arg3) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg3 - arg3));
        require(0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b == msg.sender, CustomError_8e4a23d6());
        (bool success, bytes memory ret0) = address(arg1).Unresolved_095ea7b3(arg0); // call
        if (success & 0x095ea7b300000000000000000000000000000000000000000000000000000000 == 0x01) {
            (bool success, bytes memory ret0) = address(arg1).Unresolved_095ea7b3(arg0, 0); // call
            if (!(success & 0x095ea7b300000000000000000000000000000000000000000000000000000000 == 0x01)) {
                require(!success & 0x01, CustomError_5274afe7());
            } else {
                require(success, CustomError_5274afe7());
                (bool success, bytes memory ret0) = address(arg1).Unresolved_095ea7b3(arg0, arg2); // call
                if (!(success & 0x095ea7b300000000000000000000000000000000000000000000000000000000 == 0x01)) {
                    require(!success & 0x01, CustomError_5274afe7());
                } else {
                    var_d = var_d;
                    require(success, CustomError_5274afe7());
                    (bool success, bytes memory ret0) = address(arg1).Unresolved_acb70815(arg2); // call
                    require(success);
                    if (success) {
                        if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                            uint256 var_d = var_d + 0x20;
                            require(var_d + 0x20 - var_d >= 0x20);
                            return var_i;
                        }
                    } else {
                        return 0;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] >= 0x01c1, CustomError_263410bc());
        require(0x41 <= msg.data[0x04 + arg1]);
        require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
        if (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + msg.data[0x04 + arg1] + 0x1f) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + msg.data[0x04 + arg1] + 0x1f) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            require(0x41 + (0x04 + arg1 + 0x20) + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + msg.data[0x04 + arg1]) > msg.data.length);
        }
    }
    
    /// @custom:selector    0xec6cb13f
    /// @custom:signature   Unresolved_ec6cb13f(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ec6cb13f(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(!(arg1 - arg1));
        require(msg.sender == 0xcfe5660d6c55906ec8c488a466bd4f77f77eec88, CustomError_8e4a23d6());
        require(address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).code.length);
        uint256 var_e = msg.data[0x04 + arg0];
        (bool success, bytes memory ret0) = address(0x9008d19f58aabd9ed0d60971565aa8510560ab41).Unresolved_ec6cb13f(0x40); // call
        require(success);
        if (success && !(var_f > 0xffffffffffffffff | var_f < var_f)) {
            var_f = var_f;
            require(var_f - var_f >= 0);
        }
    }
}