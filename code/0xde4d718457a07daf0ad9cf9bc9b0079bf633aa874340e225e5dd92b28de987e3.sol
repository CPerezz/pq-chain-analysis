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
    uint256 public constant governanceDelay = 3600;
    uint256 public constant unresolved_6f7bdeb7 = 146255661568769500644025910823050694362997520563;
    uint256 public constant unresolved_fc0c546a = 539486909635767871881486318081391877652579382356;
    
    address store_m; // storage slot: 0x00
    bytes32 store_ad; // storage slot: 0x00
    address public unresolved_e30c3978; // storage slot: 0x01
    bytes32 store_ac; // storage slot: 0x01
    bytes32 store_f; // storage slot: 0x02
    uint256 public governanceNonce; // storage slot: 0x03
    bytes store_q; // storage slot: 0x04
    bytes store_r; // storage slot: 0x05
    bytes store_s; // storage slot: 0x06
    bytes store_t; // storage slot: 0x07
    bytes store_u; // storage slot: 0x08
    bytes store_v; // storage slot: 0x09
    uint64 store_n; // storage slot: 0x0a
    uint64 store_w; // storage slot: 0x0a
    bytes store_x; // storage slot: 0x0b
    bytes store_y; // storage slot: 0x0c
    bytes store_z; // storage slot: 0x0d
    uint64 store_o; // storage slot: 0x0d
    bytes store_h; // storage slot: 0x0e
    bytes store_i; // storage slot: 0x0f
    bytes store_j; // storage slot: 0x10
    bytes store_k; // storage slot: 0x11
    bytes32 store_aa; // storage slot: 0x12
    bytes32 store_p; // storage slot: 0x14
    bytes32 store_b; // storage slot: 0x15
    uint256 public totalDeposited; // storage slot: 0x17
    bytes32 store_ae; // storage slot: 0x18
    bytes32 store_g; // storage slot: 0x19
    bytes32 store_af; // storage slot: 0x1a
    uint256 store_a; // storage slot: var_a
    
    mapping(bytes32 => bytes32) storage_map_c; // storage slot: 0x13
    mapping(address => uint256) public claimed; // storage slot: 0x16
    
    error CustomError_00000000();
    event Deposit(address, uint256);
    event Event_07599e66();
    event Event_8be0079c();
    event Event_983b54d4();
    event Event_a5ab52e7();
    event MaxEpochDeltaSet(uint256);
    event OwnershipTransferStarted(address, address);
    event RootPosted(uint256, bytes32, uint256, uint256);
    
    /// @custom:selector    0x44df8e70
    /// @custom:signature   burn() public payable
    function burn() public payable {
        require(store_a != 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
    }
    
    /// @custom:selector    0x2e7ba6ef
    /// @custom:signature   claim(uint256 arg0, address arg1, uint256 arg2, bytes32[] arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function claim(uint256 arg0, address arg1, uint256 arg2, bytes32[] arg3) public payable {
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg3 + 0x1f);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(store_a != 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(address(this) != arg1, "bad account");
        require(storage_map_c[arg0], "unknown root epoch");
        uint256 var_f = 0x60 + var_f;
        uint256 var_f = var_f + (0x20 + 0x20 * msg.data[0x04 + arg3]);
        if (0 >= var_h) {
            require(keccak256(memory[0x20 + var_f:0x20 + var_f + var_h]) == storage_map_c[arg0], "bad proof");
            require(arg2 > claimed[arg1], "nothing to claim");
            if (arg2 - claimed[arg1] <= arg2) {
                claimed[arg1] = arg2;
            }
        }
    }
    
    /// @custom:selector    0x523b3183
    /// @custom:signature   cumulativeSpent() public view returns (uint256)
    function cumulativeSpent() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x087f5772
    /// @custom:signature   maxEpochDelta() public view returns (uint256)
    function maxEpochDelta() public view returns (uint256) {
        return store_f;
    }
    
    /// @custom:selector    0x30a07ce4
    /// @custom:signature   operatorClaimable() public view returns (uint256)
    function operatorClaimable() public view returns (uint256) {
        if (0x05dc == 0x05dc * store_b / store_b | !store_b) {
            if (0x05dc * store_b / 0x2710 > store_g) {
                if (0x05dc * store_b / 0x2710 - store_g <= 0x05dc * store_b / 0x2710) {
                    return 0x05dc * store_b / 0x2710 - store_g;
                }
            } else {
                return 0;
            }
        }
    }
    
    /// @custom:selector    0x2a362f52
    /// @custom:signature   operatorWithdrawn() public view returns (uint256)
    function operatorWithdrawn() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0xbc5b2a51
    /// @custom:signature   pendingRescue() public view returns (bytes memory)
    function pendingRescue() public view returns (bytes memory) {
        return abi.encodePacked(store_h, store_i, store_j, store_k);
    }
    
    /// @custom:selector    0x96365d44
    /// @custom:signature   poolBalance() public payable returns (uint256)
    function poolBalance() public payable returns (uint256) {
        (bool success, bytes memory ret0) = address(0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        return var_e;
    }
    
    /// @custom:selector    0x1f27734a
    /// @custom:signature   Unresolved_1f27734a(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1f27734a(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(msg.sender == store_m, CustomError_118cdaa7());
        require(!store_n, "root pending");
        require(!store_o, "max epoch delta pending");
        require(arg0, "root=0");
        require(arg1 > store_p, "epoch !monotonic");
        require(arg2 >= store_b, "spent !monotonic");
        require(arg2 <= totalDeposited, "spent > deposited");
        if (arg2 - store_b <= arg2) {
            require(arg2 - store_b <= store_f, "epoch delta > cap");
            uint256 var_i = 0x0100 + var_i;
            uint256 var_i = 0xc0 + var_i;
            if (msg.data[0x04 + arg3 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_i = var_i + 0x20;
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
                    require(0 == 0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3, "bad governance signature");
                    if (0x01 <= governanceNonce + 0x01) {
                        governanceNonce += 0x01;
                        if (block.timestamp <= 0x0e10 + block.timestamp) {
                            require(0x0e10 + block.timestamp <= 0xffffffffffffffff, "execute time overflow");
                            store_q = arg0;
                            store_r = arg1;
                            store_s = arg2;
                            store_t = store_p;
                            store_u = store_b;
                            store_v = governanceNonce;
                            store_w = uint64(0x0e10 + block.timestamp) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_w;
                            emit Event_983b54d4(arg1, governanceNonce, arg0, arg2, uint64(0x0e10 + block.timestamp));
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x23967b47
    /// @custom:signature   Unresolved_23967b47() public view returns (bytes memory)
    function Unresolved_23967b47() public view returns (bytes memory) {
        return abi.encodePacked(store_x, store_y, store_z);
    }
    
    /// @custom:selector    0x295671cb
    /// @custom:signature   Unresolved_295671cb() public view
    function Unresolved_295671cb() public view {
    }
    
    /// @custom:selector    0x2eb4a7ab
    /// @custom:signature   Unresolved_2eb4a7ab() public view returns (uint256)
    function Unresolved_2eb4a7ab() public view returns (uint256) {
        return store_aa;
    }
    
    /// @custom:selector    0x4d15c753
    /// @custom:signature   Unresolved_4d15c753(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_4d15c753(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(msg.sender == store_m, CustomError_118cdaa7());
        require(!store_z, "max epoch delta pending");
        require(!store_n, "root pending");
        require(arg0 - store_f, "max epoch delta unchanged");
        require(0x0539 == block.chainid, "max epoch delta=0");
        uint256 var_e = 0x80 + var_e;
        uint256 var_e = 0xc0 + var_e;
        if (msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
            uint256 var_e = var_e + 0x20;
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
                require(0 == 0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3, "bad governance signature");
                if (0x01 <= governanceNonce + 0x01) {
                    governanceNonce += 0x01;
                    if (block.timestamp <= 0x0e10 + block.timestamp) {
                        require(0x0e10 + block.timestamp <= 0xffffffffffffffff, "execute time overflow");
                        store_x = arg0;
                        store_y = governanceNonce;
                        store_z = uint64(0x0e10 + block.timestamp) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_z;
                        emit Event_a5ab52e7(governanceNonce, arg0, uint64(0x0e10 + block.timestamp));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x51303620
    /// @custom:signature   Unresolved_51303620() public payable
    function Unresolved_51303620() public payable {
        require(0 - store_n, "no root pending");
        require(block.timestamp >= uint64(var_i), "governance delay");
        require(store_p == var_j, "root base epoch changed");
        require(store_b == var_k, "root base spend changed");
        require(var_l, "root=0");
        require(var_m > store_p, "epoch !monotonic");
        require(var_n >= store_b, "spent !monotonic");
        require(var_n <= totalDeposited, "spent > deposited");
        if (!store_f) {
            store_q = 0;
            store_r = 0;
            store_s = 0;
            store_t = 0;
            store_u = 0;
            store_v = 0;
            store_w = 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_w;
            store_aa = var_l;
            storage_map_c[var_p] = var_l;
            store_p = var_p;
            store_b = var_r;
            emit RootPosted(var_p, var_u, var_l, var_r);
        } else {
            if (var_n - store_b <= var_n) {
                require(var_n - store_b <= store_f, "epoch delta > cap");
                store_q = 0;
                store_r = 0;
                store_s = 0;
                store_t = 0;
                store_u = 0;
                store_v = 0;
                store_w = 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_w;
                store_aa = var_l;
                storage_map_c[var_p] = var_l;
                store_p = var_p;
                store_b = var_r;
                emit RootPosted(var_p, var_u, var_l, var_r);
            }
        }
    }
    
    /// @custom:selector    0x6a120beb
    /// @custom:signature   Unresolved_6a120beb(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6a120beb(uint256 arg0) public view returns (uint256) {
        return storage_map_c[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public view
    function Unresolved_715018a6() public view {
        if (msg.sender == store_m) {
            revert("owner required");
        } else {
            revert CustomError_118cdaa7();
        }
    }
    
    /// @custom:selector    0x750588cf
    /// @custom:signature   Unresolved_750588cf() public view returns (bytes memory)
    function Unresolved_750588cf() public view returns (bytes memory) {
        return abi.encodePacked(store_q, store_r, store_s, store_t, store_u, store_v, store_w);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(msg.sender == unresolved_e30c3978, CustomError_118cdaa7());
        store_ac = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ac;
        store_ad = var_b | store_ad & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_m, var_b);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_m;
    }
    
    /// @custom:selector    0x900cf0cf
    /// @custom:signature   Unresolved_900cf0cf() public view returns (uint256)
    function Unresolved_900cf0cf() public view returns (uint256) {
        return store_p;
    }
    
    /// @custom:selector    0x94c12786
    /// @custom:signature   Unresolved_94c12786() public payable
    function Unresolved_94c12786() public payable {
        require(store_a != 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(0 - store_k, "no rescue pending");
        require(block.timestamp >= uint64(var_g), "governance delay");
        (bool success, bytes memory ret0) = address(0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_b + ret0.length - var_b >= 0x20);
    }
    
    /// @custom:selector    0xa01ed07e
    /// @custom:signature   Unresolved_a01ed07e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a01ed07e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(msg.sender == store_m, CustomError_118cdaa7());
        require(!store_k, "rescue pending");
        require(arg0, "to=0");
        if (arg1 <= 0) {
            require(arg1 > 0, "exceeds surplus");
            uint256 var_f = 0xa0 + var_f;
            uint256 var_f = 0xc0 + var_f;
            if (msg.data[0x04 + arg2 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                uint256 var_f = var_f + 0x20;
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
                    require(0 == 0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3, "bad governance signature");
                    if (0x01 <= governanceNonce + 0x01) {
                        governanceNonce += 0x01;
                        if (block.timestamp <= 0x0e10 + block.timestamp) {
                            require(0x0e10 + block.timestamp <= 0xffffffffffffffff, "execute time overflow");
                            store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                            store_i = arg1;
                            store_j = governanceNonce;
                            store_k = uint64(0x0e10 + block.timestamp) | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_k;
                            emit Event_07599e66(arg0, governanceNonce, arg1, uint64(0x0e10 + block.timestamp));
                        }
                    }
                }
            }
        } else {
            (bool success, bytes memory ret0) = address(0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454).Unresolved_70a08231(address(this), 0x0f); // staticcall
            require(success);
            uint256 var_f = var_f + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_f + ret0.length - var_f >= 0x20);
        }
    }
    
    /// @custom:selector    0xa104045e
    /// @custom:signature   Unresolved_a104045e() public payable
    function Unresolved_a104045e() public payable {
        require(0 - store_z, "no max epoch delta pending");
        require(block.timestamp >= uint64(var_e), "governance delay");
        require(!store_w, "root pending");
        if (0x0539 != block.chainid) {
            require(var_f > 0, "max epoch delta=0");
        }
        store_x = 0;
        store_y = 0;
        store_z = 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_z;
        store_f = var_f;
        emit MaxEpochDeltaSet(var_f);
    }
    
    /// @custom:selector    0xb6b55f25
    /// @custom:signature   Unresolved_b6b55f25(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b55f25(uint256 arg0) public payable {
        require(store_a != 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg0 > 0, "amount=0");
        (bool success, bytes memory ret0) = address(0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_d + ret0.length - var_d >= 0x20);
        (bool success, bytes memory ret0) = address(0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this)); // call
        if (success & 0x23b872dd00000000000000000000000000000000000000000000000000000000 == 0x01) {
            require(success, CustomError_5274afe7());
            (bool success, bytes memory ret0) = address(0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_d + ret0.length - var_d >= 0x20);
            if (var_k - var_k <= var_k) {
                require(var_k - var_k > 0, "received=0");
                if (totalDeposited <= var_k - var_k + totalDeposited) {
                    totalDeposited += var_k - var_k;
                    emit Deposit(msg.sender, var_k - var_k);
                    store_a = 0x01;
                }
            }
        } else {
            require(!success & 0x01, CustomError_5274afe7());
        }
    }
    
    /// @custom:selector    0xd54ad2a1
    /// @custom:signature   Unresolved_d54ad2a1() public view returns (uint256)
    function Unresolved_d54ad2a1() public view returns (uint256) {
        return store_ae;
    }
    
    /// @custom:selector    0xd89135cd
    /// @custom:signature   Unresolved_d89135cd() public view returns (uint256)
    function Unresolved_d89135cd() public view returns (uint256) {
        return store_af;
    }
    
    /// @custom:selector    0xf18c65dc
    /// @custom:signature   Unresolved_f18c65dc() public payable
    function Unresolved_f18c65dc() public payable {
        (bool success, bytes memory ret0) = address(0x5e7f6e008c6d9d7ad4c7eb75bd4ce62864cc7454).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == store_m, CustomError_118cdaa7());
        require(arg0 - 0x199e54a7dfe9dcfd4567fd635a298e2902d0f8b3, "owner=governance signer");
        require(msg.sender == store_m, CustomError_118cdaa7());
        store_ac = arg0 | store_ac & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnershipTransferStarted(store_m, arg0);
    }
    
    /// @custom:selector    0xa5e63668
    /// @custom:signature   withdrawOperator(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawOperator(address arg0, uint256 arg1) public payable {
        require(true);
        require(msg.sender == store_m, CustomError_118cdaa7());
        require(store_a != 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(arg0, "to=0");
        require(arg1 > 0, "exceeds 15% cap");
        if (0x05dc == 0x05dc * store_b / store_b | !store_b && 0x05dc * store_b / 0x2710 - store_g <= 0x05dc * store_b / 0x2710) {
            require(arg1 <= 0x05dc * store_b / 0x2710 - store_g, "exceeds 15% cap");
        }
    }
}