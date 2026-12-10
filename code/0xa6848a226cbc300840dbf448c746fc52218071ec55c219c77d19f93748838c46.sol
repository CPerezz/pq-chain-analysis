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
    uint256 public constant SPONSORED_TRANSFER_TYPEHASH = 105663558261050312495924906680032701041035429460844965396241201119223363599280;
    bytes public constant unresolved_3644e515 = 7c1e23db3eaac793de3236023e2137040336a9fdbe9cbf137328fcfe94fd9ce5;
    uint256 public constant unresolved_570ca735 = 750686752792646410268028802948806867842832824998;
    
    bytes32 store_b; // storage slot: 0x28868df9287475c0b05517ac7addcd8b24162b66ca445e8541d4f109ec8e2b00
    uint256 store_a; // storage slot: 0x28868df9287475c0b05517ac7addcd8b24162b66ca445e8541d4f109ec8e2b01
    
    error CustomError_00000000();
    
    /// @custom:selector    0x865b1a22
    /// @custom:signature   Unresolved_865b1a22(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_865b1a22(address arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0100);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg3 - arg3));
        require(arg7 <= 0xffffffffffffffff);
        require(arg7 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg7] <= 0xffffffffffffffff);
        require(arg7 + msg.data[0x04 + arg7] + 0x24 <= msg.data.length);
        require(!(msg.sender - 0x837df54cdcb99df1518c5bf6f632e0d97c4c7aa6), CustomError_7c214f04());
        require(store_a != 0x02, CustomError_37ed32e8());
        store_a = 0x02;
        require(arg1, CustomError_d92e233d());
        require(arg2, CustomError_1f2a2005());
        require(block.timestamp <= arg6, CustomError_1ab7da6b());
        require(!(arg5 - store_b), CustomError_06427aeb());
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_b;
    }
}