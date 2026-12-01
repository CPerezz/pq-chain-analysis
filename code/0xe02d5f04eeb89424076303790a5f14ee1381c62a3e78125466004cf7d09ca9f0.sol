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
    bytes32 store_a; // storage slot: 0x03
    bytes32 store_e; // storage slot: 0x04
    
    mapping(address => uint8) storage_map_b; // storage slot: 0x00
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x01
    mapping(uint256 => mapping(address => uint8)) storage_map_d; // storage slot: 0x02
    
    event Erc20Transfer(address, address, uint256);
    event EthTransfer(address, uint256);
    
    /// @custom:selector    0xdc8452cd
    /// @custom:signature   required() public view returns (uint256)
    function required() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x0e537b8a
    /// @custom:signature   Unresolved_0e537b8a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0e537b8a(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg5]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + 0x20 * msg.data[0x04 + arg5]];
        require(storage_map_b[msg.sender].field_0);
        if (arg0 != address(this)) {
            require(arg2 > 0);
            require(!storage_map_c[arg2].field_0);
            storage_map_c[arg2] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg2];
            if (0 >= var_p) {
                require(0 >= store_a);
                payable(address(arg0)).transfer(arg1);
                require(success);
                emit EthTransfer(arg0, arg1);
            } else {
                if (0 < var_p && (0 < var_p && 0 < var_p)) {
                    uint256 var_a = 0x20 + var_a;
                    address var_v = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_p]), uint8(var_c), var_c, var_c);
                    require(memory[0x20]);
                    require(storage_map_b[address(var_v)].field_0);
                    require(!storage_map_d[arg2][address(var_v)].field_0);
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x3411c81c
    /// @custom:signature   Unresolved_3411c81c(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3411c81c(uint256 arg0, address arg1) public view returns (bool) {
        return storage_map_d[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x54fd4d50
    /// @custom:signature   Unresolved_54fd4d50() public view returns (uint256)
    function Unresolved_54fd4d50() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x736c0d5b
    /// @custom:signature   Unresolved_736c0d5b(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_736c0d5b(address arg0) public view returns (bool) {
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0xed266490
    /// @custom:signature   Unresolved_ed266490(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_ed266490(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg6 <= 0x0100000000);
        require(0x04 + arg6 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg6] > 0x0100000000 | 0x20 + (0x04 + arg6) + msg.data[0x04 + arg6] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg6]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg6):0x20 + (0x04 + arg6) + 0x20 * msg.data[0x04 + arg6]];
        require(storage_map_b[msg.sender].field_0);
        if (arg0 != address(this)) {
            require(arg3 > 0);
            require(!storage_map_c[arg3].field_0);
            storage_map_c[arg3] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_c[arg3];
            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))))));
            if (0 >= var_q) {
                require(0 >= store_a);
                require(arg1.code.length);
                (bool success, bytes memory ret0) = address(arg1).Unresolved_00000000{ value: 0 }(var_x); // call
                require(success);
                if (ret0.length != 0) {
                    require(ret0.length == 0x20);
                    require(arg3);
                }
                emit Erc20Transfer(arg0, arg1, arg2);
            } else {
                if (0 < var_q && (0 < var_q && 0 < var_q)) {
                    uint256 var_a = 0x20 + var_a;
                    address var_ad = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_q]), uint8(var_c), var_c, var_c);
                    require(memory[0x20]);
                    require(storage_map_b[address(var_ad)].field_0);
                    require(!storage_map_d[arg3][address(var_ad)].field_0);
                }
            }
            revert();
        }
    }
}