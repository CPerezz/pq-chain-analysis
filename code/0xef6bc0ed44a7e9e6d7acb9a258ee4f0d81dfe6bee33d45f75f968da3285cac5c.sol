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
    uint256 public constant HERO_ID = 30514753850123170974855534267698370031224007438714047887319340197658172508571;
    uint256 public constant POWER_THRESHOLD = 2863311530;
    uint256 public constant TOTAL_POWER = 4294967296;
    uint256 public constant USDC = 917551056842671309452305380979543736893630245704;
    
    uint256 store_m; // storage slot: 0x00
    bytes32 store_a; // storage slot: 0x01
    uint8 store_n; // storage slot: 0x01
    address public unresolved_e30c3978; // storage slot: 0x02
    bytes32 store_t; // storage slot: 0x02
    bytes32 store_k; // storage slot: 0x03
    bytes32 store_p; // storage slot: 0x04
    bytes32 store_l; // storage slot: 0x05
    uint256 public state_lastEventNonce; // storage slot: 0x06
    bytes32 store_r; // storage slot: 0x07
    address store_q; // storage slot: 0x08
    bytes32 store_j; // storage slot: 0x08
    bytes32 store_h; // storage slot: 0x09
    bytes32 store_o; // storage slot: 0x0a
    bytes32 store_d; // storage slot: 0x0b
    bytes32 store_g; // storage slot: 0x0c
    uint256 public disputeWindow; // storage slot: 0x0d
    bytes32 store_f; // storage slot: 0x0e
    bytes32 store_i; // storage slot: 0x0f
    
    mapping(uint256 => bytes32) storage_map_b; // storage slot: 0x10
    
    error CustomError_00000000();
    event DisputeWindowUpdated(uint256);
    event Event_1a22c007();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_8be0079c();
    event GuardianUpdated(address);
    event OwnershipTransferStarted(address, address);
    
    /// @custom:selector    0x0a24cf5f
    /// @custom:signature   cancelBatch(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancelBatch(uint256 arg0) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(msg.sender == address(store_a / 0x0100), CustomError_ef6d0f02());
            if (0x01 <= 0x03 && uint8(storage_map_b[arg0].field_2 / 0x010000000000000000) <= 0x03) {
                require(uint8(storage_map_b[arg0].field_2 / 0x010000000000000000) == 0x01, CustomError_de06a31d());
                if (0x03 <= 0x03) {
                    storage_map_b[arg0].field_2 = 0x030000000000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff & storage_map_b[arg0].field_2;
                    if (state_lastEventNonce <= state_lastEventNonce + 0x01) {
                        state_lastEventNonce += 0x01;
                        emit Event_1a22c007(arg0, state_lastEventNonce);
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x67636574
    /// @custom:signature   consumed() public view returns (uint256)
    function consumed() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x7b2c32da
    /// @custom:signature   largeThreshold() public view returns (uint256)
    function largeThreshold() public view returns (uint256) {
        return store_f;
    }
    
    /// @custom:selector    0x500dcbe4
    /// @custom:signature   lastRefill() public view returns (uint256)
    function lastRefill() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0x088179ae
    /// @custom:signature   pendingBatches(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pendingBatches(uint256 arg0) public view returns (bytes memory) {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        if (uint8(storage_map_b[arg0].field_2 / 0x010000000000000000) < 0x04) {
            return abi.encodePacked(storage_map_b[arg0], storage_map_b[arg0].field_1, storage_map_b[arg0].field_2.field_0.field_0, uint8(storage_map_b[arg0].field_2 / 0x010000000000000000));
        }
    }
    
    /// @custom:selector    0x4df02900
    /// @custom:signature   rateLimitWindow() public view returns (uint256)
    function rateLimitWindow() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x332226d0
    /// @custom:signature   setDisputeWindow(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setDisputeWindow(uint256 arg0) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20) {
            require(address(store_a / 0x0100) == msg.sender, CustomError_118cdaa7());
            require(arg0, CustomError_35be3ac8());
            require(store_i >= arg0, CustomError_35be3ac8());
            disputeWindow = arg0;
            emit DisputeWindowUpdated(arg0);
        }
        revert();
    }
    
    /// @custom:selector    0x8a0dac4a
    /// @custom:signature   setGuardian(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGuardian(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(address(store_a / 0x0100) == msg.sender, CustomError_118cdaa7());
        store_j = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_j;
        emit GuardianUpdated(arg0);
    }
    
    /// @custom:selector    0xf2b53307
    /// @custom:signature   state_lastValsetCheckpoint() public view returns (uint256)
    function state_lastValsetCheckpoint() public view returns (uint256) {
        return store_k;
    }
    
    /// @custom:selector    0xb56561fe
    /// @custom:signature   state_lastValsetNonce() public view returns (uint256)
    function state_lastValsetNonce() public view returns (uint256) {
        return store_l;
    }
    
    /// @custom:selector    0x027ecf18
    /// @custom:signature   Unresolved_027ecf18(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_027ecf18(uint256 arg0, uint256 arg1) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0x60);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x035c6886
    /// @custom:signature   Unresolved_035c6886(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_035c6886(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60) {
            require(arg1 <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
            require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(arg2 <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04));
            require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
            require(0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] * 0x20 <= 0x04 + (msg.data.length - 0x04));
            require(store_m - 0x02, CustomError_3ee5aeb5());
            store_m = 0x02;
            require(!store_n, CustomError_d93c0665());
            if (0x01 <= 0x03 && uint8(storage_map_b[arg0].field_2 / 0x010000000000000000) <= 0x03) {
                require(uint8(storage_map_b[arg0].field_2 / 0x010000000000000000) == 0x01, CustomError_de06a31d());
                require(block.number < storage_map_b[arg0].field_1, CustomError_11724cc6());
                require(block.timestamp >= storage_map_b[arg0].field_2.field_0.field_0, CustomError_9c335535());
                require(msg.data[0x04 + arg1] == msg.data[0x04 + arg2], CustomError_8420f3b2());
                if (0 >= msg.data[0x04 + arg1]) {
                    require(msg.data[0x04 + arg1] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
                    if (0 >= msg.data[0x04 + arg2]) {
                        uint256 var_d = 0x20 + var_d + 0x60 + 0x20 + msg.data[0x04 + arg1] * 0x20 + 0x20;
                        require(keccak256(memory[0x20 + var_d:0x20 + var_d + var_k]) == storage_map_b[arg0], CustomError_2b80eb3f());
                        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(address(this)); // staticcall
                        if (success) {
                            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                            if (var_d + ret0.length - var_d >= 0x20) {
                                require(var_k >= 0, CustomError_a17e11d5());
                                if (0x02 <= 0x03) {
                                    storage_map_b[arg0].field_2 = 0x020000000000000000 | 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff & storage_map_b[arg0].field_2;
                                    if (block.timestamp - store_g <= block.timestamp && !((block.timestamp - store_g) * store_o % type(uint256).max - (block.timestamp - store_g) * store_o - ((block.timestamp - store_g) * store_o % type(uint256).max < (block.timestamp - store_g) * store_o)) && (store_h && store_d - (block.timestamp - store_g) * store_o / store_h <= store_d)) {
                                        store_d -= (block.timestamp - store_g) * store_o / store_h;
                                        store_g = block.timestamp;
                                        if (store_d <= store_d) {
                                            require(store_d <= store_o, CustomError_5f713586());
                                            store_d = store_d;
                                            if (0 < msg.data[0x04 + arg2]) {
                                                require(0x04 + arg2 + 0x20 + 0x20 - (0x04 + arg2 + 0x20) >= 0x20);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        revert();
                    } else {
                        require(msg.data[0x04 + arg2 + 0x20] == address(msg.data[0x04 + arg2 + 0x20]));
                    }
                } else {
                    if (0 < msg.data[0x04 + arg2]) {
                        require(0x04 + arg2 + 0x20 + 0x20 - (0x04 + arg2 + 0x20) >= 0x20);
                        require(msg.data[0x04 + arg2 + 0x20] == address(msg.data[0x04 + arg2 + 0x20]));
                        require(address(msg.data[0x04 + arg2 + 0x20]), CustomError_ac6b05f5());
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x2ba5ab69
    /// @custom:signature   Unresolved_2ba5ab69(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_2ba5ab69(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public pure {
        revert();
    }
    
    /// @custom:selector    0x362cc2ab
    /// @custom:signature   Unresolved_362cc2ab() public view returns (uint256)
    function Unresolved_362cc2ab() public view returns (uint256) {
        return store_p;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(address(store_a / 0x0100) == msg.sender, CustomError_118cdaa7());
        require(store_n, CustomError_8dfc202b());
        store_a = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_a;
        emit Event_5db9ee0a(var_b);
    }
    
    /// @custom:selector    0x452a9320
    /// @custom:signature   Unresolved_452a9320() public view returns (address)
    function Unresolved_452a9320() public view returns (address) {
        return store_q;
    }
    
    /// @custom:selector    0x4883ab9c
    /// @custom:signature   Unresolved_4883ab9c() public view returns (uint256)
    function Unresolved_4883ab9c() public view returns (uint256) {
        return store_r;
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_n;
    }
    
    /// @custom:selector    0x621b2fa5
    /// @custom:signature   Unresolved_621b2fa5(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_621b2fa5(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x649a726d
    /// @custom:signature   Unresolved_649a726d(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_649a726d(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public view
    function Unresolved_715018a6() public view {
        if (address(store_a / 0x0100) == msg.sender) {
            revert CustomError_3df11b96();
        } else {
            revert CustomError_118cdaa7();
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(unresolved_e30c3978 == msg.sender, CustomError_118cdaa7());
        store_t = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
        store_a = var_b * 0x0100 | 0xffffffffffffffffffffff0000000000000000000000000000000000000000ff & store_a;
        emit Event_8be0079c(address(store_a / 0x0100), var_b);
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(msg.sender == address(store_a / 0x0100), CustomError_ef6d0f02());
        require(!store_n, CustomError_d93c0665());
        store_a = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_a;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        return address(store_a / 0x0100);
    }
    
    /// @custom:selector    0x9654a52f
    /// @custom:signature   Unresolved_9654a52f() public view returns (uint256)
    function Unresolved_9654a52f() public view returns (uint256) {
        return store_o;
    }
    
    /// @custom:selector    0xa31df189
    /// @custom:signature   Unresolved_a31df189() public view returns (uint256)
    function Unresolved_a31df189() public view returns (uint256) {
        return store_i;
    }
    
    /// @custom:selector    0xa32599a1
    /// @custom:signature   Unresolved_a32599a1(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_a32599a1(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0xb53f5227
    /// @custom:signature   Unresolved_b53f5227(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b53f5227(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0xe076d503
    /// @custom:signature   Unresolved_e076d503(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_e076d503(uint256 arg0, uint256 arg1) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40 && (arg0 <= 0xffffffffffffffff && (0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg0] <= 0xffffffffffffffff && 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04))))) {
            require(store_m - 0x02, CustomError_3ee5aeb5());
            store_m = 0x02;
            require(!store_n, CustomError_d93c0665());
            require(arg1, CustomError_21739d9b());
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            if (var_f <= var_f + 0x08) {
                require(var_f <= 0x5a, CustomError_ac6b05f5());
            }
        }
        revert();
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(true);
        require(address(store_a / 0x0100) == msg.sender, CustomError_118cdaa7());
        store_t = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_t;
        emit OwnershipTransferStarted(address(store_a / 0x0100), arg0);
    }
}