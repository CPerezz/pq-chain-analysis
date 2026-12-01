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
    uint256 public constant unresolved_b0d691fe = 383729645941358223586800115189053225969362399496;
    uint256 public constant verifyingSigner = 451182810531407044651742317218021429205426215592;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x00
    address store_d; // storage slot: 0x01
    bytes32 store_b; // storage slot: 0x01
    
    error CustomError_00000000();
    event Event_8be0079c();
    event OwnershipTransferStarted(address, address);
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_0396cb60{ value: msg.value }(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public
    function unlockStake() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).unlockStake(); // call
        require(success);
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   Unresolved_205c2878(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_205c2878(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_205c2878(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(0x4337084d9e255ff0702461cf8895ce9e3b5ff108 == msg.sender, "Sender not EntryPoint");
        require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
        require(0x34 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
        require(0x34 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0])) + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] - 0x34) - (0x34 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]))) >= 0x40);
        require(msg.data[0x34 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]))] == uint48(msg.data[0x34 + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]))]));
    }
    
    /// @custom:selector    0x5829c5f5
    /// @custom:signature   Unresolved_5829c5f5(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_5829c5f5(uint256 arg0, uint48 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(true);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_b = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        store_c = store_c & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public
    function Unresolved_79ba5097() public {
        require(msg.sender == store_d, CustomError_118cdaa7());
        store_b = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        store_c = msg.sender | store_c & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(arg0 < 0x03);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0x4337084d9e255ff0702461cf8895ce9e3b5ff108 == msg.sender) {
            revert("must override");
        } else {
            revert("Sender not EntryPoint");
        }
    }
    
    /// @custom:selector    0x94d4ad60
    /// @custom:signature   Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    function Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x34 <= msg.data[0x04 + arg0]);
        require(msg.data[0x04 + arg0] <= msg.data[0x04 + arg0]);
        require(0x34 + (0x04 + arg0 + 0x20) + (msg.data[0x04 + arg0] - 0x34) - (0x34 + (0x04 + arg0 + 0x20)) >= 0x40);
        require(msg.data[0x34 + (0x04 + arg0 + 0x20)] == uint48(msg.data[0x34 + (0x04 + arg0 + 0x20)]));
    }
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public returns (uint256)
    function Unresolved_c399ec88() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        return var_e;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable
    function Unresolved_d0e30db0() public payable {
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_b760faf9{ value: msg.value }(address(this)); // call
        require(success);
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_d;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_b = arg0 | store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_c23a5cea(arg0); // call
        require(success);
    }
}