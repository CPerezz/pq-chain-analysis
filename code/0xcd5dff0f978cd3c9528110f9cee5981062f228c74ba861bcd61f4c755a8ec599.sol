// heimdall 0.9.2 decompile of 0xd2184b50c627b860feb21d1319be26b6bbe84c0b, runtime code at block 26,590,000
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
    uint256 public constant floor = 187646488679561897631114632791223561733237366829;
    
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_e;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_d;
    
    error InvalidShortString();
    event Event_2369728f();
    
    /// @custom:selector    0x182d5116
    /// @custom:signature   Unresolved_182d5116(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_182d5116(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        uint256 var_e = 0;
        uint256 var_o = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_c7e85f94(var_o); // staticcall
        require(bytes1(var_p) - 0x02, "Floor: not an unanswered complaint");
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a), "Floor: not an unanswered complaint");
        var_a = var_a + 0x80;
        var_b = keccak256(var_t);
        require(uint64(storage_map_a[var_b]) > (uint64(storage_map_a[var_b]) + 0x0258), "Floor: not an unanswered complaint");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!uint64(storage_map_a[var_b])), "Floor: not an unanswered complaint");
        require(!(uint64(storage_map_a[var_b] >> 0x40)), "Floor: not an unanswered complaint");
        require(!(!uint64(storage_map_a[var_b] >> 0x40)), "Floor: not an unanswered complaint");
        var_v = 0x20;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_76c63a89(var_v); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_daddb179(var_v); // staticcall
        uint256 var_v = uint64(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_4c18768d(var_v); // staticcall
        require((uint64(storage_map_a[var_b]) + 0x0258) > 0);
        require(!block.timestamp < 0);
        require(!address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).code.length);
        var_v = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_035cbc79(var_v); // call
        return ;
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require((uint64(storage_map_a[var_b]) + 0x0258) > var_a.length, "Floor: the complaint lapsed with the run");
        require(!(block.timestamp < var_a.length), "Floor: the run has settled");
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(!(!uint64(storage_map_a[var_b])), "Floor: not an unanswered complaint");
        require(!(uint64(storage_map_a[var_b])), "Floor: not an unanswered complaint");
        if (0x0140 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x31987ee3
    /// @custom:signature   Unresolved_31987ee3(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_31987ee3(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(0x84 > msg.data.length);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        uint256 var_e = 0;
        uint256 var_o = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_c7e85f94(var_o); // staticcall
        require(bytes1(var_p) - 0x02);
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_76c63a89(var_o); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_daddb179(var_o); // staticcall
        var_o = uint64(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_4c18768d(var_o); // staticcall
        require(!block.timestamp < 0);
        require((arg1 + (msg.data[arg1 + 0x64]) + 0x20) - (address(arg1 + (msg.data[arg1 + 0x64]) + 0x20)));
        require(msg.sender - (address(arg1 + (msg.data[arg1 + 0x64]) + 0x20)), "Floor: not the seat's wallet");
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(!(block.timestamp < var_a.length), "Floor: the run has settled");
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        if (0x0140 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x9a0ce382
    /// @custom:signature   Unresolved_9a0ce382(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_9a0ce382(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0);
        require(0x64 > msg.data.length);
        require(0xa4 > msg.data.length);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        uint256 var_e = 0;
        uint256 var_o = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_c7e85f94(var_o); // staticcall
        require(bytes1(var_p) - 0x02, "Floor: no answered complaint");
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a), "Floor: no answered complaint");
        var_a = var_a + 0x80;
        var_b = keccak256(var_t);
        require(!(!uint64(storage_map_a[var_b] >> 0x40)), "Floor: no answered complaint");
        require(!(!bytes1(storage_map_a[var_b] >> 0x88)), "Floor: no answered complaint");
        var_v = 0x20;
        require(uint64(storage_map_a[var_b] >> 0x40) > (uint64(storage_map_a[var_b] >> 0x40) + 0x0258));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp < (uint64(storage_map_a[var_b] >> 0x40) + 0x0258));
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_76c63a89(var_v); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_daddb179(var_v); // staticcall
        uint256 var_v = uint64(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_4c18768d(var_v); // staticcall
        require(!(block.timestamp < 0), "FloorKeys: ecMul failed");
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a), "FloorKeys: ecMul failed");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x60;
        require(storage_map_b[var_b] == (keccak256(var_t)), "FloorKeys: ecMul failed");
        require(!(storage_map_b[var_b] == (keccak256(var_t))), "FloorKeys: ecMul failed");
        (bool success, bytes memory ret0) = address(0x07).adfepixw(); // staticcall
        require(arg1 == var_a.length, "FloorKeys: ecMul failed");
        require(!(var_t == arg2), "FloorKeys: ecMul failed");
        (bool success, bytes memory ret0) = address(0x07).adfepixw(); // staticcall
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(!(block.timestamp < var_a.length), "Floor: too late");
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(!(uint64(storage_map_a[var_b] >> 0x40)), "Floor: no answered complaint");
        if (0x0140 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xafd86264
    /// @custom:signature   Unresolved_afd86264(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_afd86264(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(arg1 - (address(arg1)));
        require(0x84 > msg.data.length);
        require(0xc4 > msg.data.length);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        uint256 var_e = 0;
        uint256 var_o = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_c7e85f94(var_o); // staticcall
        require(bytes1(var_p) - 0x02, "Floor: no answered complaint");
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a), "Floor: no answered complaint");
        var_a = var_a + 0x80;
        var_b = keccak256(var_t);
        require(!(!uint64(storage_map_a[var_b] >> 0x40)), "Floor: no answered complaint");
        require(!(!bytes1(storage_map_a[var_b] >> 0x88)), "Floor: no answered complaint");
        var_v = 0x20;
        require(uint64(storage_map_a[var_b] >> 0x40) > (uint64(storage_map_a[var_b] >> 0x40) + 0x0258));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp < (uint64(storage_map_a[var_b] >> 0x40) + 0x0258));
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_76c63a89(var_v); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_daddb179(var_v); // staticcall
        uint256 var_v = uint64(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_4c18768d(var_v); // staticcall
        require(!(block.timestamp < 0), "FloorKeys: ecMul failed");
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a), "FloorKeys: ecMul failed");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x60;
        require(storage_map_b[var_b] == (keccak256(var_t)), "FloorKeys: ecMul failed");
        require(!(storage_map_b[var_b] == (keccak256(var_t))), "FloorKeys: ecMul failed");
        (bool success, bytes memory ret0) = address(0x07).adfepixw(); // staticcall
        require(arg2 == var_a.length, "FloorKeys: ecMul failed");
        require(!(var_t == arg3), "FloorKeys: ecMul failed");
        (bool success, bytes memory ret0) = address(0x07).adfepixw(); // staticcall
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(!(block.timestamp < var_a.length), "Floor: too late");
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(!(uint64(storage_map_a[var_b] >> 0x40)), "Floor: no answered complaint");
        if (0x0140 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x0d16f18d
    /// @custom:signature   Unresolved_0d16f18d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0d16f18d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg1 - (address(arg1)));
        require(0x84 > msg.data.length);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        uint256 var_e = 0;
        uint256 var_o = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_c7e85f94(var_o); // staticcall
        require(bytes1(var_p) - 0x02, "Floor: bad answer signature");
        require(((var_a + 0x0100) > 0xffffffffffffffff) | ((var_a + 0x0100) < var_a), "Floor: bad answer signature");
        var_a = var_a + 0x0100;
        require(0xd2184b50c627b860feb21d1319be26b6bbe84c0b == address(this), "Floor: bad answer signature");
        require(!(block.chainid == 0x01), "Floor: bad answer signature");
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), "Floor: bad answer signature");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg5 - 0x41, "Floor: bad answer signature");
        require(((arg5 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "Floor: bad answer signature");
        require(0 == (address(var_b)), "Floor: bad answer signature");
        require(!(0 == (address(var_b))), "Floor: bad answer signature");
        require(!0, "Floor: bad answer signature");
        address var_b = ecrecover(keccak256(var_ak), bytes1((arg5 + 0x20) + 0x40), (arg5 + 0x20), ((arg5 + 0x20) + 0x20));
        require(!var_p);
        if (!address(var_b)) {
        }
        if (arg5 - 0x41) {
            if (((arg5 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            }
            require(arg5 - 0x41, "Floor: not in a run");
        }
        if (0x0140 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x4ca3b384
    /// @custom:signature   Unresolved_4ca3b384(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_4ca3b384(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg1 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg1)) < 0xc0);
        require(0x84 > msg.data.length);
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        uint256 var_a = var_a + 0x0140;
        uint256 var_e = 0;
        uint256 var_o = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_c7e85f94(var_o); // staticcall
        require(bytes1(var_p) - 0x02);
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_76c63a89(var_o); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_daddb179(var_o); // staticcall
        var_o = uint64(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_4c18768d(var_o); // staticcall
        require(!block.timestamp < 0);
        require(block.timestamp > arg4);
        require((arg1 + (msg.data[arg1 + 0x64]) + 0x20) - (address(arg1 + (msg.data[arg1 + 0x64]) + 0x20)));
        require(arg1 - (uint32(arg1)));
        require(msg.data[arg1 + 0x24] - (bytes1(msg.data[arg1 + 0x24])));
        require(msg.data[arg1 + 0x44] - (uint32(msg.data[arg1 + 0x44])));
        require(((var_a + 0x0160) > 0xffffffffffffffff) | ((var_a + 0x0160) < var_a), "Floor: bad complaint signature");
        var_a = var_a + 0x0160;
        require(0xd2184b50c627b860feb21d1319be26b6bbe84c0b == address(this), "Floor: bad complaint signature");
        require(!(block.chainid == 0x01), "Floor: bad complaint signature");
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), "Floor: bad complaint signature");
        require(arg5 - 0x41, "Floor: bad complaint signature");
        require(((arg5 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "Floor: bad complaint signature");
        require(0 == (address(arg1 + (msg.data[arg1 + 0x64]) + 0x20)), "Floor: bad complaint signature");
        require(!(0 == (address(arg1 + (msg.data[arg1 + 0x64]) + 0x20))), "Floor: bad complaint signature");
        require(!0, "Floor: bad complaint signature");
        address var_b = ecrecover(keccak256(var_an), bytes1((arg5 + 0x20) + 0x40), (arg5 + 0x20), ((arg5 + 0x20) + 0x20));
        require(!var_p);
        if (!address(var_b)) {
        }
        if (arg5 - 0x41) {
            if (((arg5 + 0x20) + 0x20) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            }
            require(arg5 - 0x41);
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
        if (0x0140 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x5e9da63d
    /// @custom:signature   Unresolved_5e9da63d(uint256 arg0, uint256 arg1, address arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5e9da63d(uint256 arg0, uint256 arg1, address arg2) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg2 - (address(arg2)));
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
    }
    
    /// @custom:selector    0x65cb256c
    /// @custom:signature   Unresolved_65cb256c(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_65cb256c(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg1 - (address(arg1)));
        require(0x84 > msg.data.length);
        require(((var_a + 0x0140) > 0xffffffffffffffff) | ((var_a + 0x0140) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_a = var_a + 0x0140;
        uint256 var_e = 0;
        uint256 var_o = arg0;
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_c7e85f94(var_o); // staticcall
        require(bytes1(var_p) - 0x02, "Floor: not the buyer");
        require(msg.sender - (address(var_b)), "Floor: not the buyer");
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a), "Floor: no open complaint");
        var_a = var_a + 0x80;
        var_b = keccak256(var_v);
        require(!(!uint64(storage_map_a[var_b])), "Floor: no open complaint");
        require(!(!uint64(storage_map_a[var_b] >> 0x40)), "Floor: no open complaint");
        var_x = 0x20;
        require(uint64(storage_map_a[var_b]) > (uint64(storage_map_a[var_b]) + 0x0258));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(block.timestamp < (uint64(storage_map_a[var_b]) + 0x0258));
        (bool success, bytes memory ret0) = address(0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d).Unresolved_76c63a89(var_x); // staticcall
        (bool success, bytes memory ret0) = address(0).Unresolved_daddb179(var_x); // staticcall
        uint256 var_x = uint64(var_e);
        (bool success, bytes memory ret0) = address(0).Unresolved_4c18768d(var_x); // staticcall
        require(!(block.timestamp < 0), "Floor: not a key on the curve");
        require(arg2 < 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47, "Floor: not a key on the curve");
        require(!(!arg2 < 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47), "Floor: not a key on the curve");
        require(!(arg2 < 0x30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47), "Floor: not a key on the curve");
        require(!0, "Floor: not a key on the curve");
        storage_map_a[var_b] = (uint192(storage_map_a[var_b])) | (uint64(block.timestamp << 0x40));
        require(((var_a + (uint248((((var_a + 0x20) + 0x60) - var_a) + 0x1f))) > 0xffffffffffffffff) | ((var_a + (uint248((((var_a + 0x20) + 0x60) - var_a) + 0x1f))) < var_a), "Floor: not a key on the curve");
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + (uint248((((var_a + 0x20) + 0x60) - var_a) + 0x1f));
        storage_map_c[var_b] = keccak256(var_v);
        emit Event_2369728f(uint64(var_e), arg0, address(arg1), arg2, arg3, arg4);
        return ;
        if (arg2) {
            require(arg2, "Floor: too late");
        }
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(!(block.timestamp < var_a.length), "Floor: too late");
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(0x20 > ret0.length);
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        require(var_a.length - (address(var_a.length)));
        require(!(uint64(storage_map_a[var_b])), "Floor: no open complaint");
        if (0x0140 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(0x44696e65466c6f6f724b6579730000000000000000000000000000000000000d == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_d)), CustomError_b3512b0c());
        require(bytes1(store_d) == ((store_d >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_d)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_d)), CustomError_b3512b0c());
        require(0 < (store_d >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_e)), CustomError_b3512b0c());
        require(bytes1(store_e) == ((store_e >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_e)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_e)), CustomError_b3512b0c());
        require(0 < (store_e >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) > 0xffffffffffffffff) | ((var_d + 0x20) < var_d), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) - var_d, block.chainid, address(this), 0, (uint248(0x1f + var_d.length) + (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) + 0x20) - var_d, var_d.length, var_d.length, var_d.length);
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(0x0d > 0x1f, CustomError_b3512b0c());
    }
    
    /// @custom:selector    0xd50cbcf5
    /// @custom:signature   Unresolved_d50cbcf5(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d50cbcf5(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg2 - (address(arg2)));
        require(((var_e + 0x80) > 0xffffffffffffffff) | ((var_e + 0x80) < var_e));
        var_f = keccak256(var_h);
        require(uint64(storage_map_f[var_f]));
        require(arg3 > (arg3 + 0xf0));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint64(storage_map_f[var_f]) > (arg3 + 0xf0));
        return 0;
        require(uint64(storage_map_f[var_f] >> 0x40));
        require(uint64(storage_map_f[var_f] >> 0x40) > (uint64(storage_map_f[var_f] >> 0x40) + 0x012c));
        var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return !(!(uint64(storage_map_f[var_f] >> 0x40) + 0x012c) > arg4);
        return !(uint64(storage_map_f[var_f] >> 0x40));
        require(!uint64(storage_map_f[var_f]));
        return 0;
    }
}