// heimdall 0.9.2 (decompile), runtime code of 0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac, read at block 26,590,000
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
    uint256 public constant unresolved_72825a67 = 7776000;
    uint256 public constant unresolved_8e3c547c = 1;
    uint256 public constant unresolved_9310c39d = 2;
    uint256 public constant unresolved_c95aac1e = 0;
    uint256 public constant unresolved_da5d29f9 = 3;
    
    address public enclave; // storage slot: 0x00
    address public heir; // storage slot: 0x01
    bytes32 store_f; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x02
    address public client; // storage slot: 0x03
    bytes32 store_h; // storage slot: 0x04
    uint64 public lastSpend; // storage slot: 0x05
    bytes32 store_g; // storage slot: 0x06
    
    
    /// @custom:selector    0xfc7e045a
    /// @custom:signature   genesisChainId() public view returns (uint256)
    function genesisChainId() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (!uint8(store_f / 0x0100000000000000000000000000000000000000000000000000000000)) {
            if (msg.data[0x04 + arg1] == 0x82) {
                require(0 <= 0x41);
                require(0x41 <= msg.data[0x04 + arg1]);
                require(0x41 <= 0x82);
                require(0x82 <= msg.data[0x04 + arg1]);
                if (msg.data[0x41 + (0x04 + arg1 + 0x20) + 0x40] >= 0x1b) {
                    require(memory[0x20]);
                    if (client == 0) {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                } else {
                    if (uint8(msg.data[0x41 + (0x04 + arg1 + 0x20) + 0x40])) {
                        require(0x1b + uint8(msg.data[0x41 + (0x04 + arg1 + 0x20) + 0x40]) > 0xff);
                    }
                }
                if (client == 0) {
                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        } else {
            if (msg.data[0x04 + arg1] == 0x41) {
                if (msg.data[0x04 + arg1 + 0x20 + 0x40] >= 0x1b) {
                    require(msg.data[0x04 + arg1 + 0x20 + 0x20] > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
                    if (0 == client) {
                        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                } else {
                    if (uint8(msg.data[0x04 + arg1 + 0x20 + 0x40])) {
                        require(0x1b + uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]) > 0xff);
                    }
                }
            } else {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x2466cbe2
    /// @custom:signature   Unresolved_2466cbe2(bool arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_2466cbe2(bool arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view returns (uint256) {
        require(arg0 == uint8(arg0));
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        uint256 var_b = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
        uint256 var_a = 0x0100 + var_a;
        if (block.chainid - store_c) {
            uint256 var_a = 0xc0 + var_a;
        }
        uint256 var_a = 0x62 + var_a;
        return keccak256(memory[0x20 + var_a:0x20 + var_a + var_b]);
    }
    
    /// @custom:selector    0x37b44080
    /// @custom:signature   Unresolved_37b44080(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_37b44080(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        uint256 var_e = 0x80 + var_e;
        if (block.chainid - store_c) {
            uint256 var_e = 0xc0 + var_e;
        }
        uint256 var_e = 0x62 + var_e;
        return keccak256(memory[0x20 + var_e:0x20 + var_e + var_n]);
    }
    
    /// @custom:selector    0x5706a032
    /// @custom:signature   Unresolved_5706a032(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_5706a032(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x865cc004
    /// @custom:signature   Unresolved_865cc004(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_865cc004(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x9ae5be5a
    /// @custom:signature   Unresolved_9ae5be5a() public view returns (uint64)
    function Unresolved_9ae5be5a() public view returns (uint64) {
        return uint64(store_f / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x9d414b87
    /// @custom:signature   Unresolved_9d414b87() public view returns (bool)
    function Unresolved_9d414b87() public view returns (bool) {
        return uint8(store_f / 0x0100000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0xb2d12675
    /// @custom:signature   Unresolved_b2d12675(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_b2d12675(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xc0c3a6b4
    /// @custom:signature   Unresolved_c0c3a6b4(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c0c3a6b4(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg4 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xc8c149c3
    /// @custom:signature   Unresolved_c8c149c3(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c8c149c3(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        if (block.chainid - store_c) {
            uint256 var_g = 0xc0 + var_g;
            return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
        } else {
            return store_g;
        }
    }
    
    /// @custom:selector    0xfd189e10
    /// @custom:signature   Unresolved_fd189e10(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fd189e10(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 <= 0xffffffffffffffff);
    }
}