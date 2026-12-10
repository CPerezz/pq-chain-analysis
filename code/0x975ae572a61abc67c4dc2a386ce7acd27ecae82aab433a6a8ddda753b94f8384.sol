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
    uint256 public constant GUARDIAN_TIMELOCK = 1209600;
    uint256 public constant MAX_FEE_BPS = 500;
    uint256 public constant proxiableUUID = 3963877391197344453575983046348115674221700746820753546331534351508065746944;
    uint256 public constant QUOTE_VALIDITY = 300;
    uint256 public constant REFUND_TIMELOCK = 604800;
    uint256 public constant ROLE_TIMELOCK = 86400;
    bytes public constant unresolved_54fd4d50 = 0xBytes([49, 46, 50, 46, 48]);
    uint256 public constant unresolved_72a889e2 = 3;
    uint256 public constant unresolved_bb4701e9 = 604800;
    uint256 public constant unresolved_c833a598 = 604800;
    uint256 public constant unresolved_eeb017cb = 604800;
    uint256 public constant UPGRADE_TIMELOCK = 172800;
    uint256 public constant WITHDRAW_TIMELOCK = 86400;
    
    bytes32 bridgeTokenm; // storage slot: 0x00
    uint8 bridgeTokenk; // storage slot: 0x00
    uint8 bridgeTokenl; // storage slot: 0x00
    address store_k; // storage slot: 0x33
    bytes32 store_by; // storage slot: 0x33
    address bridgeTokena; // storage slot: 0x65
    bytes32 store_bx; // storage slot: 0x65
    bytes32 store_bm; // storage slot: 0x97
    uint8 store_bl; // storage slot: 0x97
    uint256 store_u; // storage slot: 0xc9
    bytes32 bridgeTokenc; // storage slot: 0x015f
    bytes32 bridgeTokend; // storage slot: 0x0161
    bytes32 bridgeTokene; // storage slot: 0x0162
    address public bridgeToken; // storage slot: 0x0193
    address public unresolved_46904840; // storage slot: 0x0194
    bytes32 store_w; // storage slot: 0x0194
    address public unresolved_8406c079; // storage slot: 0x0195
    bytes32 store_bt; // storage slot: 0x0195
    address public unresolved_452a9320; // storage slot: 0x0196
    bytes32 store_x; // storage slot: 0x0196
    address public gasOracle; // storage slot: 0x0197
    bytes32 bridgeTokenh; // storage slot: 0x0197
    address public gasFeeRecipient; // storage slot: 0x0198
    bytes32 bridgeTokenj; // storage slot: 0x0198
    address public pendingRelayer; // storage slot: 0x0199
    bytes32 store_p; // storage slot: 0x0199
    address public pendingFeeRecipient; // storage slot: 0x019a
    bytes32 store_i; // storage slot: 0x019a
    address public unresolved_762c31ba; // storage slot: 0x019b
    bytes32 store_m; // storage slot: 0x019b
    address public unresolved_a84ddbf0; // storage slot: 0x019c
    bytes32 store_bv; // storage slot: 0x019c
    address public unresolved_6b92f7f2; // storage slot: 0x019d
    bytes32 store_be; // storage slot: 0x019d
    uint256 public unresolved_b5b2a91b; // storage slot: 0x019e
    uint256 public unresolved_76697825; // storage slot: 0x019f
    uint256 public unresolved_dbfaedd1; // storage slot: 0x01a0
    uint256 public unresolved_d6632c61; // storage slot: 0x01a1
    uint256 public unresolved_de850b8e; // storage slot: 0x01a2
    uint256 public maxPerTx; // storage slot: 0x01a3
    uint256 public unresolved_c14527cd; // storage slot: 0x01a4
    uint256 store_z; // storage slot: 0x01a5
    uint256 bridgeTokeni; // storage slot: 0x01a6
    uint256 public dailyVolume; // storage slot: 0x01a7
    bytes32 store_bz; // storage slot: 0x01a8
    bytes32 store_y; // storage slot: 0x01a9
    bytes32 store_bn; // storage slot: 0x01aa
    uint256 public minSendAmount; // storage slot: 0x01ab
    uint256 public minReceiveAmount; // storage slot: 0x01ac
    bytes accruedFeesi; // storage slot: 0x01ad
    uint256 public accruedFees; // storage slot: 0x01ae
    bytes32 accruedFeesc; // storage slot: 0x01af
    uint256 public pendingRefundAmount; // storage slot: 0x01be
    uint256 public unresolved_9f3dd0ce; // storage slot: 0x01bf
    address public pendingImplementation; // storage slot: 0x01c0
    bytes32 store_s; // storage slot: 0x01c0
    uint256 public implementationChangeTimestamp; // storage slot: 0x01c1
    address public pendingWithdrawRecipient; // storage slot: 0x01c2
    bytes32 bridgeTokenf; // storage slot: 0x01c2
    uint256 public pendingWithdrawAmount; // storage slot: 0x01c3
    uint256 public unresolved_b7856678; // storage slot: 0x01c4
    address public pendingEmergencyRecipient; // storage slot: 0x01c5
    bytes32 store_f; // storage slot: 0x01c5
    uint256 public emergencyWithdrawProposalTimestamp; // storage slot: 0x01c6
    address public lastPauser; // storage slot: 0x01c7
    bytes32 bridgeTokenb; // storage slot: 0x01c7
    bytes32 accruedFeesm; // storage slot: 0x01c8
    address public emergencyImplementation; // storage slot: 0x01c9
    bytes32 store_bb; // storage slot: 0x01c9
    uint8 accruedFeesq; // storage slot: 0x01c9
    uint256 public unresolved_91950d1e; // storage slot: 0x01ca
    address store_bi; // storage slot: var_d
    address store_bo; // storage slot: var_a
    bytes32 store_bk; // storage slot: var_d
    bytes32 store_bq; // storage slot: var_a
    uint8 store_bj; // storage slot: var_d
    uint8 store_bp; // storage slot: var_a
    
    mapping(uint256 => bytes32) storage_map_ax; // storage slot: 0x01b0
    mapping(uint256 => bytes32) storage_map_aw; // storage slot: 0x01b1
    mapping(uint256 => bytes32) storage_map_az; // storage slot: 0x01b2
    mapping(uint256 => uint256) public unresolved_7bd74ff9; // storage slot: 0x01b3
    mapping(uint256 => uint256) public unresolved_e46b737b; // storage slot: 0x01b4
    mapping(uint256 => bytes) storage_map_au; // storage slot: 0x01b5
    mapping(uint256 => uint256) public unresolved_c4b06a6d; // storage slot: 0x01b6
    mapping(uint256 => uint256) public unresolved_570b057d; // storage slot: 0x01b7
    mapping(address => bytes32) storage_map_b; // storage slot: 0x01b8
    mapping(address => mapping(uint256 => uint8)) storage_map_at; // storage slot: 0x01b9
    mapping(address => mapping(uint256 => mapping(uint256 => uint8))) storage_map_br; // storage slot: 0x01ba
    mapping(address => mapping(uint256 => uint256)) public lockedAmount; // storage slot: 0x01bb
    mapping(address => mapping(uint256 => uint256)) public unresolved_72d209d9; // storage slot: 0x01bc
    mapping(address => mapping(uint256 => uint256)) public unresolved_9259a9ff; // storage slot: 0x01bd
    
    error CustomError_00000000();
    event Blacklisted(address, bool);
    event ChainSupported(uint256, bool);
    event Deposit(address, uint256, uint256);
    event EmergencyWithdraw(address, uint256, uint256, uint256);
    event EmergencyWithdrawCancelled(address);
    event EmergencyWithdrawProposed(address, uint256);
    event Event_039e4fda();
    event Event_0534c732();
    event Event_08740a95();
    event Event_1f081124();
    event Event_4e1069c2();
    event Event_4e764ffb();
    event Event_5a3c53ab();
    event Event_5db9ee0a();
    event Event_5f94f861();
    event Event_62e78cea();
    event Event_6b5dc18b();
    event Event_798722a0();
    event Event_7c25d214();
    event Event_8196a87e();
    event Event_845d8e23();
    event Event_87161e36();
    event Event_8be0079c();
    event Event_93faf73b();
    event Event_a000bd00();
    event Event_ba35ce07();
    event Event_bc7cd75a();
    event Event_ce674c64();
    event Event_dbd1bc7e();
    event Event_e2469f6b();
    event Event_e982aa34();
    event FeeRateUpdated(uint256, uint256);
    event FeeRecipientChangeCancelled(address);
    event FeeRecipientChangeProposed(address, uint256);
    event FeeRecipientUpdated(address, address);
    event GasFeeRecipientUpdated(address, address);
    event GasOracleUpdated(address, address);
    event GuardianChangeCancelled(address);
    event GuardianChangeProposed(address, uint256);
    event GuardianUpdated(address, address);
    event LimitsUpdated(uint256, uint256);
    event OwnershipTransferStarted(address, address);
    event RefundCancelled(address, uint256);
    event RelayerChangeCancelled(address);
    event RelayerChangeProposed(address, uint256);
    event RelayerUpdated(address, address);
    event UpgradeCancelled(address);
    event UpgradeConfirmed(address);
    event UpgradeProposed(address, uint256);
    event WithdrawCancelled(address, uint256);
    
    /// @custom:selector    0xdbac26e9
    /// @custom:signature   blacklisted(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function blacklisted(address arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        var_c = storage_map_b[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x683131c9
    /// @custom:signature   cancelEmergencyWithdraw() public payable
    function cancelEmergencyWithdraw() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(pendingEmergencyRecipient, CustomError_97412bbc());
        store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        emergencyWithdrawProposalTimestamp = 0;
        emit EmergencyWithdrawCancelled(pendingEmergencyRecipient);
    }
    
    /// @custom:selector    0xd3745aba
    /// @custom:signature   cancelFeeRecipientChange() public payable
    function cancelFeeRecipientChange() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(pendingFeeRecipient, CustomError_9899189a());
        emit FeeRecipientChangeCancelled(pendingFeeRecipient);
        store_i = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
        unresolved_76697825 = 0;
    }
    
    /// @custom:selector    0xfb49fe27
    /// @custom:signature   cancelGuardianChange() public payable
    function cancelGuardianChange() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_762c31ba, CustomError_9899189a());
        emit GuardianChangeCancelled(unresolved_762c31ba);
        store_m = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        unresolved_dbfaedd1 = 0;
    }
    
    /// @custom:selector    0x0f656bc2
    /// @custom:signature   cancelRelayerChange() public payable
    function cancelRelayerChange() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(pendingRelayer, CustomError_9899189a());
        emit RelayerChangeCancelled(pendingRelayer);
        store_p = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        unresolved_b5b2a91b = 0;
    }
    
    /// @custom:selector    0x55f29166
    /// @custom:signature   cancelUpgrade() public payable
    function cancelUpgrade() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(pendingImplementation, CustomError_3cbe5954());
        emit UpgradeCancelled(pendingImplementation);
        store_s = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
        implementationChangeTimestamp = 0;
    }
    
    /// @custom:selector    0xe8f5a07e
    /// @custom:signature   collectAccruedFees() public payable
    function collectAccruedFees() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(store_u != 0x02, "ReentrancyGuard: reentrant call");
        store_u = 0x02;
        require(unresolved_46904840, CustomError_d92e233d());
        if (!accruedFees) {
            store_u = 0x01;
        } else {
            accruedFees = 0;
            if (0x01 - block.chainid) {
                uint256 var_a = 0x40 + (var_f + 0x24) - var_f + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
                if (!(var_f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_f + 0x24) - var_f + 0x1f) < var_f | var_f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_f + 0x24) - var_f + 0x1f) > 0xffffffffffffffff)) {
                    uint256 var_f = var_f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_f + 0x24) - var_f + 0x1f);
                    if (!(var_f + 0x40 > 0xffffffffffffffff | var_f + 0x40 < var_f)) {
                        uint256 var_f = var_f + 0x40;
                        (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(unresolved_46904840); // call
                        if (!ret0.length) {
                            if (!success) {
                                require(!var_k);
                                if (0 < var_o) {
                                    revert("SafeERC20: low-level call failed");
                                } else {
                                    revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                }
                            } else {
                                require(var_k, "Address: call to non-contract");
                                require(0x20 + (0x60 + var_k) - 0x80 >= 0x20);
                                require(!(var_a - var_a));
                                require(var_a, "SafeERC20: ERC20 operation did not succeed");
                                emit Event_4e1069c2(unresolved_46904840, accruedFees);
                                store_u = 0x01;
                            }
                        } else {
                            if (ret0.length <= 0xffffffffffffffff && !(var_f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_f | var_f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                uint256 var_f = var_f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f);
                                require(success);
                                require(bridgeToken.code.length, "Address: call to non-contract");
                                require(!var_o, "SafeERC20: ERC20 operation did not succeed");
                                emit Event_4e1069c2(unresolved_46904840, accruedFees);
                                store_u = 0x01;
                            }
                        }
                    }
                }
            } else {
                require(bridgeToken.code.length);
                (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(unresolved_46904840, accruedFees); // call
                require(success);
                if (success) {
                    if (var_f <= 0xffffffffffffffff) {
                        emit Event_4e1069c2(unresolved_46904840, accruedFees);
                        store_u = 0x01;
                    }
                } else {
                    emit Event_4e1069c2(unresolved_46904840, accruedFees);
                    store_u = 0x01;
                }
            }
        }
    }
    
    /// @custom:selector    0x8d1bd4f2
    /// @custom:signature   confirmFeeRecipient() public payable
    function confirmFeeRecipient() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(pendingFeeRecipient, CustomError_9899189a());
        require(block.timestamp >= unresolved_76697825, CustomError_06cde084());
        emit FeeRecipientUpdated(unresolved_46904840, pendingFeeRecipient);
        store_w = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_w | pendingFeeRecipient;
        store_i = store_i & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        unresolved_76697825 = 0;
    }
    
    /// @custom:selector    0x1e0ea61e
    /// @custom:signature   confirmGuardian() public payable
    function confirmGuardian() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_762c31ba, CustomError_9899189a());
        require(block.timestamp >= unresolved_dbfaedd1, CustomError_06cde084());
        emit GuardianUpdated(unresolved_452a9320, unresolved_762c31ba);
        store_x = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_x | unresolved_762c31ba;
        store_m = store_m & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        unresolved_dbfaedd1 = 0;
    }
    
    /// @custom:selector    0x5a4d30cd
    /// @custom:signature   currentDayStart() public view returns (uint256)
    function currentDayStart() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_y;
    }
    
    /// @custom:selector    0x67eeba0c
    /// @custom:signature   dailyLimit() public view returns (uint256)
    function dailyLimit() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_z;
    }
    
    /// @custom:selector    0x2a8821cc
    /// @custom:signature   executeEmergencyWithdraw() public payable
    function executeEmergencyWithdraw() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(store_u != 0x02, "ReentrancyGuard: reentrant call");
        store_u = 0x02;
        require(pendingEmergencyRecipient, CustomError_97412bbc());
        require(0 == (msg.sender == store_k), CustomError_15f44acb());
        require(0 != (msg.sender == unresolved_452a9320), CustomError_24a32386());
        if (emergencyWithdrawProposalTimestamp <= emergencyWithdrawProposalTimestamp + 0x093a80) {
            require(block.timestamp >= emergencyWithdrawProposalTimestamp + 0x093a80, CustomError_15f44acb());
            store_f = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
            emergencyWithdrawProposalTimestamp = 0;
            if (block.chainid == 0x01) {
                (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
                require(success);
            } else {
                (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
                require(success);
                if (!success) {
                    require(0, CustomError_f4d678b8());
                    accruedFees = 0;
                    accruedFeesc = 0;
                    accruedFeesd = 0;
                    accruedFeese = 0;
                    if (0x01 - block.chainid) {
                        uint256 var_a = 0x40 + (var_h + 0x24) - var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
                        if (!(var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_h + 0x24) - var_h + 0x1f) < var_h | var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_h + 0x24) - var_h + 0x1f) > 0xffffffffffffffff)) {
                            uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_h + 0x24) - var_h + 0x1f);
                            if (!(var_h + 0x40 > 0xffffffffffffffff | var_h + 0x40 < var_h)) {
                                uint256 var_h = var_h + 0x40;
                                (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(pendingEmergencyRecipient); // call
                                if (!ret0.length) {
                                    if (!success) {
                                        require(!var_k);
                                        if (0 < var_o) {
                                            revert("SafeERC20: low-level call failed");
                                        } else {
                                            revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                        }
                                    } else {
                                        require(var_k, "Address: call to non-contract");
                                        require(0x20 + (0x60 + var_k) - 0x80 >= 0x20);
                                        require(!(var_a - var_a));
                                        require(var_a, "SafeERC20: ERC20 operation did not succeed");
                                        emit EmergencyWithdraw(pendingEmergencyRecipient, 0, accruedFees, accruedFeesc);
                                        if (accruedFeesd) {
                                            emit Event_6b5dc18b(accruedFeesd, accruedFeese);
                                        }
                                        store_u = 0x01;
                                    }
                                } else {
                                    if (ret0.length <= 0xffffffffffffffff && !(var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_h | var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                        require(success);
                                        if (!bridgeToken.code.length) {
                                            revert("Address: call to non-contract");
                                        } else {
                                            revert("SafeERC20: ERC20 operation did not succeed");
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        require(bridgeToken.code.length);
                        (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(pendingEmergencyRecipient, 0); // call
                        require(success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x4c906d75
    /// @custom:signature   executeRefund(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function executeRefund(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(store_u != 0x02, "ReentrancyGuard: reentrant call");
        store_u = 0x02;
        require(!storage_map_b[arg0].field_0, CustomError_daf49ab9());
        require(unresolved_9259a9ff[arg0][arg1], CustomError_77fa4f80());
        require(block.timestamp >= unresolved_9259a9ff[arg0][arg1], CustomError_c7a4f4a2());
        if (unresolved_72d209d9[arg0][arg1] <= unresolved_72d209d9[arg0][arg1] + unresolved_72d209d9[arg0][arg1]) {
            require(unresolved_72d209d9[arg0][arg1] + unresolved_72d209d9[arg0][arg1], CustomError_cefac852());
            lockedAmount[arg0][arg1] = 0;
            unresolved_72d209d9[arg0][arg1] = 0;
            unresolved_9259a9ff[arg0][arg1] = 0;
            accruedFeesc = 0;
            if (accruedFeesd < unresolved_9259a9ff[arg0][arg1]) {
                accruedFeesd = 0;
                if (accruedFeese < unresolved_9259a9ff[arg0][arg1]) {
                    accruedFeese = 0;
                    if (0x01 - block.chainid) {
                        uint256 var_a = 0x40 + (var_i + 0x24) - var_i + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
                        if (!(var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) < var_i | var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f) > 0xffffffffffffffff)) {
                            uint256 var_i = var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_i + 0x24) - var_i + 0x1f);
                            if (!(var_i + 0x40 > 0xffffffffffffffff | var_i + 0x40 < var_i)) {
                                uint256 var_i = var_i + 0x40;
                                (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(arg0); // call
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
                                        require(0x20 + (0x60 + var_l) - 0x80 >= 0x20);
                                        require(!(var_a - var_a));
                                        require(var_a, "SafeERC20: ERC20 operation did not succeed");
                                        emit Event_e982aa34(arg0, arg1, unresolved_9259a9ff[arg0][arg1], unresolved_9259a9ff[arg0][arg1]);
                                        store_u = 0x01;
                                    }
                                } else {
                                    if (ret0.length <= 0xffffffffffffffff && !(var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_i | var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                        uint256 var_i = var_i + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f);
                                        require(success);
                                        require(bridgeToken.code.length, "Address: call to non-contract");
                                        require(!var_p, "SafeERC20: ERC20 operation did not succeed");
                                        var_u = unresolved_9259a9ff[arg0][arg1];
                                        emit Event_e982aa34(arg0, arg1, var_u, var_u);
                                        store_u = 0x01;
                                    }
                                }
                            }
                        }
                    } else {
                        require(bridgeToken.code.length);
                        (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(arg0, var_u + var_u); // call
                        require(success);
                        if (success) {
                            if (var_i <= 0xffffffffffffffff) {
                                emit Event_e982aa34(arg0, arg1, var_u, var_u);
                                store_u = 0x01;
                            }
                        } else {
                            emit Event_e982aa34(arg0, arg1, var_u, var_u);
                            store_u = 0x01;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x88c7fff3
    /// @custom:signature   feeRateBps() public view returns (uint256)
    function feeRateBps() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return accruedFeesi;
    }
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   getBalance() public payable returns (uint256)
    function getBalance() public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (block.chainid == 0x01) {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            return 0;
        } else {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                    uint256 var_c = var_c + 0x20;
                    require(var_c + 0x20 - var_c >= 0x20);
                    return var_g;
                }
            } else {
                return 0;
            }
        }
    }
    
    /// @custom:selector    0xb2e8c7f7
    /// @custom:signature   getDailyRemaining() public view returns (uint256)
    function getDailyRemaining() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!store_z) {
            return type(uint256).max;
        } else {
            if (store_y <= store_y + 0x015180) {
                if (block.timestamp >= store_y + 0x015180) {
                    return store_z;
                } else {
                    if (accruedFeesa >= store_z) {
                        return 0;
                    } else {
                        if (store_z - accruedFeesa <= store_z) {
                            return store_z - accruedFeesa;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x9a5901de
    /// @custom:signature   lastPauseTimestamp() public view returns (uint256)
    function lastPauseTimestamp() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return accruedFeesm;
    }
    
    /// @custom:selector    0xf34b8e87
    /// @custom:signature   pausedByGuardian() public view returns (bool)
    function pausedByGuardian() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return accruedFeesq;
    }
    
    /// @custom:selector    0x7cc70240
    /// @custom:signature   processedNonces(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function processedNonces(address arg0, uint256 arg1) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        var_c = storage_map_at[arg0][arg1].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xac6653c5
    /// @custom:signature   proposeEmergencyWithdraw(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function proposeEmergencyWithdraw(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(arg0, CustomError_d92e233d());
        require(!pendingEmergencyRecipient, CustomError_411e7e9a());
        store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
        if (block.timestamp + 0x015180 >= block.timestamp) {
            emergencyWithdrawProposalTimestamp = 0x411e7e9a00000000000000000000000000000000000000000000000000000000;
            emit EmergencyWithdrawProposed(arg0, emergencyWithdrawProposalTimestamp);
        }
    }
    
    /// @custom:selector    0x733ec0c4
    /// @custom:signature   proposeFeeRecipient(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function proposeFeeRecipient(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_d92e233d());
        emit FeeRecipientChangeCancelled(pendingFeeRecipient);
        store_i = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i | arg0;
        if (block.timestamp + 0x015180 >= block.timestamp) {
            unresolved_76697825 = 0xd92e233d00000000000000000000000000000000000000000000000000000000;
            emit FeeRecipientChangeProposed(arg0, unresolved_76697825);
        }
    }
    
    /// @custom:selector    0xc304555f
    /// @custom:signature   proposeGuardian(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function proposeGuardian(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_805a4f04());
        require(!unresolved_762c31ba, CustomError_b6de6dc8());
        store_m = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
        if (block.timestamp + 0x127500 >= block.timestamp) {
            unresolved_dbfaedd1 = 0xb6de6dc800000000000000000000000000000000000000000000000000000000;
            emit GuardianChangeProposed(arg0, unresolved_dbfaedd1);
        }
    }
    
    /// @custom:selector    0x2639e4e4
    /// @custom:signature   proposeRelayer(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function proposeRelayer(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_d92e233d());
        emit RelayerChangeCancelled(pendingRelayer);
        store_p = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p | arg0;
        if (block.timestamp + 0x015180 >= block.timestamp) {
            unresolved_b5b2a91b = 0xd92e233d00000000000000000000000000000000000000000000000000000000;
            emit RelayerChangeProposed(arg0, unresolved_b5b2a91b);
        }
    }
    
    /// @custom:selector    0x82ca0172
    /// @custom:signature   proposeWithdraw(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function proposeWithdraw(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(arg0, CustomError_d92e233d());
        require(!accruedFeess, CustomError_304fd685());
        if (block.chainid == 0x01) {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
            require(success);
        } else {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success && !(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
            }
        }
    }
    
    /// @custom:selector    0x2205f568
    /// @custom:signature   quoteFee(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function quoteFee(uint256 arg0) public view returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(storage_map_au[arg0], CustomError_a6b3b9e4());
        if (storage_map_au[arg0] <= storage_map_au[arg0] + 0x012c) {
            require(block.timestamp <= storage_map_au[arg0] + 0x012c, CustomError_daf663a0());
            if (0x03 == storage_map_au[arg0] * 0x03 / storage_map_au[arg0] | !storage_map_au[arg0]) {
                var_g = storage_map_au[arg0];
                return abi.encodePacked(accruedFeesi, var_g, var_g * 0x03);
            }
        }
    }
    
    /// @custom:selector    0xc4590d3f
    /// @custom:signature   setLimits(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setLimits(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0 <= arg1, CustomError_9056c7b8());
        accruedFeesn = arg0;
        store_z = arg1;
        emit LimitsUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0x44a039ed
    /// @custom:signature   setMinReceiveAmount(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMinReceiveAmount(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_964c5963());
        require(arg0 <= accruedFeesv, CustomError_0ff117e7());
        emit Event_8196a87e(accruedFeeso, arg0);
        accruedFeeso = arg0;
    }
    
    /// @custom:selector    0xfe19f123
    /// @custom:signature   setMinSendAmount(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMinSendAmount(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        accruedFeesp = arg0;
        emit Event_ce674c64(accruedFeesp, arg0);
    }
    
    /// @custom:selector    0xcdae6f4c
    /// @custom:signature   setPeerBridge(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setPeerBridge(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(!storage_map_aw[arg0].field_0, CustomError_6e4bfc6e());
        require(arg1, CustomError_d92e233d());
        storage_map_aw[arg0] = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_aw[arg0];
        emit Event_08740a95(arg0, 0, arg1);
    }
    
    /// @custom:selector    0x548d496f
    /// @custom:signature   supportedChains(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function supportedChains(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_ax[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x0ca0be51
    /// @custom:signature   Unresolved_0ca0be51() public payable
    function Unresolved_0ca0be51() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(store_u != 0x02, "ReentrancyGuard: reentrant call");
        store_u = 0x02;
        require(accruedFeesj, CustomError_f781c1e3());
        if (accruedFeesc <= accruedFeese) {
            store_u = 0x01;
        } else {
            if (accruedFeesc - accruedFeese <= accruedFeesc) {
                accruedFeesc = accruedFeese;
                if (0x01 - block.chainid) {
                    uint256 var_a = 0x40 + (var_h + 0x24) - var_h + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
                    if (!(var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_h + 0x24) - var_h + 0x1f) < var_h | var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_h + 0x24) - var_h + 0x1f) > 0xffffffffffffffff)) {
                        uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x40 + (var_h + 0x24) - var_h + 0x1f);
                        if (!(var_h + 0x40 > 0xffffffffffffffff | var_h + 0x40 < var_h)) {
                            uint256 var_h = var_h + 0x40;
                            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(accruedFeesj); // call
                            if (!ret0.length) {
                                if (!success) {
                                    require(!var_k);
                                    if (0 < var_o) {
                                        revert("SafeERC20: low-level call failed");
                                    } else {
                                        revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                    }
                                } else {
                                    require(var_k, "Address: call to non-contract");
                                    require(0x20 + (0x60 + var_k) - 0x80 >= 0x20);
                                    require(!(var_a - var_a));
                                    require(var_a, "SafeERC20: ERC20 operation did not succeed");
                                    emit Event_a000bd00(accruedFeesj, accruedFeesc - accruedFeese);
                                    store_u = 0x01;
                                }
                            } else {
                                if (ret0.length <= 0xffffffffffffffff && !(var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_h | var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                    uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f);
                                    require(success);
                                    require(bridgeToken.code.length, "Address: call to non-contract");
                                    require(!var_o, "SafeERC20: ERC20 operation did not succeed");
                                    uint256 var_s = accruedFeesc - accruedFeese;
                                    emit Event_a000bd00(accruedFeesj, var_s);
                                    store_u = 0x01;
                                }
                            }
                        }
                    }
                } else {
                    require(bridgeToken.code.length);
                    (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_a9059cbb{ value: 0 }(accruedFeesj, var_s); // call
                    require(success);
                    if (success) {
                        if (var_h <= 0xffffffffffffffff) {
                            emit Event_a000bd00(accruedFeesj, var_s);
                            store_u = 0x01;
                        }
                    } else {
                        emit Event_a000bd00(accruedFeesj, var_s);
                        store_u = 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x11c5eb5e
    /// @custom:signature   Unresolved_11c5eb5e(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_11c5eb5e(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_7bd74ff9[arg0], CustomError_c7bd9c12());
        uint256 var_e = var_e;
        emit Event_ba35ce07(arg0, storage_map_az[arg0].field_0);
        storage_map_az[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_az[arg0];
        unresolved_7bd74ff9[var_e] = 0;
    }
    
    /// @custom:selector    0x153b0d1e
    /// @custom:signature   Unresolved_153b0d1e(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_153b0d1e(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        storage_map_b[arg0] = uint8(arg1) | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
        emit Blacklisted(arg0, arg1);
    }
    
    /// @custom:selector    0x1bdeaa36
    /// @custom:signature   Unresolved_1bdeaa36(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1bdeaa36(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        if (block.chainid == 0x01) {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(0x20); // staticcall
            require(success);
        } else {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(0x20); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 < var_e | var_e + 0x20 > 0xffffffffffffffff)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e >= 0x20);
                    require(var_h - uint8(var_h));
                }
            } else {
                if (0 <= 0x4d) {
                    require(arg1 >= 0x01, CustomError_771746cf());
                    unresolved_c4b06a6d[arg0] = arg1;
                    var_a = unresolved_c4b06a6d[arg0];
                    emit Event_039e4fda(arg0, var_a, arg1);
                }
            }
        }
    }
    
    /// @custom:selector    0x225ca1f9
    /// @custom:signature   Unresolved_225ca1f9() public payable
    function Unresolved_225ca1f9() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(accruedFeesb, CustomError_62a1b543());
        emit Event_798722a0(accruedFeesb);
        store_bb = 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff & store_bb;
        unresolved_91950d1e = 0;
    }
    
    /// @custom:selector    0x27eacedf
    /// @custom:signature   Unresolved_27eacedf(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_27eacedf(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_f781c1e3());
        emit Event_0534c732(unresolved_6b92f7f2);
        store_be = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_be | arg0;
        if (block.timestamp + 0x015180 >= block.timestamp) {
            unresolved_de850b8e = 0xf781c1e300000000000000000000000000000000000000000000000000000000;
            emit Event_1f081124(arg0, unresolved_de850b8e);
        }
    }
    
    /// @custom:selector    0x29554892
    /// @custom:signature   Unresolved_29554892(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_29554892(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - accruedFeesk), CustomError_2c0d3328());
        require(arg0 != block.chainid, CustomError_86eab41b());
        require(storage_map_ax[arg0].field_0, CustomError_c3a55c98());
        if (unresolved_c4b06a6d[arg0]) {
            require(arg1 >= unresolved_c4b06a6d[arg0], CustomError_8d121956());
            require(arg1 <= unresolved_570b057d[arg0], CustomError_5e46e95f());
            unresolved_e46b737b[arg0] = arg1;
            storage_map_au[arg0] = block.timestamp;
            emit Event_93faf73b(arg0, storage_map_au[arg0], arg1, block.timestamp);
        } else {
            if (block.chainid == 0x01) {
                (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(arg1); // staticcall
                require(success);
            } else {
                (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(arg1); // staticcall
                require(success);
                if (success) {
                    if (!(var_h + 0x20 < var_h | var_h + 0x20 > 0xffffffffffffffff)) {
                        uint256 var_h = var_h + 0x20;
                        require(var_h + 0x20 - var_h >= 0x20);
                        require(var_j - uint8(var_j));
                    }
                } else {
                    require(0 > 0x4d, CustomError_8d121956());
                }
            }
        }
    }
    
    /// @custom:selector    0x2a2c0279
    /// @custom:signature   Unresolved_2a2c0279(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2a2c0279(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_72d209d9[arg0][arg1], CustomError_cefac852());
        require(!unresolved_9259a9ff[arg0][arg1], CustomError_09fefdc0());
        if (block.timestamp <= block.timestamp + 0x093a80) {
            unresolved_9259a9ff[arg0][arg1] = block.timestamp + 0x093a80;
        }
    }
    
    /// @custom:selector    0x2e71ce01
    /// @custom:signature   Unresolved_2e71ce01() public view returns (uint256)
    function Unresolved_2e71ce01() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return accruedFeesc;
    }
    
    /// @custom:selector    0x3659cfe6
    /// @custom:signature   Unresolved_3659cfe6(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3659cfe6(address arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(arg0 - arg0));
        if (0x6cc445b6f2f95d8543f42628b06310b982723898 == address(this)) {
            uint256 var_d = var_d;
            revert("Function must be called through delegatecall");
        } else {
            if (store_bi != 0x6cc445b6f2f95d8543f42628b06310b982723898) {
                uint256 var_d = var_d;
                revert("Function must be called through active proxy");
            } else {
                require(!(msg.sender - store_k), "Ownable: caller is not the owner");
                if (accruedFeesb != arg0) {
                    require(pendingImplementation, CustomError_3cbe5954());
                    require(!(arg0 - pendingImplementation), CustomError_a467edbe());
                    require(block.timestamp >= implementationChangeTimestamp, CustomError_1bada802());
                    store_s = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
                    implementationChangeTimestamp = 0;
                    emit UpgradeConfirmed(arg0);
                    if (!(var_g + 0x20 > 0xffffffffffffffff | var_g + 0x20 < var_g)) {
                        uint256 var_g = var_g + 0x20;
                        if (!store_bj) {
                            (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
                            if (success) {
                                if (!(var_g + 0x20 < var_g | var_g + 0x20 > 0xffffffffffffffff)) {
                                    uint256 var_g = var_g + 0x20;
                                    require(var_g + 0x20 - var_g >= 0x20);
                                    uint256 var_d = var_d;
                                    revert("ERC1967Upgrade: new implementation is not UUPS");
                                }
                            } else {
                                if (success) {
                                    require(!(0 - var_d), "ERC1967Upgrade: unsupported proxiableUUID");
                                    require(arg0.code.length, "ERC1967: new implementation is not a contract");
                                    store_bk = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bk;
                                    emit Event_bc7cd75a(arg0);
                                    if (var_m && (var_m && !(var_g + 0x60 > 0xffffffffffffffff | var_g + 0x60 < var_g))) {
                                        uint256 var_g = var_g + 0x60;
                                        (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_g:var_g + var_m]); // delegatecall
                                        if (!ret0.length) {
                                            if (!success) {
                                                require(var_o, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                            } else {
                                                if (!var_o) {
                                                    require(arg0.code.length, "Address: call to non-contract");
                                                }
                                            }
                                        } else {
                                            if (ret0.length <= 0xffffffffffffffff && !(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                                require(success);
                                                if (!var_m) {
                                                    require(arg0.code.length, "Address: call to non-contract");
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    uint256 var_d = var_d;
                                    revert("ERC1967Upgrade: new implementation is not UUPS");
                                }
                            }
                        } else {
                            require(arg0.code.length, "ERC1967: new implementation is not a contract");
                            store_bk = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bk;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3d4b3dd9
    /// @custom:signature   Unresolved_3d4b3dd9(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3d4b3dd9(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_az[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (msg.sender == unresolved_452a9320) {
            require(store_bl, "Pausable: not paused");
            store_bm = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_bm;
            emit Event_5db9ee0a(msg.sender);
        } else {
            require(msg.sender == store_k, CustomError_5965cd2e());
            if (accruedFeesm <= accruedFeesm + 0x093a80) {
                require(block.timestamp >= accruedFeesm + 0x093a80, CustomError_cce31f55());
                require(store_bl, "Pausable: not paused");
                store_bm = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_bm;
                emit Event_5db9ee0a(msg.sender);
            }
        }
    }
    
    /// @custom:selector    0x4281b945
    /// @custom:signature   Unresolved_4281b945() public payable
    function Unresolved_4281b945() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(unresolved_6b92f7f2, CustomError_9899189a());
        emit Event_0534c732(unresolved_6b92f7f2);
        store_be = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_be;
        unresolved_de850b8e = 0;
    }
    
    /// @custom:selector    0x45596e2e
    /// @custom:signature   Unresolved_45596e2e(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_45596e2e(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0 <= 0x01f4, CustomError_03fe22fa());
        emit FeeRateUpdated(accruedFeesi, arg0);
        accruedFeesi = arg0;
    }
    
    /// @custom:selector    0x45d5dbda
    /// @custom:signature   Unresolved_45d5dbda() public view returns (uint256)
    function Unresolved_45d5dbda() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_bn;
    }
    
    /// @custom:selector    0x4843c690
    /// @custom:signature   Unresolved_4843c690(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4843c690(uint256 arg0) public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_au[arg0];
        return var_c;
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f);
            uint256 var_d = msg.data[0x04 + arg1];
            require(arg1 + 0x24 + msg.data[0x04 + arg1] <= msg.data.length);
            if (0x6cc445b6f2f95d8543f42628b06310b982723898 == address(this)) {
                uint256 var_a = var_a;
                revert("Function must be called through delegatecall");
            } else {
                if (store_bo != 0x6cc445b6f2f95d8543f42628b06310b982723898) {
                    uint256 var_a = var_a;
                    revert("Function must be called through active proxy");
                } else {
                    require(!(msg.sender - store_k), "Ownable: caller is not the owner");
                    if (accruedFeesb != arg0) {
                        require(pendingImplementation, CustomError_3cbe5954());
                        require(!(arg0 - pendingImplementation), CustomError_a467edbe());
                        require(block.timestamp >= implementationChangeTimestamp, CustomError_1bada802());
                        store_s = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s;
                        implementationChangeTimestamp = 0;
                        emit UpgradeConfirmed(arg0);
                        if (!store_bp) {
                            (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
                            if (success) {
                                if (!(var_c + 0x20 < var_c | var_c + 0x20 > 0xffffffffffffffff)) {
                                    uint256 var_c = var_c + 0x20;
                                    require(var_c + 0x20 - var_c >= 0x20);
                                    uint256 var_a = var_a;
                                    revert("ERC1967Upgrade: new implementation is not UUPS");
                                }
                            } else {
                                if (success) {
                                    require(!(0 - var_a), "ERC1967Upgrade: unsupported proxiableUUID");
                                    require(arg0.code.length, "ERC1967: new implementation is not a contract");
                                    store_bq = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bq;
                                    emit Event_bc7cd75a(arg0);
                                    if (var_m && (var_m && !(var_c + 0x60 > 0xffffffffffffffff | var_c + 0x60 < var_c))) {
                                        uint256 var_c = var_c + 0x60;
                                        (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_m]); // delegatecall
                                        if (!ret0.length) {
                                            if (!success) {
                                                require(var_o, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                                            } else {
                                                if (!var_o) {
                                                    require(arg0.code.length, "Address: call to non-contract");
                                                }
                                            }
                                        } else {
                                            if (ret0.length <= 0xffffffffffffffff && !(var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_c | var_c + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                                                require(success);
                                                if (!var_m) {
                                                    require(arg0.code.length, "Address: call to non-contract");
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    uint256 var_a = var_a;
                                    revert("ERC1967Upgrade: new implementation is not UUPS");
                                }
                            }
                        } else {
                            require(arg0.code.length, "ERC1967: new implementation is not a contract");
                            store_bq = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bq;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x5075cde6
    /// @custom:signature   Unresolved_5075cde6(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_5075cde6(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0 >= accruedFeeso, CustomError_0ff117e7());
        emit Event_5a3c53ab(accruedFeesv, arg0);
        accruedFeesv = arg0;
    }
    
    /// @custom:selector    0x559f5c46
    /// @custom:signature   Unresolved_559f5c46(address arg0, uint256 arg1, uint256 arg2) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_559f5c46(address arg0, uint256 arg1, uint256 arg2) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        var_c = storage_map_br[arg0][arg1][arg2].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_bl;
    }
    
    /// @custom:selector    0x62fffcbb
    /// @custom:signature   Unresolved_62fffcbb(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_62fffcbb(address arg0, address arg1, uint256 arg2, uint256 arg3, bool arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x0120);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg4 - uint8(arg4)));
        require(arg8 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg8] <= 0xffffffffffffffff);
        require(store_u != 0x02, "ReentrancyGuard: reentrant call");
        store_u = 0x02;
        require(!store_bl, "Pausable: paused");
        require(!(msg.sender - unresolved_8406c079), CustomError_4578ddb8());
        require(!storage_map_b[arg0].field_0, CustomError_daf49ab9());
        require(!storage_map_b[arg1].field_0, CustomError_daf49ab9());
        require(arg1, CustomError_d92e233d());
        require(block.chainid != arg2, CustomError_86eab41b());
        require(storage_map_ax[arg2].field_0, CustomError_72c559db());
        if (uint8(arg4) > 0x24) {
            uint8 var_b = uint8(arg4);
            revert CustomError_f6f3acb9();
        } else {
            require(arg3 > arg6, CustomError_1fbaba35());
            if (arg3 - arg6 <= arg3) {
                if (block.chainid == 0x01) {
                    (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(var_b); // staticcall
                    require(success);
                } else {
                    (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(var_b); // staticcall
                    require(success);
                    if (success && !(var_h + 0x20 < var_h | var_h + 0x20 > 0xffffffffffffffff)) {
                        uint256 var_h = var_h + 0x20;
                        require(var_h + 0x20 - var_h >= 0x20);
                        require(var_i - uint8(var_i));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x65865881
    /// @custom:signature   Unresolved_65865881() public payable
    function Unresolved_65865881() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(pendingRelayer, CustomError_9899189a());
        require(block.timestamp >= unresolved_b5b2a91b, CustomError_06cde084());
        emit RelayerUpdated(unresolved_8406c079, pendingRelayer);
        store_bt = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bt | pendingRelayer;
        store_p = store_p & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        unresolved_b5b2a91b = 0;
    }
    
    /// @custom:selector    0x6acdd56b
    /// @custom:signature   Unresolved_6acdd56b(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6acdd56b(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_9259a9ff[arg0][arg1], CustomError_77fa4f80());
        unresolved_9259a9ff[arg0][arg1] = 0;
        if (accruedFeesd < unresolved_72d209d9[arg0][arg1]) {
            accruedFeesd = 0;
            if (unresolved_72d209d9[arg0][arg1]) {
                if (accruedFeese < unresolved_72d209d9[arg0][arg1]) {
                    accruedFeese = 0;
                    emit RefundCancelled(arg0, arg1);
                } else {
                    if (accruedFeese - unresolved_72d209d9[arg0][arg1] <= accruedFeese) {
                        accruedFeese -= unresolved_72d209d9[arg0][arg1];
                        emit RefundCancelled(arg0, arg1);
                    }
                }
            } else {
                emit RefundCancelled(arg0, arg1);
            }
        }
    }
    
    /// @custom:selector    0x6f71732e
    /// @custom:signature   Unresolved_6f71732e() public payable
    function Unresolved_6f71732e() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(unresolved_a84ddbf0, CustomError_9899189a());
        emit Event_4e764ffb(unresolved_a84ddbf0);
        store_bv = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bv;
        unresolved_d6632c61 = 0;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        store_bx = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bx;
        store_by = store_by & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_k, 0);
    }
    
    /// @custom:selector    0x73fc127e
    /// @custom:signature   Unresolved_73fc127e() public view returns (uint256)
    function Unresolved_73fc127e() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_bz;
    }
    
    /// @custom:selector    0x78536b66
    /// @custom:signature   Unresolved_78536b66(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_78536b66(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        if (arg1) {
            if (unresolved_c4b06a6d[arg0]) {
                require(arg1 >= unresolved_c4b06a6d[arg0], CustomError_f0042a());
                unresolved_570b057d[arg0] = arg1;
                emit Event_e2469f6b(arg0, unresolved_570b057d[arg0], arg1);
            } else {
                if (block.chainid == 0x01) {
                    (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(arg1); // staticcall
                    require(success);
                } else {
                    (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(arg1); // staticcall
                    require(success);
                    if (success) {
                        if (!(var_h + 0x20 < var_h | var_h + 0x20 > 0xffffffffffffffff)) {
                            uint256 var_h = var_h + 0x20;
                            require(var_h + 0x20 - var_h >= 0x20);
                            require(var_j - uint8(var_j));
                        }
                    } else {
                        if (0 <= 0x4d) {
                            require(arg1 >= 0x01, CustomError_f0042a());
                            unresolved_570b057d[arg0] = arg1;
                            var_a = unresolved_570b057d[arg0];
                            emit Event_e2469f6b(arg0, var_a, arg1);
                        }
                    }
                }
            }
        } else {
            var_a = unresolved_570b057d[arg0];
            emit Event_e2469f6b(arg0, var_a, arg1);
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(bridgeTokena - msg.sender), "Ownable2Step: caller is not the new owner");
        store_bx = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bx;
        store_by = msg.sender | store_by & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_k, msg.sender);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        bridgeTokenb = bridgeTokenb & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
        accruedFeesm = block.timestamp;
        store_bb = uint8(msg.sender == unresolved_452a9320) | store_bb & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit Event_5f94f861(msg.sender, block.timestamp);
        require(!store_bl, "Pausable: paused");
        store_bm = store_bm & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | 0x01;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view
    function Unresolved_84b0196e() public view {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!bridgeTokenc, "EIP712: Uninitialized");
        if (bridgeTokend >> 0x01 < 0x20 != (bridgeTokend & 0x01) && !(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_g + 0x20 - var_g + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_g + 0x20 - var_g + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_g = var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_g + 0x20 - var_g + 0x1f);
            if (bridgeTokene >> 0x01 < 0x20 != (bridgeTokene & 0x01) && (0x01 == (bridgeTokene & 0x01) && !(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_g + 0x20 - var_g + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_g + 0x20 - var_g + 0x1f) > 0xffffffffffffffff))) {
                uint256 var_g = var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_g + 0x20 - var_g + 0x1f);
            }
        }
    }
    
    /// @custom:selector    0x84b76824
    /// @custom:signature   Unresolved_84b76824() public payable
    function Unresolved_84b76824() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(msg.sender == unresolved_452a9320, CustomError_24a32386());
        require(accruedFeess, CustomError_4085a088());
        bridgeTokenf = bridgeTokenf & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        accruedFeesr = 0;
        bridgeTokeng = 0;
        emit WithdrawCancelled(accruedFeess, accruedFeesr);
    }
    
    /// @custom:selector    0x86712210
    /// @custom:signature   Unresolved_86712210(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_86712210(uint256 arg0) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_7bd74ff9[arg0], CustomError_c7bd9c12());
        require(block.timestamp >= unresolved_7bd74ff9[arg0], CustomError_5f86468e());
        storage_map_aw[arg0] = storage_map_aw[arg0] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | storage_map_aw[arg0].field_0;
        storage_map_az[arg0] = storage_map_az[arg0] & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        unresolved_7bd74ff9[arg0] = 0;
        emit Event_08740a95(arg0, unresolved_7bd74ff9[arg0].field_0, unresolved_7bd74ff9[arg0].field_0);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_k;
    }
    
    /// @custom:selector    0x926cf0a1
    /// @custom:signature   Unresolved_926cf0a1() public payable
    function Unresolved_926cf0a1() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_a84ddbf0, CustomError_9899189a());
        require(block.timestamp >= unresolved_d6632c61, CustomError_06cde084());
        emit GasOracleUpdated(accruedFeesk, unresolved_a84ddbf0);
        bridgeTokenh = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & bridgeTokenh | unresolved_a84ddbf0;
        store_bv = store_bv & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        unresolved_d6632c61 = 0;
    }
    
    /// @custom:selector    0x93f76192
    /// @custom:signature   Unresolved_93f76192(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_93f76192(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_3ac22a16());
        emit Event_87161e36(bridgeTokeni, arg0);
        bridgeTokeni = arg0;
    }
    
    /// @custom:selector    0x9b20fb8f
    /// @custom:signature   Unresolved_9b20fb8f(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9b20fb8f(uint256 arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg1, CustomError_d92e233d());
        emit Event_ba35ce07(arg0, storage_map_az[arg0].field_0);
        storage_map_az[arg0] = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_az[arg0] | arg1;
        if (block.timestamp + 0x015180 >= block.timestamp) {
            unresolved_7bd74ff9[arg0] = 0xd92e233d00000000000000000000000000000000000000000000000000000000;
            emit Event_7c25d214(arg0, arg1, unresolved_7bd74ff9[arg0]);
        }
    }
    
    /// @custom:selector    0x9f51f59a
    /// @custom:signature   Unresolved_9f51f59a() public view returns (uint256)
    function Unresolved_9f51f59a() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (!bridgeTokeni) {
            return type(uint256).max;
        } else {
            if (store_bn <= store_bn + 0x015180) {
                if (block.timestamp >= store_bn + 0x015180) {
                    return bridgeTokeni;
                } else {
                    if (store_bz >= bridgeTokeni) {
                        return 0;
                    } else {
                        if (bridgeTokeni - store_bz <= bridgeTokeni) {
                            return bridgeTokeni - store_bz;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb6b55f25
    /// @custom:signature   Unresolved_b6b55f25(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b55f25(uint256 arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        if (0x01 - block.chainid) {
            uint256 var_a = 0x60 + (var_g + 0x24) - var_g + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0;
            if (!(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x60 + (var_g + 0x24) - var_g + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x60 + (var_g + 0x24) - var_g + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_g = var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x60 + (var_g + 0x24) - var_g + 0x1f);
                if (!(var_g + 0x40 > 0xffffffffffffffff | var_g + 0x40 < var_g)) {
                    uint256 var_g = var_g + 0x40;
                    (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_23b872dd{ value: 0 }(0x20); // call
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
                            require(0x20 + (0x60 + var_l) - 0x80 >= 0x20);
                            require(!(var_a - var_a));
                            require(var_a, "SafeERC20: ERC20 operation did not succeed");
                            emit Deposit(msg.sender, arg0, block.timestamp);
                        }
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) < var_g | var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f) > 0xffffffffffffffff)) {
                            uint256 var_g = var_g + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f);
                            require(success);
                            require(bridgeToken.code.length, "Address: call to non-contract");
                            require(!var_p, "SafeERC20: ERC20 operation did not succeed");
                            emit Deposit(msg.sender, arg0, block.timestamp);
                        }
                    }
                }
            }
        } else {
            require(bridgeToken.code.length);
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_23b872dd{ value: 0 }(msg.sender, address(this)); // call
            require(success);
            if (success) {
                if (var_g <= 0xffffffffffffffff) {
                    emit Deposit(msg.sender, arg0, block.timestamp);
                }
            } else {
                emit Deposit(msg.sender, arg0, block.timestamp);
            }
        }
    }
    
    /// @custom:selector    0xb8a3cddd
    /// @custom:signature   Unresolved_b8a3cddd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_b8a3cddd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xe0);
        require(!(arg0 - arg0));
        require(arg6 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg6] <= 0xffffffffffffffff);
        require(store_u != 0x02, "ReentrancyGuard: reentrant call");
        store_u = 0x02;
        require(!store_bl, "Pausable: paused");
        require(!storage_map_b[msg.sender].field_0, CustomError_daf49ab9());
        require(!storage_map_b[arg0].field_0, CustomError_daf49ab9());
        if (bridgeTokend >> 0x01 < 0x20 != (bridgeTokend & 0x01) && !(var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 - var_h + 0x1f) < var_h | var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 - var_h + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 - var_h + 0x1f);
            if (!(var_h + 0x40 > 0xffffffffffffffff | var_h + 0x40 < var_h)) {
                uint256 var_h = var_h + 0x40;
                require(keccak256(memory[var_h + 0x20:var_h + 0x20 + var_k]) == keccak256(memory[0x20 + var_h:0x20 + var_h + var_k]), CustomError_3f3d9358());
                require(arg0, CustomError_d92e233d());
                require(block.chainid != arg1, CustomError_86eab41b());
                require(storage_map_ax[arg1].field_0, CustomError_c3a55c98());
                require(storage_map_aw[arg1].field_0, CustomError_43d7c579());
                require(arg2, CustomError_1fbaba35());
                require(arg2 > arg4, CustomError_1fbaba35());
                if (arg2 - arg4 <= arg2) {
                    require(arg2 - arg4 >= accruedFeesp, CustomError_3d69fa8b());
                    require(arg2 <= accruedFeesn, CustomError_0b7a27bb());
                    if (store_y <= store_y + 0x015180) {
                        require(accruedFeesa < store_z, CustomError_ef664d6a());
                        if (store_z - accruedFeesa <= store_z) {
                            require(arg2 <= store_z - accruedFeesa, CustomError_ef664d6a());
                            if (accruedFeesa <= accruedFeesa + arg2) {
                                accruedFeesa += arg2;
                                require(storage_map_au[arg1], CustomError_a6b3b9e4());
                                if (storage_map_au[arg1] <= storage_map_au[arg1] + 0x012c) {
                                    require(block.timestamp <= storage_map_au[arg1] + 0x012c, CustomError_daf663a0());
                                    require(arg4 >= storage_map_au[arg1], CustomError_4824ef77());
                                    if (0x03 == storage_map_au[arg1] * 0x03 / storage_map_au[arg1] | !storage_map_au[arg1]) {
                                        require(arg4 <= storage_map_au[arg1] * 0x03, CustomError_0dcf5097());
                                        if (block.chainid == 0x01) {
                                            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(arg4); // staticcall
                                            require(success);
                                        } else {
                                            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_313ce567(arg4); // staticcall
                                            require(success);
                                            if (!success && !(var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 + 0x0140 - var_h + 0x1f) < var_h | var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 + 0x0140 - var_h + 0x1f) > 0xffffffffffffffff)) {
                                                uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 + 0x0140 - var_h + 0x1f);
                                                if (bridgeTokend >> 0x01 < 0x20 != (bridgeTokend & 0x01) && !(var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 - var_h + 0x1f) < var_h | var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 - var_h + 0x1f) > 0xffffffffffffffff)) {
                                                    uint256 var_h = var_h + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & var_h + 0x20 - var_h + 0x1f);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xbda6fd5f
    /// @custom:signature   Unresolved_bda6fd5f() public view returns (uint256)
    function Unresolved_bda6fd5f() public view returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return bridgeTokeni;
    }
    
    /// @custom:selector    0xc0a23c49
    /// @custom:signature   Unresolved_c0a23c49() public payable
    function Unresolved_c0a23c49() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(unresolved_6b92f7f2, CustomError_9899189a());
        require(block.timestamp >= unresolved_de850b8e, CustomError_06cde084());
        emit GasFeeRecipientUpdated(accruedFeesj, unresolved_6b92f7f2);
        bridgeTokenj = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & bridgeTokenj | unresolved_6b92f7f2;
        store_be = store_be & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        unresolved_de850b8e = 0;
    }
    
    /// @custom:selector    0xc57ae478
    /// @custom:signature   Unresolved_c57ae478(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c57ae478(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_37d90c4c());
        require(arg0.code.length, CustomError_df824eca());
        require(!accruedFeesb, CustomError_0492eb9a());
        store_bb = 0xffffffffffffffffffffffffffffffffffffffff00 & arg0 << 0x08 | store_bb & 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff;
        if (block.timestamp + 0x093a80 >= block.timestamp) {
            unresolved_91950d1e = 0x0492eb9a00000000000000000000000000000000000000000000000000000000;
            emit Event_dbd1bc7e(arg0, unresolved_91950d1e);
        }
    }
    
    /// @custom:selector    0xc915fc93
    /// @custom:signature   Unresolved_c915fc93(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c915fc93(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_37d90c4c());
        require(arg0.code.length, CustomError_df824eca());
        emit UpgradeCancelled(pendingImplementation);
        store_s = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_s | arg0;
        if (block.timestamp + 0x02a300 >= block.timestamp) {
            implementationChangeTimestamp = 0xdf824eca00000000000000000000000000000000000000000000000000000000;
            emit UpgradeProposed(arg0, implementationChangeTimestamp);
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return bridgeTokena;
    }
    
    /// @custom:selector    0xe87af070
    /// @custom:signature   Unresolved_e87af070(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e87af070(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_aw[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xec93dee3
    /// @custom:signature   Unresolved_ec93dee3(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ec93dee3(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg1 - arg1));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        storage_map_ax[arg0] = uint8(arg1) | storage_map_ax[arg0] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        emit ChainSupported(arg0, arg1);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        store_bx = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bx;
        emit OwnershipTransferStarted(store_k, arg0);
    }
    
    /// @custom:selector    0xf3fc34a7
    /// @custom:signature   Unresolved_f3fc34a7(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_f3fc34a7(address arg0, address arg1, address arg2, address arg3, address arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x01a0);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(!(arg2 - arg2));
        require(!(arg3 - arg3));
        require(!(arg4 - arg4));
        require(!(arg5 - arg5));
        require(bridgeTokenk, "Initializable: contract is already initialized");
        require(bridgeTokenl == 0x01, "Initializable: contract is already initialized");
        bridgeTokenm = 0x01 | bridgeTokenm & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
        require(arg0, CustomError_d92e233d());
        require(arg1, CustomError_d92e233d());
        require(arg2, CustomError_d92e233d());
        require(arg3, CustomError_805a4f04());
        require(arg4, CustomError_48f98f40());
        require(arg5, CustomError_f781c1e3());
        require(arg8 <= 0x01f4, CustomError_03fe22fa());
        require(arg9, CustomError_3ac22a16());
        require(arg10, CustomError_964c5963());
        require(arg6 <= arg7, CustomError_9056c7b8());
        if (arg10 > arg11) {
            revert CustomError_0ff117e7();
        } else {
            revert("Initializable: contract is not initializing");
        }
    }
    
    /// @custom:selector    0xf8fd9795
    /// @custom:signature   Unresolved_f8fd9795() public payable
    function Unresolved_f8fd9795() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(accruedFeess, CustomError_4085a088());
        require(block.timestamp >= bridgeTokeng, CustomError_ba7c0938());
        if (block.chainid == 0x01) {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
            require(success);
        } else {
            (bool success, bytes memory ret0) = address(bridgeToken).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success && !(var_e + 0x20 < var_e | var_e + 0x20 > 0xffffffffffffffff)) {
                uint256 var_e = var_e + 0x20;
                require(var_e + 0x20 - var_e >= 0x20);
            }
        }
    }
    
    /// @custom:selector    0xff819fd0
    /// @custom:signature   Unresolved_ff819fd0(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ff819fd0(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_k), "Ownable: caller is not the owner");
        require(arg0, CustomError_48f98f40());
        emit Event_4e764ffb(unresolved_a84ddbf0);
        store_bv = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_bv | arg0;
        if (block.timestamp + 0x015180 >= block.timestamp) {
            unresolved_d6632c61 = 0x48f98f4000000000000000000000000000000000000000000000000000000000;
            emit Event_845d8e23(arg0, unresolved_d6632c61);
        }
    }
}