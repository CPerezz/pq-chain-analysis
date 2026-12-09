// heimdall 0.9.2 decompile of 0x77c8ecdc996b9b72a82bafe54f4cc63d41df77f4, runtime code read at block 26,588,000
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
    uint256 public constant ticketSize = 10000000000000000000000;
    uint256 public constant STUCK_DRAW_GRACE = 600;
    uint256 public constant MIN_BEACON_DELAY = 30;
    uint256 public constant ticket = 666218352841410152056686363353630872451895102175;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_u;
    address store_w;
    bytes32 store_y;
    uint256 public prizePool;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_f;
    uint256 public pendingPrize;
    uint256 public minJackpot;
    bytes32 store_p;
    uint256 public drawInterval;
    uint256 public slotCount;
    uint256 public beaconDelay;
    uint256 public currentDrawId;
    uint256 public settlementBounty;
    address public owner;
    bool public drawReady;
    uint256 public totalTickets;
    uint64 public targetRound;
    uint256 public lastDrawAt;
    mapping(bytes32 => bytes32) storage_map_d;
    address storage_map_q[store_p + keccak256(var_a)];
    uint256 public unresolved_2e5f69fa;
    uint256 public entrantCount;
    mapping(bytes32 => bytes32) storage_map_q;
    uint256 public pendingBounty;
    
    event Event_7cf4b6ef();
    event Registered(address, uint256, uint256);
    event Unregistered(address, address);
    event PoolWithdrawn(address, uint256, uint256);
    event ExclusionSet(address, bool);
    event Synced(address, uint256, uint256);
    event Event_310007b8();
    error DrawNotStuck();
    event PoolFunded(address, uint256, uint256);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x35fc1abc
    /// @custom:signature   withdrawUnallocated(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawUnallocated(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(address(arg0), CustomError_785eab37());
        require(!(arg1 > prizePool), CustomError_785eab37());
        require(!((prizePool - arg1) > prizePool), CustomError_90b8ec18());
        prizePool = prizePool - arg1;
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        require(ret0.length == 0, CustomError_90b8ec18());
        emit PoolWithdrawn(address(arg0), arg1, prizePool);
    }
    
    /// @custom:selector    0xae344ffa
    /// @custom:signature   slotWeight(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function slotWeight(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0xc510cbcd
    /// @custom:signature   slotHolder(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function slotHolder(uint256 arg0) public view returns (address) {
        uint256 var_b = arg0;
        return address(storage_map_d[var_b]);
    }
    
    /// @custom:selector    0x0cc36c36
    /// @custom:signature   draws(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function draws(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        return abi.encodePacked(address(storage_map_d[var_b]), uint96(storage_map_d[var_b] / 0x010000000000000000000000000000000000000000), uint64(storage_map_f[var_b]), uint64(storage_map_f[var_b] / 0x010000000000000000));
    }
    
    /// @custom:selector    0xe046ad26
    /// @custom:signature   Unresolved_e046ad26() public view returns (uint256)
    function Unresolved_e046ad26() public view returns (uint256) {
        if (!(drawReady) > 0x01) {
            if (drawReady == 0x01) {
                if (!(uint64(targetRound) - 0x01) > (uint64(targetRound))) {
                    if ((0x03 == ((0x03 * (uint64(targetRound) - 0x01)) / (uint64(targetRound) - 0x01))) | (!(uint64(targetRound)) - 0x01)) {
                        if (!0x64e62127 > ((0x03 * (uint64(targetRound) - 0x01)) + 0x64e62127)) {
                            return 0;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe8e22fc9
    /// @custom:signature   Unresolved_e8e22fc9(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e8e22fc9(uint256 arg0) public view returns (uint256) {
        if (0 - slotCount) {
            if (0x02 > slotCount) {
                require(0 - slotCount);
                require(0x02 > slotCount);
                require(0x04 > slotCount);
                require(0x08 > slotCount);
                require(0x10 > slotCount);
                require(!0x08);
                return 0;
                var_a = 0x01;
                return address(storage_map_l[var_a]);
                require(!0x01 > 0x01);
                require(!0x01);
                require(!0 > 0x08);
                var_a = 0x08;
                require(arg0 < storage_map_l[var_a]);
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!(arg0 - storage_map_l[var_a]) > arg0);
            }
        }
        require(!0);
        uint256 var_a = 0;
        return address(storage_map_l[var_a]);
        return 0;
    }
    
    /// @custom:selector    0xea986413
    /// @custom:signature   slotOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function slotOf(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0x4420e486
    /// @custom:signature   register(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function register(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        require(address(arg0), CustomError_8a1aee18());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_l[var_a])), CustomError_8a1aee18());
        var_a = address(arg0);
        require(!storage_map_l[var_a], CustomError_3a81d6fc());
        address var_e = address(arg0);
        (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_e); // staticcall
        require(0, CustomError_9e4c8d94());
        require(!store_p, CustomError_9e4c8d94());
        require(!((store_p - 0x01) > store_p), CustomError_9e4c8d94());
        require((store_p - 0x01) < store_p, CustomError_9e4c8d94());
        require(store_p, CustomError_9e4c8d94());
        var_a = 0x14;
        storage_map_q[store_p + keccak256(var_a)] = 0;
        store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_p;
        require(0, CustomError_9e4c8d94());
        require(storage_map_r[var_a] > slotCount, CustomError_9e4c8d94());
        require(!(unresolved_2e5f69fa > (0 + unresolved_2e5f69fa)), CustomError_9e4c8d94());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        unresolved_2e5f69fa = storage_map_q[store_p + keccak256(var_a)] + unresolved_2e5f69fa;
        var_a = address(arg0);
        storage_map_l[var_a] = storage_map_r[var_a];
        var_a = storage_map_r[var_a];
        storage_map_l[var_a] = (address(arg0)) | (uint96(storage_map_l[var_a]));
        storage_map_l[var_a] = 0;
        require(entrantCount + 0x01, CustomError_9e4c8d94());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        entrantCount = 0x01 + entrantCount;
        uint256 var_f = 0;
        emit Registered(address(arg0), storage_map_r[var_a], 0);
        var_a = storage_map_r[var_a];
        require(!(storage_map_l[var_a] > (0 + storage_map_l[var_a])), CustomError_9e4c8d94());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_a] = var_f + storage_map_l[var_a];
        require(!(0x01 > (~(storage_map_r[var_a]) + 0x01)), CustomError_9e4c8d94());
        require(slotCount + 0x01, CustomError_9e4c8d94());
        require(0x021e19e0c9bab2400000, CustomError_9e4c8d94());
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), CustomError_9e4c8d94());
        require(0x01, CustomError_9e4c8d94());
        require(0x021e19e0c9bab2400000, CustomError_9e4c8d94());
        require(0 - (var_g.length / 0x021e19e0c9bab2400000), CustomError_9e4c8d94());
        if (!store_p) {
            require(!store_p);
            require(!(store_p - 0x01) > store_p);
            require((store_p - 0x01) < store_p);
            var_a = 0x14;
            storage_map_q[store_p + keccak256(var_a)] = 0;
            store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_p;
            require(store_p);
            require(0 - (var_g.length / 0x021e19e0c9bab2400000));
        }
        require(slotCount + 0x01);
    }
    
    /// @custom:selector    0x615d21a1
    /// @custom:signature   allRegistered() public view returns (bytes memory)
    function allRegistered() public view returns (bytes memory) {
        if (!entrantCount > 0xffffffffffffffff) {
            uint256 var_d = var_d + (0x20 + (0x20 * entrantCount));
            if (!entrantCount) {
                if (0x01 > slotCount) {
                    var_a = 0x01;
                    if (!address(storage_map_l[var_a])) {
                        if (0x01) {
                            return abi.encodePacked(0x20, var_d.length);
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x2c420413
    /// @custom:signature   Unresolved_2c420413(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2c420413(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(arg1 == arg1);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + ((0x04 + arg0) + 0x20)) + 0x20) - (0 + ((0x04 + arg0) + 0x20))) < 0x20);
        require((0 + (arg0 + 0x20)) == (address(0 + (arg0 + 0x20))));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        if (address(0 + (arg0 + 0x20))) {
            uint256 var_c = address(0 + (arg0 + 0x20));
            storage_map_u[var_c] = arg1 | (uint248(storage_map_u[var_c]));
            emit ExclusionSet(address(0 + (arg0 + 0x20)), arg1);
            var_c = address(0 + (arg0 + 0x20));
            if (!storage_map_u[var_c]) {
                var_c = storage_map_u[var_c];
                require(address(0 + (arg0 + 0x20)));
                require(!storage_map_u[var_c]);
                require(arg1);
                var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!0 > storage_map_u[var_c]);
                require(!(0 - storage_map_u[var_c]) > 0);
                require(0 - (0 - storage_map_u[var_c]));
                var_c = storage_map_u[var_c];
                require(storage_map_u[var_c] > slotCount);
                var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                storage_map_u[var_c] = (0 - storage_map_u[var_c]) + storage_map_u[var_c];
                require(!unresolved_2e5f69fa > ((0 - storage_map_u[var_c]) + unresolved_2e5f69fa));
                var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!storage_map_u[var_c] > ((0 - storage_map_u[var_c]) + storage_map_u[var_c]));
            }
            var_b = address(0 + (arg0 + 0x20));
            (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_b); // staticcall
            require(!0x01 > (~(storage_map_u[var_c]) + 0x01));
            uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
            require(0x021e19e0c9bab2400000);
            require(!((var_f + ret0.length) - var_f) < 0x20);
            require(0x01);
            require(0x021e19e0c9bab2400000);
        }
    }
    
    /// @custom:selector    0xc3c5a547
    /// @custom:signature   isRegistered(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isRegistered(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_l[var_a];
    }
    
    /// @custom:selector    0xcaa039fa
    /// @custom:signature   Unresolved_caa039fa(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_caa039fa(uint256 arg0, address arg1) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + ((0x04 + arg0) + 0x20)) + 0x20) - (0 + ((0x04 + arg0) + 0x20))) < 0x20);
        require((0 + (arg0 + 0x20)) == (address(0 + (arg0 + 0x20))));
        uint256 var_a = address(0 + (arg0 + 0x20));
        require(!storage_map_l[var_a]);
        require(0 < (arg0));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(address(arg0), CustomError_1e4fbdf7());
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0x9d2f9d73
    /// @custom:signature   Unresolved_9d2f9d73(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_9d2f9d73(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public {
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        require(!(arg1 > 0xffffffffffffffffffffffff), CustomError_c10fc851());
        require(!(arg2 < 0x1e), CustomError_133b244c());
        drawInterval = arg0;
        minJackpot = arg1;
        beaconDelay = arg2;
        settlementBounty = arg3;
        emit Event_310007b8(arg0, arg1, arg2, arg3);
    }
    
    /// @custom:selector    0x83a7d463
    /// @custom:signature   Unresolved_83a7d463(uint256 arg0, address arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_83a7d463(uint256 arg0, address arg1) public returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + ((0x04 + arg0) + 0x20)) + 0x20) - (0 + ((0x04 + arg0) + 0x20))) < 0x20);
        require((0 + (arg0 + 0x20)) == (address(0 + (arg0 + 0x20))));
        uint256 var_a = address(0 + (arg0 + 0x20));
        if (0 - storage_map_l[var_a]) {
            var_a = address(0 + (arg0 + 0x20));
            require(0 - storage_map_l[var_a]);
            require(bytes1(storage_map_l[var_a]));
            require(bytes1(storage_map_l[var_a]));
            var_a = storage_map_l[var_a];
            require(bytes1(storage_map_l[var_a]));
            require(0 - storage_map_l[var_a]);
            require(storage_map_l[var_a] > slotCount);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            unresolved_2e5f69fa = unresolved_2e5f69fa - storage_map_l[var_a];
            var_a = storage_map_l[var_a];
            storage_map_l[var_a] = 0;
            storage_map_l[var_a] = uint96(storage_map_l[var_a]);
            var_a = address(0 + (arg0 + 0x20));
            storage_map_l[var_a] = 0;
            store_p = store_p + 0x01;
            var_a = 0x14;
            store_w = storage_map_l[var_a];
            require(!(unresolved_2e5f69fa - storage_map_l[var_a]) > unresolved_2e5f69fa);
            entrantCount = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + entrantCount;
            emit Unregistered(address(0 + (arg0 + 0x20)), msg.sender);
            require(entrantCount);
            require(0x01);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_l[var_a] = storage_map_l[var_a] - storage_map_l[var_a];
            require(!(storage_map_l[var_a] - storage_map_l[var_a]) > storage_map_l[var_a]);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            uint256 var_e = address(0 + (arg0 + 0x20));
            (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_e); // staticcall
            require(!0x01 > (~(storage_map_l[var_a]) + 0x01));
        }
        require(0x021e19e0c9bab2400000);
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        require(0x01);
        require(0x021e19e0c9bab2400000);
        if (address(0 + (arg0 + 0x20)) == msg.sender) {
        }
        return 0;
    }
    
    /// @custom:selector    0x4d602fec
    /// @custom:signature   cancelStuckDraw() public view
    function cancelStuckDraw() public view {
        require(!(bytes1(drawReady) > 0x01), CustomError_62e75358());
        require(bytes1(drawReady) == 0x01, CustomError_62e75358());
        require(!(bytes1(drawReady) > 0x01), CustomError_62e75358());
        require(bytes1(drawReady) == 0x01, CustomError_62e75358());
        require(!((uint64(targetRound) - 0x01) > (uint64(targetRound))), CustomError_62e75358());
        require((0x03 == ((0x03 * (uint64(targetRound) - 0x01)) / (uint64(targetRound) - 0x01))) | (!(uint64(targetRound)) - 0x01), CustomError_62e75358());
        require(!(0x64e62127 > ((0x03 * (uint64(targetRound) - 0x01)) + 0x64e62127)), CustomError_62e75358());
        require(!(block.timestamp < 0), CustomError_62e75358());
    }
    
    /// @custom:selector    0x429cead1
    /// @custom:signature   excluded(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function excluded(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_d[var_b]));
    }
    
    /// @custom:selector    0x1a816439
    /// @custom:signature   Unresolved_1a816439(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1a816439(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        require(!storage_map_l[var_a]);
        var_a = storage_map_l[var_a];
        return storage_map_l[var_a];
        return 0;
    }
    
    /// @custom:selector    0xe6af80ab
    /// @custom:signature   openDraw() public
    function openDraw() public {
        require(!(bytes1(drawReady) > 0x01), CustomError_3620f143());
        require(!(bytes1(drawReady) == 0), CustomError_3620f143());
        require(!(bytes1(drawReady) == 0), CustomError_3620f143());
        require(!(bytes1(drawReady) == 0), CustomError_3620f143());
        require(bytes1(drawReady) == 0, CustomError_3620f143());
        require(0 - unresolved_2e5f69fa, CustomError_c10fc851());
        require(!((prizePool - settlementBounty) > prizePool), CustomError_c10fc851());
        require(!((prizePool - settlementBounty) > 0xffffffffffffffffffffffff), CustomError_c10fc851());
        prizePool = 0;
        pendingPrize = prizePool - settlementBounty;
        pendingBounty = settlementBounty;
        totalTickets = unresolved_2e5f69fa;
        drawReady = 0x01 | (uint248(drawReady));
        lastDrawAt = block.timestamp;
        require(!(block.timestamp > (beaconDelay + block.timestamp)), CustomError_69809206());
        require(!((beaconDelay + block.timestamp) < 0x64e62127), CustomError_69809206());
        require(!(((beaconDelay + block.timestamp) - 0x64e62127) > (beaconDelay + block.timestamp)), CustomError_eb091ed4());
        require(0x03, CustomError_eb091ed4());
        require(!(0x01 > ((((beaconDelay + block.timestamp) - 0x64e62127) / 0x03) + 0x01)), CustomError_eb091ed4());
        targetRound = (uint64((((beaconDelay + block.timestamp) - 0x64e62127) / 0x03) + 0x01)) | (uint192(targetRound));
        emit Event_7cf4b6ef(currentDrawId, uint64((((beaconDelay + block.timestamp) - 0x64e62127) / 0x03) + 0x01), prizePool - settlementBounty, unresolved_2e5f69fa, entrantCount);
        require(!(prizePool > settlementBounty), CustomError_3620f143());
        require(prizePool > settlementBounty, CustomError_3620f143());
    }
    
    /// @custom:selector    0xa5841194
    /// @custom:signature   sync(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function sync(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        address var_a = address(arg0);
        require(0 - storage_map_l[var_a]);
        var_a = address(arg0);
        require(bytes1(storage_map_l[var_a]));
        require(0 - storage_map_l[var_a]);
        require(!0 > storage_map_l[var_a]);
        require(!(0 - storage_map_l[var_a]) > 0);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 - (0 - storage_map_l[var_a]));
        require(storage_map_l[var_a] > slotCount);
        require(!unresolved_2e5f69fa > ((0 - storage_map_l[var_a]) + unresolved_2e5f69fa));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        unresolved_2e5f69fa = (0 - storage_map_l[var_a]) + unresolved_2e5f69fa;
        var_a = storage_map_l[var_a];
        storage_map_l[var_a] = 0;
        emit Synced(address(arg0), storage_map_l[var_a], 0);
        var_a = storage_map_l[var_a];
        require(!storage_map_l[var_a] > ((0 - storage_map_l[var_a]) + storage_map_l[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_a] = (0 - storage_map_l[var_a]) + storage_map_l[var_a];
        require(!0x01 > (~(storage_map_l[var_a]) + 0x01));
        var_a = storage_map_l[var_a];
        storage_map_l[var_a] = 0;
        emit Synced(address(arg0), storage_map_l[var_a], 0);
        address var_f = address(arg0);
        (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).balanceOf(var_f); // staticcall
        require(0x021e19e0c9bab2400000);
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(0x01);
        require(0x021e19e0c9bab2400000);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((var_g.length / 0x021e19e0c9bab2400000) - storage_map_l[var_a]);
        require(!(var_g.length / 0x021e19e0c9bab2400000) > storage_map_l[var_a]);
        require(!(storage_map_l[var_a] - (var_g.length / 0x021e19e0c9bab2400000)) > storage_map_l[var_a]);
        require(0 - (storage_map_l[var_a] - (var_g.length / 0x021e19e0c9bab2400000)));
        var_a = storage_map_l[var_a];
        storage_map_l[var_a] = var_g.length / 0x021e19e0c9bab2400000;
        emit Synced(address(arg0), storage_map_l[var_a], var_g.length / 0x021e19e0c9bab2400000);
        require(storage_map_l[var_a] > slotCount);
        require(!(unresolved_2e5f69fa - (storage_map_l[var_a] - (var_g.length / 0x021e19e0c9bab2400000))) > unresolved_2e5f69fa);
        unresolved_2e5f69fa = unresolved_2e5f69fa - (storage_map_l[var_a] - (var_g.length / 0x021e19e0c9bab2400000));
        var_a = storage_map_l[var_a];
        storage_map_l[var_a] = var_g.length / 0x021e19e0c9bab2400000;
        emit Synced(address(arg0), storage_map_l[var_a], var_g.length / 0x021e19e0c9bab2400000);
        var_a = storage_map_l[var_a];
        require(!(storage_map_l[var_a] - (storage_map_l[var_a] - (var_g.length / 0x021e19e0c9bab2400000))) > storage_map_l[var_a]);
        storage_map_l[var_a] = storage_map_l[var_a] - (storage_map_l[var_a] - (var_g.length / 0x021e19e0c9bab2400000));
        require(!0x01 > (~(storage_map_l[var_a]) + 0x01));
    }
    
    /// @custom:selector    0xaa635139
    /// @custom:signature   Unresolved_aa635139(uint256 arg0, address arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_aa635139(uint256 arg0, address arg1) public returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + ((0x04 + arg0) + 0x20)) + 0x20) - (0 + ((0x04 + arg0) + 0x20))) < 0x20);
        require((0 + (arg0 + 0x20)) == (address(0 + (arg0 + 0x20))));
        if (!address(0 + (arg0 + 0x20))) {
            uint256 var_a = address(0 + (arg0 + 0x20));
            if (storage_map_l[var_a]) {
                require(!address(0 + (arg0 + 0x20)));
                uint256 var_e = address(0 + (arg0 + 0x20));
                (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_e); // staticcall
                require(bytes1(storage_map_l[var_a]));
                require(!bytes1(storage_map_l[var_a]));
                require(0);
                require(!store_p);
                require(!(store_p - 0x01) > store_p);
                var_a = 0x14;
                storage_map_q[store_p + keccak256(var_a)] = 0;
                store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_p;
                require((store_p - 0x01) < store_p);
                require(store_p);
                require(0);
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                unresolved_2e5f69fa = storage_map_q[store_p + keccak256(var_a)] + unresolved_2e5f69fa;
                var_a = address(0 + (arg0 + 0x20));
                storage_map_l[var_a] = storage_map_r[var_a];
                var_a = storage_map_r[var_a];
                storage_map_l[var_a] = (address(0 + (arg0 + 0x20))) | (uint96(storage_map_l[var_a]));
                storage_map_l[var_a] = 0;
                require(!unresolved_2e5f69fa > (0 + unresolved_2e5f69fa));
                require(entrantCount + 0x01);
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                storage_map_l[var_a] = storage_map_q[store_p + keccak256(var_a)] + storage_map_l[var_a];
                require(!storage_map_l[var_a] > (0 + storage_map_l[var_a]));
                var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                require(!0x01 > (~(storage_map_r[var_a]) + 0x01));
                require(slotCount + 0x01);
                uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
                require(0x021e19e0c9bab2400000);
                require(!((var_f + ret0.length) - var_f) < 0x20);
                require(0x01);
                require(0x021e19e0c9bab2400000);
                require(0 - (var_f.length / 0x021e19e0c9bab2400000));
                require(!store_p);
                require(!(store_p - 0x01) > store_p);
                require((store_p - 0x01) < store_p);
                var_a = 0x14;
                storage_map_q[store_p + keccak256(var_a)] = 0;
                store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_p;
                require(store_p);
                require(0 - (var_f.length / 0x021e19e0c9bab2400000));
            }
        }
        require(slotCount + 0x01);
        if (!address(0 + (arg0 + 0x20))) {
            require(!address(0 + (arg0 + 0x20)));
        }
        return 0;
    }
    
    /// @custom:selector    0x2836be24
    /// @custom:signature   Unresolved_2836be24(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2836be24(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        if (address(arg0)) {
            address var_c = address(arg0);
            storage_map_u[var_c] = arg1 | (uint248(storage_map_u[var_c]));
            emit ExclusionSet(address(arg0), arg1);
            require(address(arg0));
            var_c = storage_map_u[var_c];
            require(!storage_map_u[var_c]);
            require(arg1);
            require(!0 > storage_map_u[var_c]);
            var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(0 - storage_map_u[var_c]) > 0);
            require(0 - (0 - storage_map_u[var_c]));
            require(storage_map_u[var_c] > slotCount);
            var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            unresolved_2e5f69fa = (0 - storage_map_u[var_c]) + unresolved_2e5f69fa;
            var_c = storage_map_u[var_c];
            storage_map_u[var_c] = 0;
            var_c = storage_map_u[var_c];
            require(!unresolved_2e5f69fa > ((0 - storage_map_u[var_c]) + unresolved_2e5f69fa));
            var_c = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_u[var_c] = (0 - storage_map_u[var_c]) + storage_map_u[var_c];
            require(!storage_map_u[var_c] > ((0 - storage_map_u[var_c]) + storage_map_u[var_c]));
            var_c = storage_map_u[var_c];
            storage_map_u[var_c] = 0;
            require(!0x01 > (~(storage_map_u[var_c]) + 0x01));
            var_c = storage_map_u[var_c];
            storage_map_u[var_c] = 0;
            var_b = address(arg0);
            (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_b); // staticcall
            require(!storage_map_u[var_c] > 0);
            uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
            require(0x021e19e0c9bab2400000);
            require(!((var_f + ret0.length) - var_f) < 0x20);
            require(0x01);
            require(0x021e19e0c9bab2400000);
        }
    }
    
    /// @custom:selector    0xd65de322
    /// @custom:signature   Unresolved_d65de322(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d65de322(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(store_y - 0x02, CustomError_3ee5aeb5());
        store_y = 0x02;
        require(!(bytes1(drawReady) > 0x01), CustomError_e0417509());
        require(bytes1(drawReady) == 0x01, CustomError_e0417509());
        require(arg0 == 0x80, CustomError_e0417509());
        require(!((uint64(targetRound) - 0x01) > (uint64(targetRound))), CustomError_e0417509());
        require((0x03 == ((0x03 * (uint64(targetRound) - 0x01)) / (uint64(targetRound) - 0x01))) | (!(uint64(targetRound)) - 0x01), CustomError_e0417509());
        require(!(0x64e62127 > ((0x03 * (uint64(targetRound) - 0x01)) + 0x64e62127)), CustomError_e0417509());
        require(!(block.timestamp < ((0x03 * (uint64(targetRound) - 0x01)) + 0x64e62127)), CustomError_e0417509());
        var_d = 0x0120 + var_d;
        require(var_k);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_8c978650());
        var_d = 0x60 + var_d;
        require(!(var_d.length > 0xff), CustomError_8c978650());
        var_d = (0x01 + ((0x20 + var_d) + var_d.length)) + 0x60;
        require(var_k);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_k);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_k);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_k);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(var_k);
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_eb8d043a());
        require(!(0 < 0x40), CustomError_eb8d043a());
        var_d = 0x60 + var_d;
        (bool success, bytes memory ret0) = address(0x05).Unresolved_(var_bi); // staticcall
        require(ret0.length == 0, CustomError_eb8d043a());
        require(!(!0x30 == var_bk), CustomError_eb8d043a());
        require(!0 > 0);
    }
    
    /// @custom:selector    0x70f37d27
    /// @custom:signature   fundPool() public payable
    function fundPool() public payable {
        require(0 - msg.value, CustomError_1f2a2005());
        require(!(prizePool > (msg.value + prizePool)), CustomError_1f2a2005());
        prizePool = msg.value + prizePool;
        emit PoolFunded(msg.sender, msg.value, prizePool);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x31657926
    /// @custom:signature   ticketsOf(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function ticketsOf(address arg0) public returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x021e19e0c9bab2400000);
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(0x01);
        require(0x021e19e0c9bab2400000);
        return var_e.length / 0x021e19e0c9bab2400000;
    }
    
    /// @custom:selector    0x0f3cca49
    /// @custom:signature   prune(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function prune(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        address var_a = address(arg0);
        require(0 - storage_map_l[var_a], CustomError_e570054f());
        var_a = address(arg0);
        require(!(!bytes1(storage_map_l[var_a])), CustomError_e570054f());
        require(!(!bytes1(storage_map_l[var_a])), CustomError_e570054f());
        require(!(!bytes1(storage_map_l[var_a])), CustomError_e570054f());
        var_a = storage_map_l[var_a];
        require(0 - storage_map_l[var_a], CustomError_e570054f());
        require(storage_map_l[var_a] > slotCount, CustomError_e570054f());
        require(!((unresolved_2e5f69fa - storage_map_l[var_a]) > unresolved_2e5f69fa), CustomError_e570054f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        unresolved_2e5f69fa = unresolved_2e5f69fa - storage_map_l[var_a];
        var_a = storage_map_l[var_a];
        storage_map_l[var_a] = 0;
        storage_map_l[var_a] = uint96(storage_map_l[var_a]);
        var_a = address(arg0);
        storage_map_l[var_a] = 0;
        store_p = store_p + 0x01;
        var_a = 0x14;
        store_w = storage_map_l[var_a];
        require(entrantCount, CustomError_e570054f());
        entrantCount = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + entrantCount;
        emit Unregistered(address(arg0), msg.sender);
        var_a = storage_map_l[var_a];
        require(!(storage_map_l[var_a] - storage_map_l[var_a] > storage_map_l[var_a]), CustomError_e570054f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_a] = storage_map_l[var_a] - storage_map_l[var_a];
        require(!(0x01 > (~(storage_map_l[var_a]) + 0x01)), CustomError_e570054f());
        address var_e = address(arg0);
        (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_e); // staticcall
        require(!(0 > 0), CustomError_e570054f());
        require(0x021e19e0c9bab2400000);
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        require(0x01);
        require(0x021e19e0c9bab2400000);
        if (address(arg0) == msg.sender) {
        }
    }
    
    /// @custom:selector    0xcbc0415d
    /// @custom:signature   registerSelf() public
    function registerSelf() public {
        require(!(bytes1(drawReady) > 0x01), CustomError_27bf1594());
        require(bytes1(drawReady) == 0, CustomError_27bf1594());
        require(address(msg.sender), CustomError_8a1aee18());
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_l[var_a])), CustomError_8a1aee18());
        var_a = address(msg.sender);
        require(!storage_map_l[var_a], CustomError_3a81d6fc());
        address var_e = address(msg.sender);
        (bool success, bytes memory ret0) = address(0x74b2439f72b14aefccefb20b53d9cb35b58d8adf).Unresolved_70a08231(var_e); // staticcall
        require(0, CustomError_9e4c8d94());
        require(!store_p, CustomError_9e4c8d94());
        require(!((store_p - 0x01) > store_p), CustomError_9e4c8d94());
        require((store_p - 0x01) < store_p, CustomError_9e4c8d94());
        require(store_p, CustomError_9e4c8d94());
        var_a = 0x14;
        storage_map_q[store_p + keccak256(var_a)] = 0;
        store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_p;
        require(0, CustomError_9e4c8d94());
        require(storage_map_r[var_a] > slotCount, CustomError_9e4c8d94());
        require(!(unresolved_2e5f69fa > (0 + unresolved_2e5f69fa)), CustomError_9e4c8d94());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        unresolved_2e5f69fa = storage_map_q[store_p + keccak256(var_a)] + unresolved_2e5f69fa;
        var_a = address(msg.sender);
        storage_map_l[var_a] = storage_map_r[var_a];
        var_a = storage_map_r[var_a];
        storage_map_l[var_a] = (address(msg.sender)) | (uint96(storage_map_l[var_a]));
        storage_map_l[var_a] = 0;
        require(entrantCount + 0x01, CustomError_9e4c8d94());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        entrantCount = 0x01 + entrantCount;
        uint256 var_f = 0;
        emit Registered(address(msg.sender), storage_map_r[var_a], 0);
        var_a = storage_map_r[var_a];
        require(!(storage_map_l[var_a] > (0 + storage_map_l[var_a])), CustomError_9e4c8d94());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_l[var_a] = var_f + storage_map_l[var_a];
        require(!(0x01 > (~(storage_map_r[var_a]) + 0x01)), CustomError_9e4c8d94());
        require(slotCount + 0x01, CustomError_9e4c8d94());
        require(0x021e19e0c9bab2400000, CustomError_9e4c8d94());
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), CustomError_9e4c8d94());
        require(0x01, CustomError_9e4c8d94());
        require(0x021e19e0c9bab2400000, CustomError_9e4c8d94());
        require(0 - (var_g.length / 0x021e19e0c9bab2400000), CustomError_9e4c8d94());
        if (!store_p) {
            require(!store_p);
            require(!(store_p - 0x01) > store_p);
            require((store_p - 0x01) < store_p);
            var_a = 0x14;
            storage_map_q[store_p + keccak256(var_a)] = 0;
            store_p = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + store_p;
            require(store_p);
            require(0 - (var_g.length / 0x021e19e0c9bab2400000));
        }
        require(slotCount + 0x01);
    }
}