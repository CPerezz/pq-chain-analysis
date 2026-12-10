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
    uint256 public constant OUTBOX = 1214410446787704497110507062246687293539523873880;
    uint256 public constant RECIPIENT = 86614033509448484149632664811672551362154184744;
    
    uint256 public executionNonce; // storage slot: 0x700aa069e3fd172e0a0d9177041dd544a5bc90331b80259fd0a981bf29bbda46
    bytes32 store_c; // storage slot: 0x700aa069e3fd172e0a0d9177041dd544a5bc90331b80259fd0a981bf29bbda47
    uint8 store_b; // storage slot: 0x700aa069e3fd172e0a0d9177041dd544a5bc90331b80259fd0a981bf29bbda47
    
    error CustomError_00000000();
    event Event_bed65e1f();
    
    /// @custom:selector    0x5f124ba4
    /// @custom:signature   Unresolved_5f124ba4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_5f124ba4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg4 + 0x1f);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(arg1 != msg.sender, CustomError_82b42900());
        require(arg1 == msg.sender, CustomError_82b42900());
        require(block.timestamp <= arg3, CustomError_203d82d8());
        require(executionNonce == arg2, CustomError_756688fe());
        uint256 var_g = 0xc0 + var_g;
        require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x04 + arg0] + 0x20 <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05));
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        uint256 var_g = 0x20 + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + (0x20 + var_g + 0x0100));
        uint256 var_g = 0xc0 + (0x20 + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + (0x20 + var_g + 0x0100)));
        if (var_ag <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            uint256 var_g = var_g + 0x20;
            require(memory[0x20]);
        } else {
            if (0x03 <= 0x03) {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        require(0x03 > 0x03, CustomError_d78bce0c());
                        revert CustomError_fce698f7();
                    }
                    revert CustomError_f645eedf();
                }
                require(0 == address(this), CustomError_82b42900());
                require(0x01 == block.chainid, CustomError_10dfc033());
                require(msg.data[0x04 + arg0 + 0xc0], CustomError_c945242d());
                require(0x0f2be857bb10a152d54a0568394e960cc333c028 != address(this), CustomError_c945242d());
                require(!store_b, CustomError_ed3ba6a6());
                store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
                if (executionNonce + 0x01) {
                    executionNonce += 0x01;
                    require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05));
                    require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
                }
            }
        }
    }
    
    /// @custom:selector    0x8b5092ae
    /// @custom:signature   Unresolved_8b5092ae(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_8b5092ae(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(true);
        uint256 var_g = 0xc0 + var_g;
        require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
        require(0x04 + arg0 + msg.data[0x04 + arg0] + 0x20 <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05));
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        uint256 var_g = 0x20 + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + (0x20 + var_g + 0x0100));
        uint256 var_g = 0xc0 + (0x20 + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + (0x20 + var_g + 0x0100)));
        uint256 var_g = 0x62 + (0xc0 + (0x20 + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05) + (0x20 + var_g + 0x0100))));
        return keccak256(memory[0x20 + var_g:0x20 + var_g + var_u]);
    }
    
    /// @custom:selector    0x936e058e
    /// @custom:signature   Unresolved_936e058e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_936e058e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        require(0x01 == block.chainid, CustomError_10dfc033());
        require(msg.data[0x04 + arg0 + 0xc0], CustomError_c945242d());
        require(0x0f2be857bb10a152d54a0568394e960cc333c028 != address(this), CustomError_c945242d());
        require(!store_b, CustomError_ed3ba6a6());
        store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
        if (executionNonce + 0x01) {
            executionNonce += 0x01;
            require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] << 0x05));
            require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            require(address(0xd4b80c3d7240325d18e645b49e6535a3bf95cc58).code.length);
            (bool success, bytes memory ret0) = address(0xd4b80c3d7240325d18e645b49e6535a3bf95cc58).Unresolved_08635a95(0x0120); // call
            require(success);
            if (address(this).balance <= msg.data[0x04 + arg0 + 0xc0] + address(this).balance) {
                require(address(this).balance == msg.data[0x04 + arg0 + 0xc0] + address(this).balance, CustomError_55e97b0d());
                payable(address(0x0f2be857bb10a152d54a0568394e960cc333c028)).transfer(msg.data[0x04 + arg0 + 0xc0]);
                require(success, CustomError_096dc0e1());
                store_c = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
                emit Event_bed65e1f(address(this), 0x0f2be857bb10a152d54a0568394e960cc333c028, msg.data[0x04 + arg0 + 0x20], msg.data[0x04 + arg0 + 0xc0], executionNonce);
            }
        }
    }
}