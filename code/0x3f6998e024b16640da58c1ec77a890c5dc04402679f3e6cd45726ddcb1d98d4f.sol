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
    uint256 public constant BalanceLimitDivider = 1;
    uint256 public constant BuyLimitDivider = 1;
    uint256 public constant charityWallet = 1081691666614422027582336509583750213972906516347;
    uint256 public constant developmentWallet = 1180589425245170090074135183251794727217994336415;
    uint256 public constant InitialSupply = 1000000000000000000;
    uint256 public constant MaxTax = 49;
    uint256 public constant SellLimitDivider = 100;
    string public constant unresolved_06fdde03 = "BallerX";
    uint256 public constant unresolved_313ce567 = 9;
    uint256 public constant unresolved_75f0a874 = 621327706207071710932253782701521330365898723461;
    string public constant unresolved_95d89b41 = "BallerX";
    uint256 public constant WhiteListBalanceLimitDivider = 1;
    
    address store_n; // storage slot: 0x00
    bytes32 store_ae; // storage slot: 0x00
    uint256 store_u; // storage slot: 0x03
    uint256 store_ag; // storage slot: 0x05
    bytes32 store_h; // storage slot: 0x06
    uint256 store_r; // storage slot: 0x09
    uint256 public unresolved_18160ddd; // storage slot: 0x0a
    bytes32 store_c; // storage slot: 0x0b
    bytes32 store_o; // storage slot: 0x0c
    bytes32 store_d; // storage slot: 0x0d
    address[] public triedToDump; // storage slot: 0x0e
    bytes32 store_j; // storage slot: 0x0f
    bytes32 store_f; // storage slot: 0x11
    uint8 store_i; // storage slot: 0x11
    bytes32 store_v; // storage slot: 0x13
    address store_x; // storage slot: 0x14
    bytes32 store_ab; // storage slot: 0x15
    bytes32 store_aa; // storage slot: 0x16
    bytes32 store_a; // storage slot: 0x17
    uint8 store_b; // storage slot: 0x17
    uint256 public marketingBalance; // storage slot: 0x18
    uint256 public developmentBalance; // storage slot: 0x19
    uint256 public charityBalance; // storage slot: 0x1a
    uint256 public totalLPBNB; // storage slot: 0x1c
    bytes32 store_p; // storage slot: 0x1d
    bytes32 store_q; // storage slot: 0x1e
    bytes32 store_s; // storage slot: 0x1f
    uint8 store_l; // storage slot: 0x1f
    
    mapping(address => uint256) public unresolved_70a08231; // storage slot: 0x01
    mapping(address => mapping(address => uint256)) storage_map_y; // storage slot: 0x02
    mapping(address => uint256) storage_map_t; // storage slot: 0x04
    mapping(address => bytes32) storage_map_af; // storage slot: 0x07
    mapping(address => bytes32) storage_map_g; // storage slot: 0x10
    mapping(uint256 => bytes32) storage_map_ah; // storage slot: 0x12
    
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0xc2cf92e8
    /// @custom:signature   _charityShare() public view returns (bool)
    function _charityShare() public view returns (bool) {
        return uint8(store_a / 0x0100);
    }
    
    /// @custom:selector    0xa0dd8040
    /// @custom:signature   _developmentShare() public view returns (bool)
    function _developmentShare() public view returns (bool) {
        return uint8(store_a / 0x010000);
    }
    
    /// @custom:selector    0x61a23c69
    /// @custom:signature   _marketingShare() public view returns (bool)
    function _marketingShare() public view returns (bool) {
        return store_b;
    }
    
    /// @custom:selector    0x762bb282
    /// @custom:signature   balanceLimit() public view returns (uint256)
    function balanceLimit() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x589210d9
    /// @custom:signature   buyLimit() public view returns (uint256)
    function buyLimit() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x255d3ddf
    /// @custom:signature   checkClaimFrequency() public view returns (bool)
    function checkClaimFrequency() public view returns (bool) {
        return uint8(store_f / 0x010000);
    }
    
    /// @custom:selector    0x370c3252
    /// @custom:signature   checkLastClaim(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function checkLastClaim(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_g[arg0];
    }
    
    /// @custom:selector    0xf4f8c166
    /// @custom:signature   checkTxMsgSigner() public view returns (bool)
    function checkTxMsgSigner() public view returns (bool) {
        return uint8(store_f / 0x01000000);
    }
    
    /// @custom:selector    0x16828728
    /// @custom:signature   checkTxSigner() public view returns (bool)
    function checkTxSigner() public view returns (bool) {
        return uint8(store_f / 0x0100);
    }
    
    /// @custom:selector    0xec521be4
    /// @custom:signature   chefAddress() public view returns (address)
    function chefAddress() public view returns (address) {
        return address(store_h / 0x0100);
    }
    
    /// @custom:selector    0x2866ed21
    /// @custom:signature   claimEnabled() public view returns (bool)
    function claimEnabled() public view returns (bool) {
        return store_i;
    }
    
    /// @custom:selector    0x8b3b5bb3
    /// @custom:signature   claimFrequency() public view returns (uint256)
    function claimFrequency() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0xfa540801
    /// @custom:signature   getEthSignedMessageHash(bytes32 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getEthSignedMessageHash(bytes32 arg0) public pure returns (uint256) {
        uint256 var_d = 0x5c + var_d;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
    }
    
    /// @custom:selector    0xe18802ca
    /// @custom:signature   gethash(address arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function gethash(address arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory) {
        require(true);
        return abi.encodePacked(0x20, var_h);
    }
    
    /// @custom:selector    0xea0eac69
    /// @custom:signature   getKeccak(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function getKeccak(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(true);
        uint256 var_e = 0x74 + var_e;
        return keccak256(memory[0x20 + var_e:0x20 + var_e + var_g]);
    }
    
    /// @custom:selector    0x0201ecde
    /// @custom:signature   getKeccakHashed(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function getKeccakHashed(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(true);
        uint256 var_e = 0x74 + var_e;
        uint256 var_e = 0x5c + var_e;
        return keccak256(memory[0x20 + var_e:0x20 + var_e + var_h]);
    }
    
    /// @custom:selector    0xd2b0737b
    /// @custom:signature   getMessageHash(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function getMessageHash(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(true);
        uint256 var_e = 0x74 + var_e;
        return keccak256(memory[0x20 + var_e:0x20 + var_e + var_g]);
    }
    
    /// @custom:selector    0x86d0ada8
    /// @custom:signature   manualConversion() public view returns (bool)
    function manualConversion() public view returns (bool) {
        return store_l;
    }
    
    /// @custom:selector    0xd9a431b3
    /// @custom:signature   renounceTeam() public
    function renounceTeam() public {
        if (store_n == msg.sender) {
            require(store_n == msg.sender, "Caller not in Team");
        } else {
            require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        }
        store_h = 0xffffffffffff00ffffffffffffffffffffffffffffffffffffffffffffffffff & store_h;
    }
    
    /// @custom:selector    0x4f91e48c
    /// @custom:signature   sellLimit() public view returns (uint256)
    function sellLimit() public view returns (uint256) {
        return store_o;
    }
    
    /// @custom:selector    0x887c60fb
    /// @custom:signature   sellLockDisabled() public view returns (bool)
    function sellLockDisabled() public view returns (bool) {
        return uint8(store_p / 0x0100);
    }
    
    /// @custom:selector    0xf88b0e46
    /// @custom:signature   sellLockTime() public view returns (uint256)
    function sellLockTime() public view returns (uint256) {
        return store_q;
    }
    
    /// @custom:selector    0x6ff73201
    /// @custom:signature   setCooldownTime(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setCooldownTime(uint256 arg0) public {
        if (store_n == msg.sender) {
            require(store_n == msg.sender, "Caller not in Team");
        } else {
            require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        }
        store_r = arg0;
    }
    
    /// @custom:selector    0x4cdaf0ae
    /// @custom:signature   SetupLiquidityTokenAddress(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function SetupLiquidityTokenAddress(address arg0) public {
        require(true);
        if (store_n == msg.sender) {
            require(store_n == msg.sender, "Caller not in Team");
        } else {
            require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        }
        store_s = store_s & 0xffffffffffffffffffff0000000000000000000000000000000000000000ffff | 0x010000 * arg0;
    }
    
    /// @custom:selector    0x2c02c26a
    /// @custom:signature   TeamEnableTrading() public
    function TeamEnableTrading() public {
        if (store_n == msg.sender) {
            require(store_n == msg.sender, "Caller not in Team");
        } else {
            require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        }
        store_s = 0x0100 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_s;
    }
    
    /// @custom:selector    0x588aeaf2
    /// @custom:signature   TeamExcludeAccountFromFees(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function TeamExcludeAccountFromFees(address arg0) public {
        require(true);
        require(store_n != msg.sender, "Caller not in Team");
        require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        if (!storage_map_t[arg0]) {
            store_u += 0x01;
            store_u[store_u] = arg0;
            storage_map_t[arg0] = store_u;
        }
    }
    
    /// @custom:selector    0xdff6bcbf
    /// @custom:signature   TeamIncludeAccountToFees(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function TeamIncludeAccountToFees(address arg0) public {
        require(true);
        require(store_n != msg.sender, "Caller not in Team");
        require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        if (storage_map_t[arg0] && (storage_map_t[arg0] >= 0x01 && (store_u >= 0x01 && (store_u - 0x01 < store_u && storage_map_t[arg0] - 0x01 < store_u)))) {
            store_u[storage_map_t[arg0] - 0x01] = store_u[store_u - 0x01];
            storage_map_t[store_u[store_u - 0x01]] = storage_map_t[store_u[store_u - 0x01]];
            if (store_u) {
                store_u[store_u - 0x01] = 0;
                store_u -= 0x01;
                storage_map_t[arg0] = 0;
            }
        }
    }
    
    /// @custom:selector    0x4607e692
    /// @custom:signature   TeamManualGenerateTokenSwapBalance(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function TeamManualGenerateTokenSwapBalance(uint256 arg0) public {
        require(store_n != msg.sender, "Caller not in Team");
        require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        if (!(0x3b9aca00 & arg0 > 0x044b82fa09b5a52cb98b405447c4a98187eebb22f008d5d64f9c394ae9)) {
            store_p = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_p;
            if (uint8(store_v / 0x01000000) <= 0xff - uint8(store_v / 0x0100000000)) {
                if (unresolved_70a08231[address(this)] < 0x3b9aca00 * arg0) {
                    if (unresolved_70a08231[address(this)] >= 0x3b9aca00 * arg0) {
                        if (!(0x3b9aca00 * arg0 & uint8(store_v / 0x01000000) > type(uint256).max / (0x3b9aca00 * arg0)) && (uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) && (0x3b9aca00 * arg0 >= 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) && (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) >= 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 && 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 <= ~(0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000)))))))) {
                            require(address(this), "Approve from zero");
                            require(store_x, "Approve to zero");
                            storage_map_y[address(this)][store_x] = 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 + (0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))));
                            emit Event_8c5be1e5(address(this), store_x, 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 + (0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000)))));
                            if (0 < var_i) {
                                require(store_x.code.length);
                                (bool success, bytes memory ret0) = address(store_x).Unresolved_ad5c4648(var_l); // staticcall
                                require(success);
                                uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                require(var_g + ret0.length - var_g >= 0x20);
                                require(var_i == address(var_i));
                                if (0x01 < var_i) {
                                    require(store_x.code.length);
                                    (bool success, bytes memory ret0) = address(store_x).Unresolved_791ac947{ value: 0 }(0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 + (0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))))); // call
                                    require(success);
                                    if (address(this).balance >= address(this).balance && (!(address(this).balance - address(this).balance & 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 > type(uint256).max / (address(this).balance - address(this).balance)) && (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 + (0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000)))) && totalLPBNB <= ~((address(this).balance - address(this).balance) * (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02) / (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 + (0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))))))))) {
                                        totalLPBNB += (address(this).balance - address(this).balance) * (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02) / (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 + (0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000)))));
                                        require(address(this), "Approve from zero");
                                        require(store_x, "Approve to zero");
                                        storage_map_y[address(this)][store_x] = 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02;
                                        emit Event_8c5be1e5(address(this), store_x, 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02);
                                        require(store_x.code.length);
                                        (bool success, bytes memory ret0) = address(store_x).Unresolved_f305d719{ value: (address(this).balance - address(this).balance) * (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02) / (0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))) / 0x02 + (0x3b9aca00 * arg0 - 0x3b9aca00 * arg0 * uint8(store_v / 0x01000000) / uint16(uint8(uint8(store_v / 0x0100000000) + uint8(store_v / 0x01000000))))) }(address(this)); // call
                                        require(success);
                                        uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                        require(var_g + ret0.length - var_g >= 0x60);
                                    }
                                }
                            }
                        }
                    } else {
                        store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_p;
                    }
                } else {
                    store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_p;
                }
            }
        }
    }
    
    /// @custom:selector    0x414916e5
    /// @custom:signature   TeamSetChef(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function TeamSetChef(address arg0) public {
        require(true);
        if (store_n == msg.sender) {
            require(store_n == msg.sender, "Caller not in Team");
        } else {
            require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        }
        store_h = store_h & 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff | 0x0100 * arg0;
    }
    
    /// @custom:selector    0x9fa62d5f
    /// @custom:signature   TeamUpdateLimits(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function TeamUpdateLimits(uint256 arg0, uint256 arg1) public view {
        require(store_n != msg.sender, "Caller not in Team");
        require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
    }
    
    /// @custom:selector    0x2cb88ba4
    /// @custom:signature   TeamWithdrawCharityBNB() public
    function TeamWithdrawCharityBNB() public {
        require(store_n != msg.sender, "Caller not in Team");
        require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        charityBalance = 0;
        payable(address(0xbd78bb5c978d072de28ec898e704231b897c9f7b)).transfer(charityBalance);
        require(success, "withdraw failed");
    }
    
    /// @custom:selector    0xfaf0a26f
    /// @custom:signature   TeamWithdrawDevelopmentBNB() public
    function TeamWithdrawDevelopmentBNB() public {
        require(store_n != msg.sender, "Caller not in Team");
        require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        developmentBalance = 0;
        payable(address(0xcecb75f40a62eac754f772a4b1e1ef826c4f089f)).transfer(developmentBalance);
        require(success, "withdraw failed");
    }
    
    /// @custom:selector    0x7f919373
    /// @custom:signature   TeamWithdrawMarketingBNB() public
    function TeamWithdrawMarketingBNB() public {
        require(store_n != msg.sender, "Caller not in Team");
        require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
        marketingBalance = 0;
        payable(address(0x6cd54c45a3b37196316f5e7527ef428c4c989085)).transfer(marketingBalance);
        require(success, "withdraw failed");
    }
    
    /// @custom:selector    0x4089b170
    /// @custom:signature   totalPayouts() public view returns (uint256)
    function totalPayouts() public view returns (uint256) {
        return store_aa;
    }
    
    /// @custom:selector    0x48e907b7
    /// @custom:signature   totalTokenSwapGenerated() public view returns (uint256)
    function totalTokenSwapGenerated() public view returns (uint256) {
        return store_ab;
    }
    
    /// @custom:selector    0x4ada218b
    /// @custom:signature   tradingEnabled() public view returns (bool)
    function tradingEnabled() public view returns (bool) {
        return uint8(store_s / 0x0100);
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(msg.sender, "Approve from zero");
        require(arg0, "Approve to zero");
        storage_map_y[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x0deea608
    /// @custom:signature   Unresolved_0deea608(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_0deea608(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (bool) {
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            uint256 var_a = 0x74 + var_a;
            require(0x41 == var_j, "invalid signature length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            return address(var_t) == address(store_f / 0x0100000000);
        }
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        if (storage_map_y[msg.sender][arg0] <= ~arg1) {
            require(msg.sender, "Approve from zero");
            require(arg0, "Approve to zero");
            storage_map_y[msg.sender][arg0] += arg1;
            emit Event_8c5be1e5(msg.sender, arg0, storage_map_y[msg.sender][arg0] + arg1);
            return true;
        }
    }
    
    /// @custom:selector    0x42966c68
    /// @custom:signature   Unresolved_42966c68(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_42966c68(uint256 arg0) public {
        require(msg.sender == address(store_h / 0x0100), "Caller is not chef");
        if (unresolved_18160ddd <= ~arg0) {
            unresolved_18160ddd += arg0;
            if (unresolved_70a08231[address(store_h / 0x0100)] >= arg0) {
                unresolved_70a08231[address(store_h / 0x0100)] -= arg0;
                emit Transfer(0, address(store_h / 0x0100), arg0);
            }
        }
    }
    
    /// @custom:selector    0x58eaa1ea
    /// @custom:signature   Unresolved_58eaa1ea(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_58eaa1ea(uint256 arg0) public {
        if (!msg.value) {
            if (store_n == msg.sender) {
                require(store_n == msg.sender, "Caller not in Team");
            } else {
                require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
            }
            store_h = store_h & 0xffffffffff00ffffffffffffffffffffffffffffffffffffffffffffffffffff | 0x010000000000000000000000000000000000000000000000000000 * arg0;
        }
        revert();
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(store_n == msg.sender, "Ownable: caller is not the owner");
        emit Event_8be0079c(store_n, 0);
        store_ae = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
    }
    
    /// @custom:selector    0x843abdd0
    /// @custom:signature   Unresolved_843abdd0(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_843abdd0(uint256 arg0) public {
        if (!msg.value) {
            if (store_n == msg.sender) {
                require(store_n == msg.sender, "Caller not in Team");
            } else {
                require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
            }
            store_h = store_h & 0xffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffff | 0x01000000000000000000000000000000000000000000 * arg0;
        }
        revert();
    }
    
    /// @custom:selector    0x893d20e8
    /// @custom:signature   Unresolved_893d20e8() public view returns (address)
    function Unresolved_893d20e8() public view returns (address) {
        return store_n;
    }
    
    /// @custom:selector    0x8d2c5039
    /// @custom:signature   Unresolved_8d2c5039(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8d2c5039(uint256 arg0) public {
        if (!msg.value) {
            if (store_n == msg.sender) {
                require(store_n == msg.sender, "Caller not in Team");
            } else {
                require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
            }
            store_s = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_s;
        }
        revert();
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return store_n;
    }
    
    /// @custom:selector    0x97aba7f9
    /// @custom:signature   Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_97aba7f9(uint256 arg0, uint256 arg1) public returns (address) {
        require(arg1 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg1] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg1 + 0x20:0x04 + arg1 + 0x20 + msg.data[0x04 + arg1]];
            require(0x41 == var_e, "invalid signature length");
            require(memory[0x20]);
            return address(var_m);
        }
    }
    
    /// @custom:selector    0xa0712d68
    /// @custom:signature   Unresolved_a0712d68(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a0712d68(uint256 arg0) public view {
        require(msg.sender == address(store_h / 0x0100), "Caller is not chef");
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public returns (bool) {
        require(true);
        require(storage_map_y[msg.sender][arg0] >= arg1, "<0 allowance");
        if (storage_map_y[msg.sender][arg0] >= arg1) {
            require(msg.sender, "Approve from zero");
            require(arg0, "Approve to zero");
            storage_map_y[msg.sender][arg0] -= arg1;
            emit Event_8c5be1e5(msg.sender, arg0, storage_map_y[msg.sender][arg0] - arg1);
            return true;
        }
    }
    
    /// @custom:selector    0xa7bb5803
    /// @custom:signature   Unresolved_a7bb5803(uint256 arg0) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a7bb5803(uint256 arg0) public pure returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg0] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            require(0x41 == var_e, "invalid signature length");
            return abi.encodePacked(var_c, var_g, uint8(var_i));
        }
    }
    
    /// @custom:selector    0xa8bee368
    /// @custom:signature   Unresolved_a8bee368(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a8bee368(uint256 arg0) public {
        if (!msg.value) {
            if (store_n == msg.sender) {
                require(store_n == msg.sender, "Caller not in Team");
            } else {
                require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
            }
            store_h = store_h & 0xffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffffff | 0x010000000000000000000000000000000000000000000000 * arg0;
        }
        revert();
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public {
        require(true);
        require(msg.sender, "Transfer from zero");
        require(arg0, "Transfer to zero");
        if (address(this) != msg.sender && address(store_v / 0x01000000000000) != arg0) {
            require(arg0 != store_x, "Selling Disabled");
            if (address(store_v / 0x01000000000000) != arg0) {
                if (!storage_map_t[msg.sender]) {
                    require(uint8(store_s / 0x0100), "Trading is disabled");
                    storage_map_af[msg.sender] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_af[msg.sender];
                    require(unresolved_70a08231[msg.sender] >= arg1, "Transfer exceeds balance");
                    store_ag = store_o / 0x02;
                    if (arg0 != store_x) {
                        if (!uint8(store_h / 0x010000000000000000000000000000000000000000000000)) {
                            require(arg1 <= store_d, "whale protection");
                        }
                    } else {
                        if (uint8(store_h / 0x01000000000000000000000000000000000000000000000000)) {
                            revert("Dump protection");
                        } else {
                            revert("Selling Disabled");
                        }
                    }
                } else {
                    require(unresolved_70a08231[msg.sender] >= arg1, "Transfer exceeds balance");
                }
            }
        }
    }
    
    /// @custom:selector    0xb3da7ef5
    /// @custom:signature   Unresolved_b3da7ef5(bool arg0) public pure
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_b3da7ef5(bool arg0) public pure {
        require(arg0 == uint8(arg0));
    }
    
    /// @custom:selector    0xba2cb237
    /// @custom:signature   Unresolved_ba2cb237(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ba2cb237(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(true);
        require(arg3 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg3] <= 0xffffffffffffffff && !(var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a | var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0x3f + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg3] + 0x1f) & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_c = msg.data[0x04 + arg3 + 0x20:0x04 + arg3 + 0x20 + msg.data[0x04 + arg3]];
            require(store_i, "Claim Disabled");
            uint256 var_a = 0x74 + var_a;
            require(0x41 == var_j, "invalid signature length");
            uint256 var_a = var_a + 0x20;
            require(memory[0x20]);
            require(address(var_t) == address(store_f / 0x0100000000), "Invalid Signature");
            if (storage_map_g[arg0] <= ~store_j) {
                require(block.timestamp > storage_map_g[arg0] + store_j, "Not the Claim time.");
                require(!storage_map_ah[arg2].field_0, "Invalid Claim");
                storage_map_ah[arg2] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_ah[arg2];
                storage_map_g[arg0] = block.timestamp;
                if (!(0x3b9aca00 & arg1 > 0x044b82fa09b5a52cb98b405447c4a98187eebb22f008d5d64f9c394ae9)) {
                    require(unresolved_70a08231[store_n] >= 0x3b9aca00 * arg1, "Transfer exceeds balance");
                }
            }
        }
    }
    
    /// @custom:selector    0xbf391943
    /// @custom:signature   Unresolved_bf391943(address arg0, uint256 arg1, bool arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bf391943(address arg0, uint256 arg1, bool arg2, uint256 arg3) public pure {
        revert();
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(store_n == msg.sender, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        emit Event_8be0079c(store_n, arg0);
        store_ae = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_ae;
    }
    
    /// @custom:selector    0xf8f08eee
    /// @custom:signature   Unresolved_f8f08eee(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f8f08eee(uint256 arg0) public {
        if (!msg.value) {
            if (store_n == msg.sender) {
                require(store_n == msg.sender, "Caller not in Team");
            } else {
                require(0x6cd54c45a3b37196316f5e7527ef428c4c989085 == msg.sender, "Caller not in Team");
            }
            store_h = store_h & 0xffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffffffff | 0x0100000000000000000000000000000000000000000000 * arg0;
        }
        revert();
    }
}