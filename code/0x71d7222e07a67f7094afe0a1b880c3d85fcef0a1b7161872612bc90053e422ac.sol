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
    uint256 public constant DAI = 611382286831621467233887798921843936019654057231;
    uint256 public constant RECIPIENT = 86614033509448484149632664811672551362154184744;
    uint256 public constant unresolved_0bef1288 = 426125537664986007601233148294597610204840611862;
    uint256 public constant unresolved_8e3caa3d = 917866300462187821258611695085556391321266519159;
    uint256 public constant USDC = 917551056842671309452305380979543736893630245704;
    
    uint256 public executionNonce; // storage slot: 0x16a0222c785f86c4dcb730c68f5d02385671eef254e2d32221e29fa52eb003f9
    bytes32 store_c; // storage slot: 0x16a0222c785f86c4dcb730c68f5d02385671eef254e2d32221e29fa52eb003fa
    uint8 store_b; // storage slot: 0x16a0222c785f86c4dcb730c68f5d02385671eef254e2d32221e29fa52eb003fa
    
    error CustomError_00000000();
    event Event_bed65e1f();
    
    /// @custom:selector    0xbc6ca7ec
    /// @custom:signature   Unresolved_bc6ca7ec(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_bc6ca7ec(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(true);
        uint256 var_g = 0xc0 + var_g;
        require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]);
        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]]);
        require(msg.data[0x40 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]]);
        uint256 var_h = msg.data[0x20 + (0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]):0x20 + (0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]) + msg.data[0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]]];
        uint256 var_g = 0x0140 + var_g;
        uint256 var_g = 0x62 + (0x0140 + var_g);
        return keccak256(memory[0x20 + var_g:0x20 + var_g + var_h]);
    }
    
    /// @custom:selector    0xcc9b51b3
    /// @custom:signature   Unresolved_cc9b51b3(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_cc9b51b3(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(arg0 <= 0xffffffffffffffff);
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg4 + 0x1f);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(msg.sender != arg1, CustomError_82b42900());
        require(msg.sender == arg1, CustomError_82b42900());
        require(block.timestamp <= arg3, CustomError_203d82d8());
        require(arg2 == executionNonce, CustomError_756688fe());
        uint256 var_g = 0xc0 + var_g;
        require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]);
        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]]);
        require(msg.data[0x40 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]]);
        uint256 var_h = msg.data[0x20 + (0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]):0x20 + (0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]) + msg.data[0x04 + arg0 + msg.data[0x40 + (0x04 + arg0)]]];
        uint256 var_g = 0x0140 + var_g;
        if (var_z <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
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
                if (0 == address(this)) {
                    revert CustomError_10dfc033();
                } else {
                    revert CustomError_82b42900();
                }
            }
        }
    }
    
    /// @custom:selector    0xdfe7ace4
    /// @custom:signature   Unresolved_dfe7ace4(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_dfe7ace4(uint256 arg0, uint256 arg1, uint256 arg2) public {
        require(arg0 <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        require(0x01 == block.chainid, CustomError_10dfc033());
        require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]);
        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x20]]);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]], CustomError_ed3c247c());
        require(msg.data[0x04 + arg0 + 0x60] == msg.data[0x04 + arg0 + msg.data[0x04 + arg0]], CustomError_ed3c247c());
        require(!store_b, CustomError_ed3ba6a6());
        store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
        if (executionNonce + 0x01) {
            executionNonce += 0x01;
            (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            require(msg.data[0x04 + arg0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0]]);
            require(address(0xa0c68c638235ee32657e8f720a23cec1bfc77c77).code.length);
            (bool success, bytes memory ret0) = address(0xa0c68c638235ee32657e8f720a23cec1bfc77c77).Unresolved_3805550f(0x20); // call
            require(success);
            (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            if (var_k - var_k <= var_k) {
                (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_c + ret0.length - var_c >= 0x20);
                if (var_k - var_k <= var_k) {
                    require(var_k - var_k >= msg.data[0x60 + (0x04 + arg0)], CustomError_864dd2f8());
                    (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(0x0f2be857bb10a152d54a0568394e960cc333c028); // staticcall
                    require(success);
                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + ret0.length - var_c >= 0x20);
                    (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_a9059cbb(0x0f2be857bb10a152d54a0568394e960cc333c028); // call
                    require(success);
                    require(!ret0.length, CustomError_5274afe7());
                    require(address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length, CustomError_5274afe7());
                    (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(0x0f2be857bb10a152d54a0568394e960cc333c028); // staticcall
                    require(success);
                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + ret0.length - var_c >= 0x20);
                    if (var_k - var_k <= var_k) {
                        store_c = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
                        emit Event_bed65e1f(address(this), 0x0f2be857bb10a152d54a0568394e960cc333c028, var_k - var_k, var_k - var_k, executionNonce);
                        revert CustomError_ee50a4d5();
                    }
                }
            }
        }
    }
}