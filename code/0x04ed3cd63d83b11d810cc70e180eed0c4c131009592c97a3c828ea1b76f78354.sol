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
    uint256 public constant unresolved_b0d691fe = 547733466371960611141041528242004465362790066057;
    uint256 public constant verifyingSigner = 589974485624134936780795722349169707915462512830;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x00
    
    mapping(address => bytes32) storage_map_b; // storage slot: 0x01
    
    event Event_8be0079c();
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_0396cb60{ value: msg.value }(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0x9c90b443
    /// @custom:signature   senderNonce(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function senderNonce(address arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_b[arg0];
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public
    function unlockStake() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).unlockStake{ value: 0 }(); // call
        require(success);
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   Unresolved_205c2878(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_205c2878(address arg0, uint256 arg1) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_205c2878{ value: 0 }(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        store_c = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x94d4ad60
    /// @custom:signature   Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
        require(0x14 <= 0x54);
        require(0x54 <= msg.data[0x04 + arg0]);
        require(0x04 + arg0 + 0x20 + 0x14 + 0x40 - (0x04 + arg0 + 0x20 + 0x14) >= 0x40);
        require(msg.data[0x04 + arg0 + 0x20 + 0x14] == uint48(msg.data[0x04 + arg0 + 0x20 + 0x14]));
    }
    
    /// @custom:selector    0x94e1fc19
    /// @custom:signature   Unresolved_94e1fc19(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_94e1fc19(uint256 arg0, uint48 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0x0160);
        require(true);
    }
    
    /// @custom:selector    0xa9a23409
    /// @custom:signature   Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a9a23409(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 < 0x03);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
        if (msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789) {
            revert("must override");
        } else {
            revert("Sender not EntryPoint");
        }
    }
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public returns (uint256)
    function Unresolved_c399ec88() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        return var_e;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable
    function Unresolved_d0e30db0() public payable {
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_b760faf9{ value: msg.value }(address(this)); // call
        require(success);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf465c77e
    /// @custom:signature   Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_f465c77e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        if (!msg.value && (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60 && (arg0 <= 0xffffffffffffffff && 0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0x0160))) {
            require(msg.sender == 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, "Sender not EntryPoint");
            require(msg.data[0x0120 + (0x04 + arg0)] < msg.data.length - (0x04 + arg0) - 0x1f);
            require(msg.data[0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)]] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)]]);
            require(0x14 <= 0x54);
            require(0x54 <= msg.data[0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)]]);
            require(0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)] + 0x20 + 0x14 + 0x40 - (0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)] + 0x20 + 0x14) >= 0x40);
            require(msg.data[0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)] + 0x20 + 0x14] == uint48(msg.data[0x04 + arg0 + msg.data[0x0120 + (0x04 + arg0)] + 0x20 + 0x14]));
        }
        revert();
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(unresolved_8da5cb5b == msg.sender, "Ownable: caller is not the owner");
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_c23a5cea{ value: 0 }(arg0); // call
        require(success);
    }
}