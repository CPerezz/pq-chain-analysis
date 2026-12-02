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
    bytes public constant unresolved_a71b00d0 = ;
    
    bytes32 store_a; // storage slot: 0x17
    
    
    /// @custom:selector    0x089fff19
    /// @custom:signature   Unresolved_089fff19(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_089fff19(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg5]) / 0x20 * 0x20);
    }
    
    /// @custom:selector    0x12d7e533
    /// @custom:signature   Unresolved_12d7e533(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_12d7e533(uint256 arg0) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_961e1e1b(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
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
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_148b9557(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x2d923501
    /// @custom:signature   Unresolved_2d923501(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2d923501(address arg0, uint256 arg1) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_837ddfcd(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0x54fd4d50
    /// @custom:signature   Unresolved_54fd4d50() public returns (bytes memory)
    function Unresolved_54fd4d50() public returns (bytes memory) {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_54fd4d50(var_b); // delegatecall
        require(success);
        return abi.encodePacked(var_d, var_f, var_h);
    }
    
    /// @custom:selector    0x5a89f648
    /// @custom:signature   Unresolved_5a89f648() public returns (uint256)
    function Unresolved_5a89f648() public returns (uint256) {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_54729885(0); // delegatecall
        require(success);
        return var_e;
    }
    
    /// @custom:selector    0x77d378fe
    /// @custom:signature   Unresolved_77d378fe(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_77d378fe(address arg0, uint256 arg1, address arg2) public payable {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_f980df95(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x89fb8a48
    /// @custom:signature   Unresolved_89fb8a48(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_89fb8a48(uint256 arg0) public {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_68540b6b(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x8e5bcbb0
    /// @custom:signature   Unresolved_8e5bcbb0(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8e5bcbb0(uint256 arg0, address arg1) public payable {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_0e95c1df(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0x9aae82c1
    /// @custom:signature   Unresolved_9aae82c1(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9aae82c1(address arg0) public {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_c27d2d45(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xa9cc4718
    /// @custom:signature   Unresolved_a9cc4718() public
    function Unresolved_a9cc4718() public {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_6a5471be(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xaa0b7db7
    /// @custom:signature   Unresolved_aa0b7db7(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_aa0b7db7(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        uint256 var_l = msg.data[arg2 + 0x04];
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_38ac816e(0, arg0); // delegatecall
        require(success);
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_914293e7(0, msg.sender); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xb2088555
    /// @custom:signature   Unresolved_b2088555(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b2088555(address arg0) public returns (uint256) {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_ec5cbcd4(0); // delegatecall
        require(success);
        return var_e;
    }
    
    /// @custom:selector    0xc0d9e7fb
    /// @custom:signature   Unresolved_c0d9e7fb(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c0d9e7fb(address arg0, uint256 arg1, uint256 arg2) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_044a32e8(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
    
    /// @custom:selector    0xc0ee0b8a
    /// @custom:signature   Unresolved_c0ee0b8a(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c0ee0b8a(address arg0, uint256 arg1, uint256 arg2) public {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_dde9806b(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xc519c77b
    /// @custom:signature   Unresolved_c519c77b(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_c519c77b(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        uint256 var_a = var_a + (0x20 * ((msg.data[0x04 + arg5] + 0x1f) / 0x20) + 0x20);
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_6c324928(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xd3c4c4d0
    /// @custom:signature   Unresolved_d3c4c4d0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_d3c4c4d0(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_2006b39d(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xdef86cbb
    /// @custom:signature   Unresolved_def86cbb(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_def86cbb(uint256 arg0, uint256 arg1) public {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_536b7ad5(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xfe55892d
    /// @custom:signature   Unresolved_fe55892d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_fe55892d(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_c636159e(0); // delegatecall
        require(success);
    }
    
    /// @custom:selector    0xfffe58a2
    /// @custom:signature   Unresolved_fffe58a2(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_fffe58a2(uint256 arg0) public {
        require(!uint8(store_a / 0x010000000000000000000000000000000000000000));
        store_a = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
        require(address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).code.length);
        (bool success, bytes memory ret0) = address(0xedef75523582b5c0ab24cecdec6c4b51faf399d8).Unresolved_c03bc3be(0); // delegatecall
        require(success);
        store_a = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_a;
    }
}