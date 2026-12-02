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
    address store_b; // storage slot: 0x18
    bytes32 store_a; // storage slot: 0x18
    
    
    /// @custom:selector    0x17f708fb
    /// @custom:signature   removeWhitelist() public
    function removeWhitelist() public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_7c6a8a68(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x2b55b792
    /// @custom:signature   transferTokensToAll(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferTokensToAll(address arg0) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_80b8871c(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0x12d7e533
    /// @custom:signature   Unresolved_12d7e533(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_12d7e533(uint256 arg0) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_399d1b1a(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0x14614af9
    /// @custom:signature   Unresolved_14614af9(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_14614af9(address arg0, uint256 arg1, address arg2) public payable {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_4afcba30(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x19f363bc
    /// @custom:signature   Unresolved_19f363bc(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19f363bc(uint256 arg0, address arg1) public payable {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_2fb2c6d2(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x1fb75dbf
    /// @custom:signature   Unresolved_1fb75dbf(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1fb75dbf(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_148b9557(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x2d923501
    /// @custom:signature   Unresolved_2d923501(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2d923501(address arg0, uint256 arg1) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_392a4fa2(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_f522fc1b(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x5295dfe6
    /// @custom:signature   Unresolved_5295dfe6(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5295dfe6(address arg0, uint256 arg1) public {
        require(store_b == msg.sender);
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_61d67ca5(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x54fd4d50
    /// @custom:signature   Unresolved_54fd4d50() public returns (bytes memory)
    function Unresolved_54fd4d50() public returns (bytes memory) {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_54fd4d50(var_b); // delegatecall
        require(success);
        return abi.encodePacked(var_d, var_f, var_h);
    }
    
    /// @custom:selector    0x7c422f1d
    /// @custom:signature   Unresolved_7c422f1d(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7c422f1d(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_b261039b(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x853828b6
    /// @custom:signature   Unresolved_853828b6() public
    function Unresolved_853828b6() public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_f64e7cda(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x89fb8a48
    /// @custom:signature   Unresolved_89fb8a48(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_89fb8a48(uint256 arg0) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_68540b6b(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x9aae82c1
    /// @custom:signature   Unresolved_9aae82c1(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9aae82c1(address arg0) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_c27d2d45(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xa9cc4718
    /// @custom:signature   Unresolved_a9cc4718() public
    function Unresolved_a9cc4718() public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_62cea5b9(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xaa0b7db7
    /// @custom:signature   Unresolved_aa0b7db7(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_aa0b7db7(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        uint256 var_g = msg.data[arg2 + 0x04];
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_14c937bb(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xc0ee0b8a
    /// @custom:signature   Unresolved_c0ee0b8a(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c0ee0b8a(address arg0, uint256 arg1, uint256 arg2) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_dde9806b(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xd3c4c4d0
    /// @custom:signature   Unresolved_d3c4c4d0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d3c4c4d0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_2006b39d(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xdef86cbb
    /// @custom:signature   Unresolved_def86cbb(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_def86cbb(uint256 arg0, uint256 arg1) public {
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_536b7ad5(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xe7f4cc8c
    /// @custom:signature   Unresolved_e7f4cc8c(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e7f4cc8c(address arg0, uint256 arg1) public {
        require(store_b == msg.sender);
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_d2ae7e0b(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xf91c7ca3
    /// @custom:signature   Unresolved_f91c7ca3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f91c7ca3(address arg0, uint256 arg1) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_663eb994(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0xfffe58a2
    /// @custom:signature   Unresolved_fffe58a2(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fffe58a2(uint256 arg0) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).code.length);
        (bool success, bytes memory ret0) = address(0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c).Unresolved_d4d357c0(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
}