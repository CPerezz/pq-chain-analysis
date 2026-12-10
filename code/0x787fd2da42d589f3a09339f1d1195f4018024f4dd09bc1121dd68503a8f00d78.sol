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
    bytes32 store_d; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    uint8 store_f; // storage slot: 0x05
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x01
    mapping(address => mapping(uint256 => bytes32)) storage_map_a; // storage slot: 0x06
    
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x635811e1
    /// @custom:signature   hashForClaim(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function hashForClaim(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure returns (uint256) {
        uint256 var_g = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_g)))));
        return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
    }
    
    /// @custom:selector    0x1647795e
    /// @custom:signature   nonceUsed(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function nonceUsed(address arg0, uint256 arg1) public view returns (bool) {
        return storage_map_a[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(msg.sender != 0, "ERC20: approve from the zero address");
        require(arg0 != 0, "ERC20: approve to the zero address");
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable {
        require(arg0 != 0, "ERC20: transfer from the zero address");
        require(arg1 != 0, "ERC20: transfer to the zero address");
        uint256 var_a = 0x60 + var_a;
        require(arg2 <= unresolved_70a08231[arg0], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        unresolved_70a08231[arg0] -= arg2;
        revert("SafeMath: addition overflow");
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_f;
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(unresolved_dd62ed3e[msg.sender][arg0] + arg1 >= unresolved_dd62ed3e[msg.sender][arg0], "SafeMath: addition overflow");
        require(msg.sender != 0, "ERC20: approve from the zero address");
        require(arg0 != 0, "ERC20: approve to the zero address");
        unresolved_dd62ed3e[msg.sender][arg0] += arg1;
        emit Event_8c5be1e5(msg.sender, arg0, unresolved_dd62ed3e[msg.sender][arg0] + arg1);
        return true;
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        uint256 var_a = 0x60 + var_a;
        require(arg1 <= unresolved_dd62ed3e[msg.sender][arg0], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        require(msg.sender != 0, "ERC20: approve from the zero address");
        require(arg0 != 0, "ERC20: approve to the zero address");
        unresolved_dd62ed3e[msg.sender][arg0] -= arg1;
        emit Event_8c5be1e5(msg.sender, arg0, unresolved_dd62ed3e[msg.sender][arg0] - arg1);
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (bool) {
        require(msg.sender != 0, "ERC20: transfer from the zero address");
        require(arg0 != 0, "ERC20: transfer to the zero address");
        uint256 var_a = 0x60 + var_a;
        require(arg1 <= unresolved_70a08231[msg.sender], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        unresolved_70a08231[msg.sender] -= arg1;
        require(unresolved_70a08231[arg0] + arg1 >= unresolved_70a08231[arg0], "SafeMath: addition overflow");
        unresolved_70a08231[arg0] += arg1;
        emit Transfer(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0xf9ed9f03
    /// @custom:signature   Unresolved_f9ed9f03(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f9ed9f03(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= block.number, "Ternoa: too early");
        require(!storage_map_a[arg1][arg5].field_0, "Ternoa: nonce already used");
        uint256 var_i = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_i)))));
        require(var_l == 0x41, "ECDSA: invalid signature length");
        require(var_q <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "ECDSA: invalid signature 's' value");
        require(uint8(var_r) == 0x1b, "ECDSA: invalid signature 'v' value");
        uint256 var_i = 0x20 + var_i;
        address var_x = ecrecover(keccak256(memory[0x20 + var_i:0x20 + var_i + var_l]), uint8(var_r), var_v, var_q);
        require(memory[0x20]);
        require(address(var_x) != 0, "ECDSA: invalid signature");
        require(address(var_x) == arg1, "Ternoa: bad proof");
        storage_map_a[arg1][arg5] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg1][arg5];
        require(arg1 != 0, "ERC20: transfer from the zero address");
        require(arg2 != 0, "ERC20: transfer to the zero address");
        uint256 var_i = 0x60 + var_i;
        require(arg3 <= unresolved_70a08231[arg1], "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        unresolved_70a08231[arg1] -= arg3;
        require(unresolved_70a08231[arg2] + arg3 >= unresolved_70a08231[arg2], "SafeMath: addition overflow");
        unresolved_70a08231[arg2] += arg3;
        emit Transfer(arg1, arg2, arg3);
    }
}