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
    string public constant unresolved_06fdde03 = "TaskonFund";
    bytes public constant unresolved_54fd4d50 = 0xBytes([49, 46, 48]);
    
    address public unresolved_8da5cb5b; // storage slot: 0x33
    bytes32 store_r; // storage slot: 0x33
    uint256 public getM; // storage slot: 0x66
    uint256 public getTotal; // storage slot: 0x67
    uint256 store_f; // storage slot: 0x68
    bytes32 store_n; // storage slot: 0x6a
    bytes32 store_j; // storage slot: 0x6c
    uint8 store_e; // storage slot: 0x6c
    uint256 public withdrawDuration; // storage slot: 0x71
    uint256 public unresolved_aff6d19b; // storage slot: 0x72
    uint256 public lastCheckpointTime; // storage slot: 0x73
    uint256 public unresolved_d11cf7d2; // storage slot: 0x74
    address store_s; // storage slot: 0x75
    bytes32 store_k; // storage slot: 0x75
    
    mapping(address => bytes32) storage_map_b; // storage slot: 0x65
    mapping(uint256 => bytes32) storage_map_l; // storage slot: 0x6b
    mapping(address => mapping(uint256 => bytes32)) storage_map_t; // storage slot: 0x6d
    mapping(uint256 => bytes32) storage_map_p; // storage slot: 0x6e
    mapping(uint256 => bytes32) storage_map_g; // storage slot: 0x6f
    mapping(address => bytes32) storage_map_q; // storage slot: 0x70
    
    event AddSigner(address);
    event DeleteSigner(address);
    event Deposit(uint256, address, address, uint256, uint256, uint256);
    event Event_099a7fae();
    event Event_20ad22ec();
    event Event_5626554c();
    event Event_7a81f114();
    event Event_84c94a03();
    event Event_86f290dd();
    event Event_8be0079c();
    event Event_9e94d07b();
    event UpdateM(uint256, uint256);
    
    /// @custom:selector    0x54c4633e
    /// @custom:signature   deleteSigner(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function deleteSigner(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(storage_map_b[arg0].field_0, "TASKONFUND: signer has already deleted");
        require(getTotal > getM, "TASKONFUND: number of signers cannot smaller than threshold M");
        storage_map_b[arg0] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        if (getTotal) {
            getTotal += type(uint256).max;
            emit DeleteSigner(arg0);
        }
    }
    
    /// @custom:selector    0xbc157ac1
    /// @custom:signature   deposit(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function deposit(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(true);
        require(!store_e, "TASKONFUND: deposit paused");
        if (arg1 && 0x1010 == arg1) {
            require(!0x01, "TASKONFUND: token not enough");
            (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            require(arg1.code.length, "Address: call to non-contract");
            payable(address(arg1)).transfer(0);
            if (ret0.length == 0) {
                if (!success) {
                    require(!var_m);
                    if (0 >= var_q) {
                        revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    } else {
                        revert("SafeERC20: low-level call failed");
                    }
                } else {
                    if (0x80 + var_m - 0x80 >= 0x20) {
                        require(0x70a0823100000000000000000000000000000000000000000000000000000000, "SafeERC20: ERC20 operation did not succeed");
                        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(address(this)); // staticcall
                        require(success);
                        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_c + ret0.length - var_c >= 0x20);
                        require(var_q >= var_q, "TASKONFUND: balAfter should be more than balBefore");
                        if (var_q - var_q <= var_q && store_f + 0x01) {
                            store_f += 0x01;
                            emit Deposit(arg0, msg.sender, arg1, var_q - var_q, store_f, 0x01);
                        }
                    }
                    revert();
                }
            } else {
                if (success) {
                    (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(address(this), 0x6f74207375636365656400000000000000000000000000000000000000000000); // staticcall
                }
                revert();
            }
        }
    }
    
    /// @custom:selector    0x02befd24
    /// @custom:signature   depositPaused() public view returns (bool)
    function depositPaused() public view returns (bool) {
        return store_e;
    }
    
    /// @custom:selector    0x53696f16
    /// @custom:signature   getLastWithdrawTime(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getLastWithdrawTime(uint256 arg0) public view returns (uint256) {
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0x07c0a841
    /// @custom:signature   Unresolved_07c0a841(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_07c0a841(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        withdrawDuration = arg0;
        emit Event_9e94d07b(arg0);
    }
    
    /// @custom:selector    0x0d2ba590
    /// @custom:signature   Unresolved_0d2ba590(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0d2ba590(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_j = store_j & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff | 0x0100 * arg0;
        emit Event_84c94a03(arg0);
    }
    
    /// @custom:selector    0x3313b98a
    /// @custom:signature   Unresolved_3313b98a(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3313b98a(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_k = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_k;
        emit Event_5626554c(arg0);
    }
    
    /// @custom:selector    0x35a776ca
    /// @custom:signature   Unresolved_35a776ca(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_35a776ca(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(true);
        require(arg5 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg5] <= 0xffffffffffffffff);
        require(!storage_map_l[arg3].field_0, "TASKONFUND: duplicate nonce");
        storage_map_l[arg3] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_l[arg3];
        require(!uint8(store_j / 0x0100), "TASKONFUND: withdraw paused");
        require(unresolved_d11cf7d2, "TASKONFUND: checkpoint expired");
        if (lastCheckpointTime <= unresolved_d11cf7d2 + lastCheckpointTime) {
            require(unresolved_d11cf7d2 + lastCheckpointTime >= block.timestamp, "TASKONFUND: checkpoint expired");
            require(block.number <= arg4, "TASKONFUND: withdraw expired");
            if (msg.data[0x04 + arg1] <= 0xffffffffffffffff) {
                uint256 var_g = var_g + (0x20 + 0x20 * msg.data[0x04 + arg1]);
                if (0 >= msg.data[0x04 + arg1]) {
                    uint256 var_g = 0x20 + var_g;
                    uint256 var_g = 0xe0 + (0x20 + var_g);
                    if (0 >= msg.data[0x04 + arg5]) {
                        require(getM <= 0, "TASKONFUND: invalid sig");
                        if (storage_map_g[arg0] && storage_map_g[arg0] <= withdrawDuration + storage_map_g[arg0]) {
                            require(msg.data[0x04 + arg1] <= unresolved_aff6d19b, "TASKONFUND: over withdraw frequency limit");
                            require(0 < msg.data[0x04 + arg1], "TASKONFUND: over withdraw amount limit");
                            if (0 < msg.data[0x04 + arg1]) {
                                require(0 != msg.data[0x20 + (0x04 + arg1 + 0x20)], "TASKONFUND: over withdraw amount limit");
                                if (0 < msg.data[0x04 + arg1]) {
                                    require(0x04 + arg1 + 0x20 + (msg.data.length - (0x04 + arg1 + 0x20)) - (0x04 + arg1 + 0x20) >= 0x40);
                                }
                            }
                        }
                    } else {
                        if (0 < msg.data[0x04 + arg5]) {
                            require(msg.data[0x04 + arg5 + 0x20] < msg.data.length - (0x04 + arg5 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                            require(msg.data[0x04 + arg5 + 0x20 + msg.data[0x04 + arg5 + 0x20]] <= 0xffffffffffffffff);
                            require(0x20 + (0x04 + arg5 + 0x20 + msg.data[0x04 + arg5 + 0x20]) <= msg.data.length - msg.data[0x04 + arg5 + 0x20 + msg.data[0x04 + arg5 + 0x20]]);
                            require(0x41 == var_m);
                            uint256 var_g = 0x20 + var_g;
                            require(memory[0x20]);
                        }
                    }
                } else {
                    if (0 < msg.data[0x04 + arg1]) {
                        require(0x04 + arg1 + 0x20 + 0x20 - (0x04 + arg1 + 0x20) >= 0x20);
                        require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
                        uint256 var_g = 0x80 + var_g;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        return store_n;
    }
    
    /// @custom:selector    0x490585ed
    /// @custom:signature   Unresolved_490585ed(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_490585ed(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "TASKONFUND: not checkpoint owner");
        lastCheckpointTime = arg0;
        emit Event_86f290dd(arg0);
    }
    
    /// @custom:selector    0x49740913
    /// @custom:signature   Unresolved_49740913(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_49740913(uint256 arg0) public view returns (uint256) {
        return storage_map_p[arg0];
    }
    
    /// @custom:selector    0x5da8586f
    /// @custom:signature   Unresolved_5da8586f(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5da8586f(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        unresolved_d11cf7d2 = arg0;
        emit Event_099a7fae(arg0);
    }
    
    /// @custom:selector    0x61def1ac
    /// @custom:signature   Unresolved_61def1ac(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_61def1ac(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_q[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_r = store_r & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x7860f4b0
    /// @custom:signature   Unresolved_7860f4b0(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7860f4b0(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (bool) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0 >= msg.data[0x04 + arg1]) {
            return true;
        } else {
            if (0 < msg.data[0x04 + arg1] && 0 < msg.data[0x04 + arg1]) {
                require(0x04 + arg1 + 0x20 + (msg.data.length - (0x04 + arg1 + 0x20)) - (0x04 + arg1 + 0x20) >= 0x40);
                if (!(var_b + 0x40 > 0xffffffffffffffff | var_b + 0x40 < var_b)) {
                    require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
                    if (storage_map_g[arg0] <= withdrawDuration + storage_map_g[arg0] && var_g > storage_map_g[arg0]) {
                        return false;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x7df73e27
    /// @custom:signature   Unresolved_7df73e27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7df73e27(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x8fd016e8
    /// @custom:signature   Unresolved_8fd016e8(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8fd016e8(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x9e628b96
    /// @custom:signature   Unresolved_9e628b96(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9e628b96(uint256 arg0) public view returns (uint256) {
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0xacfdd98b
    /// @custom:signature   Unresolved_acfdd98b(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_acfdd98b(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_j = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_j;
        emit Event_20ad22ec(arg0);
    }
    
    /// @custom:selector    0xada51a6c
    /// @custom:signature   Unresolved_ada51a6c(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ada51a6c(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        unresolved_aff6d19b = arg0;
        emit Event_7a81f114(arg0);
    }
    
    /// @custom:selector    0xcdab494c
    /// @custom:signature   Unresolved_cdab494c(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_cdab494c(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xda089e29
    /// @custom:signature   Unresolved_da089e29(uint256 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_da089e29(uint256 arg0, address arg1, uint256 arg2) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            if (0 < msg.data[0x04 + arg0]) {
                if (address(msg.data[0x04 + arg0 + 0x20])) {
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_70a08231(address(this)); // staticcall
                    require(success);
                    uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_c + ret0.length - var_c >= 0x20);
                    require(var_d >= msg.data[0x20 + (0x04 + arg0 + 0x20)], "TASKONFUND: token insufficient");
                    require(address(msg.data[0x04 + arg0 + 0x20]).code.length, "Address: call to non-contract");
                    payable(address(address(msg.data[0x04 + arg0 + 0x20]))).transfer(0);
                    if (ret0.length == 0) {
                        if (!success) {
                            require(!var_m);
                            if (0 >= var_d) {
                                revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            } else {
                                revert("SafeERC20: low-level call failed");
                            }
                        } else {
                            if (0x80 + var_m - 0x80 >= 0x20) {
                                require(0x70a0823100000000000000000000000000000000000000000000000000000000, "SafeERC20: ERC20 operation did not succeed");
                            }
                            revert();
                        }
                    } else {
                        require(success);
                    }
                } else {
                    require(address(this).balance >= msg.data[0x20 + (0x04 + arg0 + 0x20)], "TASKONFUND: token insufficient");
                    payable(address(arg1)).transfer(msg.data[0x20 + (0x04 + arg0 + 0x20)]);
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0xe37532ac
    /// @custom:signature   Unresolved_e37532ac(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e37532ac(uint256 arg0, uint256 arg1) public pure {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1] << 0x05) + 0x20 + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & (msg.data[0x04 + arg1] << 0x05) + 0x20 + 0x1f) > 0xffffffffffffffff) && 0x20 + (0x04 + arg1) < 0x20 + (0x04 + arg1 + (msg.data[0x04 + arg1] << 0x05)))) {
            require(msg.data[0x20 + (0x04 + arg1)] == address(msg.data[0x20 + (0x04 + arg1)]));
        }
    }
    
    /// @custom:selector    0xe512da2b
    /// @custom:signature   Unresolved_e512da2b() public view returns (address)
    function Unresolved_e512da2b() public view returns (address) {
        return store_s;
    }
    
    /// @custom:selector    0xeb12d61e
    /// @custom:signature   Unresolved_eb12d61e(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_eb12d61e(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(!storage_map_b[arg0].field_0, "TASKONFUND: signer has already added");
        storage_map_b[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        if (getTotal + 0x01) {
            getTotal += 0x01;
            emit AddSigner(arg0);
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_r = arg0 | store_r & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x1cc4c1e3
    /// @custom:signature   updateM(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updateM(uint256 arg0) public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0 - getM, "TASKONFUND: newM equal current M");
        if (arg0 <= 0) {
            require(arg0 > 0, "TASKONFUND: M should large than zero and not large than number of signers");
        } else {
            require(arg0 <= getTotal, "TASKONFUND: M should large than zero and not large than number of signers");
        }
        getM = arg0;
        emit UpdateM(getM, arg0);
    }
    
    /// @custom:selector    0x475ad2ea
    /// @custom:signature   withdrawAmounts(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawAmounts(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        return storage_map_t[arg0][arg1];
    }
    
    /// @custom:selector    0x2f3ffb9f
    /// @custom:signature   withdrawPaused() public view returns (bool)
    function withdrawPaused() public view returns (bool) {
        return uint8(store_j / 0x0100);
    }
}