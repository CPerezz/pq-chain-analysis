// heimdall 0.9.2 (decompile), runtime code of 0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a, read at block 26,590,000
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
    uint256 public constant proxiableUUID = 3963877391197344453575983046348115674221700746820753546331534351508065746944;
    uint256 public constant unresolved_b0d691fe = 547733466371960611141041528242004465362790066057;
    
    bytes32 store_d; // storage slot: 0x00
    uint8 store_g; // storage slot: 0x00
    uint8 store_b; // storage slot: 0x4910fdfa16fed3260ed0e7147f7cc6da11a60208b5b9406d12a635614ffd9143
    address store_a; // storage slot: var_a
    address store_e; // storage slot: var_e
    bytes32 store_c; // storage slot: var_a
    bytes32 store_f; // storage slot: var_e
    
    event Event_47e55c76();
    event Event_7f26b83f();
    event Event_bc7cd75a();
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x150b7a0200000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x150b7a0200000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return 0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x3659cfe6
    /// @custom:signature   Unresolved_3659cfe6(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3659cfe6(address arg0) public {
        require(true);
        require(address(this) - 0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a, "Function must be called through delegatecall");
        require(store_a == 0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a, "Function must be called through active proxy");
        require(address(this) == msg.sender, "only owner");
        if (!store_b) {
            (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
            if (!success) {
                require(success, "ERC1967Upgrade: new implementation is not UUPS");
                uint256 var_a = var_a;
                require(0 == var_a, "ERC1967Upgrade: unsupported proxiableUUID");
                require(address(0x04cb).code.length, "ERC1967: new implementation is not a contract");
                store_c = 0x04cb | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                emit Event_bc7cd75a(0x04cb);
                if (var_e > 0 && var_e > 0) {
                    uint256 var_c = 0x60 + var_c;
                    (bool success, bytes memory ret0) = address(0x04cb).Unresolved_(memory[var_c:var_c + (var_e + var_c - var_c)]); // delegatecall
                    if (ret0.length == 0) {
                        if (!success) {
                            require(var_h, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                        } else {
                            if (!(0 - var_h)) {
                                require(address(0x04cb).code.length, "Address: call to non-contract");
                            }
                        }
                    } else {
                        require(success);
                        if (!(0 - var_k)) {
                            require(address(0x04cb).code.length, "Address: call to non-contract");
                        }
                    }
                }
            } else {
                uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                require(var_c + ret0.length - var_c >= 0x20);
                uint256 var_a = var_a;
                require(var_k == var_a, "ERC1967Upgrade: unsupported proxiableUUID");
                require(arg0.code.length, "ERC1967: new implementation is not a contract");
                store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
                emit Event_bc7cd75a(arg0);
                revert("ERC1967Upgrade: new implementation is not UUPS");
            }
        } else {
            require(arg0.code.length, "ERC1967: new implementation is not a contract");
            store_c = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c;
        }
    }
    
    /// @custom:selector    0x3a871cdd
    /// @custom:signature   Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_3a871cdd(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 == msg.sender, "account: not from EntryPoint");
        require(msg.data[0x04 + arg0 + 0x0140] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0140]]);
        if (var_g <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            require(memory[0x20]);
        } else {
            if (0x03 <= 0x04) {
                if (0x03 <= 0x04) {
                    if (0x03 <= 0x04) {
                        require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                        revert("ECDSA: invalid signature length");
                    }
                    revert("ECDSA: invalid signature");
                }
                if (0 == address(store_d / 0x010000)) {
                    return 0;
                } else {
                    if (arg2) {
                        payable(address(msg.sender)).transfer(arg2);
                    }
                    return 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x47e1da2a
    /// @custom:signature   Unresolved_47e1da2a(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_47e1da2a(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x4a58db19
    /// @custom:signature   Unresolved_4a58db19() public payable
    function Unresolved_4a58db19() public payable {
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_b760faf9{ value: msg.value }(address(this)); // call
        require(success);
    }
    
    /// @custom:selector    0x4d44560d
    /// @custom:signature   Unresolved_4d44560d(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4d44560d(address arg0, uint256 arg1) public {
        require(true);
        require(address(this) == msg.sender, "only owner");
        require(address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).code.length);
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_205c2878(arg0); // call
        require(success);
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            require(address(this) - 0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a, "Function must be called through delegatecall");
            require(store_e == 0x8df6945c5b70b7c7c1a0a95fd38c26963bb8915a, "Function must be called through active proxy");
            require(address(this) == msg.sender, "only owner");
            if (!store_b) {
                (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
                if (!success) {
                    require(success, "ERC1967Upgrade: new implementation is not UUPS");
                    uint256 var_e = var_e;
                    require(0x01 == var_e, "ERC1967Upgrade: unsupported proxiableUUID");
                    require(address(0x0837).code.length, "ERC1967: new implementation is not a contract");
                    store_f = 0x0837 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                    emit Event_bc7cd75a(0x0837);
                    if (var_f > 0 && var_f > 0) {
                        uint256 var_a = 0x60 + var_a;
                        (bool success, bytes memory ret0) = address(0x0837).Unresolved_(memory[var_a:var_a + (var_f + var_a - var_a)]); // delegatecall
                        if (ret0.length == 0) {
                            if (!success) {
                                require(var_i, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            } else {
                                if (!(0 - var_i)) {
                                    require(address(0x0837).code.length, "Address: call to non-contract");
                                }
                            }
                        } else {
                            require(success);
                            if (!(0 - var_l)) {
                                require(address(0x0837).code.length, "Address: call to non-contract");
                            }
                        }
                    }
                } else {
                    uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                    require(var_a + ret0.length - var_a >= 0x20);
                    uint256 var_e = var_e;
                    require(var_l == var_e, "ERC1967Upgrade: unsupported proxiableUUID");
                    require(arg0.code.length, "ERC1967: new implementation is not a contract");
                    store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
                    emit Event_bc7cd75a(arg0);
                    revert("ERC1967Upgrade: new implementation is not UUPS");
                }
            } else {
                require(arg0.code.length, "ERC1967: new implementation is not a contract");
                store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
            }
        }
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return address(store_d / 0x010000);
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 == msg.sender, "account: not Owner or EntryPoint");
        require(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 == msg.sender, "account: not Owner or EntryPoint");
        payable(address(arg0)).transfer(arg1);
        require(success);
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(true);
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
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   Unresolved_c4d66de8(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c4d66de8(address arg0) public {
        require(true);
        require(uint8(store_d / 0x0100), "Initializable: contract is already initialized");
        require(0x01 == store_g, "Initializable: contract is already initialized");
        store_d = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_d;
        store_d = 0x010000 * arg0 | 0xffffffffffffffffffff0000000000000000000000000000000000000000ffff & store_d;
        emit Event_47e55c76(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789, address((0x010000 * arg0 | 0xffffffffffffffffffff0000000000000000000000000000000000000000ffff & store_d) / 0x010000));
        if (!uint8(store_d / 0x0100)) {
            store_d = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_d;
            emit Event_7f26b83f(0x01);
        }
    }
    
    /// @custom:selector    0xd087d288
    /// @custom:signature   Unresolved_d087d288() public returns (uint256)
    function Unresolved_d087d288() public returns (uint256) {
        (bool success, bytes memory ret0) = address(0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789).Unresolved_35567e1a(address(this)); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        return var_f;
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(true);
    }
}