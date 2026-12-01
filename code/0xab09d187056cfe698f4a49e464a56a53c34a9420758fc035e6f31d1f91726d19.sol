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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x00
    uint256 public feep; // storage slot: 0x01
    
    mapping(uint64 => bytes32) storage_map_a; // storage slot: 0x02
    
    event BidCanceled(uint64);
    event BidClaimed(uint64);
    event Bidded(uint64);
    event Event_8be0079c();
    
    /// @custom:selector    0x51ae257c
    /// @custom:signature   cancelBid(uint64 arg0, bytes32 arg1, bytes32 arg2, uint8 arg3) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function cancelBid(uint64 arg0, bytes32 arg1, bytes32 arg2, uint8 arg3) public payable {
        require(true);
        require(arg3 == uint8(arg3));
        if (storage_map_a[arg0].field_0 <= 0x03) {
            require(storage_map_a[arg0].field_0 == 0x01, "bid-is-not-reserved");
            uint256 var_h = 0x5d + var_h + 0x20;
            require(memory[0x20]);
            require(0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b == address(var_p), "bad-signature");
            storage_map_a[arg0] = 0x02 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
            emit BidCanceled(arg0);
            payable(address(msg.sender)).transfer(storage_map_a[arg0].field_1);
            require(success, "bad-contract-balance");
        }
    }
    
    /// @custom:selector    0xf1706a92
    /// @custom:signature   claimBid(uint64 arg0, bytes32 arg1, bytes32 arg2, uint8 arg3) public payable
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function claimBid(uint64 arg0, bytes32 arg1, bytes32 arg2, uint8 arg3) public payable {
        require(true);
        require(arg3 == uint8(arg3));
        if (storage_map_a[arg0].field_0 <= 0x03) {
            require(storage_map_a[arg0].field_0 == 0x01, "bid-is-not-reserved");
            uint256 var_h = 0x5d + var_h + 0x20;
            require(memory[0x20]);
            require(0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b == address(var_p), "bad-signature");
            storage_map_a[arg0] = 0x03 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
            emit BidClaimed(arg0);
            if (!(0 - storage_map_a[arg0].field_1 / 0x64) && storage_map_a[arg0].field_1 >= 0) {
                payable(address(msg.sender)).transfer(storage_map_a[arg0].field_1);
                require(success, "bad-contract-balance");
                payable(address(0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b)).transfer(0);
                require(success, "bad-contract-balance");
            }
            if (0 >= var_k) {
                revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            } else {
                revert("SafeMath: division by zero");
            }
        }
    }
    
    /// @custom:selector    0x912f6e36
    /// @custom:signature   makeBid(uint256 arg0, uint64 arg1, bytes32 arg2, bytes32 arg3, uint8 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    function makeBid(uint256 arg0, uint64 arg1, bytes32 arg2, bytes32 arg3, uint8 arg4) public payable {
        require(true);
        require(arg4 == uint8(arg4));
        require(arg0 >= block.timestamp, "bid-expired");
        if (storage_map_a[arg1].field_0 <= 0x03) {
            require(storage_map_a[arg1].field_0 == 0, "bid-reserved");
            uint256 var_h = 0x5d + var_h + 0x20;
            require(memory[0x20]);
            require(0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b == address(var_p), "bad-signature");
            storage_map_a[arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg1];
            storage_map_a[arg1].field_1 = msg.value;
            emit Bidded(arg1);
        }
    }
    
    /// @custom:selector    0x69fe0e2d
    /// @custom:signature   setFee(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFee(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0 < 0x64, "bad-fee");
        feep = arg0;
    }
    
    /// @custom:selector    0x4835df99
    /// @custom:signature   Unresolved_4835df99(uint256 arg0, uint64 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint64", "bytes8", "int64"]
    function Unresolved_4835df99(uint256 arg0, uint64 arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        store_d = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        store_d = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_d;
    }
}