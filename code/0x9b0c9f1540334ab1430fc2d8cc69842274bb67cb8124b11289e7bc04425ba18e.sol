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
    uint256 public constant unresolved_3079f3c2 = 109205255109826913539116381491439925978212515085150236566423511731016412756245;
    uint256 public constant unresolved_3644e515 = 96247309460757155842804645370559892984280386731476363168822586881012436471917;
    uint256 public constant unresolved_5d9bab98 = 64995187436026168593192053410976735691998216776711079925023591417278048439961;
    uint256 public constant unresolved_64242887 = 98489630455612435693443624219314053857054015056698498909589943446039757538716;
    uint256 public constant unresolved_e93abc55 = 65536814509791638206923210778444103667856348011692478211788315684705596066489;
    
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    bytes32 store_f; // storage slot: 0x01
    uint8 store_g; // storage slot: 0x01
    bytes store_c; // storage slot: 0x02
    
    mapping(address => uint8) storage_map_e; // storage slot: 0x03
    mapping(address => bytes32) storage_map_a; // storage slot: 0x04
    mapping(address => uint256) public unresolved_f67c3b8e; // storage slot: 0x05
    mapping(address => bytes32) storage_map_d; // storage slot: 0x06
    
    error AlreadyEnabled();
    event Event_09a87767();
    event PauseSet(bool);
    event TokenEnabled(address, uint256);
    
    /// @custom:selector    0x98afdfe3
    /// @custom:signature   enabled(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function enabled(address arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0x2dd85341
    /// @custom:signature   Unresolved_2dd85341(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_2dd85341(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(storage_map_a[arg0].field_0, CustomError_7ea8ac56());
        uint256 var_g = 0x20 + var_g + 0x60;
        require(msg.data[0x04 + arg1] == store_c, CustomError_d653288f());
        if (0 >= msg.data[0x04 + arg1]) {
            if (unresolved_affed0e0 <= unresolved_affed0e0 + 0x01) {
                unresolved_affed0e0 += 0x01;
                storage_map_d[arg0] = !storage_map_d[arg0].field_0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0];
                emit Event_09a87767(arg0, storage_map_d[arg0].field_0);
            }
        } else {
            if (0 < msg.data[0x04 + arg1]) {
                require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) - 0x1f);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] <= 0xffffffffffffffff);
                require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]] == 0x41, CustomError_d653288f());
                require(0 <= 0x20);
                require(0x20 <= msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                if (0x20 >= 0x20) {
                    require(0x20 <= 0x40);
                    require(0x40 <= msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                } else {
                    require(0x20 <= 0x40);
                    require(0x40 <= msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]);
                    if (0x20 < 0x20 && 0x40 < msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20]]) {
                        require(msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_d653288f());
                        uint256 var_g = 0x20 + var_g;
                        address var_s = ecrecover(keccak256(memory[0x20 + var_g:0x20 + var_g + var_k]), uint8(msg.data[0x40 + (0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20)] >> 0xf8 << 0xf8 >> 0xf8), msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20], msg.data[0x04 + arg1 + 0x20 + msg.data[0x04 + arg1 + 0x20] + 0x20 + 0x20]);
                        require(!memory[0x20], CustomError_d653288f());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_e[arg0].field_0;
    }
    
    /// @custom:selector    0x42f4264f
    /// @custom:signature   Unresolved_42f4264f(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_42f4264f(address arg0) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80);
        require(true);
    }
    
    /// @custom:selector    0x561e8319
    /// @custom:signature   Unresolved_561e8319(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_561e8319(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        uint256 var_d = 0x20 + var_d + 0x40;
        require(msg.data[0x04 + arg0] == store_c, CustomError_d653288f());
        if (0 >= msg.data[0x04 + arg0]) {
            if (unresolved_affed0e0 <= unresolved_affed0e0 + 0x01) {
                unresolved_affed0e0 += 0x01;
                store_f = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_f;
                emit PauseSet(0);
            }
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x1f);
                require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
                require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == 0x41, CustomError_d653288f());
                require(0 <= 0x20);
                require(0x20 <= msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                if (0x20 >= 0x20) {
                    require(0x20 <= 0x40);
                    require(0x40 <= msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                } else {
                    require(0x20 <= 0x40);
                    require(0x40 <= msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                    if (0x20 < 0x20 && 0x40 < msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) {
                        require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_d653288f());
                        uint256 var_d = 0x20 + var_d;
                        address var_q = ecrecover(keccak256(memory[0x20 + var_d:0x20 + var_d + var_h]), uint8(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20)] >> 0xf8 << 0xf8 >> 0xf8), msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20], msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 + 0x20]);
                        require(!memory[0x20], CustomError_d653288f());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_g;
    }
    
    /// @custom:selector    0x7ab8119e
    /// @custom:signature   Unresolved_7ab8119e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ab8119e(address arg0) public view returns (bool) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        return storage_map_d[arg0].field_0;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(storage_map_e[msg.sender].field_0, CustomError_30cd7471());
        store_f = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_f;
        emit PauseSet(0x01);
    }
    
    /// @custom:selector    0xaffe39c1
    /// @custom:signature   Unresolved_affe39c1() public view returns (bytes memory)
    function Unresolved_affe39c1() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_c);
        return abi.encodePacked(var_a + 0x20 - var_a, var_f);
    }
    
    /// @custom:selector    0xcf9e41ef
    /// @custom:signature   Unresolved_cf9e41ef(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_cf9e41ef(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(!storage_map_a[arg0].field_0, CustomError_f2a5f75a());
            require(arg1 != 0, CustomError_7401d931());
            require(arg0.code.length != 0, CustomError_7401d931());
            uint256 var_h = 0x20 + var_h + 0x80;
            require(msg.data[0x04 + arg2] == store_c, CustomError_d653288f());
            if (0 >= msg.data[0x04 + arg2]) {
                if (unresolved_affed0e0 <= unresolved_affed0e0 + 0x01) {
                    unresolved_affed0e0 += 0x01;
                    storage_map_a[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
                    unresolved_f67c3b8e[arg0] = arg1;
                    emit TokenEnabled(arg0, arg1);
                }
            } else {
                if (0 < msg.data[0x04 + arg2]) {
                    require(msg.data[0x04 + arg2 + 0x20] < msg.data.length - (0x04 + arg2 + 0x20) - 0x1f);
                    require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] <= 0xffffffffffffffff);
                    require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 <= msg.data.length - msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                    require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]] == 0x41, CustomError_d653288f());
                    require(0 <= 0x20);
                    require(0x20 <= msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                    if (0x20 >= 0x20) {
                        require(0x20 <= 0x40);
                        require(0x40 <= msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                    } else {
                        require(0x20 <= 0x40);
                        require(0x40 <= msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]);
                        if (0x20 < 0x20 && 0x40 < msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20]]) {
                            require(msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_d653288f());
                            uint256 var_h = 0x20 + var_h;
                            address var_t = ecrecover(keccak256(memory[0x20 + var_h:0x20 + var_h + var_l]), uint8(msg.data[0x40 + (0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20)] >> 0xf8 << 0xf8 >> 0xf8), msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20], msg.data[0x04 + arg2 + 0x20 + msg.data[0x04 + arg2 + 0x20] + 0x20 + 0x20]);
                            require(!memory[0x20], CustomError_d653288f());
                        }
                    }
                }
            }
        }
        revert();
    }
}