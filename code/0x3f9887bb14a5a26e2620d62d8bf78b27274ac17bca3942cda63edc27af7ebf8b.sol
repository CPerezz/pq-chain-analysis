// heimdall 0.9.2 decompile of 0xd8d0d21aff84d7c8345f7e31fd2dca18d5656f69, runtime code read at block 26590000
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
    uint256 public constant APPROVAL_WINDOW = 300;
    uint256 public constant master1 = 575848402920617055224190644462678795880337224356;
    uint256 public constant master2 = 944719618524606759415907881626645694022167828317;
    uint256 public constant unresolved_56497ef3 = 1309159408813989143147174213489663092039217980712;
    
    bytes32 store_e; // storage slot: 0x00
    uint8 store_c; // storage slot: 0x00
    uint256 public unresolved_900cf0cf; // storage slot: 0x01
    bytes32 store_d; // storage slot: 0x02
    uint8 store_a; // storage slot: 0x02
    
    mapping(address => bytes32) storage_map_f; // storage slot: 0x03
    mapping(address => bytes32) storage_map_g; // storage slot: 0x04
    mapping(address => bytes32) storage_map_h; // storage slot: 0x05
    
    error InvalidCredential();
    event Event_55c330e7();
    
    /// @custom:selector    0x9a308dcc
    /// @custom:signature   enrolled() public view returns (bool)
    function enrolled() public view returns (bool) {
        return store_a;
    }
    
    /// @custom:selector    0xdd467064
    /// @custom:signature   lock(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function lock(uint256 arg0) public payable {
        require(0x64ddef79687642483fa2c659b4cc5bd41977b2a4 == msg.sender, CustomError_30cd7471());
        require(arg0 == unresolved_900cf0cf, CustomError_254f6ab2());
        if (store_c && uint8(store_d / 0x0100)) {
            store_e = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_e;
            store_d = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_d;
            if (unresolved_900cf0cf + 0x01) {
                unresolved_900cf0cf += 0x01;
                emit Event_55c330e7(msg.sender, 0x01 + unresolved_900cf0cf);
            }
        }
    }
    
    /// @custom:selector    0x3e89340f
    /// @custom:signature   lockStatus() public view returns (bool)
    function lockStatus() public view returns (bool) {
        return abi.encodePacked(store_c, unresolved_900cf0cf);
    }
    
    /// @custom:selector    0x9d1283c7
    /// @custom:signature   passkey(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function passkey(address arg0) public view returns (bytes memory) {
        require(true);
        return abi.encodePacked(storage_map_f[arg0], storage_map_f[arg0].field_1);
    }
    
    /// @custom:selector    0xd11c1ea5
    /// @custom:signature   RP_ID_HASH() public payable returns (uint256)
    function RP_ID_HASH() public payable returns (uint256) {
        bytes var_c = sha256(0x6d616e616765722e7375706572736565642e78797a0000000000000000000000);
        require(memory[0x20]);
        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_b + ret0.length - var_b >= 0x20);
        return var_c;
    }
    
    /// @custom:selector    0x2a519aaf
    /// @custom:signature   Unresolved_2a519aaf(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_2a519aaf(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg3 <= 0xffffffffffffffff);
        require(0x64ddef79687642483fa2c659b4cc5bd41977b2a4 == msg.sender, CustomError_30cd7471());
        uint256 var_d = var_d + 0x60;
        if (storage_map_f[msg.sender] && storage_map_f[msg.sender]) {
            require(storage_map_f[msg.sender], CustomError_caa03ea5());
            require(!storage_map_f[msg.sender], CustomError_caa03ea5());
            require(arg2 >= block.timestamp, CustomError_1f3e0de8());
            if (block.timestamp <= 0x012c + block.timestamp) {
                require(arg2 <= 0x012c + block.timestamp, CustomError_1f3e0de8());
                require(msg.data[0x04 + arg3 + 0x80] < msg.data.length - (0x04 + arg3) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg3 + msg.data[0x04 + arg3 + 0x80]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg3 + msg.data[0x04 + arg3 + 0x80]) <= msg.data.length - msg.data[0x04 + arg3 + msg.data[0x04 + arg3 + 0x80]]);
                require(memory[0x20]);
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_d + ret0.length - var_d >= 0x20);
                require(msg.data[0x04 + arg3 + 0x80] < msg.data.length - (0x04 + arg3) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg3 + msg.data[0x04 + arg3 + 0x80]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg3 + msg.data[0x04 + arg3 + 0x80]) <= msg.data.length - msg.data[0x04 + arg3 + msg.data[0x04 + arg3 + 0x80]]);
                require(0 <= 0x20);
                require(0x20 > msg.data[0x04 + arg3 + msg.data[0x04 + arg3 + 0x80]], CustomError_1f3e0de8());
            }
        }
    }
    
    /// @custom:selector    0x44b557f9
    /// @custom:signature   Unresolved_44b557f9(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_44b557f9(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(true);
        uint256 var_k = var_k + 0x0140;
        return keccak256(memory[var_k + 0x20:var_k + 0x20 + var_m]);
    }
    
    /// @custom:selector    0x65ed1060
    /// @custom:signature   Unresolved_65ed1060(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_65ed1060(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0xcf309012
    /// @custom:signature   Unresolved_cf309012() public view returns (bool)
    function Unresolved_cf309012() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0xe45f2f2a
    /// @custom:signature   Unresolved_e45f2f2a(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_e45f2f2a(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        uint256 var_j = var_j + 0x0120;
        return keccak256(memory[var_j + 0x20:var_j + 0x20 + var_l]);
    }
    
    /// @custom:selector    0xf33eeca3
    /// @custom:signature   Unresolved_f33eeca3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f33eeca3(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg2 <= 0xffffffffffffffff);
        require(0x64ddef79687642483fa2c659b4cc5bd41977b2a4 == msg.sender, CustomError_30cd7471());
        require(store_c, CustomError_254f6ab2());
        require(arg0 == unresolved_900cf0cf, CustomError_254f6ab2());
        require(storage_map_h[msg.sender] - unresolved_900cf0cf, CustomError_7c9a1cf9());
        uint256 var_d = 0x40 + var_d;
        require(var_f, CustomError_caa03ea5());
        require(arg1 >= block.timestamp, CustomError_1f3e0de8());
        if (block.timestamp <= 0x012c + block.timestamp) {
            require(arg1 <= 0x012c + block.timestamp, CustomError_1f3e0de8());
            require(msg.data[0x04 + arg2 + 0x80] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x80]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg2 + msg.data[0x04 + arg2 + 0x80]) <= msg.data.length - msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x80]]);
            require(memory[0x20]);
            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_d + ret0.length - var_d >= 0x20);
            require(msg.data[0x04 + arg2 + 0x80] < msg.data.length - (0x04 + arg2) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x80]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg2 + msg.data[0x04 + arg2 + 0x80]) <= msg.data.length - msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x80]]);
            require(0 <= 0x20);
            require(0x20 > msg.data[0x04 + arg2 + msg.data[0x04 + arg2 + 0x80]], CustomError_1f3e0de8());
        }
    }
    
    /// @custom:selector    0xec046842
    /// @custom:signature   votedEpoch(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function votedEpoch(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_h[arg0];
    }
    
    /// @custom:selector    0xe168c3ec
    /// @custom:signature   votes() public view returns (bool)
    function votes() public view returns (bool) {
        return uint8(store_d / 0x0100);
    }
}