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
    uint256 public constant EXIT_FEE_RECIPIENT = 741471764291447221810382888413936138170280096455;
    uint256 public constant EXIT_FEE_WEI = 100000000000000;
    uint256 public constant PROTOCOL_OPERATOR = 297848101064270187143289614843247545907934923297;
    uint256 public constant unresolved_2f788c29 = 101180732290696746910903461846553667681906784140400705040533712939258814342267;
    
    string public unresolved_06fdde03; // storage slot: 0x00
    string public unresolved_95d89b41; // storage slot: 0x01
    bytes32[] store_f; // storage slot: 0x07
    bytes32[] store_h; // storage slot: 0x09
    uint256 store_i; // storage slot: var_a
    
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x02
    mapping(uint256 => uint256) storage_map_e; // storage slot: 0x03
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0x04
    mapping(address => mapping(address => bytes32)) storage_map_d; // storage slot: 0x05
    mapping(bytes32 => bytes32) storage_map_j; // storage slot: 0x0a
    
    error CustomError_00000000();
    event Event_17307eab();
    event Event_8c5be1e5();
    event Event_f8e1a15a();
    event Transfer(address, address, uint256);
    event Unwrapped(uint256, address, uint256);
    event Wrapped(uint256, address, uint256);
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x4906490600000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x4906490600000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            if (0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
                return 0x80ac58cd00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
            } else {
                return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
            }
        }
    }
    
    /// @custom:selector    0x081812fc
    /// @custom:signature   Unresolved_081812fc(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_081812fc(uint256 arg0) public view returns (address) {
        require(storage_map_b[arg0].field_0, CustomError_7e273289());
        return storage_map_c[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public {
        require(true);
        storage_map_c[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg1];
        if (msg.sender) {
            require(storage_map_b[arg1].field_0, CustomError_7e273289());
            require(storage_map_b[arg1].field_0.field_0 != msg.sender, CustomError_a9fbf51f());
            require(storage_map_d[storage_map_b[arg1].field_0.field_0][msg.sender].field_0, CustomError_a9fbf51f());
            if (0x01) {
                emit Event_8c5be1e5(storage_map_d[storage_map_b[arg1].field_0.field_0][msg.sender].field_0.field_0, arg0, arg1);
            }
        }
        storage_map_c[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg1];
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        if (0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0 != address(this)) {
            if (0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0 != address(this)) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0xac7590f675a433a44b9477f4254754d32085428b654675a45ba3d2ad2d7a0a60;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
            } else {
                return 0xac7590f675a433a44b9477f4254754d32085428b654675a45ba3d2ad2d7a0a60;
            }
        }
    }
    
    /// @custom:selector    0x42842e0e
    /// @custom:signature   Unresolved_42842e0e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42842e0e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6352211e
    /// @custom:signature   Unresolved_6352211e(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6352211e(uint256 arg0) public view returns (address) {
        require(storage_map_b[arg0].field_0, CustomError_7e273289());
        return storage_map_b[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        require(arg0, CustomError_89c62b64());
        return storage_map_e[arg0];
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_f & 0x01) - (store_f >> 0x01 < 0x20) && (store_f & 0x01) - (store_f >> 0x01 < 0x20)) {
            require(0x01 <= 0x1f, CustomError_b3512b0c());
            uint256 var_e = msg.data[msg.data.length:msg.data.length + 0x20];
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)) - var_a, block.chainid, address(this), 0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)))) - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x921e34f0
    /// @custom:signature   Unresolved_921e34f0(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_921e34f0(uint256 arg0) public view returns (uint256) {
        require(storage_map_b[arg0].field_0, CustomError_7e273289());
        return 0;
    }
    
    /// @custom:selector    0xa22cb465
    /// @custom:signature   Unresolved_a22cb465(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a22cb465(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender, CustomError_a9fbf51f());
        require(arg0, CustomError_5b08ba18());
        storage_map_d[msg.sender][arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[msg.sender][arg0];
        emit Event_17307eab(msg.sender, arg0, arg1);
    }
    
    /// @custom:selector    0xb88d4fde
    /// @custom:signature   Unresolved_b88d4fde(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b88d4fde(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xc87b56dd
    /// @custom:signature   Unresolved_c87b56dd(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c87b56dd(uint256 arg0) public view {
        require(storage_map_b[arg0].field_0, CustomError_7e273289());
    }
    
    /// @custom:selector    0xca93aae9
    /// @custom:signature   Unresolved_ca93aae9(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ca93aae9(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xdf176317
    /// @custom:signature   Unresolved_df176317(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint64", "bytes8", "int64"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_df176317(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint64 arg5, uint256 arg6) public {
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] - (0x20 + (0x04 + arg2)) >= 0xc0);
        require(0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] - (0x20 + (0x04 + arg2)) >= 0xa0);
        if (!(var_b + 0xa0 < var_b | var_b + 0xa0 > 0xffffffffffffffff)) {
            uint256 var_b = var_b + 0xa0;
            require(msg.data[0x20 + (0x04 + arg2)] == address(msg.data[0x20 + (0x04 + arg2)]));
            require(msg.data[0x20 + (0x04 + arg2) + 0x80] == uint64(msg.data[0x20 + (0x04 + arg2) + 0x80]));
            require(msg.data[0x20 + (0x04 + arg2) + 0xa0] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0] + 0x1f < 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]);
            if (msg.data[0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0]] <= 0xffffffffffffffff && !(var_b + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0]] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_b | var_b + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0]] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
                uint256 var_b = var_b + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0]] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0] + msg.data[0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0]] + 0x20 <= 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2]);
                uint256 var_i = msg.data[0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0] + 0x20:0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0] + 0x20 + msg.data[0x20 + (0x04 + arg2) + msg.data[0x20 + (0x04 + arg2) + 0xa0]]];
                require(address(var_k) == msg.sender, CustomError_c0ee95bb());
                require(var_l == arg0, CustomError_6c259b5d());
                require(var_m == arg1, CustomError_4c991078());
                require(uint64(var_n) > block.timestamp, CustomError_34d2712a());
                uint256 var_b = 0x80 + var_b;
                require(!storage_map_j[keccak256(memory[0x20 + var_b:0x20 + var_b + var_k])].field_0, CustomError_20e4708d());
                uint256 var_b = 0xc0 + (0x20 + var_b);
                if (0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0 == address(this)) {
                    uint256 var_b = 0xc0 + var_b;
                    if (var_aj <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_b = var_b + 0x20;
                        require(memory[0x20]);
                    } else {
                        if (0x03 <= 0x03) {
                            if (0x03 <= 0x03) {
                                if (0x03 <= 0x03) {
                                    require(0x03 > 0x03, CustomError_d78bce0c());
                                    revert CustomError_fce698f7();
                                }
                                revert CustomError_f645eedf();
                            }
                            require(0 == 0x342bf88482af5e58c8e2868cd8366d4e571c0a21, CustomError_2e53e0ff());
                            storage_map_j[keccak256(memory[0x20 + var_b:0x20 + var_b + var_k])] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[keccak256(memory[0x20 + var_b:0x20 + var_b + var_k])];
                            require(msg.sender, CustomError_64a0ae92());
                            if (storage_map_b[arg0].field_0.field_0 != 0 && storage_map_d[storage_map_b[arg0].field_0.field_0][0].field_0) {
                                if (storage_map_d[storage_map_b[arg0].field_0.field_0][0].field_0) {
                                    require(storage_map_b[arg0].field_0, CustomError_7e273289());
                                    require(storage_map_b[arg0].field_0.field_0 != 0, CustomError_a9fbf51f());
                                    require(storage_map_d[storage_map_b[arg0].field_0.field_0][0].field_0, CustomError_a9fbf51f());
                                    emit Event_8c5be1e5(storage_map_d[storage_map_b[arg0].field_0.field_0][0].field_0.field_0, 0, arg0);
                                    storage_map_c[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_c[arg0];
                                    storage_map_e[storage_map_c[arg0].field_0.field_0] += type(uint256).max;
                                    storage_map_e[msg.sender] += 0x01;
                                    storage_map_b[arg0] = msg.sender | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_b[arg0];
                                    emit Transfer(storage_map_b[arg0].field_0.field_0, msg.sender, arg0);
                                    require(!storage_map_b[arg0].field_0.field_0, CustomError_73c6ac6e());
                                    emit Wrapped(arg0, msg.sender, 0);
                                    emit Event_f8e1a15a(arg0);
                                    store_i = 0x01;
                                } else {
                                    if (storage_map_d[storage_map_b[arg0].field_0.field_0][0].field_0.field_0) {
                                        revert CustomError_177e802f();
                                    } else {
                                        revert CustomError_7e273289();
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe985e9c5
    /// @custom:signature   Unresolved_e985e9c5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e985e9c5(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xde0e9a3e
    /// @custom:signature   unwrap(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function unwrap(uint256 arg0) public payable {
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        if (true | !0x5af3107a4000) {
            require(msg.value == 0x5af3107a4000, CustomError_e6bc77d0());
            payable(address(0x81e0be6b8c0d42871e8085664b71d111918eb2c7)).transfer(msg.value);
            revert CustomError_2c282455();
        }
    }
    
    /// @custom:selector    0xa20a00de
    /// @custom:signature   usedTransferItems(bytes32 arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function usedTransferItems(bytes32 arg0, uint256 arg1) public view returns (bool) {
        uint256 var_e = 0x80 + var_e;
        return storage_map_j[keccak256(memory[0x20 + var_e:0x20 + var_e + var_g])].field_0;
    }
    
    /// @custom:selector    0x0cc821fb
    /// @custom:signature   usedTransferTxHashes(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedTransferTxHashes(bytes32 arg0) public view returns (bool) {
        uint256 var_e = 0x80 + var_e;
        return storage_map_j[keccak256(memory[0x20 + var_e:0x20 + var_e + var_g])].field_0;
    }
}