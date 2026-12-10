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
    uint256 public constant exchangeRate = 1000000000000000000;
    bytes public constant getRewardTokens = 0xBytes([]);
    bytes public constant getTokensIn = 0xBytes([0]);
    bytes public constant getTokensOut = 0xBytes([0]);
    bytes public constant rewardIndexesCurrent = 0xBytes([]);
    bytes public constant rewardIndexesStored = 0xBytes([]);
    uint256 public constant unresolved_313ce567 = 18;
    uint256 public constant yieldToken = 437426098194082895061803372304124391670360729779;
    
    bytes32 store_i; // storage slot: 0x02
    uint248 store_f; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    bytes32 store_n; // storage slot: 0x05
    bytes32 store_o; // storage slot: 0x06
    address public unresolved_8da5cb5b; // storage slot: 0x08
    bytes32 store_c; // storage slot: 0x08
    address public unresolved_e30c3978; // storage slot: 0x09
    bytes32 store_d; // storage slot: 0x09
    bytes32 store_l; // storage slot: 0x3a
    uint8 store_j; // storage slot: 0x3a
    uint256 store_e; // storage slot: 0x3b
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) public unresolved_dd62ed3e; // storage slot: 0x01
    mapping(address => uint256) public unresolved_7ecebe00; // storage slot: 0x07
    
    error SYZeroRedeem();
    event Deposit(address, address, address, uint256, uint256);
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Redeem(address, address, address, uint256, uint256);
    event SupplyCapUpdated(uint256);
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x128fced1
    /// @custom:signature   accruedRewards(address arg0) public pure returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function accruedRewards(address arg0) public pure returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        if (!(var_a + 0x20 > 0xffffffffffffffff | var_a + 0x20 < var_a)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0xa40bee50
    /// @custom:signature   assetInfo() public payable returns (bytes memory)
    function assetInfo() public payable returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        (bool success, bytes memory ret0) = address(0x4c9edd5852cd905f086c759e8383e09bff1e68b3).Unresolved_313ce567(var_b); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                require(!(var_f - uint8(var_f)));
                return abi.encodePacked(0, 0x4c9edd5852cd905f086c759e8383e09bff1e68b3, uint8(var_f));
            }
        } else {
            return abi.encodePacked(0, 0x4c9edd5852cd905f086c759e8383e09bff1e68b3, 0);
        }
    }
    
    /// @custom:selector    0x4e71e0c8
    /// @custom:signature   claimOwnership() public payable
    function claimOwnership() public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(!(msg.sender - unresolved_e30c3978), "Ownable: caller != pending owner");
        emit Event_8be0079c(unresolved_8da5cb5b, unresolved_e30c3978);
        store_c = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_c | unresolved_e30c3978;
        store_d = store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xef5cfb8c
    /// @custom:signature   claimRewards(address arg0) public pure returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claimRewards(address arg0) public pure returns (bytes memory) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        if (!(var_a + 0x20 > 0xffffffffffffffff | var_a + 0x20 < var_a)) {
            return abi.encodePacked(0x20, var_g);
        }
    }
    
    /// @custom:selector    0x0186533d
    /// @custom:signature   getAbsoluteSupplyCap() public view returns (uint256)
    function getAbsoluteSupplyCap() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_e;
    }
    
    /// @custom:selector    0x80975cc4
    /// @custom:signature   getAbsoluteTotalSupply() public view returns (uint248)
    function getAbsoluteTotalSupply() public view returns (uint248) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_f;
    }
    
    /// @custom:selector    0xfa5a4f06
    /// @custom:signature   isValidTokenIn(address arg0) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isValidTokenIn(address arg0) public pure returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        return arg0 == 0x4c9edd5852cd905f086c759e8383e09bff1e68b3;
    }
    
    /// @custom:selector    0x784367d6
    /// @custom:signature   isValidTokenOut(address arg0) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isValidTokenOut(address arg0) public pure returns (address) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        return arg0 == 0x4c9edd5852cd905f086c759e8383e09bff1e68b3;
    }
    
    /// @custom:selector    0xb8f82b26
    /// @custom:signature   previewDeposit(address arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function previewDeposit(address arg0, uint256 arg1) public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg0 - 0x4c9edd5852cd905f086c759e8383e09bff1e68b3), CustomError_aeabe718());
        if (store_f <= store_f + arg1) {
            require(store_f + arg1 <= store_e, CustomError_4b344b11());
            return arg1;
        }
    }
    
    /// @custom:selector    0xcbe52ae3
    /// @custom:signature   previewRedeem(address arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function previewRedeem(address arg0, uint256 arg1) public pure returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg0 - 0x4c9edd5852cd905f086c759e8383e09bff1e68b3), CustomError_88a50561());
        return arg1;
    }
    
    /// @custom:selector    0x8f770ad0
    /// @custom:signature   supplyCap() public view returns (uint256)
    function supplyCap() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_e;
    }
    
    /// @custom:selector    0x078dfbe7
    /// @custom:signature   Unresolved_078dfbe7(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_078dfbe7(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        if (!arg1) {
            store_d = store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        } else {
            require(arg0, "Ownable: zero address");
            emit Event_8be0079c(unresolved_8da5cb5b, arg0);
            store_c = store_c & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
            store_d = store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        }
        return ;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender, "ERC20: approve from the zero address");
        require(arg0, "ERC20: approve to the zero address");
        unresolved_dd62ed3e[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint248)
    function Unresolved_18160ddd() public view returns (uint248) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_f;
    }
    
    /// @custom:selector    0x20e8c565
    /// @custom:signature   Unresolved_20e8c565(address arg0, address arg1, uint248 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint248", "bytes31", "int248"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_20e8c565(address arg0, address arg1, uint248 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x80);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(store_i >> 0xf8 != 0x02, "ReentrancyGuard: reentrant call");
        store_i = store_f | 0x0200000000000000000000000000000000000000000000000000000000000000;
        require(!(arg1 - 0x4c9edd5852cd905f086c759e8383e09bff1e68b3), CustomError_aeabe718());
        require(arg2, CustomError_a907f2f0());
        require(arg1, "eth mismatch");
        if (!(var_g + 0xa0 > 0xffffffffffffffff | var_g + 0xa0 < var_g)) {
            uint256 var_g = var_g + 0xa0;
            if (!(var_g + 0x40 > 0xffffffffffffffff | var_g + 0x40 < var_g)) {
                uint256 var_g = var_g + 0x40;
                (bool success, bytes memory ret0) = address(arg1).Unresolved_23b872dd(msg.sender); // call
                if (!ret0.length) {
                    if (!success) {
                        require(!var_l);
                        if (0 < var_p) {
                            revert("SafeERC20: low-level call failed");
                        } else {
                            revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                        }
                    } else {
                        require(var_l, "Address: call to non-contract");
                        require(0x60 + var_l - 0x60 >= 0x20);
                        require(!(0x64 - 0x64));
                        require(0x64, "SafeERC20: ERC20 operation did not succeed");
                        require(arg2 >= arg3, CustomError_bc71f2ba());
                        require(arg0, "ERC20: mint to the zero address");
                        require(!store_j, "Pausable: paused");
                        require(arg2 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
                        if (store_f + arg2 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
                            store_i = store_i & 0xff00000000000000000000000000000000000000000000000000000000000000 | uint248(store_f + arg2);
                            if (unresolved_70a08231[arg0] <= unresolved_70a08231[arg0] + arg2) {
                                unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000] += arg2;
                                emit Transfer(0, 0x4e487b7100000000000000000000000000000000000000000000000000000000, arg2);
                                require(store_f <= store_e, CustomError_4b344b11());
                                emit Deposit(msg.sender, 0x4e487b7100000000000000000000000000000000000000000000000000000000, arg1, arg2, arg2);
                                store_i = store_f | 0x0100000000000000000000000000000000000000000000000000000000000000;
                                return arg2;
                            }
                        }
                    }
                } else {
                    if (ret0.length <= 0xffffffffffffffff && !(var_g + ((ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + ((ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
                        require(success);
                        if (!arg1.code.length) {
                            revert("Address: call to non-contract");
                        } else {
                            revert("SafeERC20: ERC20 operation did not succeed");
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(store_i >> 0xf8 != 0x02, "ReentrancyGuard: reentrant call");
        store_i = store_f | 0x0200000000000000000000000000000000000000000000000000000000000000;
        if (unresolved_dd62ed3e[arg0][msg.sender] - type(uint256).max) {
            require(unresolved_dd62ed3e[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
            require(arg0, "ERC20: approve from the zero address");
            require(msg.sender, "ERC20: approve to the zero address");
            unresolved_dd62ed3e[arg0][msg.sender] -= arg2;
            emit Event_8c5be1e5(arg0, msg.sender, unresolved_dd62ed3e[arg0][msg.sender] - arg2);
            require(arg0, "ERC20: transfer from the zero address");
            require(arg1, "ERC20: transfer to the zero address");
            if (arg0 == arg1) {
                revert("ERC20: transfer to self");
            } else {
                revert("Pausable: paused");
            }
        } else {
            require(arg0, "ERC20: transfer from the zero address");
            require(arg1, "ERC20: transfer to the zero address");
            require(arg0 != arg1, "ERC20: transfer to self");
            require(!store_j, "Pausable: paused");
            require(unresolved_70a08231[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
            unresolved_70a08231[arg0] -= arg2;
            if (unresolved_70a08231[arg1] <= unresolved_70a08231[arg1] + arg2) {
                unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000] += arg2;
                emit Transfer(arg0, 0x4e487b7100000000000000000000000000000000000000000000000000000000, arg2);
                if (!arg0) {
                    require(store_f <= store_e, CustomError_4b344b11());
                }
                store_i = store_f | 0x0100000000000000000000000000000000000000000000000000000000000000;
                return 0x01;
            }
        }
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        if (address(this) == 0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020) {
            if (block.chainid != 0x01) {
                if (!(var_g + 0xc0 > 0xffffffffffffffff | var_g + 0xc0 < var_g)) {
                    uint256 var_g = var_g + 0xc0;
                    return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_k]);
                }
            } else {
                return 0x410413d1e8ad68b7c93307a538e672873a606101670841a68f167108b81d0190;
            }
        } else {
            return 0x410413d1e8ad68b7c93307a538e672873a606101670841a68f167108b81d0190;
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(store_j, "Pausable: not paused");
        store_l = store_l & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_5db9ee0a(msg.sender);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        return store_j;
    }
    
    /// @custom:selector    0x769f8e5d
    /// @custom:signature   Unresolved_769f8e5d(address arg0, uint248 arg1, address arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint248", "bytes31", "int248"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_769f8e5d(address arg0, uint248 arg1, address arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xa0);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!(arg4 - arg4));
        require(store_i >> 0xf8 != 0x02, "ReentrancyGuard: reentrant call");
        store_i = store_f | 0x0200000000000000000000000000000000000000000000000000000000000000;
        require(!(arg2 - 0x4c9edd5852cd905f086c759e8383e09bff1e68b3), CustomError_88a50561());
        require(arg1, CustomError_c3d83b07());
        require(address(this), "ERC20: burn from the zero address");
        require(!store_j, "Pausable: paused");
        require(unresolved_70a08231[address(this)] >= arg1, "ERC20: burn amount exceeds balance");
        unresolved_70a08231[address(this)] -= arg1;
        require(arg1 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        if (store_f - arg1 <= 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
            store_i = store_i & 0xff00000000000000000000000000000000000000000000000000000000000000 | uint248(store_f - arg1);
            emit Transfer(0x4e487b7100000000000000000000000000000000000000000000000000000000, 0, arg1);
            require(address(this), CustomError_4b344b11());
            if (!(var_j + 0x80 > 0xffffffffffffffff | var_j + 0x80 < var_j)) {
                uint256 var_j = var_j + 0x80;
                if (!(var_j + 0x40 > 0xffffffffffffffff | var_j + 0x40 < var_j)) {
                    uint256 var_j = var_j + 0x40;
                    (bool success, bytes memory ret0) = address(0x4c9edd5852cd905f086c759e8383e09bff1e68b3).Unresolved_a9059cbb(arg0); // call
                    if (!ret0.length) {
                        if (!success) {
                            require(!var_m);
                            if (0 < var_q) {
                                revert("SafeERC20: low-level call failed");
                            } else {
                                revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                            }
                        } else {
                            require(var_m, "Address: call to non-contract");
                            require(0x60 + var_m - 0x60 >= 0x20);
                            require(0x44 - 0x44, "SafeERC20: ERC20 operation did not succeed");
                        }
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_j + ((ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_j + ((ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_j)) {
                            require(success);
                            if (!address(0x4c9edd5852cd905f086c759e8383e09bff1e68b3).code.length) {
                                revert("Address: call to non-contract");
                            } else {
                                revert("SafeERC20: ERC20 operation did not succeed");
                            }
                        }
                    }
                }
            }
            payable(address(arg0)).transfer(arg1);
            if (!ret0.length) {
                require(success, "eth send failed");
                require(arg1 >= arg3, CustomError_bfee4ca0());
                emit Redeem(msg.sender, arg0, arg2, arg1, arg1);
                store_i = store_f | 0x0100000000000000000000000000000000000000000000000000000000000000;
                return arg1;
            }
        }
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(!store_j, "Pausable: paused");
        store_l = store_l & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0);
        require(0x535920457468656e61205553446500000000000000000000000000000000000e == 0xff, CustomError_b3512b0c());
        if (store_n >> 0x01 < 0x20 != (store_n & 0x01) && !(var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
            uint256 var_d = var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            if (0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff) {
                if (store_o >> 0x01 < 0x20 != (store_o & 0x01) && (0x01 == (store_o & 0x01) && !(var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d))) {
                    uint256 var_d = var_d + (0x20 + var_d - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                }
            } else {
                require(0x01 <= 0x1f, CustomError_b3512b0c());
            }
        }
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(!(arg0 - arg0));
        require(store_i >> 0xf8 != 0x02, "ReentrancyGuard: reentrant call");
        store_i = store_f | 0x0200000000000000000000000000000000000000000000000000000000000000;
        require(msg.sender, "ERC20: transfer from the zero address");
        require(arg0, "ERC20: transfer to the zero address");
        require(msg.sender != arg0, "ERC20: transfer to self");
        require(!store_j, "Pausable: paused");
        require(unresolved_70a08231[msg.sender] >= arg1, "ERC20: transfer amount exceeds balance");
        unresolved_70a08231[msg.sender] -= arg1;
        if (unresolved_70a08231[arg0] <= unresolved_70a08231[arg0] + arg1) {
            unresolved_70a08231[0x4e487b7100000000000000000000000000000000000000000000000000000000] += arg1;
            emit Transfer(msg.sender, 0x4e487b7100000000000000000000000000000000000000000000000000000000, arg1);
            if (!msg.sender) {
                require(store_f <= store_e, CustomError_4b344b11());
            }
            store_i = store_f | 0x0100000000000000000000000000000000000000000000000000000000000000;
            return 0x01;
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_d505accf(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0xe0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - uint8(arg4)));
        require(block.timestamp <= arg3, "ERC20Permit: expired deadline");
        unresolved_7ecebe00[var_h] += 0x01;
        if (!(var_m + 0xe0 > 0xffffffffffffffff | var_m + 0xe0 < var_m)) {
            uint256 var_m = var_m + 0xe0;
            if (address(this) == 0x40e6c99441abfc4f5ee9153f0baf59c7f3d75020 && (block.chainid != 0x01 && !(var_m + 0xc0 > 0xffffffffffffffff | var_m + 0xc0 < var_m))) {
                uint256 var_m = var_m + 0xc0;
                if (arg6 > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    require(0x03 >= 0x05, "ECDSA: invalid signature 's' value");
                } else {
                    var_u = keccak256(memory[var_m:var_m + 0x42]);
                    require(memory[0x20]);
                }
            }
        }
    }
    
    /// @custom:selector    0xe5a97f07
    /// @custom:signature   updateSupplyCap(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updateSupplyCap(uint256 arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_e = arg0;
        emit SupplyCapUpdated(arg0);
    }
}