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
    uint256 public constant userAddress = 488110485411280786969100523624594053404242084551;
    
    uint256 store_a; // storage slot: 0x00
    
    event Execution(uint256);
    event ExecutionFailure(uint256);
    
    /// @custom:selector    0x136d5419
    /// @custom:signature   Unresolved_136d5419() public view returns (uint256)
    function Unresolved_136d5419() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x1eb40824
    /// @custom:signature   Unresolved_1eb40824() public view returns (uint256)
    function Unresolved_1eb40824() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0x6de725a3
    /// @custom:signature   Unresolved_6de725a3(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6de725a3(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] > 0x04 + (msg.data.length - 0x04)));
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_c = msg.data[0x20 + (0x04 + arg3):0x20 + (0x04 + arg3) + msg.data[0x04 + arg3]];
        uint256 var_a = var_a + 0x40;
        if (0 >= var_o) {
            if (uint8(var_q) >= 0x1b) {
                uint256 var_a = 0x20 + var_a;
                address var_y = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_n]), uint8(var_q), var_v, var_x);
                require(memory[0x20]);
                if (address(var_y) != 0x557fa19371f9786704e9767f25839047da1602c7) {
                    return false;
                } else {
                    payable(address(arg1)).transfer(arg2);
                    if (!success) {
                        emit ExecutionFailure(store_a - 0x01);
                    } else {
                        store_a += 0x01;
                        emit Execution(store_a - 0x01);
                    }
                    return true;
                }
            } else {
                uint256 var_a = 0x20 + var_a;
                revert();
            }
        }
    }
    
    /// @custom:selector    0x89d21eab
    /// @custom:signature   Unresolved_89d21eab() public view returns (uint256)
    function Unresolved_89d21eab() public view returns (uint256) {
        uint256 var_a = var_a + 0x40;
        if (0 >= var_m) {
            if (!(0x1f & var_m)) {
                uint256 var_a = var_m + (0x20 + (0x20 + (0x20 + (0x20 + var_a))));
            } else {
                uint256 var_a = 0x20 + (var_m + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - (0x1f & var_m));
            }
            return keccak256(memory[0x20 + var_a:0x20 + var_a + var_l]);
        }
    }
}