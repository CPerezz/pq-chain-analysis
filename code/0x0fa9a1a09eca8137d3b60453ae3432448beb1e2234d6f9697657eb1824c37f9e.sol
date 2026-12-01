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
    address[] public unresolved_2079fb9a; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x01
    uint8 store_c; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x02
    
    event Event_0909e8f7();
    event Event_f85acdfc();
    
    /// @custom:selector    0x20f5d560
    /// @custom:signature   Unresolved_20f5d560() public returns (address)
    function Unresolved_20f5d560() public returns (address) {
        if (0 >= unresolved_2079fb9a) {
            uint256 var_d = var_d;
            revert("signer permission only");
        } else {
            if (0 < unresolved_2079fb9a) {
                assembly { addr := create(0, var_f, 0x0693 + var_f - var_f) }
                require(240);
                emit Event_f85acdfc(address(240));
                return address(240);
            }
        }
    }
    
    /// @custom:selector    0x51214dc1
    /// @custom:signature   Unresolved_51214dc1() public view returns (uint256)
    function Unresolved_51214dc1() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        if (0 >= unresolved_2079fb9a) {
            return false;
        } else {
            if (0 < unresolved_2079fb9a) {
                return true;
            }
        }
    }
    
    /// @custom:selector    0x812dfcaa
    /// @custom:signature   Unresolved_812dfcaa(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_812dfcaa(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public {
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg4]) / 0x20 * 0x20);
        if (0 >= unresolved_2079fb9a) {
            uint256 var_g = var_g;
            revert("signer permission only");
        } else {
            if (0 < unresolved_2079fb9a) {
                require(0x41 == var_o, "singnature invalid length");
                require(var_p <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "signature malleability problem");
                require(0x1b == uint8(var_q), "signature(v) invalid length");
                uint256 var_a = var_a + 0x20;
                require(memory[0x20]);
                require(0 < unresolved_2079fb9a, "Not owner on safemode");
                require(0 >= unresolved_2079fb9a, "It's time over to be sent");
                uint256 var_g = var_g;
                revert("signer permission only");
            }
        }
    }
    
    /// @custom:selector    0x894737ef
    /// @custom:signature   Unresolved_894737ef(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_894737ef(address arg0, address arg1) public {
        if (0 >= unresolved_2079fb9a) {
            uint256 var_d = var_d;
            revert("signer permission only");
        } else {
            if (0 < unresolved_2079fb9a) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_9b08e8fc{ value: 0 }(arg1); // call
                require(success);
            }
        }
    }
    
    /// @custom:selector    0xa071bdf4
    /// @custom:signature   Unresolved_a071bdf4(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a071bdf4(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg4]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg4):0x20 + (0x04 + arg4) + msg.data[0x04 + arg4]];
        if (0 >= unresolved_2079fb9a) {
            uint256 var_h = var_h;
            revert("signer permission only");
        } else {
            if (0 < unresolved_2079fb9a) {
                require(0x41 == var_q, "singnature invalid length");
                require(var_s <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "signature malleability problem");
                require(0x1b == uint8(var_t), "signature(v) invalid length");
                uint256 var_a = var_a + 0x20;
                require(memory[0x20]);
                require(0 < unresolved_2079fb9a, "Not owner on safemode");
                require(0 >= unresolved_2079fb9a, "It's time over to be sent");
                uint256 var_h = var_h;
                revert("signer permission only");
            }
        }
    }
    
    /// @custom:selector    0xabe3219c
    /// @custom:signature   Unresolved_abe3219c() public view returns (bool)
    function Unresolved_abe3219c() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0xca3b21e3
    /// @custom:signature   Unresolved_ca3b21e3(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ca3b21e3(address arg0, address arg1) public {
        if (0 >= unresolved_2079fb9a) {
            uint256 var_d = var_d;
            revert("signer permission only");
        } else {
            if (0 < unresolved_2079fb9a) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_3ef13367{ value: 0 }(arg1); // call
                require(success);
            }
        }
    }
    
    /// @custom:selector    0xcfb2d043
    /// @custom:signature   Unresolved_cfb2d043(address arg0, address arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_cfb2d043(address arg0, address arg1) public {
        if (0 >= unresolved_2079fb9a) {
            uint256 var_d = var_d;
            revert("signer permission only");
        } else {
            if (0 < unresolved_2079fb9a) {
                require(arg0.code.length);
                (bool success, bytes memory ret0) = address(arg0).Unresolved_0600b432{ value: 0 }(arg1); // call
                require(success);
            }
        }
    }
    
    /// @custom:selector    0xfc0f392d
    /// @custom:signature   Unresolved_fc0f392d() public
    function Unresolved_fc0f392d() public {
        if (0 >= unresolved_2079fb9a) {
            uint256 var_d = var_d;
            revert("signer permission only");
        } else {
            if (0 < unresolved_2079fb9a) {
                store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
                emit Event_0909e8f7(msg.sender);
            }
        }
    }
}