// heimdall 0.9.2 (decompile --include-sol), runtime code of 0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b read at block 26588000
// code hash 0x5d6d828982f96159113e6eebc43dc3099f340210a698825e741b017958a4400d; two revert strings the decompiler printed as raw bytes are written as hex literals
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
    uint256 public constant feeRecipient = 1230041235790063903015278665927418384996550960999;
    uint256 public constant hasher = 65178192809251295662332165217381830407987363075;
    uint256 public constant FIELD_SIZE = 21888242871839275222246405745257275088548364400416034343698204186575808495617;
    uint256 public constant ZERO_VALUE = 21663839004416932945382355908790599225266501822907911457504978515578255421292;
    uint256 public constant ROOT_HISTORY_SIZE = 30;
    uint256 public constant feeBps = 100;
    uint256 public constant verifier = 1198900848684706757988393880154167739332618918718;
    
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_c;
    uint32 public currentRootIndex;
    mapping(bytes32 => bytes32) storage_map_i;
    uint32 public levels;
    address public token;
    uint256 public denomination;
    
    event Deposit(bytes32, uint32, uint256);
    event Withdrawal(address, bytes32, address, uint256);
    
    /// @custom:selector    0xe5285dcc
    /// @custom:signature   isSpent(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isSpent(bytes32 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x21a0adb6
    /// @custom:signature   Unresolved_21a0adb6(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_21a0adb6(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, address arg4, uint256 arg5, uint256 arg6) public payable {
        require(!arg0 > 0x0100000000);
        require(!(store_c == 0x02), "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        require(!(arg5 > denomination), "Fee exceeds transfer value");
        uint256 var_e = arg2;
        require(!(bytes1(storage_map_e[var_e])), "The note has been already spent");
        require(arg1);
        var_e = uint32(currentRootIndex);
        require(!arg1 == storage_map_e[var_e]);
        require(uint32(currentRootIndex));
        require(!(uint32(currentRootIndex)) == (uint32(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (currentRootIndex))));
        require(0);
        uint256 var_g = 0xc0 + var_g;
        uint256 var_a = arg1 >> 0;
        require(!0 < 0xc0);
        uint256 var_n = (0xc0 + (0x20 + (0x04 + var_g))) - (0x04 + var_g);
        uint256 var_q = 0;
        require(address(0xd20092c90ff2b71d80357f34cab9202788c49b3e).code.length);
        (bool success, bytes memory ret0) = address(0xd20092c90ff2b71d80357f34cab9202788c49b3e).{ value: var_q ether }Unresolved_695ef6f9(var_n); // call
        require(!(ret0.length < 0x20), "Invalid withdraw proof");
        require(var_g.length, "Invalid withdraw proof");
        var_e = arg2;
        storage_map_e[var_e] = 0x01 | (uint248(storage_map_e[var_e]));
        require(msg.value == arg6, "Incorrect refund amount received by the contract");
        require(0x2710, "Total fees exceed denomination");
        require(!((((denomination * 0x64) / 0x2710) + arg5) > denomination), "Total fees exceed denomination");
        var_g = 0x40 + var_g;
        require(!(address(this).balance < 0), "Address: insufficient balance for call");
        require(!(!address(token).code.length), "Address: call to non-contract");
        require(var_g.length < 0x20);
        (bool success, bytes memory ret0) = address(token).{ value: var_q ether }adfepixw(); // call
        require(ret0.length == 0);
        require(!var_ad);
        require(!(bytes1(var_g.length)), hex"0000000000000000000000000000000000000000000000000000000000000000");
        require(!var_ad, "Address: insufficient balance for call");
        require(!(var_ad < 0x20), "Address: insufficient balance for call");
        require(var_a, "Address: insufficient balance for call");
        require(!arg5, "Address: insufficient balance for call");
        var_g = 0x40 + var_g;
        require(!(address(this).balance < 0), "Address: insufficient balance for call");
        require(!((denomination * 0x64) / 0x2710), "Address: insufficient balance for call");
        var_g = 0x40 + var_g;
        require(!(address(this).balance < 0), "Address: insufficient balance for call");
        require(!arg6);
        (bool success, bytes memory ret0) = address(arg3).transfer(arg6);
        require(ret0.length == 0);
        (bool success, bytes memory ret0) = address(arg4).transfer(arg6);
        emit Withdrawal(address(arg4), address(arg3), arg2, arg5);
        store_c = 0x01;
        emit Withdrawal(address(arg4), address(arg3), arg2, arg5);
        store_c = 0x01;
        emit Withdrawal(address(arg4), address(arg3), arg2, arg5);
        store_c = 0x01;
        var_g = var_g + (uint248(ret0.length + 0x3f));
        require(!var_g.length);
        if (!var_g.length) {
        }
        var_e = uint32(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (currentRootIndex));
        if (!arg1 == storage_map_e[var_e]) {
            require(!(arg1 == storage_map_e[var_e]), "Cannot find your merkle root");
        }
        require(0x01, "Cannot find your merkle root");
    }
    
    /// @custom:selector    0xb214faa5
    /// @custom:signature   deposit(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function deposit(bytes32 arg0) public {
        require(!(store_c == 0x02), "ReentrancyGuard: reentrant call");
        store_c = 0x02;
        uint256 var_e = arg0;
        require(!(bytes1(storage_map_e[var_e])), "The commitment has been submitted");
        require(!(uint32(currentRootIndex / 0x0100000000) == (uint32(0x02 ** (levels)))), "Merkle tree is full. No more leaves can be added");
        require(!0 < (uint32(levels)));
        require(bytes1(uint32(currentRootIndex / 0x0100000000)));
        var_e = 0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + (arg0 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(0);
        require(!0x01 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x256a6135777eee2fd26f54b8b7037a25439d5235caee224154186d2b8a52e31d % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x02 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x1151949895e82ab19924de92c40a3d6f7bcb60d92b00504b8199613683f0c200 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x03 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x20121ee811489ff8d61f09fb89e313f14959a0f28bb428a20dba6b0b068b3bdb % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x04 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x0a89ca6ffa14cc462cfedb842c30ed221a50a3d6bf022a6a57dc82ab24c157c9 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x05 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x24ca05c2b5cd42e890d6be94c68d0689f4f21c9cec9c0f13fe41d566dfb54959 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x06 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x1ccb97c932565a92c60156bdba2d08f3bf1377464e025cee765679e604a7315c % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x07 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x19156fbd7d1a8bf5cba8909367de1b624534ebab4f0f79e003bccdd1b182bdb4 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x08 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x261af8c1f0912e465744641409f622d466c3920ac6e5ff37e36604cb11dfff80 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!0x09 == 0);
        var_e = 0;
        storage_map_e[var_e] = arg0;
        var_b = storage_map_e[var_e] % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_g.length + 0x58459724ff6ca5a1652fcbc3e82b93895cf08e975b19beab3f54c217d1c007 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).code.length);
        (bool success, bytes memory ret0) = address(0x0b6ab0f59c3630388ec57aaf86b9e687856b7d03).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        require(!(0x0a == 0), "Index out of bounds");
        require(!(0x0b == 0), "Index out of bounds");
        require(!(0x0c == 0), "Index out of bounds");
        require(!(0x0d == 0), "Index out of bounds");
        require(!(0x0e == 0), "Index out of bounds");
        require(!(0x0f == 0), "Index out of bounds");
        require(!(0x10 == 0), "Index out of bounds");
        require(!(0x11 == 0), "Index out of bounds");
        require(!(0x12 == 0), "Index out of bounds");
        require(!(0x13 == 0), "Index out of bounds");
        require(!(0x14 == 0), "Index out of bounds");
        require(!(0x15 == 0), "Index out of bounds");
        require(!(0x16 == 0), "Index out of bounds");
        require(!(0x17 == 0), "Index out of bounds");
        require(!(0x18 == 0), "Index out of bounds");
        require(!(0x19 == 0), "Index out of bounds");
        require(!(0x1a == 0), "Index out of bounds");
        require(!(0x1b == 0), "Index out of bounds");
        require(!(0x1c == 0), "Index out of bounds");
        require(!(0x1d == 0), "Index out of bounds");
        require(!(0x1e == 0), "Index out of bounds");
        require(!(0x1f == 0), "Index out of bounds");
        currentRootIndex = (uint32((0x01 + (currentRootIndex)) % 0x1e)) | (uint224(currentRootIndex));
        var_e = uint32((0x01 + (currentRootIndex)) % 0x1e);
        storage_map_e[var_e] = arg0;
        currentRootIndex = (uint224(currentRootIndex)) | (0x0100000000 * (uint32((currentRootIndex / 0x0100000000) + 0x01)));
        var_e = arg0;
        storage_map_e[var_e] = 0x01 | (uint248(storage_map_e[var_e]));
        uint256 var_a = 0x64 + (var_g - var_g);
        var_g = 0x40 + var_g;
        require(!(address(this).balance < 0), "Address: insufficient balance for call");
        require(!(!address(token).code.length), "Address: call to non-contract");
        require(var_g.length < 0x20);
        (bool success, bytes memory ret0) = address(token).{ value: 0 ether }adfepixw(); // call
        require(ret0.length == 0);
        require(!var_s);
        require(!(bytes1(var_g.length)), hex"0000000000000000000000000000000000000000000000000000000000000000");
        require(!var_s, "SafeERC20: ERC20 operation did not succeed");
        require(!(var_s < 0x20), "SafeERC20: ERC20 operation did not succeed");
        require(var_a, "SafeERC20: ERC20 operation did not succeed");
        emit Deposit(arg0, uint32(currentRootIndex / 0x0100000000), block.timestamp);
        store_c = 0x01;
        emit Deposit(arg0, uint32(currentRootIndex / 0x0100000000), block.timestamp);
        store_c = 0x01;
        var_g = var_g + (uint248(ret0.length + 0x3f));
        require(!var_g.length);
        require(!var_g.length);
        emit Deposit(arg0, uint32(currentRootIndex / 0x0100000000), block.timestamp);
        store_c = 0x01;
    }
    
    /// @custom:selector    0xba70f757
    /// @custom:signature   getLastRoot() public view returns (uint256)
    function getLastRoot() public view returns (uint256) {
        uint32 var_a = uint32(currentRootIndex);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xe8295588
    /// @custom:signature   zeros(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function zeros(uint256 arg0) public pure returns (uint256) {
        require(arg0, "Index out of bounds");
        require(!(0x01 == arg0), "Index out of bounds");
        return 0x256a6135777eee2fd26f54b8b7037a25439d5235caee224154186d2b8a52e31d;
        require(!(0x02 == arg0), "Index out of bounds");
        return 0x1151949895e82ab19924de92c40a3d6f7bcb60d92b00504b8199613683f0c200;
        require(!(0x03 == arg0), "Index out of bounds");
        return 0x20121ee811489ff8d61f09fb89e313f14959a0f28bb428a20dba6b0b068b3bdb;
        require(!(0x04 == arg0), "Index out of bounds");
        return 0x0a89ca6ffa14cc462cfedb842c30ed221a50a3d6bf022a6a57dc82ab24c157c9;
        require(!(0x05 == arg0), "Index out of bounds");
        return 0x24ca05c2b5cd42e890d6be94c68d0689f4f21c9cec9c0f13fe41d566dfb54959;
        require(!(0x06 == arg0), "Index out of bounds");
        return 0x1ccb97c932565a92c60156bdba2d08f3bf1377464e025cee765679e604a7315c;
        require(!(0x07 == arg0), "Index out of bounds");
        return 0x19156fbd7d1a8bf5cba8909367de1b624534ebab4f0f79e003bccdd1b182bdb4;
        require(!(0x08 == arg0), "Index out of bounds");
        return 0x261af8c1f0912e465744641409f622d466c3920ac6e5ff37e36604cb11dfff80;
        require(!(0x09 == arg0), "Index out of bounds");
        return 0x58459724ff6ca5a1652fcbc3e82b93895cf08e975b19beab3f54c217d1c007;
        require(!(0x0a == arg0), "Index out of bounds");
        return 0x1f04ef20dee48d39984d8eabe768a70eafa6310ad20849d4573c3c40c2ad1e30;
        require(!(0x0b == arg0), "Index out of bounds");
        return 0x1bea3dec5dab51567ce7e200a30f7ba6d4276aeaa53e2686f962a46c66d511e5;
        require(!(0x0c == arg0), "Index out of bounds");
        return 0x0ee0f941e2da4b9e31c3ca97a40d8fa9ce68d97c084177071b3cb46cd3372f0f;
        require(!(0x0d == arg0), "Index out of bounds");
        return 0x1ca9503e8935884501bbaf20be14eb4c46b89772c97b96e3b2ebf3a36a948bbd;
        require(!(0x0e == arg0), "Index out of bounds");
        return 0x133a80e30697cd55d8f7d4b0965b7be24057ba5dc3da898ee2187232446cb108;
        require(!(0x0f == arg0), "Index out of bounds");
        return 0x13e6d8fc88839ed76e182c2a779af5b2c0da9dd18c90427a644f7e148a6253b6;
        require(!(0x10 == arg0), "Index out of bounds");
        return 0x1eb16b057a477f4bc8f572ea6bee39561098f78f15bfb3699dcbb7bd8db61854;
        require(!(0x11 == arg0), "Index out of bounds");
        return 0x0da2cb16a1ceaabf1c16b838f7a9e3f2a3a3088d9e0a6debaa748114620696ea;
        require(!(0x12 == arg0), "Index out of bounds");
        return 0x24a3b3d822420b14b5d8cb6c28a574f01e98ea9e940551d2ebd75cee12649f9d;
        require(!(0x13 == arg0), "Index out of bounds");
        return 0x198622acbd783d1b0d9064105b1fc8e4d8889de95c4c519b3f635809fe6afc05;
        require(!(0x14 == arg0), "Index out of bounds");
        return 0x29d7ed391256ccc3ea596c86e933b89ff339d25ea8ddced975ae2fe30b5296d4;
        require(!(0x15 == arg0), "Index out of bounds");
        return 0x19be59f2f0413ce78c0c3703a3a5451b1d7f39629fa33abd11548a76065b2967;
        require(!(0x16 == arg0), "Index out of bounds");
        return 0x1ff3f61797e538b70e619310d33f2a063e7eb59104e112e95738da1254dc3453;
        require(!(0x17 == arg0), "Index out of bounds");
        return 0x10c16ae9959cf8358980d9dd9616e48228737310a10e2b6b731c1a548f036c48;
        require(!(0x18 == arg0), "Index out of bounds");
        return 0x0ba433a63174a90ac20992e75e3095496812b652685b5e1a2eae0b1bf4e8fcd1;
        require(!(0x19 == arg0), "Index out of bounds");
        return 0x019ddb9df2bc98d987d0dfeca9d2b643deafab8f7036562e627c3667266a044c;
        require(!(0x1a == arg0), "Index out of bounds");
        return 0x2d3c88b23175c5a5565db928414c66d1912b11acf974b2e644caaac04739ce99;
        require(!(0x1b == arg0), "Index out of bounds");
        return 0x2eab55f6ae4e66e32c5189eed5c470840863445760f5ed7e7b69b2a62600f354;
        require(!(0x1c == arg0), "Index out of bounds");
        return 0x2df37a2642621802383cf952bf4dd1f32e05433beeb1fd41031fb7eace979d;
        require(!(0x1d == arg0), "Index out of bounds");
        return 0x104aeb41435db66c3e62feccc1d6f5d98d0a0ed75d1374db457cf462e3a1f427;
        require(!(0x1e == arg0), "Index out of bounds");
        return 0x1f3c6fd858e9a7d4b0d1f38e256a09d81d5a5e3c963987e2d4b814cfab7c6ebb;
        require(!(0x1f == arg0), "Index out of bounds");
        return 0x2c7a07d20dff79d01fecedc1134284a8d08436606c93693b67e333f671bf69cc;
        return 0x2fe54c60d3acabf3343a35b6eba15db4821b340f76e741e2249685ed4899af6c;
    }
    
    /// @custom:selector    0x839df945
    /// @custom:signature   commitments(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function commitments(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_h[var_b]));
    }
    
    /// @custom:selector    0xf178e47c
    /// @custom:signature   filledSubtrees(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function filledSubtrees(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_h[var_b];
    }
    
    /// @custom:selector    0x6d9833e3
    /// @custom:signature   isKnownRoot(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isKnownRoot(bytes32 arg0) public view returns (bool) {
        if (arg0) {
            uint32 var_a = uint32(currentRootIndex);
            require(arg0);
            require(!arg0 == storage_map_a[var_a]);
            require(uint32(currentRootIndex));
            return 0;
            var_a = uint32(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (currentRootIndex));
            require(!(uint32(currentRootIndex)) == (uint32(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + (currentRootIndex))));
            require(!arg0 == storage_map_a[var_a]);
        }
        return 0x01;
        return 0x01;
        return 0;
    }
    
    /// @custom:selector    0xc2b40ae4
    /// @custom:signature   roots(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function roots(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_h[var_b];
    }
    
    /// @custom:selector    0x9fa12d0b
    /// @custom:signature   Unresolved_9fa12d0b(uint256 arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9fa12d0b(uint256 arg0, uint256 arg1) public view returns (bytes memory) {
        require(!arg0 > 0x0100000000);
        require(!(arg0) > 0xffffffffffffffff);
        uint256 var_b = var_b + (0x20 + (0x20 * (arg0)));
        require(!arg0);
        require(!0 < (arg0));
        require(0 < (arg0));
        uint256 var_d = (0 + (0x20 + (arg0)));
        require(!bytes1(storage_map_i[var_d]));
        require(!0 < (var_b.length * 0x20));
        return abi.encodePacked(0x20, var_b.length);
    }
    
    /// @custom:selector    0x17cc915c
    /// @custom:signature   nullifierHashes(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function nullifierHashes(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_h[var_b]));
    }
    
    /// @custom:selector    0x8ea3099e
    /// @custom:signature   hashLeftRight(address arg0, bytes32 arg1, bytes32 arg2) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function hashLeftRight(address arg0, bytes32 arg1, bytes32 arg2) public returns (uint256) {
        uint256 var_b = arg1 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        var_b = var_d.length + (arg2 % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001) % 0x30644e72e131a029b85045b68181585d2833e84879b9709143e1f593f0000001;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_f47d33b5(var_b); // staticcall
        require(!ret0.length < 0x40);
        return var_d.length;
    }
}