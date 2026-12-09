// heimdall 0.9.2 (decompile), runtime code of 0xe253b523e799a7e49e1ecd865f6fd792a280b7d2, read at block 26,590,000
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
    uint256 public constant MIN_SIGNERS_LENGTH = 2;
    uint256 public constant NATIVE_TOKEN = 0;
    uint256 public constant SIGNER_THRESHOLD_NUMERATOR = 2;
    uint256 public constant SIGNER_THRESHOLD_DENOMINATOR = 3;
    
    bytes32 store_j;
    bytes32 store_a;
    address public unresolved_b5fb836b;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_e;
    bytes32 store_h;
    bytes32 store_g;
    bool public signerThreshold;
    uint256 store_i;
    bytes32 store_d;
    
    error NotInitializing();
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg3 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg3 + 0x1f)) + 0x1f))) < var_c));
    }
    
    /// @custom:selector    0x94cf795e
    /// @custom:signature   getSigners() public view returns (bytes memory)
    function getSigners() public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (0 < store_a) {
            if (((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) < var_c)) {
                uint248 var_c = var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f));
                return abi.encodePacked(0x20, var_c.length);
            }
        }
    }
    
    /// @custom:selector    0x3136e587
    /// @custom:signature   Unresolved_3136e587(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3136e587(address arg0) public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0xa8bf8348
    /// @custom:signature   Unresolved_a8bf8348(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a8bf8348(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(!(arg0) == (arg1)), CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_d));
        uint256 var_d = var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f));
        require(arg0 > 0xffffffffffffffff);
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        var_a = address(0 + (arg0 + 0x20));
        require(storage_map_b[var_a]);
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        uint256 var_i = address(0 + (arg0 + 0x20));
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_96bf4064(var_i); // staticcall
        require(!0);
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) < 0x04);
        require(0x04 > ((arg2 + 0x20) + ((arg2 + 0x20) + 0)));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + ((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + ((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x1f)) + 0x1f))) < var_d));
        var_d = var_d + (uint248((0x20 + ((arg2 + 0x20) + ((arg2 + 0x20) + 0) + 0x1f)) + 0x1f));
        if (0x20 > ret0.length) {
        }
        require(!address(unresolved_b5fb836b).code.length);
        var_i = msg.sender;
        require(0 < (arg0));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg1 > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_ff9d7954(var_i); // call
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0;
        require(arg0, CustomError_947d5a84());
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0xbdd8eff6
    /// @custom:signature   Unresolved_bdd8eff6(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_bdd8eff6(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (address(arg2)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0), CustomError_1f2a2005());
        require(!(0 < (arg1)), CustomError_1f2a2005());
        require(!(0 + (arg1 + 0x20)), CustomError_1f2a2005());
        var_a = address(arg2);
        require(!storage_map_b[var_a], CustomError_756688fe());
        require(store_d == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_756688fe());
        store_d = 0x01 + store_d;
        require(arg3 - store_d, CustomError_756688fe());
        require(arg4 < block.timestamp);
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        uint256 var_d = var_d + 0xa0;
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_d));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0x3501d6b6
    /// @custom:signature   Unresolved_3501d6b6(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3501d6b6(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (0 + (arg1 + 0x20)));
        require(!0 + (arg1 + 0x20));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!address(this) == (address(0 + (arg0 + 0x20))));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!(address(0 + (arg0 + 0x20))) == (address(unresolved_b5fb836b)));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        uint256 var_d = address(0 + (arg0 + 0x20));
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_96bf4064(var_d); // staticcall
        require(!0, CustomError_eab409f4());
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - var_e.length, CustomError_eab409f4());
        require(!var_e.length, CustomError_eab409f4());
        require(!address(unresolved_b5fb836b).code.length);
        var_d = msg.sender;
        require(0 < (arg0));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(0 < (arg1));
        require((arg1 + 0x20) - (arg1 + 0x20));
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_291bacfa(var_d); // call
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0;
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0x4a6a76be
    /// @custom:signature   Unresolved_4a6a76be(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_4a6a76be(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (address(arg2)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg1));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) > 0xffffffffffffffff);
        require(!((arg1 + 0x20) + ((arg1 + 0x20) + 0)), CustomError_947d5a84());
        var_a = address(arg2);
        require(!storage_map_b[var_a], CustomError_756688fe());
        require(store_e == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_756688fe());
        store_e = 0x01 + store_e;
        require(arg3 - store_e, CustomError_756688fe());
        require(arg4 < block.timestamp);
        require(((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        uint256 var_d = var_d + 0xa0;
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_d));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   isSigner(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isSigner(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x18deda3a
    /// @custom:signature   Unresolved_18deda3a(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_18deda3a(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(!(arg0) == (arg1)), CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg2));
        require((0 + (arg2 + 0x20)) - (0 + (arg2 + 0x20)));
        require(0 + (arg2 + 0x20));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        var_a = address(0 + (arg1 + 0x20));
        require(storage_map_b[var_a]);
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        uint256 var_d = address(0 + (arg1 + 0x20));
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_96bf4064(var_d); // staticcall
        require(0, CustomError_eab409f4());
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - var_e.length, CustomError_eab409f4());
        require(var_e.length, CustomError_eab409f4());
        require(!address(unresolved_b5fb836b).code.length);
        require(0 < (arg0));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0, CustomError_947d5a84());
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0xa9576fd7
    /// @custom:signature   Unresolved_a9576fd7(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9576fd7(address arg0, uint256 arg1) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(((0x04 + arg1) + 0x20) < (((0x04 + arg1) + 0x20) + (arg1 << 0x05)));
        require(var_c.length > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (var_c.length << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (var_c.length << 0x05)) + 0x1f))) < var_c));
        var_c = var_c + (uint248((0x20 + (var_c.length << 0x05)) + 0x1f));
        require(var_c.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x361dc43a
    /// @custom:signature   Unresolved_361dc43a() public view returns (bytes memory)
    function Unresolved_361dc43a() public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (0 < store_g) {
            if (((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) < var_c)) {
                uint248 var_c = var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f));
                return abi.encodePacked(0x20, var_c.length);
            }
        }
    }
    
    /// @custom:selector    0xf1937e5e
    /// @custom:signature   Unresolved_f1937e5e(address arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f1937e5e(address arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        if (arg1 < storage_map_b[var_a]) {
            require(arg1 < storage_map_b[var_a]);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require((storage_map_b[var_a] - arg1) > storage_map_b[var_a]);
            require(arg2 < (storage_map_b[var_a] - arg1));
            require(arg1 > (arg1 + arg2));
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bc197c81(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg2 << 0x05)) + 0x1f))) < var_c));
        require(((0x04 + arg2) + 0x20) < (((0x04 + arg2) + 0x20) + (arg2 << 0x05)));
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2dac3b21
    /// @custom:signature   initialize(address arg0, address[] arg1, uint8 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function initialize(address arg0, address[] arg1, uint8 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (bytes1(arg2)));
        if (!uint64(store_h)) {
            require(!(uint64(store_h)), CustomError_d7e6bcf8());
            require(0x01 == (uint64(store_h)), CustomError_d7e6bcf8());
            require(!(!uint64(store_h)), CustomError_d7e6bcf8());
            store_h = (uint192(store_h)) | 0x01;
            require(address(this).code.length, CustomError_d7e6bcf8());
            require(!(bytes1(store_h >> 0x40)), CustomError_d7e6bcf8());
            uint256 var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_d7e6bcf8());
            var_c = var_c + 0x40;
            require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), CustomError_d7e6bcf8());
            require(!(bytes1(store_h >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_h >> 0x40)), CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
            require(!(bytes1(store_i)), CustomError_d7e6bcf8());
            require(((store_i >> 0x01) < 0x20) == (bytes1(store_i)), CustomError_d7e6bcf8());
            require((store_i >> 0x01) > 0x1f, CustomError_d7e6bcf8());
            require(var_c.length < 0x20, CustomError_d7e6bcf8());
            require((0x42ad5d3e1f2e6e70edcf6d991b8a3023d3fca8047a131592f9edb9fd9b89d57d + ((var_c.length + 0x1f) >> 0x05)) < ((((store_i >> 0x01) + 0x1f) >> 0x05) + 0x42ad5d3e1f2e6e70edcf6d991b8a3023d3fca8047a131592f9edb9fd9b89d57d), CustomError_d7e6bcf8());
            require(0x01 == (var_c.length > 0x1f), CustomError_d7e6bcf8());
            require(0 < (uint248(var_c.length)), CustomError_d7e6bcf8());
            store_i = (var_c.length << 0x01) + 0x01;
            require(uint248(var_c.length) < var_c.length, CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
        }
        require(!(!uint64(store_h)), CustomError_f92ee8a9());
        if (uint64(store_h)) {
        }
        if (0x01 == (uint64(store_h))) {
        }
    }
    
    /// @custom:selector    0xe508db28
    /// @custom:signature   Unresolved_e508db28(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e508db28(address arg0) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view
    function eip712Domain() public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (!store_i) {
            if (((store_i >> 0x01) < 0x20) == (store_i)) {
                if (!store_i) {
                    if (0x01 == (store_i)) {
                        if (0 < (store_i >> 0x01)) {
                            if (((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d)) {
                                if (((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0 - var_d) + 0x1f))) < var_d)) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x150b7a0200000000000000000000000000000000000000000000000000000000);
        require(!(uint32(arg0)) == 0x4e2312e000000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x4e2312e000000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x03322dea
    /// @custom:signature   Unresolved_03322dea(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_03322dea(address arg0, uint256 arg1) public view returns (bool) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = arg1;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0xdcd3889f
    /// @custom:signature   Unresolved_dcd3889f(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_dcd3889f(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(!(arg0) == (arg1)), CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg2));
        require((0 + (arg2 + 0x20)) - (0 + (arg2 + 0x20)));
        require(0 + (arg2 + 0x20));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        var_a = address(0 + (arg1 + 0x20));
        require(storage_map_b[var_a]);
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        uint256 var_d = address(0 + (arg1 + 0x20));
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_96bf4064(var_d); // staticcall
        require(0, CustomError_eab409f4());
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - var_e.length, CustomError_eab409f4());
        require(var_e.length, CustomError_eab409f4());
        require(!address(unresolved_b5fb836b).code.length);
        require(0 < (arg0));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0, CustomError_947d5a84());
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0x1fd45a00
    /// @custom:signature   Unresolved_1fd45a00(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1fd45a00(address arg0) public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        var_a = keccak256(var_a);
        require(0 < storage_map_b[var_a]);
        require(((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f))) < var_d));
        uint248 var_d = var_d + (uint248(((var_d + 0x20) - var_d) + 0x1f));
        return abi.encodePacked(0x20, var_d.length);
    }
    
    /// @custom:selector    0x6cf38670
    /// @custom:signature   Unresolved_6cf38670(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6cf38670(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(!(arg0) == (arg1)), CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg2));
        require(0 + (arg2 + 0x20));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        var_a = address(0 + (arg1 + 0x20));
        require(storage_map_b[var_a]);
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        uint256 var_d = address(0 + (arg1 + 0x20));
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_96bf4064(var_d); // staticcall
        require(0, CustomError_eab409f4());
        require(0x20 > ret0.length);
        require(((var_e + 0x20) > 0xffffffffffffffff) | ((var_e + 0x20) < var_e));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - var_e.length, CustomError_eab409f4());
        require(var_e.length, CustomError_eab409f4());
        require(!address(unresolved_b5fb836b).code.length);
        require(0 < (arg0));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0, CustomError_947d5a84());
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0x5035bda2
    /// @custom:signature   Unresolved_5035bda2(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5035bda2(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(!arg0 < 0x03);
        uint256 var_a = arg0;
        return storage_map_b[var_a];
    }
    
    /// @custom:selector    0x94fd7c01
    /// @custom:signature   Unresolved_94fd7c01(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_94fd7c01(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(!(arg0) == (arg1)), CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        require(!((arg2 + 0x20) + ((arg2 + 0x20) + 0)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        require(address(0 + (arg1 + 0x20)));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        var_a = address(0 + (arg1 + 0x20));
        require(storage_map_b[var_a]);
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (address(0 + (arg1 + 0x20))));
        uint256 var_e = address(0 + (arg1 + 0x20));
        (bool success, bytes memory ret0) = address(unresolved_b5fb836b).Unresolved_96bf4064(var_e); // staticcall
        require(0);
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        require(0 < ((arg2 + 0x20) + ((arg2 + 0x20) + 0)));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(0x20 > ret0.length);
        require(((var_f + 0x20) > 0xffffffffffffffff) | ((var_f + 0x20) < var_f));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(var_f.length - var_f.length, CustomError_eab409f4());
        require(var_f.length, CustomError_eab409f4());
        require(!address(unresolved_b5fb836b).code.length);
        require(0 < (arg0));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0, CustomError_947d5a84());
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0xe10de936
    /// @custom:signature   Unresolved_e10de936(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_e10de936(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 - (address(arg3)));
        require(arg6 > 0xffffffffffffffff);
        require(arg6 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!storage_map_b[var_a], CustomError_3ee5aeb5());
        require(transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00], CustomError_3ee5aeb5());
        transient[0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00] = 0x01;
        require(arg0, CustomError_947d5a84());
        require(!(!(arg0) == (arg1)), CustomError_947d5a84());
        require(!(arg0 == (arg1)), CustomError_947d5a84());
        require(0 < (arg0));
        require(!0 < (arg1));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) > 0xffffffffffffffff);
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0));
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        require(!((arg1 + 0x20) + ((arg1 + 0x20) + 0) == ((arg2 + 0x20) + ((arg2 + 0x20) + 0))), CustomError_947d5a84());
        require(0 < ((arg1 + 0x20) + ((arg1 + 0x20) + 0)));
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        require(!(0 < ((arg2 + 0x20) + ((arg2 + 0x20) + 0))), CustomError_1f2a2005());
        require(!(0 + (0x20 + ((arg2 + 0x20) + ((arg2 + 0x20) + 0)))), CustomError_1f2a2005());
        require(!((arg1 + 0x20) + ((arg1 + 0x20) + 0)), CustomError_947d5a84());
        var_a = address(arg3);
        require(!storage_map_b[var_a], CustomError_756688fe());
        require(store_j == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_756688fe());
        store_j = 0x01 + store_j;
        require(arg4 - store_j, CustomError_756688fe());
        require(arg5 < block.timestamp);
        require(((var_d + 0xc0) > 0xffffffffffffffff) | ((var_d + 0xc0) < var_d));
        uint256 var_d = var_d + 0xc0;
        require(arg0 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_d));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0, CustomError_947d5a84());
        require(!(arg0), CustomError_947d5a84());
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f23a6e61(address arg0, address arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg4 + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg4 + 0x1f)) + 0x1f))) < var_c));
        return 0xf23a6e6100000000000000000000000000000000000000000000000000000000;
    }
}