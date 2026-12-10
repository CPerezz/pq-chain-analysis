// heimdall 0.9.2 decompile of 0x2033f75c495f1f1858ec256c2725d5392f97b51e, runtime code at block 26,590,000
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
    uint256 public constant proxiableUUID = e07c8dba;
    uint256 public constant unresolved_6ab2a34b = 22967854474940764346255797769127625209715274805529089743455137322745081749442;
    uint256 public constant unresolved_49656975 = 48648165077315197217776662016122718279656518483584608592066167441192341974151;
    uint256 public constant DAY_CAP_BPS = 2000;
    uint256 public constant GRACE = 1209600;
    uint256 public constant ROTATION_GRACE = 604800;
    uint256 public constant unresolved_0a52c95c = 500;
    uint256 public constant MAX_VALIDATORS = 256;
    uint256 public constant BUCKET = 600;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant WITHDRAWAL_TYPEHASH = 3312273990383193437423597066454101176945914178734631898276603312678681853070;
    uint256 public constant unresolved_03900adb = 6;
    uint256 public constant unresolved_70bc4337 = 6;
    uint256 public constant unresolved_6b06bcb3 = 86400;
    uint256 public constant DAY_BUCKETS = 144;
    uint256 public constant COLD_TYPEHASH = 109796127576477222640657506862698357873316037854162066327734805848569884250355;
    uint256 public constant CAP_RAISE_DELAY = 86400;
    uint256 public constant DELAY = 604800;
    
    uint256 public outflowFloor;
    uint256 public depositCap;
    mapping(bytes32 => bytes32) storage_map_s;
    uint256 public maxDeposit;
    mapping(bytes32 => bytes32) storage_map_ac;
    uint256 public totalReleased;
    bytes32 store_p;
    address store_ae;
    uint256 public unresolved_4d3b18fa;
    uint256 public unresolved_69c9ace2;
    uint256 public pendingCap;
    uint32 public route;
    address public token;
    uint256 public coldNonce;
    uint64 public pendingCapAt;
    uint256 public setEpoch;
    bytes32 store_af;
    bytes32 store_al;
    bytes32 store_d;
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_c;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_ab;
    uint256 public depositNonce;
    bytes32 store_f;
    bytes public pendingSet;
    address public owner;
    bool public locked;
    bytes32 store_e;
    uint256 public unresolved_fc86882e;
    uint256 public scale;
    address public pendingOwner;
    bytes32 store_q;
    address public screen;
    uint64 public unresolved_4520a34d;
    uint256 public totalDeposited;
    uint256 public dynamicCap;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event OwnershipTransferred(address, address);
    event Event_b936bd0e();
    event Cancelled(bytes32);
    event Locked(address);
    event Upgraded(address);
    error BadSet();
    event Queued(bytes32, bytes, uint256);
    event Executed(bytes32, bytes);
    
    /// @custom:selector    0xf29e2236
    /// @custom:signature   guardian(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function guardian(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x8b932c8c
    /// @custom:signature   Unresolved_8b932c8c(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8b932c8c(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0x7d1a0634
    /// @custom:signature   delayFor(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function delayFor(uint256 arg0) public view returns (uint256) {
        require(scale);
        require(!(arg0 / scale) < store_c);
        return 0xb4;
        require((arg0 / scale) > store_d);
        require((arg0 / scale) > store_e);
        return 0x015180;
        return 0x3840;
        return 0x0708;
    }
    
    /// @custom:selector    0xc0d035e3
    /// @custom:signature   Unresolved_c0d035e3(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c0d035e3(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(uint64(store_f));
        require(!0x01 == (uint64(store_f)));
        require(!uint64(store_f));
        require(!address(this).code.length);
        store_f = 0x01 | (uint192(store_f));
        require(bytes1(store_f / 0x010000000000000000));
        require(!(((0x04 + arg0) + 0x20) - (0x04 + arg0)) < 0x20);
        require(arg0 == (address(arg0)));
        require(address(arg0) == 0, CustomError_d92e233d());
        require(!(address(arg0) == 0), CustomError_d92e233d());
        require(!(uint64(store_f)), CustomError_f92ee8a9());
        require(!(uint64(store_f)), CustomError_f92ee8a9());
        require(!(uint64(store_f)), CustomError_f92ee8a9());
        store_f = 0x01 | (uint192(store_f));
        if (store_f / 0x010000000000000000) {
        }
        if (!0x01 == (uint64(store_f))) {
        }
    }
    
    /// @custom:selector    0x2b8a1c5a
    /// @custom:signature   Unresolved_2b8a1c5a(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2b8a1c5a(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(address(this) == msg.sender, CustomError_cad4da2a());
        address var_b = address(arg0);
        storage_map_a[var_b] = arg1 | (uint248(storage_map_a[var_b]));
    }
    
    /// @custom:selector    0xcac86ca1
    /// @custom:signature   Unresolved_cac86ca1(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_cac86ca1(uint256 arg0, uint256 arg1) public view {
        require(!(0x64 > msg.data.length), CustomError_cad4da2a());
        require(address(this) == msg.sender, CustomError_cad4da2a());
        require(arg0 > arg1, CustomError_54a9b94f());
        require(!(arg0 > arg1), CustomError_54a9b94f());
        if (!0x03) {
            require(!0x03);
            require(!0x0a > 0x07);
        }
    }
    
    /// @custom:selector    0xb3a9e7b2
    /// @custom:signature   setScreen(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setScreen(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(this) == msg.sender, CustomError_cad4da2a());
        screen = (address(arg0)) | (uint96(screen));
    }
    
    /// @custom:selector    0x585360d7
    /// @custom:signature   Unresolved_585360d7(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_585360d7(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x22ccc7b9
    /// @custom:signature   Unresolved_22ccc7b9() public
    function Unresolved_22ccc7b9() public {
        require(0x0258);
        require((block.timestamp / 0x0258) > 0x06);
        require(0 > (block.timestamp / 0x0258));
        require(0x0258);
        require((block.timestamp / 0x0258) > 0x90);
        require(0 > (block.timestamp / 0x0258));
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(token).Unresolved_70a08231(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(!var_e.length > (0 + var_e.length));
        require((0x01f4 == ((0x01f4 * (0 + var_e.length)) / (0 + var_e.length))) | (!0 + var_e.length));
        uint256 var_a = 0;
        if (!0 > (storage_map_i[var_a] + 0)) {
            if (0x01) {
                if (!((block.timestamp / 0x0258) - 0x90) > (block.timestamp / 0x0258)) {
                }
            }
        }
    }
    
    /// @custom:selector    0xf83d08ba
    /// @custom:signature   lock() public
    function lock() public {
        address var_a = msg.sender;
        require(bytes1(storage_map_i[var_a]), CustomError_ef6d0f02());
        locked = 0x01 | (uint248(locked));
        emit Locked(msg.sender);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public
    function acceptOwnership() public {
        require(msg.sender == (address(pendingOwner)), CustomError_7dc6505a());
        emit OwnershipTransferred(address(owner), msg.sender);
        owner = msg.sender | (uint96(owner));
        pendingOwner = uint96(pendingOwner);
    }
    
    /// @custom:selector    0x48082d99
    /// @custom:signature   Unresolved_48082d99(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_48082d99(uint256 arg0, uint256 arg1) public view returns (uint256) {
        uint256 var_g = 0xc0 + var_g;
        var_g = 0xa0 + var_g;
        return keccak256(var_o);
    }
    
    /// @custom:selector    0x23ff4b5a
    /// @custom:signature   activateValidatorSet() public
    function activateValidatorSet() public {
        require(!(bytes1(locked)), CustomError_caa30f55());
        uint256 var_b = var_b + 0x60;
        require(0 - (uint64(store_q)), CustomError_9488aaa6());
        require(!(block.timestamp < (uint64(var_e))), CustomError_9488aaa6());
        require(setEpoch + 0x01, CustomError_3c4cce1c());
        setEpoch = 0x01 + setEpoch;
        uint256 var_g = 0x01 + setEpoch;
        storage_map_s[var_g] = var_b.length;
        storage_map_s[var_g] = var_j;
        unresolved_4520a34d = (uint64(block.timestamp)) | (uint192(unresolved_4520a34d));
        pendingSet = 0;
        store_p = 0;
        store_q = uint192(store_q);
        emit Event_b936bd0e(0x01 + setEpoch, var_b.length);
    }
    
    /// @custom:selector    0x91a2c1c9
    /// @custom:signature   Unresolved_91a2c1c9(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_91a2c1c9(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xf29bfb9a
    /// @custom:signature   Unresolved_f29bfb9a(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f29bfb9a(uint256 arg0) public {
        require(address(this) == msg.sender, CustomError_cad4da2a());
        outflowFloor = arg0;
    }
    
    /// @custom:selector    0x228250c9
    /// @custom:signature   queued(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function queued(bytes32 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x35c085fd
    /// @custom:signature   Unresolved_35c085fd(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_35c085fd(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(arg1 == (address(arg1)));
        uint256 var_h = 0xe0 + var_h;
        var_h = 0xc0 + var_h;
        return keccak256(var_q);
    }
    
    /// @custom:selector    0xe8fd9725
    /// @custom:signature   Unresolved_e8fd9725(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e8fd9725(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0xeb5ab1f8
    /// @custom:signature   Unresolved_eb5ab1f8(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_eb5ab1f8(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x26366fa1
    /// @custom:signature   Unresolved_26366fa1(bool arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_26366fa1(bool arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(arg0 == (bytes1(arg0)));
        uint256 var_g = 0xc0 + var_g;
        var_g = 0xa0 + var_g;
        return keccak256(var_o);
    }
    
    /// @custom:selector    0xbb371fdd
    /// @custom:signature   setMaxDeposit(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMaxDeposit(uint256 arg0) public {
        require(address(this) == msg.sender, CustomError_cad4da2a());
        maxDeposit = arg0;
    }
    
    /// @custom:selector    0xc4d252f5
    /// @custom:signature   cancel(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function cancel(bytes32 arg0) public {
        require(msg.sender == (address(owner)), CustomError_30cd7471());
        uint256 var_b = arg0;
        require(0 - storage_map_a[var_b], CustomError_ccbc0d71());
        var_b = arg0;
        storage_map_a[var_b] = 0;
        emit Cancelled(arg0);
    }
    
    /// @custom:selector    0xb34dc7e0
    /// @custom:signature   Unresolved_b34dc7e0(uint256 arg0, uint256 arg1) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b34dc7e0(uint256 arg0, uint256 arg1) public returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(msg.sender == (address(owner)), CustomError_30cd7471());
        var_h = keccak256(var_i);
        require(!storage_map_ab[var_h], CustomError_5f8547c2());
        require(!block.timestamp > (0x093a80 + block.timestamp));
        var_h = keccak256(var_i);
        storage_map_ab[var_h] = 0x093a80 + block.timestamp;
        emit Queued(keccak256(var_i), 0x40, 0x093a80 + block.timestamp, (arg0));
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x4a027a93
    /// @custom:signature   totalPowerOf(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function totalPowerOf(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0xaf6e6238
    /// @custom:signature   pending(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pending(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(address(storage_map_a[var_b]), storage_map_ac[var_b], uint64(storage_map_ad[var_b]), !(!bytes1(storage_map_ad[var_b] / 0x010000000000000000)), (bytes1(storage_map_ad[var_b] / 0x01000000000000000000)));
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1 > 0xffffffffffffffff), CustomError_e07c8dba());
        require(!(((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) > 0xffffffffffffffff)), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f));
        require(0x2033f75c495f1f1858ec256c2725d5392f97b51e == address(this), CustomError_e07c8dba());
        require(!(0x2033f75c495f1f1858ec256c2725d5392f97b51e == address(this)), CustomError_e07c8dba());
        require(address(this) == msg.sender, CustomError_cad4da2a());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(var_c == var_a, CustomError_4c9c8ce3());
        require(0 - address(0x17f3).code.length, CustomError_4c9c8ce3());
        var_g = 0x17f3;
        store_ae = var_g | (uint96(store_ae));
        emit Upgraded(0x17f3);
        require(!var_h);
        (bool success, bytes memory ret0) = address(0x17f3).Unresolved_(var_i); // delegatecall
        require(ret0.length == 0);
        require(!var_j);
        require(var_j, CustomError_9996b315());
        require(var_j, CustomError_9996b315());
        require(address(0x17f3).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_d6bda275());
        require(var_c.length, CustomError_9996b315());
        require(address(0x17f3).code.length, CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_4c9c8ce3());
        require(0x01, CustomError_4c9c8ce3());
        var_a = var_a;
        require(var_c.length == var_a, CustomError_4c9c8ce3());
        require(0 - (address(arg0).code.length), CustomError_4c9c8ce3());
        store_ae = (address(arg0)) | (uint96(store_ae));
        emit Upgraded(address(arg0));
        require(!var_c.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_o); // delegatecall
        require(ret0.length == 0);
        require(!var_j);
        require(var_j, CustomError_9996b315());
        require(var_j, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        var_c = var_c + (uint248(ret0.length + 0x3f));
        require(!var_c.length, CustomError_d6bda275());
        require(var_c.length, CustomError_9996b315());
        require(!(!address(arg0).code.length), CustomError_9996b315());
        require(!(!(address(store_ae)) == 0x2033f75c495f1f1858ec256c2725d5392f97b51e), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0x24f13a76
    /// @custom:signature   executeWithdrawal(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function executeWithdrawal(uint256 arg0) public {
        require(store_af - 0x02, CustomError_3ee5aeb5());
        store_af = 0x02;
        require(!(bytes1(locked)), CustomError_caa30f55());
        uint256 var_b = arg0;
        require(0 - (storage_map_ac[var_b]), CustomError_57eee766());
        require(bytes1(storage_map_ad[var_b] / 0x010000000000000000), CustomError_57eee766());
        require(!(bytes1(storage_map_ad[var_b] / 0x010000000000000000)), CustomError_57eee766());
        require(!(block.timestamp < (uint64(storage_map_ad[var_b]))), CustomError_9488aaa6());
        require(!address(screen));
        uint256 var_d = address(storage_map_a[var_b]);
        (bool success, bytes memory ret0) = address(screen).Unresolved_d63a8e11(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0x20), CustomError_9618e327());
        require(var_e.length == var_e.length, CustomError_9618e327());
        require(var_e.length, CustomError_9618e327());
        require(0x0258);
        require((block.timestamp / 0x0258) > 0x06);
        require(0 > (block.timestamp / 0x0258));
        require(0x0258);
        require((block.timestamp / 0x0258) > 0x90);
        require(0 > (block.timestamp / 0x0258));
        var_g = address(this);
        (bool success, bytes memory ret0) = address(token).Unresolved_70a08231(var_g); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(!var_e.length > (0 + var_e.length));
        require((0x01f4 == ((0x01f4 * (0 + var_e.length)) / (0 + var_e.length))) | (!0 + var_e.length));
        var_b = 0;
        require(!0 > (storage_map_a[var_b] + 0));
        require(0x01);
        require(!((block.timestamp / 0x0258) - 0x90) > (block.timestamp / 0x0258));
    }
    
    /// @custom:selector    0xc9630cb0
    /// @custom:signature   deposit(uint256 arg0, bytes32 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function deposit(uint256 arg0, bytes32 arg1) public {
        require(store_af - 0x02, CustomError_3ee5aeb5());
        store_af = 0x02;
        require(!(bytes1(locked)), CustomError_caa30f55());
        require(arg1);
        require(!address(screen));
        address var_b = address(msg.sender);
        (bool success, bytes memory ret0) = address(screen).Unresolved_d63a8e11(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_9618e327());
        require(var_c.length == var_c.length, CustomError_9618e327());
        require(var_c.length, CustomError_9618e327());
        require(scale);
        require(!(arg0 - (arg0 % scale)) > arg0);
        require(0 - (arg0 - (arg0 % scale)));
        var_e = address(this);
        (bool success, bytes memory ret0) = address(token).Unresolved_70a08231(var_e); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        address var_h = address(msg.sender);
        (bool success, bytes memory ret0) = address(token).Unresolved_23b872dd(var_h); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(token).code.length), CustomError_5274afe7());
        var_o = address(this);
        (bool success, bytes memory ret0) = address(token).Unresolved_70a08231(var_o); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), CustomError_c56d46d3());
        require(!((var_c.length - var_c.length) > var_c.length), CustomError_c56d46d3());
        require(scale, CustomError_c56d46d3());
        require(0 - ((var_c.length - var_c.length) / scale), CustomError_c56d46d3());
        require(!maxDeposit, CustomError_c56d46d3());
        require(!(((var_c.length - var_c.length) / scale) > maxDeposit), CustomError_c56d46d3());
        require((scale == ((scale * ((var_c.length - var_c.length) / scale)) / ((var_c.length - var_c.length) / scale))) | (!(var_c.length - var_c.length) / scale));
        require(!((var_c.length - var_c.length) - (scale * ((var_c.length - var_c.length) / scale))) > (var_c.length - var_c.length));
        require(!(var_c.length - var_c.length) - (scale * ((var_c.length - var_c.length) / scale)));
        address var_q = address(msg.sender);
        var_c = 0x64 + var_c;
        (bool success, bytes memory ret0) = address(token).Unresolved_a9059cbb(var_q); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(token).code.length), CustomError_5274afe7());
        require(!(totalDeposited > (((var_c.length - var_c.length) / scale) + totalDeposited)), CustomError_4b9f2b54());
        totalDeposited = ((var_c.length - var_c.length) / scale) + totalDeposited;
        require(!((totalDeposited - totalReleased) > totalDeposited), CustomError_4b9f2b54());
        require(!((totalDeposited - totalReleased) > depositCap), CustomError_4b9f2b54());
        require(!(0 == dynamicCap), CustomError_4b9f2b54());
        require(0 == dynamicCap, CustomError_4b9f2b54());
        require(!(uint64(pendingCapAt)), CustomError_4b9f2b54());
        require(!(!block.timestamp < (uint64(pendingCapAt))), CustomError_4b9f2b54());
        require(!((totalDeposited - totalReleased) > totalDeposited), CustomError_4b9f2b54());
        require(!((totalDeposited - totalReleased) > dynamicCap), CustomError_4b9f2b54());
        if (depositNonce + 0x01) {
            if (!(totalDeposited - totalReleased) > totalDeposited) {
                require(depositNonce + 0x01, CustomError_5274afe7());
            }
            require(!((totalDeposited - totalReleased) > totalDeposited), CustomError_5274afe7());
            require(!(uint64(pendingCapAt)), CustomError_5274afe7());
            require(!(!block.timestamp < (uint64(pendingCapAt))), CustomError_5274afe7());
            var_f = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!((totalDeposited - totalReleased) > totalDeposited), CustomError_5274afe7());
        }
        require(!(!0x01 == var_f), CustomError_5274afe7());
    }
    
    /// @custom:selector    0x039af9eb
    /// @custom:signature   tiers(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tiers(uint256 arg0) public view returns (uint256) {
        require(arg0 < 0x03);
        return store_al;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(this) == msg.sender, CustomError_cad4da2a());
        require(address(arg0), CustomError_d92e233d());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
    }
    
    /// @custom:selector    0x39f2acb2
    /// @custom:signature   Unresolved_39f2acb2(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_39f2acb2(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public pure {
        require(arg1 == (address(arg1)));
        require(!arg4 > 0xffffffffffffffff);
        require(!arg5 > 0xffffffffffffffff);
        require(!(arg5) > 0xffffffffffffffff);
        require(!arg6 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x86651203
    /// @custom:signature   setDepositCap(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setDepositCap(uint256 arg0) public {
        require(address(this) == msg.sender, CustomError_cad4da2a());
        depositCap = arg0;
    }
    
    /// @custom:selector    0xae37cccb
    /// @custom:signature   Unresolved_ae37cccb(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_ae37cccb(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(!arg3 > 0xffffffffffffffff);
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        require(!arg5 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x953ce63f
    /// @custom:signature   Unresolved_953ce63f(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_953ce63f(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_cad4da2a());
        uint256 var_b = var_b + (0x20 + (0x20 * (arg0)));
        var_c = msg.data[36:36];
        require(0 - var_b.length, CustomError_54a9b94f());
        require(address(var_c) > 0, CustomError_54a9b94f());
        unresolved_4d3b18fa = keccak256(var_c);
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        return keccak256(var_i);
    }
    
    /// @custom:selector    0xab5898e8
    /// @custom:signature   Unresolved_ab5898e8(uint256 arg0, uint256 arg1) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ab5898e8(uint256 arg0, uint256 arg1) public returns (bytes memory) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        var_h = keccak256(var_i);
        require(0 - storage_map_ab[var_h], CustomError_085de625());
        require(!(block.timestamp < storage_map_ab[var_h]), CustomError_085de625());
        require(!storage_map_ab[var_h] > (0x127500 + storage_map_ab[var_h]));
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!block.timestamp > (0x127500 + storage_map_ab[var_h]));
        var_h = keccak256(var_i);
        storage_map_ab[var_h] = 0;
        (bool success, bytes memory ret0) = address(this).transfer(0);
        require(ret0.length == 0);
        emit Executed(keccak256(var_i), 0x20, (arg0));
        return abi.encodePacked(0x20, var_p);
        var_g = var_g + (uint248(ret0.length + 0x3f));
        emit Executed(keccak256(var_i), 0x20, (arg0));
        return abi.encodePacked(0x20, var_g.length, 0);
    }
}