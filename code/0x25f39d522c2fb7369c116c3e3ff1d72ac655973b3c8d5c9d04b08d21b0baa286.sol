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
    bytes public constant unresolved_0d8e6e2c = 0xBytes([49, 46, 48, 46, 49]);
    
    uint16 public getBucketLength; // storage slot: 0x00
    uint256[] store_c; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x01
    address[] public unresolved_aa5df9e2; // storage slot: 0x03
    uint16 store_f; // storage slot: 0x03
    bytes32 store_d; // storage slot: 0x04
    
    
    /// @custom:selector    0x163947e5
    /// @custom:signature   Unresolved_163947e5(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_163947e5(uint16 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, address arg8, uint256 arg9) public {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg7 <= 0x0100000000);
        require(0x04 + arg7 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg7] > 0x0100000000 | 0x20 + (0x04 + arg7) + msg.data[0x04 + arg7] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg7]) / 0x20 * 0x20);
        uint256 var_c = msg.data[0x20 + (0x04 + arg7):0x20 + (0x04 + arg7) + msg.data[0x04 + arg7]];
        require(var_h == store_b, "bad_r_len");
        require(!arg8, "bad_executor");
        require(block.timestamp < arg1, "time_expired");
        require(arg0 < store_c, "bucket_out_of_range");
        if (arg0 < store_c) {
            uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a))))))));
            if (0 >= store_b) {
                if (arg0 < store_c && arg0 < store_c) {
                    store_c[arg0] += 0x01;
                    payable(address(arg5)).transfer(arg6);
                    require(success, "call_failed");
                }
            } else {
                if (0 < var_h && (0 < var_h && 0 < var_h)) {
                    uint256 var_a = 0x20 + var_a;
                    address var_ad = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_h]), uint8(var_c), var_c, var_c);
                    require(!memory[0x20], "bad_sig");
                }
            }
        }
        revert("bad_len_r/s/v");
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0xc3142f4a
    /// @custom:signature   Unresolved_c3142f4a(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c3142f4a(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_c) {
            return store_c[arg0];
        }
    }
    
    /// @custom:selector    0xca7541ee
    /// @custom:signature   Unresolved_ca7541ee() public view returns (uint16)
    function Unresolved_ca7541ee() public view returns (uint16) {
        return store_f;
    }
}