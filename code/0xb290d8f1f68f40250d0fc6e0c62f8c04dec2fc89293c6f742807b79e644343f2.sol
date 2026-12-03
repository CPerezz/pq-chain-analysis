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
    uint256 store_i; // storage slot: 0x00
    uint8 store_u; // storage slot: 0x01
    uint256 public unresolved_6b23d849; // storage slot: 0x03
    uint256 store_m; // storage slot: 0x04
    uint128 store_b; // storage slot: 0x05
    address public unresolved_552e94a9; // storage slot: 0x06
    address public unresolved_117803e3; // storage slot: 0x07
    address public ORACLE; // storage slot: 0x08
    bytes32 store_n; // storage slot: 0x08
    bytes32 store_h; // storage slot: 0x14
    uint8 store_c; // storage slot: 0x14
    
    mapping(address => bytes32) storage_map_j; // storage slot: 0x02
    mapping(uint256 => uint8) storage_map_w; // storage slot: 0x09
    mapping(uint256 => uint8) storage_map_f; // storage slot: 0x0a
    mapping(uint256 => uint8) storage_map_v; // storage slot: 0x0b
    mapping(address => mapping(uint128 => bytes32)) storage_map_q; // storage slot: 0x0c
    mapping(address => bytes32) storage_map_p; // storage slot: 0x0d
    mapping(address => bytes32) storage_map_t; // storage slot: 0x0e
    mapping(uint256 => bytes32) storage_map_l; // storage slot: 0x0f
    mapping(address => mapping(uint256 => uint256)) storage_map_k; // storage slot: 0x10
    mapping(address => mapping(uint256 => bytes32)) storage_map_d; // storage slot: 0x11
    mapping(address => mapping(uint128 => mapping(uint256 => uint256))) storage_map_r; // storage slot: 0x12
    mapping(address => mapping(uint128 => mapping(uint256 => bytes32))) storage_map_s; // storage slot: 0x13
    
    event Event_3d0d944a();
    event Event_3fd22dd0();
    
    /// @custom:selector    0x2fb71a11
    /// @custom:signature   calculateTwoPercent(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function calculateTwoPercent(uint256 arg0) public view returns (uint256) {
        if (unresolved_6b23d849 == unresolved_6b23d849 * arg0 / arg0 | !arg0) {
            return unresolved_6b23d849 * arg0 / 0x2710;
        }
    }
    
    /// @custom:selector    0x27a2aee2
    /// @custom:signature   Commission() public view returns (address)
    function Commission() public view returns (address) {
        return store_b;
    }
    
    /// @custom:selector    0xd81c8e52
    /// @custom:signature   DEPOSIT() public view returns (bool)
    function DEPOSIT() public view returns (bool) {
        return store_c;
    }
    
    /// @custom:selector    0xccd474c4
    /// @custom:signature   incomes(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function incomes(address arg0, uint256 arg1) public view returns (uint256) {
        require(true);
        return storage_map_d[arg0][arg1];
    }
    
    /// @custom:selector    0x04acaea6
    /// @custom:signature   Unresolved_04acaea6(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_04acaea6(uint256 arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0;
    }
    
    /// @custom:selector    0x0b8ddc28
    /// @custom:signature   Unresolved_0b8ddc28(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0b8ddc28(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x0d04cf31
    /// @custom:signature   Unresolved_0d04cf31(uint256 arg0, address arg1, address arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_0d04cf31(uint256 arg0, address arg1, address arg2) public pure {
        require(true);
        require(arg2 == uint128(arg2));
    }
    
    /// @custom:selector    0x16ba7197
    /// @custom:signature   Unresolved_16ba7197() public view returns (bool)
    function Unresolved_16ba7197() public view returns (bool) {
        return uint8(store_h / 0x0100);
    }
    
    /// @custom:selector    0x1c573c67
    /// @custom:signature   Unresolved_1c573c67(address arg0) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1c573c67(address arg0) public pure returns (uint256) {
        require(true);
        uint256 var_d = 0x3d + var_d;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
    }
    
    /// @custom:selector    0x1c9fea0c
    /// @custom:signature   Unresolved_1c9fea0c(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1c9fea0c(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05)))) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x22bda20e
    /// @custom:signature   Unresolved_22bda20e(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_22bda20e(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x336d477f
    /// @custom:signature   Unresolved_336d477f(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_336d477f(address arg0, uint256 arg1) public payable {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(store_i - 0x02, "ReentrancyGuard: reentrant call");
            store_i = 0x02;
            require(storage_map_j[msg.sender].field_0, "No contract calls allowed");
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_k, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_u) == msg.sender, "It is not valid rapid Cline! ");
            require(msg.value > 0, "Insufficient ETH sent");
            require(0 - store_c, "deposit stop");
            if (storage_map_k[msg.sender][0xdead] <= msg.value + storage_map_k[msg.sender][0xdead]) {
                storage_map_k[msg.sender][0xdead] += msg.value;
                emit Event_3d0d944a(0, block.timestamp);
                store_i = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x3714020e
    /// @custom:signature   Unresolved_3714020e(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_3714020e(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender == ORACLE, "Only the Oracle can call this");
        storage_map_j[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_j[arg0];
    }
    
    /// @custom:selector    0x389035f1
    /// @custom:signature   Unresolved_389035f1(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_389035f1(uint256 arg0) public view returns (address) {
        return storage_map_l[arg0].field_0.field_0;
    }
    
    /// @custom:selector    0x38c6e29f
    /// @custom:signature   Unresolved_38c6e29f(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_38c6e29f(uint256 arg0) public pure returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            require(0x41 == var_e, "invalid length");
            return abi.encodePacked(var_c, var_g, uint8(var_i));
        }
    }
    
    /// @custom:selector    0x3e647906
    /// @custom:signature   Unresolved_3e647906(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3e647906(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x4a8ec799
    /// @custom:signature   Unresolved_4a8ec799(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4a8ec799(uint256 arg0) public pure returns (uint256) {
        uint256 var_d = 0x5c + var_d;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
    }
    
    /// @custom:selector    0x4dc809ce
    /// @custom:signature   Unresolved_4dc809ce(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4dc809ce(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x4fc3d46b
    /// @custom:signature   Unresolved_4fc3d46b(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4fc3d46b(address arg0, uint256 arg1, uint256 arg2) public {
        require(true);
        require(msg.sender == ORACLE, "Only the Oracle can call this");
        storage_map_l[arg1] = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[arg1];
        store_m = arg2;
    }
    
    /// @custom:selector    0x51ceceb9
    /// @custom:signature   Unresolved_51ceceb9(uint256 arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_51ceceb9(uint256 arg0, uint256 arg1, address arg2) public {
        require(true);
        require(store_i - 0x02, "ReentrancyGuard: reentrant call");
        store_i = 0x02;
        require(!uint8(store_n / 0x010000000000000000000000000000000000000000), "Withdrawals are paused");
        require(msg.sender == 0x110b50dd796a66131cea7973d4ffd68cd681889e);
        (bool success, bytes memory ret0) = address(arg2).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        require(address(this).balance >= 0, "Address: insufficient balance for call");
        payable(address(arg2)).transfer(0);
        if (ret0.length == 0) {
            if (!success) {
                require(!var_l);
                if (0 >= var_p) {
                    revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                } else {
                    revert("SafeERC20: low-level call failed");
                }
            } else {
                require(0 - var_l, "Address: call to non-contract");
                require(0x80 + var_l - 0x80 >= 0x20);
                require(0x70a0823100000000000000000000000000000000000000000000000000000000, "SafeERC20: ERC20 operation did not succeed");
                payable(address(0x110b50dd796a66131cea7973d4ffd68cd681889e)).transfer(address(this).balance);
                store_i = 0x01;
            }
        } else {
            require(success);
            if (arg2.code.length) {
                revert("SafeERC20: ERC20 operation did not succeed");
            } else {
                revert("Address: call to non-contract");
            }
        }
    }
    
    /// @custom:selector    0x608e7a40
    /// @custom:signature   Unresolved_608e7a40(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_608e7a40(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x64cadfa9
    /// @custom:signature   Unresolved_64cadfa9(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_64cadfa9(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05)))) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x67354fa8
    /// @custom:signature   Unresolved_67354fa8(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_67354fa8(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05)))) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x69bb1eb7
    /// @custom:signature   Unresolved_69bb1eb7(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_69bb1eb7(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_p[arg0];
    }
    
    /// @custom:selector    0x6f1076a9
    /// @custom:signature   Unresolved_6f1076a9(uint256 arg0, address arg1, address arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6f1076a9(uint256 arg0, address arg1, address arg2, uint256 arg3) public {
        require(arg1 == uint128(arg1));
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f);
            uint256 var_b = msg.data[0x04 + arg3];
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            require(store_i - 0x02, "ReentrancyGuard: reentrant call");
            store_i = 0x02;
            require(storage_map_j[msg.sender].field_0, "No contract calls allowed");
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_k, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_u) == msg.sender, "It is not valid rapid Cline! ");
            require(!uint8(store_n / 0x010000000000000000000000000000000000000000), "Withdrawals are paused");
            require(0 - uint8(store_h / 0x010000), "WITHDRAW stop");
            require(!storage_map_q[msg.sender][uint128(arg1)], "It is Vesting Deal! ");
            (bool success, bytes memory ret0) = address(storage_map_l[arg0].field_0).Unresolved_70a08231(msg.sender, var_w); // staticcall
            require(success);
            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_a + ret0.length - var_a >= 0x20);
            if (unresolved_6b23d849 == unresolved_6b23d849 * storage_map_l[arg0] / storage_map_l[arg0] | !storage_map_l[arg0] && storage_map_l[arg0] - unresolved_6b23d849 * storage_map_l[arg0] / 0x2710 <= storage_map_l[arg0]) {
                storage_map_r[msg.sender][uint128(arg1)][0] = 0;
                uint256 var_a = 0x40 + var_a;
                require(address(this).balance >= 0, "Address: insufficient balance for call");
                payable(address(storage_map_s[msg.sender][uint128(arg1)][0].field_0.field_0.field_0)).transfer(0);
                if (ret0.length == 0) {
                    if (!success) {
                        require(!var_ac);
                        if (0 >= var_k) {
                            revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                        } else {
                            revert("SafeERC20: low-level call failed");
                        }
                    } else {
                        require(0 - var_ac, "Address: call to non-contract");
                        require(0 != var_ac, "SafeERC20: ERC20 operation did not succeed");
                        if (0x80 + var_ac - 0x80 >= 0x20) {
                            require(var_b, "SafeERC20: ERC20 operation did not succeed");
                            require(!(unresolved_6b23d849 * storage_map_s[msg.sender][uint128(arg1)][0] / 0x2710), "Address: insufficient balance for call");
                            emit Event_3fd22dd0(uint128(arg1), block.timestamp);
                            store_i = 0x01;
                        }
                        revert();
                    }
                } else {
                    require(success);
                    require(storage_map_s[msg.sender][uint128(arg1)][0].field_0.field_0.field_0.field_0.code.length, "Address: call to non-contract");
                }
            }
        }
    }
    
    /// @custom:selector    0x6fd1101b
    /// @custom:signature   Unresolved_6fd1101b(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6fd1101b(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05)))) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x75256893
    /// @custom:signature   Unresolved_75256893(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_75256893(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        return storage_map_r[arg0][arg1][arg2];
    }
    
    /// @custom:selector    0x7be8f3c7
    /// @custom:signature   Unresolved_7be8f3c7(uint256 arg0, address arg1, address arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7be8f3c7(uint256 arg0, address arg1, address arg2, uint256 arg3) public {
        require(arg1 == uint128(arg1));
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            require(store_i - 0x02, "ReentrancyGuard: reentrant call");
            store_i = 0x02;
            require(storage_map_j[msg.sender].field_0, "No contract calls allowed");
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_k, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_u) == msg.sender, "It is not valid rapid Cline! ");
            require(0 - uint8(store_h / 0x010000), "WITHDRAW stop");
            require(!storage_map_q[msg.sender][uint128(arg1)], "It is Vesting Deal! ");
            require(!uint8(store_n / 0x010000000000000000000000000000000000000000), "Withdrawals are paused");
            (bool success, bytes memory ret0) = address(storage_map_l[arg0].field_0).Unresolved_70a08231(msg.sender, var_w); // staticcall
            require(success);
            uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_a + ret0.length - var_a >= 0x20);
            if (unresolved_6b23d849 == unresolved_6b23d849 * storage_map_l[arg0] / storage_map_l[arg0] | !storage_map_l[arg0] && storage_map_l[arg0] - unresolved_6b23d849 * storage_map_l[arg0] / 0x2710 <= storage_map_l[arg0]) {
                storage_map_r[msg.sender][uint128(arg1)][0x01] = 0;
                payable(address(msg.sender)).transfer(storage_map_r[msg.sender][uint128(arg1)][0x01] - unresolved_6b23d849 * storage_map_r[msg.sender][uint128(arg1)][0x01] / 0x2710);
                require(success, "ETH transfer failed");
                payable(address(unresolved_552e94a9)).transfer(unresolved_6b23d849 * storage_map_r[msg.sender][uint128(arg1)][0x01] / 0x2710);
                require(success, "Fee transfer failed");
                emit Event_3fd22dd0(uint128(arg1), block.timestamp);
                store_i = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x7f3e1726
    /// @custom:signature   Unresolved_7f3e1726(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7f3e1726(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_t[arg0];
    }
    
    /// @custom:selector    0x8140cf68
    /// @custom:signature   Unresolved_8140cf68() public view returns (bool)
    function Unresolved_8140cf68() public view returns (bool) {
        return store_u;
    }
    
    /// @custom:selector    0x85d7e9fc
    /// @custom:signature   Unresolved_85d7e9fc(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_85d7e9fc(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x8e4241ed
    /// @custom:signature   Unresolved_8e4241ed(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8e4241ed(uint256 arg0, uint256 arg1) public returns (address) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(0x41 == var_e, "invalid length");
            require(memory[0x20]);
            return address(var_m);
        }
    }
    
    /// @custom:selector    0x903cdfdf
    /// @custom:signature   Unresolved_903cdfdf(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_903cdfdf(uint256 arg0) public view returns (bool) {
        return storage_map_v[arg0].field_0;
    }
    
    /// @custom:selector    0x973cbcd8
    /// @custom:signature   Unresolved_973cbcd8(uint256 arg0, address arg1, address arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_973cbcd8(uint256 arg0, address arg1, address arg2, uint256 arg3) public {
        require(arg1 == uint128(arg1));
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            require(store_i - 0x02, "ReentrancyGuard: reentrant call");
            store_i = 0x02;
            require(storage_map_j[msg.sender].field_0, "No contract calls allowed");
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_k, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_u) == msg.sender, "It is not valid rapid Cline! ");
            require(arg0 <= storage_map_k[msg.sender][0xdead], "incomes Commitment");
            require(0 - uint8(store_h / 0x0100), "WITHDRAW stop");
            require(!uint8(store_n / 0x010000000000000000000000000000000000000000), "Withdrawals are paused");
            require(!storage_map_r[msg.sender][uint128(arg1)][0x01], "incomes Commitment");
            if (storage_map_k[msg.sender][0xdead] - arg0 <= storage_map_k[msg.sender][0xdead]) {
                storage_map_k[msg.sender][0xdead] -= arg0;
                payable(address(msg.sender)).transfer(arg0);
                require(success, "ETH transfer failed");
                emit Event_3fd22dd0(0, block.timestamp);
                store_i = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x9b19251a
    /// @custom:signature   Unresolved_9b19251a(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9b19251a(address arg0) public view returns (bool) {
        require(true);
        return storage_map_j[arg0].field_0;
    }
    
    /// @custom:selector    0x9be5e3d4
    /// @custom:signature   Unresolved_9be5e3d4(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9be5e3d4(uint256 arg0) public view returns (bool) {
        return storage_map_w[arg0].field_0;
    }
    
    /// @custom:selector    0xa4489362
    /// @custom:signature   Unresolved_a4489362(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a4489362(uint256 arg0, uint256 arg1) public {
        require(msg.sender == unresolved_117803e3, "Only the owner can call this");
        unresolved_6b23d849 = arg0;
    }
    
    /// @custom:selector    0xb0f01442
    /// @custom:signature   Unresolved_b0f01442(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b0f01442(uint256 arg0) public {
        require(msg.sender == ORACLE, "Only the Oracle can call this");
        storage_map_l[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_l[arg0];
    }
    
    /// @custom:selector    0xb2130c56
    /// @custom:signature   Unresolved_b2130c56(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b2130c56(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xbc51c363
    /// @custom:signature   Unresolved_bc51c363(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bc51c363(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            uint256 var_a = 0x3d + var_a;
            require(0x41 == var_i, "invalid length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            return address(var_s) == msg.sender;
        }
    }
    
    /// @custom:selector    0xc48028d3
    /// @custom:signature   Unresolved_c48028d3(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c48028d3(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            if (0x04 + arg0 + 0x20 >= 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05))) {
                require(arg1 <= 0xffffffffffffffff);
            } else {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0xdae729f6
    /// @custom:signature   Unresolved_dae729f6(address arg0, uint256 arg1, uint256 arg2) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_dae729f6(address arg0, uint256 arg1, uint256 arg2) public view returns (address) {
        require(true);
        return storage_map_s[arg0][arg1][arg2].field_0.field_0;
    }
    
    /// @custom:selector    0xefee5c95
    /// @custom:signature   Unresolved_efee5c95() public view returns (bool)
    function Unresolved_efee5c95() public view returns (bool) {
        return uint8(store_h / 0x010000);
    }
}