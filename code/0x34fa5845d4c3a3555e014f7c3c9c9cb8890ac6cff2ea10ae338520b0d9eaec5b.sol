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
    
    bytes32 store_b; // storage slot: 0x00
    bytes32 store_a; // storage slot: 0x01
    bytes32 store_c; // storage slot: 0x02
    bytes32 store_j; // storage slot: 0x03
    bytes32 store_k; // storage slot: 0x04
    address[] public oracles; // storage slot: 0x05
    address public largeOracle; // storage slot: 0x06
    bytes32 store_g; // storage slot: 0x06
    uint64 public oracleNonce; // storage slot: 0x07
    address store_l; // storage slot: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
    bytes32 store_n; // storage slot: 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
    uint8 store_m; // storage slot: 0x4910fdfa16fed3260ed0e7147f7cc6da11a60208b5b9406d12a635614ffd9143
    
    mapping(uint64 => bytes32) storage_map_d; // storage slot: 0x08
    mapping(uint256 => bytes32) storage_map_i; // storage slot: 0x09
    
    event Deposit(uint64, bytes21, uint256);
    event Event_bc7cd75a();
    
    /// @custom:selector    0x073b1422
    /// @custom:signature   deposit(bytes21 arg0) public payable
    /// @param              arg0 ["uint168", "bytes21", "int168"]
    function deposit(bytes21 arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 == (arg0 & 0xffffffffffffffffffffffffffffffffffffffffff0000000000000000000000));
        require(store_a <= msg.value, "Invalid deposit amount");
        if (0 < 0x15) {
            require((0xff00000000000000000000000000000000000000000000000000000000000000 & arg0 << 0xf8) == 0, "Invalid destination");
            if (uint64(store_b / 0x010000) <= 0xfffffffffffffffe) {
                store_b = uint64(uint64(store_b / 0x010000) + 0x01) * 0x010000 | 0xffffffffffffffffffffffffffffffffffffffffffff0000000000000000ffff & store_b;
                emit Deposit(uint64(store_b / 0x010000), arg0 & 0xffffffffffffffffffffffffffffffffffffffffff0000000000000000000000, msg.value);
            }
        }
    }
    
    /// @custom:selector    0x593777b5
    /// @custom:signature   depositMaximum() public view returns (uint256)
    function depositMaximum() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x744d49cc
    /// @custom:signature   depositMinimum() public view returns (uint256)
    function depositMinimum() public view returns (uint256) {
        return store_a;
    }
    
    /// @custom:selector    0xde35f5cb
    /// @custom:signature   depositNonce() public view returns (uint64)
    function depositNonce() public view returns (uint64) {
        return uint64(store_b / 0x010000);
    }
    
    /// @custom:selector    0x4bd2d7f9
    /// @custom:signature   epochs(uint64 arg0) public view returns (uint256)
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    function epochs(uint64 arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_d[arg0];
    }
    
    /// @custom:selector    0xed72eb24
    /// @custom:signature   getOracleSize() public view returns (uint256)
    function getOracleSize() public view returns (uint256) {
        return oracles;
    }
    
    /// @custom:selector    0xdfbc6269
    /// @custom:signature   largeOracleNonce() public view returns (uint64)
    function largeOracleNonce() public view returns (uint64) {
        return uint64(store_g / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0xdde4d950
    /// @custom:signature   processedWithdrawals(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function processedWithdrawals(uint256 arg0) public view returns (uint256) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        return storage_map_i[arg0];
    }
    
    /// @custom:selector    0x2333ad8b
    /// @custom:signature   Unresolved_2333ad8b(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_2333ad8b(uint64 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        if (!msg.value && (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80 && (arg1 <= 0xffffffffffffffff && (0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg1] <= 0xffffffffffffffff && 0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04)))))) {
            require(arg3 <= 0xffffffffffffffff);
        }
        revert();
    }
    
    /// @custom:selector    0x465c4d15
    /// @custom:signature   Unresolved_465c4d15(uint64 arg0, address arg1, uint256 arg2, uint32 arg3, uint256 arg4) public
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_465c4d15(uint64 arg0, address arg1, uint256 arg2, uint32 arg3, uint256 arg4) public {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0xa0) {
            require(true);
            require(arg4 <= 0xffffffffffffffff);
            require(0x04 + arg4 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
            require(0x04 + arg4 + 0x20 + msg.data[0x04 + arg4] <= 0x04 + (msg.data.length - 0x04));
            if (store_j <= type(uint256).max - arg2) {
                require(store_j + arg2 <= store_k, "Unable to withdraw amount");
                bytes var_i = sha256();
                if (memory[0x20]) {
                    uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (var_g + ret0.length - var_g >= 0x20 && 0x41 >= 0x41) {
                        require(0 <= 0x41);
                        require(0x41 <= msg.data[0x04 + arg4]);
                        if (0 < oracles && (0 != oracles && var_m >> 0xff <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe4)) {
                            if ((var_m & 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                                if (uint8((var_m >> 0xff) + 0x1b) != 0x1b) {
                                    uint256 var_g = 0x20 + var_g;
                                    require(memory[0x20]);
                                }
                            } else {
                                if (0 <= 0x04 && 0x03 <= 0x04) {
                                    if (0x03 != 0) {
                                        if (0x01 <= 0x04 && 0x03 <= 0x04) {
                                            require(0x03 != 0x01, "ECDSA: invalid signature");
                                            if (0x02 <= 0x04 && 0x03 <= 0x04) {
                                                require(0x03 != 0x02, "ECDSA: invalid signature length");
                                                if (0x03 <= 0x04) {
                                                    require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                                }
                                            }
                                        }
                                    } else {
                                        if (0 < oracles) {
                                            require(oracles[0].field_0.field_0 == 0, "Could not verify signature");
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                revert();
            }
        }
        revert();
    }
    
    /// @custom:selector    0x61241110
    /// @custom:signature   Unresolved_61241110(uint64 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint64", "bytes8", "int64"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_61241110(uint64 arg0, address arg1, uint256 arg2) public pure {
        revert();
    }
    
    /// @custom:selector    0xb81f853c
    /// @custom:signature   Unresolved_b81f853c(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b81f853c(uint256 arg0, address arg1) public {
        if (!msg.value && (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40 && (arg0 <= 0xffffffffffffffff && (0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg0] <= 0xffffffffffffffff && 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04)))))) {
            require(address(this) != 0x6191d13860d792487bbd89e63e4c877dbb56d397, "must be through delegatecall");
            require(store_l == 0x6191d13860d792487bbd89e63e4c877dbb56d397, "must be through active proxy");
            bytes var_g = sha256();
            if (memory[0x20]) {
                uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_e + ret0.length - var_e >= 0x20) {
                    if (largeOracle.code.length) {
                        (bool success, bytes memory ret0) = address(largeOracle).Unresolved_a7c5b111(var_g); // staticcall
                        if (success) {
                            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_e + ret0.length - var_e >= 0x20) {
                                require(var_g, "Invalid signature");
                                if (0 <= 0xffffffffffffffff) {
                                    if (!store_m) {
                                        require(arg1.code.length);
                                        (bool success, bytes memory ret0) = address(arg1).proxiableUUID(); // staticcall
                                        if (!success) {
                                            require(success, "ERC1967Upgrade: new implementation is not UUPS");
                                            require(0 == 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc, "ERC1967Upgrade: unsupported proxiableUUID");
                                            require(address(0x1544).code.length > 0, "ERC1967: new implementation is not a contract");
                                            store_n = 0x1544 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
                                            emit Event_bc7cd75a(0x1544);
                                            if (var_q > 0 && var_q > 0) {
                                                uint256 var_e = 0x60 + var_e;
                                                require(address(0x1544).code.length > 0, "Address: delegate call to non-contract");
                                                (bool success, bytes memory ret0) = address(0x1544).Unresolved_(memory[var_e:var_e + (var_e + var_q - var_e)]); // delegatecall
                                                if (ret0.length == 0) {
                                                    if (!success) {
                                                        require(var_s > 0, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                                    }
                                                } else {
                                                    require(success);
                                                }
                                            }
                                        } else {
                                            uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                            require(var_e + ret0.length - var_e >= 0x20);
                                            require(var_g == 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc, "ERC1967Upgrade: unsupported proxiableUUID");
                                            require(arg1.code.length > 0, "ERC1967: new implementation is not a contract");
                                            store_n = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
                                            emit Event_bc7cd75a(arg1);
                                            if (var_g > 0) {
                                                uint256 var_e = 0x60 + var_e;
                                                revert("Address: delegate call to non-contract");
                                            }
                                            revert("ERC1967Upgrade: new implementation is not UUPS");
                                        }
                                    } else {
                                        require(arg1.code.length > 0, "ERC1967: new implementation is not a contract");
                                        store_n = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_n;
                                    }
                                }
                            }
                        }
                    }
                    revert();
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xf358ec61
    /// @custom:signature   Unresolved_f358ec61(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f358ec61(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0xb2b22a85
    /// @custom:signature   withdrawMaximum() public view returns (uint256)
    function withdrawMaximum() public view returns (uint256) {
        return store_k;
    }
    
    /// @custom:selector    0xe0acac7f
    /// @custom:signature   withdrawSum() public view returns (uint256)
    function withdrawSum() public view returns (uint256) {
        return store_j;
    }
}