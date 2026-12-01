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
    uint256 public constant PM = 22154441650658625721468672576359056;
    uint256 public constant unresolved_097552c4 = 21437982327067174734317511215040331435009593236521967928426614800952045082154;
    uint256 public constant unresolved_117803e3 = 434051892307474497932558724811156799770156030165;
    uint256 public constant unresolved_52a9674b = 22838017284602873906248090351184527408883374803595691355881656552512878423932;
    uint256 public constant unresolved_9b45843c = 26438537492722037545323443421286931550416730112596994693267941834074482889615;
    uint256 public constant unresolved_ad5c4648 = 1097077688018008265106216665536940668749033598146;
    uint256 public constant unresolved_d737d0c7 = 434051892307474497932558724811156799770156030165;
    
    bytes32 store_c; // storage slot: 0x01
    uint8 store_b; // storage slot: 0x01
    
    mapping(uint256 => uint8) storage_map_a; // storage slot: 0x00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x94d0d3a6
    /// @custom:signature   nonceUsed(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function nonceUsed(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x3593564c
    /// @custom:signature   Unresolved_3593564c(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_3593564c(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg1 + (msg.data[0x04 + arg1] << 0x05) + 0x24 <= msg.data.length);
        require(block.timestamp <= arg2, CustomError_203d82d8());
        require(!store_b, CustomError_0f2e5b6c());
        store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
        if (0 >= msg.data[0x04 + arg0]) {
            store_c = store_c & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            require(msg.value >= 0, CustomError_537a924c());
            if (address(this).balance) {
                payable(address(msg.sender)).transfer(address(this).balance);
                if (!ret0.length) {
                    require(success, CustomError_537a924c());
                }
            }
        } else {
            require(!((msg.data[0x04 + arg0 + 0x20] >> 0xf8) - 0x10), CustomError_ea9a9369());
            if (0 < msg.data[0x04 + arg1]) {
                require(msg.data[arg1 + 0x24] < msg.data.length - (arg1 + 0x24) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[arg1 + 0x24 + msg.data[arg1 + 0x24]] <= 0xffffffffffffffff);
                require(0x20 + (arg1 + 0x24 + msg.data[arg1 + 0x24]) <= msg.data.length - msg.data[arg1 + 0x24 + msg.data[arg1 + 0x24]]);
                require(0x20 + (arg1 + 0x24 + msg.data[arg1 + 0x24]) + msg.data[arg1 + 0x24 + msg.data[arg1 + 0x24]] - (0x20 + (arg1 + 0x24 + msg.data[arg1 + 0x24])) >= 0x0140);
                require(0xa0 <= 0x20 + (arg1 + 0x24 + msg.data[arg1 + 0x24]) + msg.data[arg1 + 0x24 + msg.data[arg1 + 0x24]] - (0x20 + (arg1 + 0x24 + msg.data[arg1 + 0x24])));
                if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                    require(msg.data[0x20 + (arg1 + 0x24 + msg.data[arg1 + 0x24])] - address(msg.data[0x20 + (arg1 + 0x24 + msg.data[arg1 + 0x24])]));
                }
            }
        }
    }
    
    /// @custom:selector    0x60b9af76
    /// @custom:signature   Unresolved_60b9af76(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_60b9af76(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01c0);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(block.timestamp <= msg.data[arg0 + 0x01a4], CustomError_203d82d8());
        require(!(msg.data[arg0 + 0x0124] - address(msg.data[arg0 + 0x0124])));
        require(!(msg.sender - address(msg.data[arg0 + 0x0124])), CustomError_05312688());
        require(!storage_map_a[msg.data[arg0 + 0x0184]].field_0, CustomError_1f6d5aef());
        require(msg.data[0x04 + arg0] - address(msg.data[0x04 + arg0]));
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0, bool arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0, bool arg1, uint256 arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[arg0 + 0x04] <= 0xffffffffffffffff);
        require(!(msg.sender - 0x04444c5dc75cb358380d2e3de08a90), CustomError_d8219e05());
        require(arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04] - (arg0 + 0x04 + 0x20) >= 0x40);
        require(!(msg.data[arg0 + 0x04 + 0x20] - uint8(msg.data[arg0 + 0x04 + 0x20])));
        require(msg.data[arg0 + 0x04 + 0x20 + 0x20] <= 0xffffffffffffffff);
        require(arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20] + 0x1f < arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04]);
        if (msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20]];
            require(arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20] + 0x20 + msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20]] <= arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04]);
            uint256 var_e = msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20] + 0x20:arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0x20] + 0x20 + var_d];
            if (uint8(msg.data[arg0 + 0x04 + 0x20]) == 0x03) {
                require(var_c + var_g - var_c >= 0x60);
                require(!(var_e - address(var_e)));
                require(!(var_h - address(var_h)));
                require(address(0x04444c5dc75cb358380d2e3de08a90).code.length);
                (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_f5298aca(address(this)); // call
                require(success);
                require(address(0x04444c5dc75cb358380d2e3de08a90).code.length);
                (bool success, bytes memory ret0) = address(0x04444c5dc75cb358380d2e3de08a90).Unresolved_0b0d9c09(address(var_e)); // call
                require(success);
            } else {
                if (0x01 == uint8(msg.data[arg0 + 0x04 + 0x20])) {
                    require(var_c + var_g - var_c >= 0x0180);
                    require(var_c + var_g + 0x20 - (var_c + 0x20) >= 0xa0);
                    if (!(var_c + 0xa0 > 0xffffffffffffffff | var_c + 0xa0 < var_c)) {
                        uint256 var_c = var_c + 0xa0;
                        require(var_e - address(var_e));
                    }
                } else {
                    require(var_c + var_g - var_c < 0x0120);
                }
            }
        }
    }
    
    /// @custom:selector    0xadce8a24
    /// @custom:signature   Unresolved_adce8a24(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_adce8a24(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xc0);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(block.timestamp <= arg4, CustomError_203d82d8());
        require(!storage_map_a[arg3].field_0, CustomError_1f6d5aef());
    }
}