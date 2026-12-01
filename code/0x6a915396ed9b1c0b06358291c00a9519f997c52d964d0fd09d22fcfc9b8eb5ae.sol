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
    address public ceoAddress; // storage slot: 0x00
    bytes32 store_i; // storage slot: 0x00
    address public cfoAddress; // storage slot: 0x01
    bytes32 store_j; // storage slot: 0x01
    address public cooAddress; // storage slot: 0x02
    bytes32 store_g; // storage slot: 0x02
    uint256 public unresolved_b539cd55; // storage slot: 0x03
    bytes32 store_d; // storage slot: 0x04
    uint128 store_e; // storage slot: 0x04
    address public newContractAddress; // storage slot: 0x06
    bytes32 store_l; // storage slot: 0x06
    
    mapping(uint256 => bytes32) storage_map_h; // storage slot: 0x05
    
    event Commit(uint256);
    event ContractUpgrade(address);
    event FailedPayment(address, uint256);
    event JackpotPayment(address, uint256);
    event Payment(address, uint256);
    
    /// @custom:selector    0xd6d30a51
    /// @custom:signature   increaseJackpot(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function increaseJackpot(uint256 arg0) public {
        require(msg.sender == cfoAddress, "sender must be cfo");
        require(arg0 <= address(this).balance, "Increase amount larger than balance.");
        require(arg0 + uint128(uint128(store_d / 0x0100000000000000000000000000000000) + store_e) <= address(this).balance, "Not enough funds.");
        store_d = uint128(store_e + arg0) | store_d & 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000;
    }
    
    /// @custom:selector    0x57246d23
    /// @custom:signature   jackpotSize() public view returns (address)
    function jackpotSize() public view returns (address) {
        return store_e;
    }
    
    /// @custom:selector    0xdf88126f
    /// @custom:signature   lockedInBets() public view returns (address)
    function lockedInBets() public view returns (address) {
        return uint128(store_d / 0x0100000000000000000000000000000000);
    }
    
    /// @custom:selector    0xe1fdb4b4
    /// @custom:signature   refundBet(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function refundBet(uint256 arg0) public {
        require(msg.sender == cooAddress, "sender must be coo");
        require(!uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS NOT paused");
        require(storage_map_h[arg0].field_0, "Bet should be in an 'active' state");
        require(block.number > 0xfa + uint40(storage_map_h[arg0] / 0x01000000000000000000000000000000000000), "Blockhash can't be queried by EVM.");
        storage_map_h[arg0] = 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0];
        require(0 < uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x010000000000000000000000000000000000), "Win probability out of range.");
        require(uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x010000000000000000000000000000000000) <= uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x0100000000000000000000000000000000), "Win probability out of range.");
        require(storage_map_h[arg0].field_0 / 0x64 >= 0x0110d9316ec000, "Bet doesn't even cover house edge.");
        require(storage_map_h[arg0].field_0 / 0x64 + 0x038d7ea4c68000 <= storage_map_h[arg0].field_0, "Bet doesn't even cover house edge.");
        if (uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x010000000000000000000000000000000000)) {
            store_d = 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & (store_e | uint128(uint128(store_d / 0x0100000000000000000000000000000000) - (storage_map_h[arg0].field_0 - storage_map_h[arg0].field_0 / 0x64 - 0x038d7ea4c68000) * uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x0100000000000000000000000000000000) / uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x010000000000000000000000000000000000)) * 0x0100000000000000000000000000000000) | uint128(uint128(store_e | uint128(uint128(store_d / 0x0100000000000000000000000000000000) - (storage_map_h[arg0].field_0 - storage_map_h[arg0].field_0 / 0x64 - 0x038d7ea4c68000) * uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x0100000000000000000000000000000000) / uint8((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg0]) / 0x010000000000000000000000000000000000)) * 0x0100000000000000000000000000000000) - 0x038d7ea4c68000);
            require(storage_map_h[arg0].field_2.field_0.field_0, "Beneficiary's address can not be 0");
            payable(address(storage_map_h[arg0].field_2.field_0.field_0)).transfer(storage_map_h[arg0].field_0);
            require(success);
            if (address(this).balance - storage_map_h[arg0].field_0 != address(this).balance) {
                emit FailedPayment(storage_map_h[arg0].field_2.field_0.field_0, storage_map_h[arg0].field_0);
            } else {
                emit Payment(storage_map_h[arg0].field_2.field_0.field_0, storage_map_h[arg0].field_0);
            }
        }
    }
    
    /// @custom:selector    0x27d7874c
    /// @custom:signature   setCEO(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCEO(address arg0) public {
        require(msg.sender == ceoAddress, "sender must be ceo");
        require(arg0, "ceo must be not null");
        store_i = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_i;
    }
    
    /// @custom:selector    0x4e0a3379
    /// @custom:signature   setCFO(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCFO(address arg0) public {
        require(msg.sender == ceoAddress, "sender must be ceo");
        require(arg0, "cfo must be not null");
        store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
    }
    
    /// @custom:selector    0x2ba73c15
    /// @custom:signature   setCOO(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCOO(address arg0) public {
        require(msg.sender == ceoAddress, "sender must be ceo");
        require(arg0, "coo must be not null");
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
    }
    
    /// @custom:selector    0xfbd668a9
    /// @custom:signature   setMaxProfit(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxProfit(uint256 arg0) public {
        require(msg.sender == cfoAddress, "sender must be cfo");
        require(arg0 < 0x3f870857a3e0e3800000, "maxProfit should be a sane number.");
        unresolved_b539cd55 = arg0;
    }
    
    /// @custom:selector    0x71587988
    /// @custom:signature   setNewAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setNewAddress(address arg0) public {
        require(msg.sender == ceoAddress, "sender must be ceo");
        require(uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS paused");
        store_l = arg0 | store_l & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit ContractUpgrade(arg0);
    }
    
    /// @custom:selector    0xca722cdc
    /// @custom:signature   settleBet(uint256 arg0, bytes32 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function settleBet(uint256 arg0, bytes32 arg1) public {
        require(msg.sender == cooAddress, "sender must be coo");
        require(!uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS NOT paused");
        uint256 var_c = 0x40 + var_c;
        require(uint40(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x01000000000000000000000000000000000000) < block.number, "settleBet in the same block as placeBet, or before.");
        require(block.number <= uint40(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x01000000000000000000000000000000000000) + 0xfa, "Blockhash can't be queried by EVM.");
        require(blockhash(uint40(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x01000000000000000000000000000000000000)) == arg1, "blockhash(placeBlockNumber) must equal to blockHash");
        require(!uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS NOT paused");
        require(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_2.field_0, "Gambler's address can not be 0");
        require(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0, "Bet should be in an 'active' state");
        storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] = 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])];
        uint256 var_c = var_c + 0x60;
        if (uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000)) {
            require(0 < uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000), "Win probability out of range.");
            require(uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000) <= uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000), "Win probability out of range.");
            require(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 >= 0x0110d9316ec000, "Bet doesn't even cover house edge.");
            require(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 + 0x038d7ea4c68000 <= storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0, "Bet doesn't even cover house edge.");
            if (uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000) && uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000) == 0x64) {
                store_d = store_e | uint128(uint128(store_d / 0x0100000000000000000000000000000000) - (storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 - storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 - 0x038d7ea4c68000) * uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000) / uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000)) * 0x0100000000000000000000000000000000;
                if (uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000)) {
                    emit JackpotPayment(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_2.field_0.field_0, 0);
                    require((storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 - storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 - 0x038d7ea4c68000) * uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000) / uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000), "Beneficiary's address can not be 0");
                    require(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_2.field_0.field_0, "Beneficiary's address can not be 0");
                    payable(address(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_2.field_0.field_0)).transfer((storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 - storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 - 0x038d7ea4c68000) * uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000) / uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000));
                    require(success);
                    if (address(this).balance - (storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 - storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 - 0x038d7ea4c68000) * uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000) / uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000) != address(this).balance) {
                        emit FailedPayment(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_2.field_0.field_0, (storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 - storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 - 0x038d7ea4c68000) * uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000) / uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000));
                    } else {
                        emit Payment(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_2.field_0.field_0, (storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 - storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])].field_0 / 0x64 - 0x038d7ea4c68000) * uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x0100000000000000000000000000000000) / uint8(storage_map_h[keccak256(memory[0x20 + var_c:0x20 + var_c + var_e])] / 0x010000000000000000000000000000000000));
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x227ada37
    /// @custom:signature   Unresolved_227ada37(bool arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_227ada37(bool arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6) public payable {
        require(!uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS NOT paused");
        require(!storage_map_h[arg3].field_2.field_0, "Bet should be in a 'clean' state.");
        require(arg1 > 0x01, "Modulo should be within range.");
        require(arg1 <= 0xfd, "Modulo should be within range.");
        require(msg.value >= 0x2386f26fc10000, "Amount should be within range.");
        require(msg.value <= 0x3f870857a3e0e3800000, "Amount should be within range.");
        if (arg0 <= 0) {
            uint256 var_a = var_a;
            revert("Mask should be within range.");
        } else {
            if (arg0 < 0x2000000000000000000000000000000000000000000000000000000000000000) {
                require(block.number <= arg2, "Commit has expired.");
                require(uint8(arg6) == 0x1b, "Parameter v must be equal to 27 or 28");
                uint256 var_i = var_i + 0x20;
                require(memory[0x20]);
                require(address(var_q) == cooAddress, "ECDSA signature is not valid.");
                if (arg1 > 0x28) {
                    if (arg1 > 0x50) {
                        if (0x64 != arg1) {
                            if (arg1 > 0x78) {
                                if (arg1 > 0xa0) {
                                    if (arg1 > 0xc8) {
                                        if (arg1 > 0xf0) {
                                            if (arg0 <= 0) {
                                                uint256 var_a = var_a;
                                                revert("Mask should be within range.");
                                            } else {
                                                if (arg0 >= 0x2000000000000000000000000000000000000000000000000000000000000000) {
                                                    uint256 var_a = var_a;
                                                    revert("Mask should be within range.");
                                                }
                                            }
                                        } else {
                                            uint256 var_a = var_a;
                                            revert("Mask should be within range.");
                                        }
                                    } else {
                                        uint256 var_a = var_a;
                                        revert("Mask should be within range.");
                                    }
                                } else {
                                    uint256 var_a = var_a;
                                    revert("Mask should be within range.");
                                }
                            } else {
                                uint256 var_a = var_a;
                                revert("Mask should be within range.");
                            }
                        } else {
                            require(arg0 > 0, "High modulo range, betMask larger than modulo.");
                            require(arg0 <= arg1, "High modulo range, betMask larger than modulo.");
                            require(0 < arg0, "Win probability out of range.");
                            require(arg0 <= arg1, "Win probability out of range.");
                            if (msg.value / 0x64 >= 0x0110d9316ec000) {
                                require(msg.value / 0x64 + 0x038d7ea4c68000 <= msg.value, "Bet doesn't even cover house edge.");
                                if (arg0) {
                                    require((msg.value - msg.value / 0x64 - 0x038d7ea4c68000) * arg1 / arg0 <= msg.value + unresolved_b539cd55, "maxProfit limit violation.");
                                    store_d = 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & (store_e | 0x0100000000000000000000000000000000 * uint128((msg.value - msg.value / 0x64 - 0x038d7ea4c68000) * arg1 / arg0 + uint128(store_d / 0x0100000000000000000000000000000000))) | uint128(0x038d7ea4c68000 + uint128(store_e | 0x0100000000000000000000000000000000 * uint128((msg.value - msg.value / 0x64 - 0x038d7ea4c68000) * arg1 / arg0 + uint128(store_d / 0x0100000000000000000000000000000000))));
                                    require(uint128(uint128((0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & (store_e | 0x0100000000000000000000000000000000 * uint128((msg.value - msg.value / 0x64 - 0x038d7ea4c68000) * arg1 / arg0 + uint128(store_d / 0x0100000000000000000000000000000000))) | uint128(0x038d7ea4c68000 + uint128(store_e | 0x0100000000000000000000000000000000 * uint128((msg.value - msg.value / 0x64 - 0x038d7ea4c68000) * arg1 / arg0 + uint128(store_d / 0x0100000000000000000000000000000000))))) / 0x0100000000000000000000000000000000) + uint128(0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & (store_e | 0x0100000000000000000000000000000000 * uint128((msg.value - msg.value / 0x64 - 0x038d7ea4c68000) * arg1 / arg0 + uint128(store_d / 0x0100000000000000000000000000000000))) | uint128(0x038d7ea4c68000 + uint128(store_e | 0x0100000000000000000000000000000000 * uint128((msg.value - msg.value / 0x64 - 0x038d7ea4c68000) * arg1 / arg0 + uint128(store_d / 0x0100000000000000000000000000000000)))))) <= address(this).balance, "Cannot afford to lose this bet.");
                                    emit Commit(arg3);
                                    storage_map_h[arg3] = uint40(block.number) * 0x01000000000000000000000000000000000000 | 0xffffffffffffffffff0000000000ffffffffffffffffffffffffffffffffffff & (uint8(arg0) * 0x010000000000000000000000000000000000 | 0xffffffffffffffffffffffffffff00ffffffffffffffffffffffffffffffffff & (uint8(arg1) * 0x0100000000000000000000000000000000 | 0xffffffffffffffffffffffffffffff00ffffffffffffffffffffffffffffffff & (uint128(msg.value) | 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & storage_map_h[arg3])));
                                    storage_map_h[arg3].field_1 = arg0;
                                    storage_map_h[arg3].field_2 = storage_map_h[arg3].field_2 & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | msg.sender;
                                }
                            } else {
                                require(0x049e57d6354000 <= msg.value, "Bet doesn't even cover house edge.");
                            }
                        }
                    } else {
                        uint256 var_a = var_a;
                        revert("Mask should be within range.");
                    }
                } else {
                    uint256 var_a = var_a;
                    revert("Mask should be within range.");
                }
            } else {
                uint256 var_a = var_a;
                revert("Mask should be within range.");
            }
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(msg.sender == ceoAddress, "sender must be ceo");
        require(uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS paused");
        require(!newContractAddress, "newContractAddress address must be 0");
        require(msg.sender == ceoAddress, "sender must be ceo");
        require(uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS paused");
        store_g = 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_g;
    }
    
    /// @custom:selector    0x41c0e1b5
    /// @custom:signature   Unresolved_41c0e1b5() public
    function Unresolved_41c0e1b5() public {
        require(msg.sender == ceoAddress, "sender must be ceo");
        require(!uint128(store_d / 0x0100000000000000000000000000000000), "All bets should be processed (settled or refunded) before self-destruct.");
        payable(address(cfoAddress)).transfer(address(this).balance);
        require(success);
        store_g = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_g;
        store_d = 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000 & store_d;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_g / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(msg.sender == cfoAddress, "sender must be ceo/cfo/coo");
        require(!uint8(store_g / 0x010000000000000000000000000000000000000000), "only when the contract IS NOT paused");
        store_g = 0x010000000000000000000000000000000000000000 | 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff & store_g;
    }
    
    /// @custom:selector    0xda76d5cd
    /// @custom:signature   withdrawBalance(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawBalance(uint256 arg0) public {
        require(msg.sender == cfoAddress, "sender must be cfo");
        require(arg0 <= address(this).balance, "Increase amount larger than balance.");
        require(arg0 + uint128(uint128(store_d / 0x0100000000000000000000000000000000) + store_e) <= address(this).balance, "Not enough funds.");
        payable(address(cfoAddress)).transfer(arg0);
        require(success);
    }
}