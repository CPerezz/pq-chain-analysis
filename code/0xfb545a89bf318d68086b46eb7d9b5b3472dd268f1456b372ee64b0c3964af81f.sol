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
    address public forwardTarget; // storage slot: 0x00
    bytes32 store_f; // storage slot: 0x00
    address store_d; // storage slot: 0x01
    bytes store_a; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x02
    address public emergencyRescue; // storage slot: 0x03
    bytes32 store_g; // storage slot: 0x03
    
    error CustomError_00000000();
    event ConfigUpdated(address, address, bool);
    event ETHForwarded(address, address, uint256);
    event EmergencyWithdraw(address, address, uint256);
    event Event_50c5a87e();
    event Executed(address, uint256, bytes);
    event SponsorUpdated(address, address);
    event TokenSwept(address, address, uint256);
    
    /// @custom:selector    0x32737034
    /// @custom:signature   autoForwardEnabled() public view returns (bool)
    function autoForwardEnabled() public view returns (bool) {
        return uint8(store_a / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x214ff459
    /// @custom:signature   emergencyWithdrawETH(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function emergencyWithdrawETH(address arg0) public {
        require(true);
        require(msg.sender == emergencyRescue, CustomError_167ddacd());
        require(arg0, CustomError_d92e233d());
        if (0 - address(this).balance) {
            payable(address(arg0)).transfer(address(this).balance);
            require(success, CustomError_096dc0e1());
            emit EmergencyWithdraw(0, arg0, address(this).balance);
        }
    }
    
    /// @custom:selector    0x6edfcd23
    /// @custom:signature   gasSponsor() public view returns (address)
    function gasSponsor() public view returns (address) {
        return store_d;
    }
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   getBalance() public view returns (uint256)
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    /// @custom:selector    0xc3f909d4
    /// @custom:signature   getConfig() public view returns (bool)
    function getConfig() public view returns (bool) {
        return abi.encodePacked(forwardTarget, store_d, uint8(store_a / 0x010000000000000000000000000000000000000000), uint8(store_a / 0x01000000000000000000000000000000000000000000), emergencyRescue);
    }
    
    /// @custom:selector    0xbd7084b2
    /// @custom:signature   getNextNonce() public view returns (uint256)
    function getNextNonce() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0x3aecd0e3
    /// @custom:signature   getTokenBalance(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getTokenBalance(address arg0) public returns (uint256) {
        require(true);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_c + ret0.length - var_c >= 0x20);
        return var_e;
    }
    
    /// @custom:selector    0x537244c6
    /// @custom:signature   setForwardTarget(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setForwardTarget(address arg0) public {
        require(true);
        require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
        require(arg0, CustomError_d92e233d());
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        emit ConfigUpdated(arg0, store_d, uint8(store_a / 0x010000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x47d5e3ae
    /// @custom:signature   setGasSponsor(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGasSponsor(address arg0) public {
        require(true);
        require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
        store_a = arg0 | store_a & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit SponsorUpdated(store_d, arg0);
        emit ConfigUpdated(forwardTarget, store_d, uint8(store_a / 0x010000000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x1be19560
    /// @custom:signature   sweepToken(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function sweepToken(address arg0) public {
        require(true);
        if (!store_d) {
            require(store_d, CustomError_82b42900());
            require(forwardTarget, CustomError_d92e233d());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            require(0 - var_d, CustomError_7b7b36da());
            payable(address(arg0)).transfer(0);
            if (ret0.length == 0) {
                if (!success) {
                    require(success, CustomError_045c4b02());
                    emit TokenSwept(arg0, forwardTarget, var_d);
                }
            } else {
                if (!success) {
                    require(success, CustomError_045c4b02());
                } else {
                    require(var_d <= 0, CustomError_045c4b02());
                }
                emit TokenSwept(arg0, forwardTarget, var_d);
            }
        } else {
            require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
            require(forwardTarget, CustomError_d92e233d());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this), var_n); // staticcall
            require(success);
            uint256 var_c = var_c + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_c + ret0.length - var_c >= 0x20);
            require(0 - var_d, CustomError_7b7b36da());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_00000000(var_o, var_p); // call
            if (ret0.length == 0) {
                if (!success) {
                    require(success, CustomError_045c4b02());
                    emit TokenSwept(arg0, forwardTarget, var_d);
                } else {
                    require(var_q <= 0);
                }
            } else {
                if (!success) {
                    require(success, CustomError_045c4b02());
                } else {
                    require(var_d <= 0, CustomError_045c4b02());
                }
                emit TokenSwept(arg0, forwardTarget, var_d);
            }
        }
    }
    
    /// @custom:selector    0x056f1cd8
    /// @custom:signature   Unresolved_056f1cd8(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_056f1cd8(address arg0) public {
        require(true);
        require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
    }
    
    /// @custom:selector    0x0653c1c1
    /// @custom:signature   Unresolved_0653c1c1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0653c1c1(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x158ef93e
    /// @custom:signature   Unresolved_158ef93e() public view returns (bool)
    function Unresolved_158ef93e() public view returns (bool) {
        return uint8(store_a / 0x01000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x37a9ba94
    /// @custom:signature   Unresolved_37a9ba94(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_37a9ba94(address arg0) public pure {
        require(true);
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
    
    /// @custom:selector    0x682458bd
    /// @custom:signature   Unresolved_682458bd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_682458bd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6bcf9c42
    /// @custom:signature   Unresolved_6bcf9c42(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6bcf9c42(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        uint256 var_b = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = var_a + 0xc0;
        uint256 var_a = 0x62 + var_a;
        return keccak256(memory[0x20 + var_a:0x20 + var_a + var_b]);
    }
    
    /// @custom:selector    0x6d3e4481
    /// @custom:signature   Unresolved_6d3e4481() public
    function Unresolved_6d3e4481() public {
        if (!store_d) {
            require(store_d, CustomError_82b42900());
        } else {
            require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
        }
        require(forwardTarget, CustomError_d92e233d());
        if (0 - address(this).balance) {
            payable(address(forwardTarget)).transfer(address(this).balance);
            require(success, CustomError_096dc0e1());
            emit ETHForwarded(address(this), forwardTarget, address(this).balance);
        }
    }
    
    /// @custom:selector    0x75e68502
    /// @custom:signature   Unresolved_75e68502(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_75e68502(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x76405b93
    /// @custom:signature   Unresolved_76405b93(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_76405b93(uint256 arg0) public {
        if (!msg.value) {
            require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
            store_a = 0x010000000000000000000000000000000000000000 * arg0 | store_a & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff;
            emit ConfigUpdated(forwardTarget, store_d | address(0x010000000000000000000000000000000000000000 * arg0), uint8((0x010000000000000000000000000000000000000000 * arg0 | store_a & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff) / 0x010000000000000000000000000000000000000000));
        }
        revert();
    }
    
    /// @custom:selector    0x909b19d9
    /// @custom:signature   Unresolved_909b19d9(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_909b19d9(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (!store_d) {
            require(store_d, CustomError_82b42900());
            require(forwardTarget, CustomError_d92e233d());
        } else {
            require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
            require(forwardTarget, CustomError_d92e233d());
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
                uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
                if (0 >= msg.data[0x04 + arg0]) {
                    if (0 >= msg.data[0x04 + arg0]) {
                        emit Event_50c5a87e(forwardTarget, 0x40, var_b + 0x60 - var_b, msg.data[0x04 + arg0], var_j);
                    } else {
                        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                    }
                } else {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_70a08231(address(this), var_l); // staticcall
                        require(success);
                        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_b + ret0.length - var_b >= 0x20);
                        if (0 < msg.data[0x04 + arg0]) {
                            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                            payable(address(address(msg.data[0x04 + arg0 + 0x20]))).transfer(0);
                            if (ret0.length == 0) {
                                if (!success) {
                                    require(success, CustomError_045c4b02());
                                    if (0 < var_j && 0 < msg.data[0x04 + arg0]) {
                                        require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                                        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                                    }
                                } else {
                                    require(0x80 + var_r - 0x80 < 0x20, CustomError_045c4b02());
                                }
                            } else {
                                require(success, CustomError_045c4b02());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9463f7a6
    /// @custom:signature   Unresolved_9463f7a6(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_9463f7a6(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg3 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xaffed0e0
    /// @custom:signature   Unresolved_affed0e0() public view returns (uint256)
    function Unresolved_affed0e0() public view returns (uint256) {
        return store_e;
    }
    
    /// @custom:selector    0xb425ef83
    /// @custom:signature   Unresolved_b425ef83() public
    function Unresolved_b425ef83() public {
        require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
        if (forwardTarget && address(this).balance > 0) {
            payable(address(forwardTarget)).transfer(address(this).balance);
            require(success, CustomError_096dc0e1());
            emit ETHForwarded(address(this), forwardTarget, address(this).balance);
        }
    }
    
    /// @custom:selector    0xb61d27f6
    /// @custom:signature   Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b61d27f6(address arg0, uint256 arg1, uint256 arg2) public returns (bytes memory) {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
        uint256 var_b = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
        payable(address(arg0)).transfer(arg1);
        if (ret0.length == 0) {
            require(success, CustomError_acfdb444());
            emit Executed(arg0, arg1, 0x40, msg.data[0x04 + arg2]);
            return abi.encodePacked(0x20, var_h);
        } else {
            require(success, CustomError_acfdb444());
            emit Executed(arg0, arg1, 0x40, msg.data[0x04 + arg2]);
            return abi.encodePacked(0x20, var_b, msg.data[0x04 + arg2]);
        }
    }
    
    /// @custom:selector    0xc6f942a7
    /// @custom:signature   Unresolved_c6f942a7(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c6f942a7(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xef44de42
    /// @custom:signature   Unresolved_ef44de42(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ef44de42(uint256 arg0, address arg1) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        if (!store_a) {
            require(store_a, CustomError_82b42900());
            require(arg1, CustomError_d92e233d());
        } else {
            require(!uint8(store_a / 0x01000000000000000000000000000000000000000000), CustomError_82b42900());
            require(arg1, CustomError_d92e233d());
            if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
                uint256 var_b = var_b + (0x20 + 0x20 * msg.data[0x04 + arg0]);
                if (0 >= msg.data[0x04 + arg0]) {
                    if (0 >= msg.data[0x04 + arg0]) {
                        emit Event_50c5a87e(arg1, 0x40, var_b + 0x60 - var_b, msg.data[0x04 + arg0], var_j);
                    } else {
                        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                    }
                } else {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_70a08231(address(this), var_l); // staticcall
                        require(success);
                        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_b + ret0.length - var_b >= 0x20);
                        if (0 < msg.data[0x04 + arg0]) {
                            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                            payable(address(address(msg.data[0x04 + arg0 + 0x20]))).transfer(0);
                            if (ret0.length == 0) {
                                if (!success) {
                                    require(success, CustomError_045c4b02());
                                    if (0 < var_j && 0 < msg.data[0x04 + arg0]) {
                                        require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                                        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                                    }
                                } else {
                                    require(0x80 + var_r - 0x80 < 0x20, CustomError_045c4b02());
                                }
                            } else {
                                require(success, CustomError_045c4b02());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfb162e03
    /// @custom:signature   Unresolved_fb162e03(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fb162e03(address arg0) public pure {
        require(true);
    }
}