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
    uint256 public constant POST_OP_GAS = 50000;
    uint256 public constant unresolved_b0d691fe = 383729645941358223586800115189053225969362399496;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_f; // storage slot: 0x00
    address store_g; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x01
    address store_c; // storage slot: 0x02
    bytes32 store_b; // storage slot: 0x02
    
    mapping(address => uint8) storage_map_d; // storage slot: 0x03
    mapping(address => uint8) storage_map_h; // storage slot: 0x04
    
    error CustomError_00000000();
    event ChangeVerifyingSigner(address, address);
    event Event_2a7ae8e7();
    event Event_8be0079c();
    event Event_8eac73c0();
    event OwnershipTransferStarted(address, address);
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_0396cb60{ value: msg.value }(arg0); // call
        require(success);
        if (!success) {
            return ;
        }
    }
    
    /// @custom:selector    0xa0ad70d3
    /// @custom:signature   changeVerifyingSigner(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changeVerifyingSigner(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(arg0, "invalid verifying signer");
        store_b = store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit ChangeVerifyingSigner(store_c, arg0);
        return ;
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public payable returns (uint256)
    function unlockStake() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).unlockStake(); // call
        require(success);
        if (success) {
            if (!(var_d > 0xffffffffffffffff | var_d < var_d)) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_205c2878(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_205c2878(arg0); // call
        require(success);
        if (success) {
            if (!(var_f > 0xffffffffffffffff | var_f < var_f)) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0x2f29c962
    /// @custom:signature   Unresolved_2f29c962(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f29c962(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_d[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x3f707e6b
    /// @custom:signature   Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (var_d << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
            if (arg0 + 0x24 < arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24) {
                require(msg.data[arg0 + 0x24] <= 0xffffffffffffffff);
                require(msg.data.length - (arg0 + msg.data[arg0 + 0x24]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc >= 0x60);
                if (!(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c)) {
                    uint256 var_c = var_c + 0x60;
                    require(!(msg.data[arg0 + msg.data[arg0 + 0x24] + 0x24] - address(msg.data[arg0 + msg.data[arg0 + 0x24] + 0x24])));
                    require(msg.data[arg0 + msg.data[arg0 + 0x24] + 0x64] <= 0xffffffffffffffff);
                    require(arg0 + msg.data[arg0 + 0x24] + msg.data[arg0 + msg.data[arg0 + 0x24] + 0x64] + 0x24 + 0x1f < msg.data.length);
                    if (msg.data[arg0 + msg.data[arg0 + 0x24] + msg.data[arg0 + msg.data[arg0 + 0x24] + 0x64] + 0x24] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + msg.data[arg0 + 0x24] + msg.data[arg0 + msg.data[arg0 + 0x24] + 0x64] + 0x24]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + msg.data[arg0 + 0x24] + msg.data[arg0 + msg.data[arg0 + 0x24] + 0x64] + 0x24]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                        require(arg0 + msg.data[arg0 + 0x24] + msg.data[arg0 + msg.data[arg0 + 0x24] + 0x64] + 0x24 + 0x20 + msg.data[arg0 + msg.data[arg0 + 0x24] + msg.data[arg0 + msg.data[arg0 + 0x24] + 0x64] + 0x24] > msg.data.length);
                    }
                }
            } else {
                require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
                if (0 >= var_h) {
                    return ;
                } else {
                    if (0 < var_h && (0 < var_h && (0 < var_h && 0 < var_h))) {
                        payable(address(address(var_j))).transfer(var_k);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint48 arg2, address arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint48 arg2, address arg3, uint256 arg4, uint256 arg5) public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0120);
        require(storage_map_d[msg.sender].field_0, "Sender not EntryPoint");
        require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
        require(0x34 <= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] - (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcc >= 0xa0);
        require(!(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x34] - uint48(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x34])));
        require(!(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x54] - uint48(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x54])));
        require(!(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x74] - address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0x74])));
        require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0xb4] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + 0xb4] + 0x34 + 0x1f < 0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) + msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable returns (uint256)
    function Unresolved_715018a6() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
        return ;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable returns (uint256)
    function Unresolved_79ba5097() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(store_g - msg.sender), CustomError_118cdaa7());
        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        store_f = store_f & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
        emit Event_8be0079c(unresolved_8da5cb5b, msg.sender);
        return ;
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(arg0 < 0x03);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(storage_map_d[msg.sender].field_0, "Sender not EntryPoint");
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] - (0x04 + arg1 + 0x20) >= 0xc0);
        require(!(msg.data[0x04 + arg1 + 0x20] - address(msg.data[0x04 + arg1 + 0x20])));
        require(!(msg.data[0x04 + arg1 + 0x20 + 0x20] - address(msg.data[0x04 + arg1 + 0x20 + 0x20])));
        if (!(arg3 - 0xc350 * arg3 / 0xc350) && (arg2 <= arg2 + 0xc350 * arg3 && arg0 < 0x03)) {
            if (0x02 == arg0) {
                emit Event_2a7ae8e7(address(msg.data[0x04 + arg1 + 0x20]), arg3, arg3);
                return ;
            } else {
                (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg1 + 0x20 + 0x20])).Unresolved_70a08231(address(this), 0x15); // staticcall
                require(success);
                if (success) {
                    if (!(var_i + 0x20 > 0xffffffffffffffff | var_i + 0x20 < var_i)) {
                        uint256 var_i = var_i + 0x20;
                        require(var_i + 0x20 - var_i < 0x20);
                    }
                } else {
                    if (0 - msg.data[0x04 + arg1 + 0x20 + 0x40] <= 0) {
                        uint256 var_c = msg.data[0x04 + arg1 + 0x20 + 0x80];
                        uint256 var_j = 0 - msg.data[0x04 + arg1 + 0x20 + 0x40];
                        emit Event_8eac73c0(msg.data[0x04 + arg1 + 0x20 + 0xa0], address(msg.data[0x04 + arg1 + 0x20]), var_c, arg2 + 0xc350 * arg3, var_j);
                        return ;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x94d4ad60
    /// @custom:signature   Unresolved_94d4ad60(uint256 arg0, uint48 arg1, uint48 arg2, address arg3, uint256 arg4, uint256 arg5) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_94d4ad60(uint256 arg0, uint48 arg1, uint48 arg2, address arg3, uint256 arg4, uint256 arg5) public pure returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[arg0 + 0x04] <= 0xffffffffffffffff);
        require(0x34 <= msg.data[arg0 + 0x04]);
        require(arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04] - (arg0 + 0x04 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcc >= 0xa0);
        require(!(msg.data[arg0 + 0x04 + 0x20 + 0x34] - uint48(msg.data[arg0 + 0x04 + 0x20 + 0x34])));
        require(!(msg.data[arg0 + 0x04 + 0x20 + 0x54] - uint48(msg.data[arg0 + 0x04 + 0x20 + 0x54])));
        require(!(msg.data[arg0 + 0x04 + 0x20 + 0x74] - address(msg.data[arg0 + 0x04 + 0x20 + 0x74])));
        require(msg.data[arg0 + 0x04 + 0x20 + 0xb4] <= 0xffffffffffffffff);
        require(arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0xb4] + 0x34 + 0x1f < arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04]);
        if (msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0xb4] + 0x34] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0xb4] + 0x34]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0xb4] + 0x34]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_d = msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0xb4] + 0x34];
            require(arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0xb4] + 0x34 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04 + 0x20 + 0xb4] + 0x34] <= arg0 + 0x04 + 0x20 + msg.data[arg0 + 0x04]);
            uint48 var_f = uint48(msg.data[arg0 + 0x04 + 0x20 + 0x34]);
            uint48 var_g = uint48(msg.data[arg0 + 0x04 + 0x20 + 0x54]);
            address var_h = address(msg.data[arg0 + 0x04 + 0x20 + 0x74]);
            uint256 var_i = msg.data[arg0 + 0x04 + 0x20 + 0x94];
            return abi.encodePacked(var_f, var_g, var_h, var_i, 0xa0, var_l);
        }
    }
    
    /// @custom:selector    0xa2a65669
    /// @custom:signature   Unresolved_a2a65669(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a2a65669(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x0120);
        require(!(msg.data[arg0 + 0x04] - address(msg.data[arg0 + 0x04])));
        require(msg.data[arg0 + 0x04 + 0x60] < msg.data.length - (arg0 + 0x04) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]] <= 0xffffffffffffffff);
        require(0x20 + (arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]) <= msg.data.length - msg.data[arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]]);
        if (msg.data[arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(0x20 + (arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]) + msg.data[arg0 + 0x04 + msg.data[arg0 + 0x04 + 0x60]] > msg.data.length);
        }
    }
    
    /// @custom:selector    0xaae35742
    /// @custom:signature   Unresolved_aae35742(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_aae35742(uint256 arg0, address arg1) public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
            if (0x24 + arg0 < arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24) {
                require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
            } else {
                require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
                if (0 >= var_e) {
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0xbd4ba35f
    /// @custom:signature   Unresolved_bd4ba35f(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bd4ba35f(address arg0) public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_h[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   Unresolved_c399ec88() public payable returns (uint256)
    function Unresolved_c399ec88() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                return var_g;
            }
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   Unresolved_d0e30db0() public payable returns (uint256)
    function Unresolved_d0e30db0() public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_b760faf9{ value: msg.value }(address(this)); // call
        require(success);
        if (success) {
            if (!(var_c > 0xffffffffffffffff | var_c < var_c)) {
                return ;
            }
        } else {
            return ;
        }
    }
    
    /// @custom:selector    0xe29cd3f8
    /// @custom:signature   Unresolved_e29cd3f8(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e29cd3f8(uint256 arg0, address arg1) public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(arg0 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            require(arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24 <= msg.data.length);
            if (0x24 + arg0 < arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x24) {
                require(msg.data[0x24 + arg0] - address(msg.data[0x24 + arg0]));
            } else {
                require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
                if (0 >= var_e) {
                    return ;
                }
            }
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_g;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        store_e = store_e & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
        return ;
    }
    
    /// @custom:selector    0x23d9ac9b
    /// @custom:signature   verifyingSigner() public view returns (address)
    function verifyingSigner() public view returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_c;
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - unresolved_8da5cb5b), CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_c23a5cea(arg0); // call
        require(success);
        if (success) {
            if (!(var_e > 0xffffffffffffffff | var_e < var_e)) {
                return ;
            }
        } else {
            return ;
        }
    }
}