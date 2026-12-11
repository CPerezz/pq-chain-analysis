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
    uint256 public constant ADDRESS_THIS = 498528235379373427059834267543739411708471878034;
    address public constant getMainStorage = 0xAddress(0x0000000000000000000000000000000000000000);
    uint256 public constant SESSION_TYPEHASH = 10027745391129989397044623400445812519776542347274101456795506561153319765106;
    bytes public constant unresolved_8129fc1c = ;
    address public constant unresolved_893d20e8 = 0xAddress(0x0000000000000000000000000000000000000000);
    
    bytes32[] store_c; // storage slot: 0x00
    uint256 public unresolved_d087d288; // storage slot: 0x7158cbedbeba9671e8706705bd603691dc529d25b5e555ce5ab60140ebba2b00
    
    mapping(address => bytes32) storage_map_d; // storage slot: 0x7158cbedbeba9671e8706705bd603691dc529d25b5e555ce5ab60140ebba2b01
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x7158cbedbeba9671e8706705bd603691dc529d25b5e555ce5ab60140ebba2b02
    
    error InsufficientBalance(uint256, uint256);
    event NonceConsumed(uint256);
    event SessionRevoked(uint256);
    event StorageInitialized();
    event ValidatorAdded(address);
    event ValidatorStatusUpdated(address, bool);
    
    /// @custom:selector    0x1485540f
    /// @custom:signature   readAndUpdateNonce(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function readAndUpdateNonce(address arg0) public returns (uint256) {
        require(true);
        require(address(this) == msg.sender, CustomError_49e27cff());
        require(0x01 == arg0, CustomError_11d5c560());
        unresolved_d087d288 += 0x01;
        emit NonceConsumed(unresolved_d087d288);
        return unresolved_d087d288;
    }
    
    /// @custom:selector    0xb9872085
    /// @custom:signature   revokeSession(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function revokeSession(uint256 arg0) public {
        require(address(this) == msg.sender, CustomError_49e27cff());
        storage_map_b[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        emit SessionRevoked(arg0);
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x150b7a0200000000000000000000000000000000000000000000000000000000) {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x150b7a0200000000000000000000000000000000000000000000000000000000;
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x05e3ea13
    /// @custom:signature   Unresolved_05e3ea13(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_05e3ea13(address arg0, uint256 arg1) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_a575ba1c());
        require(0 - arg0.code.length, CustomError_5b4cda16());
        uint256 var_c = var_c + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
        require(var_g <= 0x5fd3, CustomError_94289054());
        if (0x2d <= var_g + 0x2d) {
            uint256 var_c = 0x37 + (var_g + (0x20 + var_c));
            require(address(this).balance >= 0, CustomError_cf479181());
            require(0 - var_g, CustomError_4ca249dc());
            assembly { addr := create2(0, var_c + 0x20, var_g, keccak256(memory[0x20 + var_c:0x20 + var_c + var_g])) }
            require(!(!245 & ~!ret0.length));
            require(address(245), CustomError_b06ebf3d());
            address var_n = address(245);
            require(address(this).code.length);
            (bool success, bytes memory ret0) = address(address(this)).Unresolved_aca2490b(var_n); // call
            require(success);
            emit ValidatorAdded(address(245));
        }
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        uint256 var_a = var_a + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
        if (0 - address(this)) {
            if (msg.data[0x04 + arg1] >= 0x14) {
                require(0 <= 0x14);
                require(0x14 <= msg.data[0x04 + arg1]);
                if (0x14 >= 0x14) {
                    require(0x14 <= msg.data[0x04 + arg1]);
                    require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
                    address var_e = address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60);
                    require(address(this).code.length);
                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_4cf6ff04(var_e); // staticcall
                } else {
                    require(0x14 <= msg.data[0x04 + arg1]);
                    require(msg.data[0x04 + arg1] <= msg.data[0x04 + arg1]);
                    address var_e = address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60);
                    require(address(this).code.length);
                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_4cf6ff04(var_e); // staticcall
                    if (success) {
                        uint256 var_a = var_a + 0x80;
                        uint256 var_a = var_a + 0xc2;
                        if (address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60) + type(uint256).max) {
                            var_n = keccak256(memory[var_a + 0x20:var_a + 0x20 + var_k]);
                            require(address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60).code.length);
                            (bool success, bytes memory ret0) = address(address((msg.data[0x04 + arg1 + 0x20] & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000 & 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000) >> 0x60)).Unresolved_65a8613c(var_n); // staticcall
                        } else {
                            if (var_t <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                                uint256 var_a = var_a + 0x20;
                                require(memory[0x20]);
                            } else {
                                if (address(this) == 0) {
                                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                                } else {
                                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                                }
                            }
                        }
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                }
            } else {
                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
            }
        } else {
            return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x270b4e66
    /// @custom:signature   Unresolved_270b4e66(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_270b4e66(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(msg.sender == address(msg.data[0x04 + arg0 + 0x20]), CustomError_710c9497());
        require(msg.data[0x80 + (0x04 + arg0)] > block.timestamp, CustomError_2def1a76());
        require(msg.data[0x80 + (0x04 + arg0)] <= block.timestamp, CustomError_2def1a76());
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        uint256 var_b = msg.data[0x04 + arg0];
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(address(this)).Unresolved_9a8d38ba(var_b); // staticcall
        require(success);
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        require(msg.data[0x04 + arg0 + 0xa0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
        require(msg.data[0x04 + arg0 + 0xc0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]]);
    }
    
    /// @custom:selector    0x4da6d8e5
    /// @custom:signature   Unresolved_4da6d8e5(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_4da6d8e5(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x40 - (0x04 + arg1 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
        require(msg.sender == address(msg.data[0x04 + arg1 + 0x20]), CustomError_710c9497());
        require(msg.data[0x80 + (0x04 + arg1)] > block.timestamp, CustomError_2def1a76());
        require(msg.data[0x80 + (0x04 + arg1)] <= block.timestamp, CustomError_2def1a76());
        require(0x04 + arg1 + 0x60 - (0x04 + arg1 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg1 + 0x40] == address(msg.data[0x04 + arg1 + 0x40]));
        uint256 var_b = msg.data[0x04 + arg1];
        require(address(this).code.length);
        (bool success, bytes memory ret0) = address(address(this)).Unresolved_9a8d38ba(var_b); // staticcall
        require(success);
        require(0x04 + arg1 + 0x40 - (0x04 + arg1 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
        require(0x04 + arg1 + 0x60 - (0x04 + arg1 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg1 + 0x40] == address(msg.data[0x04 + arg1 + 0x40]));
        require(msg.data[0x04 + arg1 + 0xa0] < msg.data.length - (0x04 + arg1) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0xa0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg1 + msg.data[0x04 + arg1 + 0xa0]) <= msg.data.length - msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0xa0]]);
        require(msg.data[0x04 + arg1 + 0xc0] < msg.data.length - (0x04 + arg1) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0xc0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg1 + msg.data[0x04 + arg1 + 0xc0]) <= msg.data.length - msg.data[0x04 + arg1 + msg.data[0x04 + arg1 + 0xc0]]);
    }
    
    /// @custom:selector    0x52828a93
    /// @custom:signature   Unresolved_52828a93(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_52828a93(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public view returns (uint256) {
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == address(msg.data[0x04 + arg0 + 0x40]));
        require(msg.data[0x04 + arg0 + 0xa0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]);
        require(msg.data[0x04 + arg0 + 0xc0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]]);
        uint256 var_b = msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]):0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]]];
        uint256 var_a = 0x0140 + var_a;
        if (0x5752c77b08de5955a7144d31d482bb21fa372192 != address(this)) {
            if (0x5752c77b08de5955a7144d31d482bb21fa372192 != address(this)) {
                uint256 var_a = 0xc0 + var_a;
            }
        } else {
            if (block.chainid != 0x01) {
                uint256 var_a = 0xc0 + var_a;
            }
        }
        return keccak256(memory[var_a:var_a + 0x42]);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        if ((store_c & 0x01) - (store_c >> 0x01 < 0x20) && (store_c & 0x01) - (store_c >> 0x01 < 0x20)) {
            require(0x05 <= 0x1f, CustomError_b3512b0c());
            uint256 var_e = msg.data[msg.data.length:msg.data.length + 0x20];
            uint256 var_a = var_a + 0x20;
            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)) - var_a, block.chainid, address(this), 0, 0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (0x20 + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_k) + (var_a + 0xe0)))) - var_a, var_k, var_k, var_k);
        }
    }
    
    /// @custom:selector    0x893aa9f6
    /// @custom:signature   Unresolved_893aa9f6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_893aa9f6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_a575ba1c());
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && 0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]] <= 0xffffffffffffffff);
                    require(0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]]);
                    uint256 var_d = msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]):0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]]];
                    payable(address(address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]))).transfer(msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))]);
                    require(ret0.length == 0, CustomError_5c0dee5d());
                    require(success, CustomError_5c0dee5d());
                }
            }
        }
    }
    
    /// @custom:selector    0xaca2490b
    /// @custom:signature   Unresolved_aca2490b(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_aca2490b(address arg0, uint256 arg1) public {
        require(true);
        require(address(this) == msg.sender, CustomError_49e27cff());
        storage_map_d[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_d[arg0];
        emit ValidatorStatusUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0xb964fb25
    /// @custom:signature   Unresolved_b964fb25(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_b964fb25(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff) {
            uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg1]);
            if (0 >= msg.data[0x04 + arg1]) {
                uint256 var_b = 0x20 + var_b;
                uint256 var_b = 0x80 + (0x20 + var_b);
                if (0x5752c77b08de5955a7144d31d482bb21fa372192 != address(this)) {
                    if (0x5752c77b08de5955a7144d31d482bb21fa372192 != address(this)) {
                        uint256 var_b = 0xc0 + var_b;
                    }
                } else {
                    if (block.chainid != 0x01) {
                        uint256 var_b = 0xc0 + var_b;
                    }
                }
                return keccak256(memory[var_b:var_b + 0x42]);
            } else {
                if (0 < msg.data[0x04 + arg1]) {
                    require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + 0x20 - (msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)) >= 0x20);
                    require(msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)] == address(msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)]));
                    if (0 < msg.data[0x04 + arg1]) {
                        require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        if (0 < msg.data[0x04 + arg1]) {
                            require(msg.data[0x04 + arg1 + 0x20] < msg.data.length - (0x04 + arg1 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                            require(msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                            require(msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + 0x40]] <= 0xffffffffffffffff);
                            require(0x20 + (msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + 0x40]) <= msg.data.length - msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + msg.data[msg.data[0x04 + arg1 + 0x20] + (0x04 + arg1 + 0x20) + 0x40]]);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe35dd03b
    /// @custom:signature   Unresolved_e35dd03b(address arg0, uint256 arg1) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e35dd03b(address arg0, uint256 arg1) public pure returns (address) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        uint256 var_c = var_c + (0x20 + (0x1f + msg.data[0x04 + arg1]) / 0x20 * 0x20);
        require(var_g <= 0x5fd3, CustomError_94289054());
        if (0x2d <= var_g + 0x2d) {
            uint256 var_c = 0x37 + (var_g + (0x20 + var_c));
            return address(keccak256(memory[var_c + 0x0b:var_c + 0x0b + 0x55]));
        }
    }
    
    /// @custom:selector    0xfcfbd33a
    /// @custom:signature   Unresolved_fcfbd33a(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_fcfbd33a(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(address(this)).Unresolved_1485540f(arg1); // call
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg0]);
            if (0 >= msg.data[0x04 + arg0]) {
                uint256 var_c = 0x20 + var_c;
                uint256 var_c = 0x80 + (0x20 + var_c);
                if (0x5752c77b08de5955a7144d31d482bb21fa372192 == address(this)) {
                    if (block.chainid != 0x01) {
                        uint256 var_c = 0xc0 + var_c;
                        if (arg1 + type(uint256).max) {
                            var_v = keccak256(memory[var_c:var_c + 0x42]);
                            require(arg1.code.length);
                            (bool success, bytes memory ret0) = address(arg1).Unresolved_65a8613c(var_v); // staticcall
                            revert CustomError_8baa579f();
                        } else {
                            uint256 var_c = var_c + 0x20;
                            require(memory[0x20]);
                            require(address(this) == address(var_aj), CustomError_8baa579f());
                            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
                                uint256 var_c = var_c + (0x20 + 0x20 * msg.data[0x04 + arg0]);
                            }
                        }
                    } else {
                        var_ao = keccak256(memory[var_c:var_c + 0x42]);
                        uint256 var_aq = msg.data[0x04 + arg2];
                        require(arg1.code.length);
                        (bool success, bytes memory ret0) = address(arg1).Unresolved_65a8613c(var_ao, 0x40, var_aq, 0); // staticcall
                        revert CustomError_8baa579f();
                    }
                }
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        if (0 < msg.data[0x04 + arg0]) {
                            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]] <= 0xffffffffffffffff);
                            require(0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]]);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9a8d38ba
    /// @custom:signature   validateSession(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function validateSession(uint256 arg0, address arg1) public view {
        require(true);
        require(!storage_map_b[arg0].field_0, CustomError_2e4937ae());
        require(0x01 == arg1, CustomError_11d5c560());
    }
    
    /// @custom:selector    0x4cf6ff04
    /// @custom:signature   validateValidator(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function validateValidator(address arg0) public pure {
        require(true);
        require(0x01 == arg0, CustomError_11d5c560());
    }
}