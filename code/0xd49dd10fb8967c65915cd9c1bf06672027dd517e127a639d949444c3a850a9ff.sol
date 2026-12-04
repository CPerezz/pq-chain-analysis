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
    uint256 public constant CALL_TYPEHASH = 41865831605811605484065649637897719420548801697199093971860379866989859266099;
    uint256 public constant PROPOSER_MULTICALL = 895156027917620341872145164378420018032426070676;
    bytes public constant unresolved_c6e88d25 = 0xBytes([67, 117, 115, 116, 111, 109, 46, 83, 112, 105, 114, 101, 46, 84, 114, 117, 115, 116, 108, 101, 115, 115, 80, 114, 111, 112, 111, 115, 101, 114, 46, 49, 46, 49, 46, 57]);
    
    address public unresolved_8da5cb5b; // storage slot: 0xe7fa1ffab665877187cd0ec61ba8d0cbe922dc1456ae66dffa52b17b778ce502
    bytes32 store_d; // storage slot: 0xe7fa1ffab665877187cd0ec61ba8d0cbe922dc1456ae66dffa52b17b778ce502
    address store_c; // storage slot: 0xe7fa1ffab665877187cd0ec61ba8d0cbe922dc1456ae66dffa52b17b778ce503
    bytes32 store_b; // storage slot: 0xe7fa1ffab665877187cd0ec61ba8d0cbe922dc1456ae66dffa52b17b778ce503
    
    error CustomError_00000000();
    event Event_00000000();
    
    /// @custom:selector    0xfd8b2370
    /// @custom:signature   setTargetAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setTargetAddress(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
    }
    
    /// @custom:selector    0xeca25f42
    /// @custom:signature   TARGET_ADDRESS() public view returns (address)
    function TARGET_ADDRESS() public view returns (address) {
        return store_c;
    }
    
    /// @custom:selector    0x20a35daa
    /// @custom:signature   Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_20a35daa(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg1] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg1] + (0x04 + arg1)));
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            if (var_e <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    return 0;
                }
            }
        }
    }
    
    /// @custom:selector    0x3055f0ac
    /// @custom:signature   Unresolved_3055f0ac(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3055f0ac(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(msg.data.length >= 0x20 + (msg.data[0x04 + arg0] + (0x04 + arg0)));
            uint256 var_a = 0x60 + (0x20 + var_a);
            if (0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7 != address(this)) {
                if (0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7 != address(this)) {
                    uint256 var_a = 0xc0 + var_a;
                }
            } else {
                if (block.chainid != 0x01) {
                    uint256 var_a = 0xc0 + var_a;
                }
            }
            return keccak256(memory[var_a:var_a + 0x42]);
        }
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   Unresolved_8129fc1c() public
    function Unresolved_8129fc1c() public {
        require(msg.sender == 0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8, CustomError_82b42900());
        store_d = 0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
        store_b = 0xf01fec0be98d9ecbb65e631ef4de7dad121f962f | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        uint256 var_a = var_a + 0x60;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_n + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_j, var_n, var_n);
    }
    
    /// @custom:selector    0x9e281a98
    /// @custom:signature   Unresolved_9e281a98(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9e281a98(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb{ value: 0 }(unresolved_8da5cb5b); // call
        require(success);
        if (!ret0.length) {
            require(arg0.code.length, CustomError_5274afe7());
        } else {
            require(0x01 == var_i, CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0xab98c5f8
    /// @custom:signature   Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ab98c5f8(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        emit Event_00000000(arg2); // anonymous event
        require(0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 == msg.sender, CustomError_82b42900());
        require(0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 == msg.sender, CustomError_82b42900());
        uint256 var_b = 0x20 + (var_b + 0x20 * ((msg.data[0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]] + 0x1f) / 0x20));
        uint256 var_d = msg.data[0x20 + (0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]):0x20 + (0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]) + msg.data[0x20 + (0x04 + arg1) + msg.data[0x20 + (0x04 + arg1) + 0x20]]];
        uint256 var_b = 0x60 + (0x20 + var_b);
        if (0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7 == address(this)) {
            uint256 var_b = 0xc0 + var_b;
            if (var_u <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_b = var_b + 0x20;
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    require(0x03 == 0, CustomError_37e8456b());
                    require(0 == address(this), CustomError_37e8456b());
                    payable(address(store_c)).transfer(0);
                    require(success, CustomError_93cfa3ee());
                    emit Event_00000000(); // anonymous event
                    return true;
                }
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
    }
    
    /// @custom:selector    0x91657544
    /// @custom:signature   withdrawGas(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawGas(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_82b42900());
        payable(address(unresolved_8da5cb5b)).transfer(arg0);
        require(success, "withdrawGas failed.");
    }
}