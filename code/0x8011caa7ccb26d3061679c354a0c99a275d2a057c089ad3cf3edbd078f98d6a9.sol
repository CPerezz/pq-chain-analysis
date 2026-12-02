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
    uint256 public constant FUND_DISTRIBUTOR_ROLE = 109137835128845789530721030950144564318075033824646474138752177531216697092908;
    uint256 public constant TRANSFERABLE_ROLE = 70129804503144487367407151473968510893868504632260650163072070232722882364312;
    uint256 public constant unresolved_75b238fc = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    uint256 public constant unresolved_7c973e56 = 61006430540899721204693891375622775322521912567801680592401288842498727277914;
    uint256 public constant unresolved_a217fddf = 0;
    uint256 public constant unresolved_f5b541a6 = 68480234572564484000009739288816226232004483193032960564416004514937613957417;
    
    address public unresolved_8da5cb5b; // storage slot: 0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
    bytes32 store_n; // storage slot: 0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
    uint256 store_a; // storage slot: 0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00
    uint256 public lastOfferId; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f903
    uint256 public lastOrderId; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f905
    bytes store_l; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f906
    bytes store_o; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f907
    bytes store_i; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f908
    address store_j; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f909
    address store_p; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f909
    bytes32 store_r; // storage slot: 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
    uint64 store_q; // storage slot: 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
    
    mapping(uint256 => mapping(address => bytes32)) storage_map_f; // storage slot: 0x02dd7bc7dec4dceedda775e58dd541e08a116c6c53815c0bd028192f7b626800
    mapping(address => uint8) storage_map_g; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f900
    mapping(uint256 => bytes32) storage_map_c; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f901
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f902
    mapping(uint256 => bytes) storage_map_e; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f904
    mapping(bytes32 => bytes32) storage_map_k; // storage slot: 0xe0eb0c6bc05973c9317c77fe5b658559f9e21630d35f19f70b8603a4f231f90a
    
    error CustomError_00000000();
    event CancelOrder(uint256, address);
    event CloseOffer(uint256, uint256);
    event Event_2f878811();
    event Event_8be0079c();
    event Event_f6391f5c();
    event NewOffer(uint256, uint8, bytes32, address, uint256, uint256, uint256, bool, address);
    event NewOrder(uint256, uint256, uint256, address, address);
    event NewToken(bytes32, uint256);
    event Settle2Steps(uint256, bytes32, address);
    event SettleFilled(uint256, uint256, uint256, address);
    event TokenCancelled(bytes32);
    event TokenForceCancelSettlePhase(bytes32);
    event TokenFrized(bytes32, uint8);
    event TokenLockChanged(bytes32, uint8);
    event TokenToSettlePhase(bytes32, address, uint256, uint256);
    event TransferOffer(uint256, address, address);
    event TransferOrder(uint256, address, address, bool);
    event UpdateAcceptedTokens(address[], bool);
    event UpdateConfig(address, uint256, uint256, uint256, address, uint256, uint256, uint256);
    event UpdateTokenSettleDuration(bytes32, uint48, uint48);
    event UpdateTokenStatus(bytes32, uint8, uint8);
    
    /// @custom:selector    0x78447e7f
    /// @custom:signature   fillOffer(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function fillOffer(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(storage_map_c[storage_map_b[arg0].field_1].field_7.field_0 == 0x01, "Invalid Offer Status");
        require(uint8(storage_map_c[storage_map_b[arg0].field_1].field_1 / 0x0100000000000000000000000000000000000000) == 0x01, "Invalid token Status");
        require(arg1 > 0, "Invalid Amount");
        if (storage_map_c[storage_map_b[arg0].field_1].field_3 - storage_map_c[storage_map_b[arg0].field_1].field_6 <= storage_map_c[storage_map_b[arg0].field_1].field_3) {
            require(storage_map_c[storage_map_b[arg0].field_1].field_3 - storage_map_c[storage_map_b[arg0].field_1].field_6 >= arg1, "Insufficient Allocations");
            require(storage_map_c[storage_map_b[arg0].field_1].field_3 == arg1, "FullMatch required");
            require(storage_map_c[storage_map_b[arg0].field_1].field_2.field_0, "Invalid Offer Token");
            if (arg1 == arg1 * storage_map_c[storage_map_b[arg0].field_1].field_5 / storage_map_c[storage_map_b[arg0].field_1].field_5 | !storage_map_c[storage_map_b[arg0].field_1].field_5 && (storage_map_c[storage_map_b[arg0].field_1].field_3 && (arg1 == arg1 * storage_map_c[storage_map_b[arg0].field_1].field_4 / storage_map_c[storage_map_b[arg0].field_1].field_4 | !storage_map_c[storage_map_b[arg0].field_1].field_4 && storage_map_c[storage_map_b[arg0].field_1].field_3))) {
                require(arg1 * storage_map_c[storage_map_b[arg0].field_1].field_4 / storage_map_c[storage_map_b[arg0].field_1].field_3 > 0, "Amount Too Small");
                uint256 var_f = 0x84 + var_g - var_g - 0x20;
                require(address(this).balance >= 0, CustomError_cd786059());
                payable(address(storage_map_c[storage_map_b[arg0].field_1].field_2.field_0.field_0.field_0.field_0)).transfer(0);
                if (ret0.length == 0) {
                    if (success) {
                        require(var_k, CustomError_9996b315());
                        require(var_k, CustomError_9996b315());
                        require(0x80 + var_k - 0x80 >= 0x20);
                        require(var_f, CustomError_5274afe7());
                        if (lastOrderId + 0x01) {
                            lastOrderId += 0x01;
                            storage_map_e[0x01 + lastOrderId] = var_q;
                            storage_map_e[0x01 + lastOrderId].field_1 = var_i;
                            storage_map_e[0x01 + lastOrderId].field_2 = storage_map_e[0x01 + lastOrderId].field_2 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(var_r);
                            storage_map_e[0x01 + lastOrderId].field_3 = address(var_s) | storage_map_e[0x01 + lastOrderId].field_3 & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | 0x010000000000000000000000000000000000000000 * uint8(var_t);
                            if (storage_map_e[0x01 + lastOrderId].field_6 <= arg1 + storage_map_e[0x01 + lastOrderId].field_6) {
                                storage_map_e[0x01 + lastOrderId].field_6 += arg1;
                                if (!(storage_map_e[0x01 + lastOrderId].field_6 - storage_map_e[0x01 + lastOrderId].field_3)) {
                                    storage_map_e[0x01 + lastOrderId].field_7 = 0x02 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[0x01 + lastOrderId].field_7;
                                    emit CloseOffer(arg0, 0);
                                }
                                emit NewOrder(lastOrderId, arg0, arg1, msg.sender, address(storage_map_e[0x01 + lastOrderId].field_7 / 0x0100));
                                store_a = 0x01;
                                return arg1 * storage_map_e[0x01 + lastOrderId].field_5 / storage_map_e[0x01 + lastOrderId].field_3;
                            }
                        }
                    } else {
                        require(var_k, CustomError_1425ea42());
                    }
                } else {
                    if (success) {
                        require(storage_map_c[storage_map_b[arg0].field_1].field_2.field_0.field_0.field_0.field_0.field_0.code.length, CustomError_9996b315());
                        require(0 == var_q, CustomError_5274afe7());
                    } else {
                        require(var_q, CustomError_1425ea42());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x81cc37b2
    /// @custom:signature   fillOfferETH(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function fillOfferETH(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(storage_map_c[storage_map_b[arg0].field_1].field_7.field_0 == 0x01, "Invalid Offer Status");
        require(uint8(storage_map_c[storage_map_b[arg0].field_1].field_1 / 0x0100000000000000000000000000000000000000) == 0x01, "Invalid token Status");
        require(arg1 > 0, "Invalid Amount");
        if (storage_map_c[storage_map_b[arg0].field_1].field_3 - storage_map_c[storage_map_b[arg0].field_1].field_6 <= storage_map_c[storage_map_b[arg0].field_1].field_3) {
            require(storage_map_c[storage_map_b[arg0].field_1].field_3 - storage_map_c[storage_map_b[arg0].field_1].field_6 >= arg1, "Insufficient Allocations");
            require(storage_map_c[storage_map_b[arg0].field_1].field_3 == arg1, "FullMatch required");
            require(!storage_map_c[storage_map_b[arg0].field_1].field_2.field_0, "Invalid Offer Token");
            if (arg1 == arg1 * storage_map_c[storage_map_b[arg0].field_1].field_5 / storage_map_c[storage_map_b[arg0].field_1].field_5 | !storage_map_c[storage_map_b[arg0].field_1].field_5 && (storage_map_c[storage_map_b[arg0].field_1].field_3 && (arg1 == arg1 * storage_map_c[storage_map_b[arg0].field_1].field_4 / storage_map_c[storage_map_b[arg0].field_1].field_4 | !storage_map_c[storage_map_b[arg0].field_1].field_4 && storage_map_c[storage_map_b[arg0].field_1].field_3))) {
                require(arg1 * storage_map_c[storage_map_b[arg0].field_1].field_4 / storage_map_c[storage_map_b[arg0].field_1].field_3 > 0, "Amount Too Small");
                require(msg.value >= arg1 * storage_map_c[storage_map_b[arg0].field_1].field_5 / storage_map_c[storage_map_b[arg0].field_1].field_3, "Insufficient Funds");
                if (lastOrderId + 0x01) {
                    lastOrderId += 0x01;
                    storage_map_e[0x01 + lastOrderId] = var_i;
                    storage_map_e[0x01 + lastOrderId].field_1 = var_j;
                    storage_map_e[0x01 + lastOrderId].field_2 = storage_map_e[0x01 + lastOrderId].field_2 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(var_k);
                    storage_map_e[0x01 + lastOrderId].field_3 = address(var_l) | storage_map_e[0x01 + lastOrderId].field_3 & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | 0x010000000000000000000000000000000000000000 * uint8(var_m);
                    if (storage_map_e[0x01 + lastOrderId].field_6 <= arg1 + storage_map_e[0x01 + lastOrderId].field_6) {
                        storage_map_e[0x01 + lastOrderId].field_6 += arg1;
                        if (!(storage_map_e[0x01 + lastOrderId].field_6 - storage_map_e[0x01 + lastOrderId].field_3)) {
                            storage_map_e[0x01 + lastOrderId].field_7 = 0x02 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_e[0x01 + lastOrderId].field_7;
                            emit CloseOffer(arg0, 0);
                        }
                        emit NewOrder(lastOrderId, arg0, arg1, msg.sender, address(storage_map_e[0x01 + lastOrderId].field_7 / 0x0100));
                        store_a = 0x01;
                        return arg1 * storage_map_e[0x01 + lastOrderId].field_5 / storage_map_e[0x01 + lastOrderId].field_3;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xcfcdeb7e
    /// @custom:signature   forceCancelOrders(uint256[] arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function forceCancelOrders(uint256[] arg0) public {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_b = msg.data[0x04 + arg0];
            if (0 < var_c && 0 < var_c) {
                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
                store_a = 0x02;
                require(storage_map_f[msg.sender][msg.sender].field_0, "Forbidden");
                var_d = storage_map_f[var_d][msg.sender].field_1;
                uint256 var_a = var_a + 0xa0;
                require(!(0xf0 & storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 / 0x0100000000000000000000000000000000000000), "Token Locked");
                require(0x01 == uint8(storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_3 / 0x010000000000000000000000000000000000000000), "Invalid Order Status");
                if (storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_4 == storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_4 * storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 | !storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 && (storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_3 && (storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_5 == storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_5 * storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 | !storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 && storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_3))) {
                    if (storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_2.field_0) {
                        uint256 var_a = 0x64 + var_a;
                        require(address(this).balance >= 0, CustomError_cd786059());
                        payable(address(storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_2.field_0.field_0.field_0.field_0)).transfer(0);
                        if (ret0.length == 0) {
                            if (success) {
                                require(var_w, CustomError_9996b315());
                                require(var_w, CustomError_9996b315());
                                require(0 != var_w, CustomError_5274afe7());
                                if (0x80 + var_w - 0x80 >= 0x20) {
                                    if (var_b) {
                                        revert CustomError_cd786059();
                                    } else {
                                        revert CustomError_5274afe7();
                                    }
                                }
                                revert();
                            } else {
                                require(var_w, CustomError_1425ea42());
                            }
                        } else {
                            if (success) {
                                require(storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_2.field_0.field_0.field_0.field_0.field_0.code.length, CustomError_9996b315());
                            } else {
                                require(var_c, CustomError_1425ea42());
                            }
                        }
                    } else {
                        payable(address(storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_3.field_0.field_0)).transfer(storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_4 * storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_3);
                        require(success, "Transfer Funds to Buyer Fail");
                        payable(address(storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_2.field_0.field_0)).transfer(storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_5 * storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_d][msg.sender].field_1].field_3);
                        revert("Transfer Funds to Seller Fail");
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x37c42d59
    /// @custom:signature   frizeToken(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function frizeToken(bytes32 arg0) public {
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        storage_map_c[arg0].field_1 = storage_map_c[arg0].field_1 & 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff | 0x0100000000000000000000000000000000000000 * (uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000) | 0x80);
        emit TokenFrized(arg0, uint8((storage_map_c[arg0].field_1 & 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff | 0x0100000000000000000000000000000000000000 * (uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000) | 0x80)) / 0x0100000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0x3b6e750f
    /// @custom:signature   isAcceptedToken(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isAcceptedToken(address arg0) public view returns (bool) {
        require(true);
        return storage_map_g[arg0].field_0;
    }
    
    /// @custom:selector    0x16b4cdb2
    /// @custom:signature   settle2Steps(uint256 arg0, bytes32 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function settle2Steps(uint256 arg0, bytes32 arg1) public {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(storage_map_f[var_y][msg.sender].field_0, CustomError_e2517d3f());
        require(0x03 == uint8(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / 0x0100000000000000000000000000000000000000), "Invalid Status");
        require(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1.field_0, "Token Not Set");
        require(block.timestamp > uint48(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1] / 0x010000000000000000000000000000000000000000), "Settling Time Not Started");
        require(0x01 == uint8(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 / 0x010000000000000000000000000000000000000000), "Invalid Order Status");
        if (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 == storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 | !storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 && (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 && (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 == storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 | !storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 && (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 && (store_i == store_i * (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) / (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) | !(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) && (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 <= storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 + storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 && storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 + storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 - store_i * (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) / 0x0f4240 <= storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 + storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3)))))) {
            if (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_2.field_0) {
                uint256 var_e = 0x64 + var_f - var_f - 0x20;
                uint256 var_f = 0x64 + var_f;
                require(address(this).balance >= 0, CustomError_cd786059());
                payable(address(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_2.field_0.field_0.field_0)).transfer(0);
                if (ret0.length == 0) {
                    if (success) {
                        require(var_j, CustomError_9996b315());
                        require(var_j, CustomError_9996b315());
                        if (0x80 + var_j - 0x80 >= 0x20) {
                            if (var_e) {
                                revert CustomError_cd786059();
                            } else {
                                revert CustomError_5274afe7();
                            }
                        }
                        revert();
                    } else {
                        require(var_j, CustomError_1425ea42());
                    }
                } else {
                    uint256 var_f = var_f + (ret0.length + 0x3f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    if (success) {
                        require(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_2.field_0.field_0.field_0.field_0.code.length, CustomError_9996b315());
                        if (0 == var_q) {
                            revert CustomError_cd786059();
                        } else {
                            revert CustomError_5274afe7();
                        }
                    } else {
                        require(var_q, CustomError_1425ea42());
                    }
                }
            } else {
                payable(address(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_2.field_0)).transfer(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 + storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 - store_i * (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) / 0x0f4240);
                payable(address(store_j)).transfer(store_i * (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) / 0x0f4240);
                require(success, "Transfer Funds Fail");
                storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 = 0x020000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3;
                emit Settle2Steps(arg0, arg1, msg.sender);
                emit SettleFilled(arg0, storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 + storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 - store_i * (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) / 0x0f4240, store_i * (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3) / 0x0f4240, var_y);
                store_a = 0x01;
            }
        }
    }
    
    /// @custom:selector    0x7400f52d
    /// @custom:signature   tokenForceCancelSettlePhase(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokenForceCancelSettlePhase(bytes32 arg0) public {
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(0x03 == uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000), "Invalid Token Status");
        storage_map_c[arg0].field_1 = 0x0200000000000000000000000000000000000000 | 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff & storage_map_c[arg0].field_1;
        emit TokenForceCancelSettlePhase(arg0);
    }
    
    /// @custom:selector    0x6a951f20
    /// @custom:signature   tokenToggleActivation(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokenToggleActivation(bytes32 arg0) public {
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(0x01 == uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000), "Cannot Change Token Status");
        storage_map_c[arg0].field_1 = storage_map_c[arg0].field_1 & 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff | 0x0200000000000000000000000000000000000000;
        emit UpdateTokenStatus(arg0, uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000), 0x02);
    }
    
    /// @custom:selector    0x86aa7db0
    /// @custom:signature   tokenToSettlePhase(bytes32 arg0, address arg1, uint152 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint152", "bytes19", "int152"]
    function tokenToSettlePhase(bytes32 arg0, address arg1, uint152 arg2) public {
        require(true);
        require(arg2 == uint152(arg2));
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(arg1, "Invalid Token Address");
        require(uint152(arg2) > 0, "Invalid Settle Rate");
        require(uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000) == 0x01, "Invalid Token Status");
        storage_map_c[arg0].field_1 = 0x0300000000000000000000000000000000000000 | (uint152(arg2) | storage_map_c[arg0].field_1 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000);
        storage_map_c[arg0] = uint48(block.timestamp) * 0x010000000000000000000000000000000000000000 | (arg1 | storage_map_c[arg0] & 0xffffffffffff0000000000000000000000000000000000000000000000000000);
        emit TokenToSettlePhase(arg0, arg1, uint152(arg2), block.timestamp);
    }
    
    /// @custom:selector    0xf6f0e8a6
    /// @custom:signature   transferNonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferNonces(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_k[arg0];
    }
    
    /// @custom:selector    0x85dd83c6
    /// @custom:signature   transferOfferTo(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function transferOfferTo(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(address(storage_map_b[arg0].field_7 / 0x0100) == msg.sender, "Invalid sender");
        storage_map_b[arg0].field_7 = storage_map_b[arg0].field_7 & 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff | arg1 * 0x0100;
        emit TransferOffer(arg0, address(storage_map_b[arg0].field_7 / 0x0100), arg1);
    }
    
    /// @custom:selector    0x012fe806
    /// @custom:signature   Unresolved_012fe806(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_012fe806(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        if (!msg.value) {
            require(arg4 <= 0xffffffffffffffff);
            if (msg.data[0x04 + arg4] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f) > 0xffffffffffffffff)) {
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg4]) + 0x1f);
                uint256 var_c = msg.data[0x04 + arg4 + 0x20:0x04 + arg4 + 0x20 + msg.data[0x04 + arg4]];
                require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
                store_a = 0x02;
                require(storage_map_f[var_ac][msg.sender].field_0, CustomError_e2517d3f());
                require(block.timestamp <= arg3, "Signature expired");
                if (arg2) {
                    uint256 var_a = 0xdd + var_a;
                    if (var_q <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_a = var_a + 0x20;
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
                            require(0 == storage_map_k[storage_map_e[arg0].field_3.field_0.field_0].field_3.field_0.field_0, "Invalid signature");
                            if (0x01 <= storage_map_k[storage_map_e[arg0].field_3.field_0.field_0] + 0x01) {
                                storage_map_k[storage_map_k[storage_map_e[arg0].field_3.field_0.field_0].field_3.field_0.field_0] += 0x01;
                                if (!arg2) {
                                    storage_map_k[storage_map_k[storage_map_e[arg0].field_3.field_0.field_0].field_3.field_0.field_0].field_2 = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_k[storage_map_k[storage_map_e[arg0].field_3.field_0.field_0].field_3.field_0.field_0].field_2;
                                } else {
                                    storage_map_k[storage_map_k[storage_map_e[arg0].field_3.field_0.field_0].field_3.field_0.field_0].field_3 = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_k[storage_map_k[storage_map_e[arg0].field_3.field_0.field_0].field_3.field_0.field_0].field_3;
                                }
                                emit TransferOrder(arg0, storage_map_k[storage_map_k[storage_map_e[arg0].field_3.field_0.field_0].field_3.field_0.field_0].field_3.field_0.field_0, arg1, arg2);
                                store_a = 0x01;
                            }
                        }
                    }
                } else {
                    uint256 var_a = 0xdd + var_a;
                    require(memory[0x20]);
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if (0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000)) {
            return 0x7965db0b00000000000000000000000000000000000000000000000000000000 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000);
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x06aba1de
    /// @custom:signature   Unresolved_06aba1de(uint256 arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_06aba1de(uint256 arg0, uint256 arg1, address arg2) public {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f);
            uint256 var_b = msg.data[0x04 + arg1];
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(true);
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
            store_a = 0x02;
            require(storage_map_f[arg2][arg2].field_0, "Invalid fund distributor");
            require(0x03 == uint8(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / 0x0100000000000000000000000000000000000000), "Invalid Status");
            require(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1.field_0, "Token Not Set");
            require(block.timestamp > uint48(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1] / 0x010000000000000000000000000000000000000000), "Settling Time Not Started");
            require(msg.sender == storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_2.field_0, "Seller Only");
            require(0x01 == uint8(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 / 0x010000000000000000000000000000000000000000), "Invalid Order Status");
            if (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 == storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 | !storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 && (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 && (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 == storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 | !storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 && (storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 && storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1.field_0 == storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1.field_0 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 | !storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1)))) {
                require(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1.field_0 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / 0x0f4240 > 0, "Zero Token Amount");
                uint256 var_a = 0x84 + var_a;
                require(address(this).balance >= 0, CustomError_cd786059());
                payable(address(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_0.field_0.field_0)).transfer(0);
                if (ret0.length == 0) {
                    if (success) {
                        require(var_l, CustomError_9996b315());
                        require(var_l, CustomError_9996b315());
                        require(0 != var_l, CustomError_5274afe7());
                        if (0x80 + var_l - 0x80 >= 0x20) {
                            require(var_b, CustomError_5274afe7());
                            require(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 > storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_5 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 + storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_4 * storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3, CustomError_cd786059());
                        }
                        revert();
                    } else {
                        require(var_l, CustomError_1425ea42());
                    }
                } else {
                    if (success) {
                        require(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_0.field_0.field_0.field_0.code.length, CustomError_9996b315());
                    } else {
                        require(var_u, CustomError_1425ea42());
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x0b8aacb9
    /// @custom:signature   Unresolved_0b8aacb9(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0b8aacb9(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public {
        if (!msg.value && arg0 == uint8(arg0)) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
            store_a = 0x02;
            require(uint8(storage_map_c[arg1].field_1 / 0x0100000000000000000000000000000000000000) == 0x01, "Invalid Token");
            require(storage_map_g[arg4].field_0, "Invalid Offer Token");
            require(arg3 > 0, "Invalid Amount or Value");
            if (store_l == store_l * arg3 / arg3 | !arg3) {
                require(0x01 == uint8(arg0), CustomError_cd786059());
                uint256 var_f = var_g - var_g - 0x20;
                require(address(this).balance >= 0, CustomError_cd786059());
                payable(address(arg4)).transfer(0);
                if (ret0.length == 0) {
                    if (success) {
                        require(var_k, CustomError_9996b315());
                        require(var_k, CustomError_9996b315());
                        require(0x80 + var_k - 0x80 >= 0x20);
                        require(var_f, CustomError_5274afe7());
                        if (lastOfferId + 0x01) {
                            lastOfferId += 0x01;
                            storage_map_b[0x01 + lastOfferId] = storage_map_b[0x01 + lastOfferId] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | uint8(var_v);
                            storage_map_b[0x01 + lastOfferId].field_1 = var_i;
                            storage_map_b[0x01 + lastOfferId].field_2 = storage_map_b[0x01 + lastOfferId].field_2 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(var_w);
                            storage_map_b[0x01 + lastOfferId].field_3 = var_x;
                            storage_map_b[0x01 + lastOfferId].field_4 = var_y;
                            storage_map_b[0x01 + lastOfferId].field_5 = var_z;
                            storage_map_b[0x01 + lastOfferId].field_6 = var_aa;
                            storage_map_b[0x01 + lastOfferId].field_7 = (uint8(var_ab) | storage_map_b[0x01 + lastOfferId].field_7 & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | address(var_ac) * 0x0100) & 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff | 0x01000000000000000000000000000000000000000000 * var_ad;
                            emit NewOffer(lastOfferId, uint8(arg0), arg1, arg4, arg2, arg3, store_l * arg3 / 0x0f4240, arg5, msg.sender);
                            store_a = 0x01;
                        }
                    } else {
                        require(var_k, CustomError_1425ea42());
                    }
                } else {
                    if (success) {
                        require(arg4.code.length, CustomError_9996b315());
                        require(0 == var_v, CustomError_5274afe7());
                        uint256 var_g = 0x0140 + var_g;
                        if (lastOfferId + 0x01) {
                            lastOfferId += 0x01;
                            storage_map_b[0x01 + lastOfferId] = storage_map_b[0x01 + lastOfferId] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | uint8(var_v);
                            storage_map_b[0x01 + lastOfferId].field_1 = var_i;
                            storage_map_b[0x01 + lastOfferId].field_2 = storage_map_b[0x01 + lastOfferId].field_2 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(var_w);
                            storage_map_b[0x01 + lastOfferId].field_3 = var_x;
                            storage_map_b[0x01 + lastOfferId].field_4 = var_y;
                            storage_map_b[0x01 + lastOfferId].field_5 = var_z;
                            storage_map_b[0x01 + lastOfferId].field_6 = var_aa;
                            storage_map_b[0x01 + lastOfferId].field_7 = (uint8(var_ab) | storage_map_b[0x01 + lastOfferId].field_7 & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | address(var_ac) * 0x0100) & 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff | 0x01000000000000000000000000000000000000000000 * var_ad;
                            emit NewOffer(lastOfferId, uint8(arg0), arg1, arg4, arg2, arg3, store_l * arg3 / 0x0f4240, arg5, msg.sender);
                            store_a = 0x01;
                        }
                    } else {
                        require(var_v, CustomError_1425ea42());
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x21146fa2
    /// @custom:signature   Unresolved_21146fa2(uint256 arg0, uint48 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_21146fa2(uint256 arg0, uint48 arg1) public {
        require(true);
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(arg1 >= 0x1c20, "Minimum 2h for settling");
        storage_map_c[arg0] = storage_map_c[arg0].field_0 | 0x010000000000000000000000000000000000000000000000000000 * arg1;
        emit UpdateTokenSettleDuration(arg0, uint48(storage_map_c[arg0] / 0x010000000000000000000000000000000000000000000000000000), arg1);
    }
    
    /// @custom:selector    0x236e786f
    /// @custom:signature   Unresolved_236e786f(uint256 arg0, address arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_236e786f(uint256 arg0, address arg1, uint256 arg2) public {
        require(true);
        require(storage_map_f[var_g][msg.sender].field_0, CustomError_e2517d3f());
        if (!arg2) {
            require(storage_map_e[arg0].field_2.field_0 == msg.sender, "Invalid sender");
            storage_map_e[arg0].field_2 = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[arg0].field_2;
            emit TransferOrder(arg0, storage_map_e[arg0].field_2.field_0.field_0, arg1, arg2);
        } else {
            require(storage_map_e[arg0].field_3.field_0 == msg.sender, "Invalid sender");
            storage_map_e[arg0].field_3 = arg1 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & storage_map_e[arg0].field_3;
            emit TransferOrder(arg0, storage_map_e[arg0].field_3.field_0.field_0, arg1, arg2);
        }
    }
    
    /// @custom:selector    0x2393f1f5
    /// @custom:signature   Unresolved_2393f1f5(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2393f1f5(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x20)) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   Unresolved_248a9ca3(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_248a9ca3(uint256 arg0) public view returns (uint256) {
        return storage_map_f[arg0].field_1;
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   Unresolved_2f2ff15d(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f2ff15d(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_f[storage_map_f[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (!storage_map_f[arg0][arg1].field_0) {
            storage_map_f[arg0][arg1] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg0][arg1];
            emit Event_2f878811(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x32a16f4e
    /// @custom:signature   Unresolved_32a16f4e(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_32a16f4e(uint256 arg0) public view returns (bool) {
        return 0xf0 & storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   Unresolved_36568abe(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_36568abe(uint256 arg0, address arg1) public {
        require(true);
        require(msg.sender == arg1, CustomError_6697b232());
        if (storage_map_f[arg0][arg1].field_0) {
            storage_map_f[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0x575be06e
    /// @custom:signature   Unresolved_575be06e(uint256 arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_575be06e(uint256 arg0, uint256 arg1, address arg2) public {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(true);
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
            store_a = 0x02;
            require(storage_map_f[arg2][arg2].field_0, "Invalid fund distributor");
            uint256 var_a = var_a + 0xa0;
            require(!(0xf0 & storage_map_c[storage_map_b[arg0].field_1].field_1 / 0x0100000000000000000000000000000000000000), "Token Locked");
            require(msg.sender != address(storage_map_c[storage_map_b[arg0].field_1].field_7 / 0x0100), "Offer Owner Only");
            require(storage_map_f[msg.sender][msg.sender].field_0, "Offer Owner Only");
            require(0x01 == storage_map_f[msg.sender][msg.sender].field_7.field_0, "Invalid Offer Status");
            if (storage_map_f[msg.sender][msg.sender].field_3 - storage_map_f[msg.sender][msg.sender].field_6 <= storage_map_f[msg.sender][msg.sender].field_3) {
                require(storage_map_f[msg.sender][msg.sender].field_3 - storage_map_f[msg.sender][msg.sender].field_6 > 0, "Insufficient Allocations");
                if (storage_map_f[msg.sender][msg.sender].field_4 == storage_map_f[msg.sender][msg.sender].field_4 * (storage_map_f[msg.sender][msg.sender].field_3 - storage_map_f[msg.sender][msg.sender].field_6) / (storage_map_f[msg.sender][msg.sender].field_3 - storage_map_f[msg.sender][msg.sender].field_6) | !(storage_map_f[msg.sender][msg.sender].field_3 - storage_map_f[msg.sender][msg.sender].field_6) && storage_map_f[msg.sender][msg.sender].field_3) {
                    if (storage_map_f[msg.sender][msg.sender].field_2.field_0) {
                        require(address(this).balance >= 0, CustomError_cd786059());
                        payable(address(storage_map_f[msg.sender][msg.sender].field_2.field_0.field_0.field_0)).transfer(0);
                        if (ret0.length == 0) {
                            if (success) {
                                require(var_q, CustomError_9996b315());
                                require(var_q, CustomError_9996b315());
                                require(0 != var_q, CustomError_5274afe7());
                                require(0x80 + var_q - 0x80 < 0x20, CustomError_5274afe7());
                            } else {
                                require(var_q, CustomError_1425ea42());
                            }
                        } else {
                            if (success) {
                                require(storage_map_f[msg.sender][msg.sender].field_2.field_0.field_0.field_0.field_0.code.length, CustomError_9996b315());
                            } else {
                                require(var_u, CustomError_1425ea42());
                            }
                        }
                    } else {
                        payable(address(arg2)).transfer(storage_map_f[msg.sender][msg.sender].field_4 * (storage_map_f[msg.sender][msg.sender].field_3 - storage_map_f[msg.sender][msg.sender].field_6) / storage_map_f[msg.sender][msg.sender].field_3);
                        revert("Transfer Funds Fail");
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x61ac7433
    /// @custom:signature   Unresolved_61ac7433(uint256 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_61ac7433(uint256 arg0, address arg1, uint256 arg2) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x20)) {
            require(true);
            require(arg2 <= 0xffffffffffffffff);
            require(msg.data.length > 0x04 + arg2 + 0x1f);
        }
    }
    
    /// @custom:selector    0x61b7a5bb
    /// @custom:signature   Unresolved_61b7a5bb(uint256 arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_61b7a5bb(uint256 arg0, uint256 arg1, address arg2) public {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f);
            uint256 var_b = msg.data[0x04 + arg1];
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(true);
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
            store_a = 0x02;
            require(storage_map_f[arg2][arg2].field_0, "Invalid fund distributor");
            require(0x03 == uint8(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_1 / 0x0100000000000000000000000000000000000000), "Invalid Status");
            if (uint48(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1] / 0x010000000000000000000000000000000000000000000000000000) + uint48(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1] / 0x010000000000000000000000000000000000000000) <= 0xffffffffffff) {
                require(block.timestamp > uint48(uint48(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1] / 0x010000000000000000000000000000000000000000000000000000) + uint48(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1] / 0x010000000000000000000000000000000000000000)), "Settling Time Not Ended Yet");
                require(0x01 == uint8(storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3 / 0x010000000000000000000000000000000000000000), "Invalid Order Status");
                require(msg.sender != storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_3.field_0, "Buyer or Operator Only");
                require(storage_map_f[msg.sender][msg.sender].field_0, "Buyer or Operator Only");
                if (storage_map_f[msg.sender][msg.sender].field_5 == storage_map_f[msg.sender][msg.sender].field_5 * storage_map_f[msg.sender][msg.sender].field_1 / storage_map_f[msg.sender][msg.sender].field_1 | !storage_map_f[msg.sender][msg.sender].field_1 && (storage_map_f[msg.sender][msg.sender].field_3 && (storage_map_f[msg.sender][msg.sender].field_4 == storage_map_f[msg.sender][msg.sender].field_4 * storage_map_f[msg.sender][msg.sender].field_1 / storage_map_f[msg.sender][msg.sender].field_1 | !storage_map_f[msg.sender][msg.sender].field_1 && (storage_map_f[msg.sender][msg.sender].field_3 && storage_map_f[msg.sender][msg.sender].field_4 * storage_map_f[msg.sender][msg.sender].field_1 / storage_map_f[msg.sender][msg.sender].field_3 <= storage_map_f[msg.sender][msg.sender].field_5 * storage_map_f[msg.sender][msg.sender].field_1 / storage_map_f[msg.sender][msg.sender].field_3 + storage_map_f[msg.sender][msg.sender].field_4 * storage_map_f[msg.sender][msg.sender].field_1 / storage_map_f[msg.sender][msg.sender].field_3)))) {
                    require(address(this).balance >= 0, CustomError_cd786059());
                    payable(address(storage_map_f[msg.sender][msg.sender].field_2.field_0.field_0.field_0.field_0)).transfer(0);
                    if (ret0.length == 0) {
                        if (success) {
                            require(var_l, CustomError_9996b315());
                            require(var_l, CustomError_9996b315());
                            require(0 != var_l, CustomError_5274afe7());
                            if (0x80 + var_l - 0x80 >= 0x20) {
                                require(var_b, CustomError_5274afe7());
                            }
                            revert();
                        } else {
                            require(var_l, CustomError_1425ea42());
                        }
                    } else {
                        if (success) {
                            require(storage_map_f[0x4e487b7100000000000000000000000000000000000000000000000000000000][msg.sender].field_2.field_0.field_0.field_0.field_0.field_0.code.length, CustomError_9996b315());
                        } else {
                            require(var_q, CustomError_1425ea42());
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_n = store_n & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x79502c55
    /// @custom:signature   Unresolved_79502c55() public view returns (bytes memory)
    function Unresolved_79502c55() public view returns (bytes memory) {
        return abi.encodePacked(var_k, var_m, var_o, address(var_q));
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   Unresolved_8129fc1c() public
    function Unresolved_8129fc1c() public {
        if (store_q) {
            if (0x01 != store_q) {
                require(!store_q, CustomError_f92ee8a9());
                store_r = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_r;
            } else {
                require(store_q, CustomError_f92ee8a9());
                require(!address(this).code.length, CustomError_f92ee8a9());
                store_r = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000 & store_r;
                require(uint8(store_r / 0x010000000000000000), CustomError_d7e6bcf8());
                if (uint8(store_r / 0x010000000000000000)) {
                    revert CustomError_1e4fbdf7();
                } else {
                    revert CustomError_d7e6bcf8();
                }
            }
        }
    }
    
    /// @custom:selector    0x8a72ea6a
    /// @custom:signature   Unresolved_8a72ea6a(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a72ea6a(uint256 arg0) public view returns (bool) {
        return abi.encodePacked(uint8(var_y), var_aa, address(var_ac), var_ae, var_ag, var_ai, var_ak, uint8(var_am), address(var_ao), var_aq);
    }
    
    /// @custom:selector    0x904194a3
    /// @custom:signature   Unresolved_904194a3(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_904194a3(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(address(var_o), uint48(var_q), uint48(var_s), uint152(var_u), uint8(var_w));
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91d14854(uint256 arg0, address arg1) public view returns (bool) {
        require(true);
        return storage_map_f[arg0][arg1].field_0;
    }
    
    /// @custom:selector    0x985a7c1d
    /// @custom:signature   Unresolved_985a7c1d(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_985a7c1d(uint256 arg0, uint256 arg1) public view {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            if (0x20 + (0x04 + arg0) >= 0x20 + (0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05))) {
                require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
                if (0 >= var_e) {
                    emit UpdateAcceptedTokens(0x40, arg1, var_e);
                }
                revert();
            } else {
                require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
            }
        }
    }
    
    /// @custom:selector    0xa2ca7f29
    /// @custom:signature   Unresolved_a2ca7f29(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a2ca7f29(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x20)) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0xa85c38ef
    /// @custom:signature   Unresolved_a85c38ef(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a85c38ef(uint256 arg0) public view returns (bytes memory) {
        return abi.encodePacked(var_o, var_q, address(var_s), address(var_u), uint8(var_w));
    }
    
    /// @custom:selector    0xa8d86aba
    /// @custom:signature   Unresolved_a8d86aba(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a8d86aba(uint256 arg0) public {
        require(storage_map_f[var_m][msg.sender].field_0, CustomError_e2517d3f());
        require(0 - uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000), "Token Not Existed");
        require(!(0xf0 & storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000), "Token Locked");
        storage_map_c[arg0].field_1 = 0x0400000000000000000000000000000000000000 | 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff & storage_map_c[arg0].field_1;
        emit TokenCancelled(arg0);
    }
    
    /// @custom:selector    0xb8323f4d
    /// @custom:signature   Unresolved_b8323f4d(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b8323f4d(address arg0, uint256 arg1) public {
        require(true);
        require(storage_map_f[var_d][msg.sender].field_0, CustomError_e2517d3f());
        require(storage_map_g[arg0].field_0, "Invalid Token Address");
        address var_d = var_o;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_d); // staticcall
        require(success);
        uint256 var_e = var_e + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_e + ret0.length - var_e >= 0x20);
        require(var_f >= arg1, "Insufficient Amount");
        require(address(this).balance >= 0, CustomError_cd786059());
        payable(address(arg0)).transfer(0);
        if (ret0.length == 0) {
            if (success) {
                require(var_m, CustomError_9996b315());
                require(var_m, CustomError_9996b315());
                require(0x80 + var_m - 0x80 >= 0x20);
                require(0x70a0823100000000000000000000000000000000000000000000000000000000, CustomError_5274afe7());
            } else {
                require(var_m, CustomError_1425ea42());
            }
        } else {
            if (success) {
                require(arg0.code.length, CustomError_9996b315());
                require(0 == var_f, CustomError_5274afe7());
            } else {
                require(var_f, CustomError_1425ea42());
            }
        }
    }
    
    /// @custom:selector    0xbc205ad3
    /// @custom:signature   Unresolved_bc205ad3(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc205ad3(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xbddd6431
    /// @custom:signature   Unresolved_bddd6431(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bddd6431(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (!(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff) && 0x04 + arg0 + 0x20 < 0x04 + arg0 + (msg.data[0x04 + arg0] << 0x05) + 0x20)) {
            require(arg1 <= 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   Unresolved_d547741f(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d547741f(uint256 arg0, address arg1) public {
        require(true);
        require(storage_map_f[storage_map_f[arg0].field_1][msg.sender].field_0, CustomError_e2517d3f());
        if (storage_map_f[arg0][arg1].field_0) {
            storage_map_f[arg0][arg1] = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg0][arg1];
            emit Event_f6391f5c(arg0, arg1, msg.sender);
        }
    }
    
    /// @custom:selector    0xdeb2ec6a
    /// @custom:signature   Unresolved_deb2ec6a(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_deb2ec6a(uint256 arg0) public {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
        store_a = 0x02;
        var_d = storage_map_c[storage_map_b[storage_map_e[arg0]].field_1].field_0;
        require(storage_map_f[msg.sender][msg.sender].field_0, "Forbidden");
        var_a = storage_map_f[var_a][msg.sender].field_1;
        uint256 var_c = var_c + 0xa0;
        require(!(0xf0 & storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 / 0x0100000000000000000000000000000000000000), "Token Locked");
        require(0x01 == uint8(storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3 / 0x010000000000000000000000000000000000000000), "Invalid Order Status");
        if (storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_4 == storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_4 * storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 | !storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 && (storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3 && (storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_5 == storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_5 * storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 | !storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 && storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3))) {
            if (storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_2.field_0) {
                uint256 var_c = 0x64 + var_c;
                require(address(this).balance >= 0, CustomError_cd786059());
                payable(address(storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_2.field_0.field_0.field_0.field_0)).transfer(0);
                if (ret0.length == 0) {
                    if (success) {
                        require(var_t, CustomError_9996b315());
                        require(var_t, CustomError_9996b315());
                        if (0 == var_t) {
                            var_v = storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_2.field_0.field_0.field_0;
                            revert CustomError_5274afe7();
                        } else {
                            if (0x80 + var_t - 0x80 >= 0x20) {
                                require(var_d, CustomError_5274afe7());
                                require(!storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_2.field_0.field_0, CustomError_cd786059());
                                storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3 = 0x040000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3;
                                emit CancelOrder(arg0, msg.sender);
                                store_a = 0x01;
                            }
                            revert();
                        }
                    } else {
                        require(var_t, CustomError_1425ea42());
                    }
                } else {
                    if (success) {
                        require(storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_2.field_0.field_0.field_0.field_0.field_0.code.length, CustomError_9996b315());
                    } else {
                        require(var_ab, CustomError_1425ea42());
                    }
                }
            } else {
                payable(address(storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3.field_0.field_0)).transfer(storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_4 * storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3);
                require(success, "Transfer Funds to Buyer Fail");
                if (storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_2.field_0.field_0) {
                    payable(address(storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_2.field_0.field_0)).transfer(storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_5 * storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_1 / storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3);
                    require(success, "Transfer Funds to Seller Fail");
                }
                storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3 = 0x040000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & storage_map_c[storage_map_f[var_a][msg.sender].field_1].field_3;
                emit CancelOrder(arg0, msg.sender);
                store_a = 0x01;
            }
        }
    }
    
    /// @custom:selector    0xe4bbfeaf
    /// @custom:signature   Unresolved_e4bbfeaf(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e4bbfeaf(uint256 arg0, uint256 arg1) public {
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        if (!arg1) {
            storage_map_c[arg0].field_1 = 0x0100000000000000000000000000000000000000 * (0xbf & storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000) | storage_map_c[arg0].field_1 & 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff;
        } else {
            storage_map_c[arg0].field_1 = 0x0100000000000000000000000000000000000000 * (0x40 | uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000)) | storage_map_c[arg0].field_1 & 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff;
        }
        emit TokenLockChanged(arg0, uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000));
    }
    
    /// @custom:selector    0xf1ee8fdd
    /// @custom:signature   Unresolved_f1ee8fdd(uint256 arg0, uint48 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_f1ee8fdd(uint256 arg0, uint48 arg1) public {
        require(true);
        require(storage_map_f[msg.sender][msg.sender].field_0, CustomError_e2517d3f());
        require(arg1 >= 0x1c20, "Minimum 2h for settling");
        require(!uint8(storage_map_c[arg0].field_1 / 0x0100000000000000000000000000000000000000), "Token Already Existed");
        storage_map_c[arg0] = storage_map_c[arg0].field_0 | 0x010000000000000000000000000000000000000000000000000000 * arg1;
        storage_map_c[arg0].field_1 = 0x0100000000000000000000000000000000000000 | 0xffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffff & storage_map_c[arg0].field_1;
        emit NewToken(arg0, arg1);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_n = arg0 | store_n & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0xf564f0ae
    /// @custom:signature   Unresolved_f564f0ae(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_f564f0ae(bool arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        if (arg0 == uint8(arg0)) {
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_a, CustomError_3ee5aeb5());
            store_a = 0x02;
            require(uint8(storage_map_c[arg1].field_1 / 0x0100000000000000000000000000000000000000) == 0x01, "Invalid Token");
            require(arg3 > 0, "Invalid Amount or Value");
            if (store_l == store_l * arg3 / arg3 | !arg3) {
                require(arg3 <= msg.value, "Insufficient Funds");
                if (lastOfferId + 0x01) {
                    lastOfferId += 0x01;
                    storage_map_b[0x01 + lastOfferId] = storage_map_b[0x01 + lastOfferId] & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 | uint8(var_n);
                    storage_map_b[0x01 + lastOfferId].field_1 = var_o;
                    storage_map_b[0x01 + lastOfferId].field_2 = storage_map_b[0x01 + lastOfferId].field_2 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | address(var_p);
                    storage_map_b[0x01 + lastOfferId].field_3 = var_q;
                    storage_map_b[0x01 + lastOfferId].field_4 = var_r;
                    storage_map_b[0x01 + lastOfferId].field_5 = var_s;
                    storage_map_b[0x01 + lastOfferId].field_6 = var_t;
                    storage_map_b[0x01 + lastOfferId].field_7 = (uint8(var_u) | storage_map_b[0x01 + lastOfferId].field_7 & 0xffffffffffffffffffffff000000000000000000000000000000000000000000 | address(var_v) * 0x0100) & 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff | 0x01000000000000000000000000000000000000000000 * var_w;
                    emit NewOffer(lastOfferId, uint8(arg0), arg1, 0, arg2, arg3, store_l * arg3 / 0x0f4240, arg4, msg.sender);
                    store_a = 0x01;
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x1f25a2d8
    /// @custom:signature   updateConfig(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function updateConfig(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(true);
        address var_a = var_k;
        require(storage_map_f[var_a][msg.sender].field_0, CustomError_e2517d3f());
        require(arg0, "Invalid Address");
        require(arg1 <= 0x0186a0, "Settle Fee <= 10%");
        require(arg2 <= 0x0186a0, "Cancel Fee <= 10%");
        emit UpdateConfig(store_p, store_i, store_o, store_l, arg0, arg1, arg2, arg3);
        store_p = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_p;
        store_i = arg1;
        store_o = arg2;
        store_l = arg3;
    }
    
    /// @custom:selector    0xac385ddf
    /// @custom:signature   withdrawLiquidETH(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawLiquidETH(uint256 arg0) public {
        address var_a = var_d;
        require(storage_map_f[var_a][msg.sender].field_0, CustomError_e2517d3f());
        require(address(this).balance >= arg0, "Insufficient ETH");
        payable(address(store_p)).transfer(arg0);
        require(success, "Transfer Funds Fail");
    }
}