// heimdall 0.9.2 decompile of 0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757, runtime code at block 26,590,000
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
    uint256 public constant CCTP_STANDARD_FINALITY_THRESHOLD = 2000;
    uint256 public constant BUY_ORDER_TYPEHASH = 44413392195890978889688102513327567236542991032178381528454190587206448436605;
    uint256 public constant SELL_ORDER_TYPEHASH = 99467869494398296500635750493695955247184345445002354295683819058264623386898;
    uint256 public constant MAX_ORDER_LIFETIME = 3600;
    bytes public constant UPGRADE_INTERFACE_VERSION = 0xBytes([53, 46, 48, 46, 48]);
    uint256 public constant CCTP_FAST_FINALITY_THRESHOLD = 1000;
    
    address public cctpTokenMessenger;
    bytes32 store_k;
    uint256 public adminDeposited;
    bool public initialized;
    bytes32 store_c;
    uint256 public watermark;
    uint256 public unresolved_301e4ac1;
    address public unresolved_ca17f7aa;
    address public pauser;
    address public relayDepository;
    mapping(bytes32 => bytes32) storage_map_f;
    address public unresolved_472a551d;
    
    event Event_e1e7b41a();
    event FeeRecipientUpdated(uint8, address, address);
    error OwnableUnauthorizedAccount(address);
    event PauserUpdated(address, address);
    event Event_381cb092();
    event Event_afb79b09();
    event Paused(address);
    event SwapTargetUpdated(address, address);
    event Event_397ec483();
    event Upgraded(address);
    event Event_c0cfbc98();
    event RelayDepositoryUpdated(address, address);
    event TokenRescued(address, address, uint256);
    event OwnershipTransferStarted(address, address);
    event Unpaused(address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x4237e9f0
    /// @custom:signature   Unresolved_4237e9f0(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4237e9f0(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(!address(arg0)), CustomError_17858bbe());
        require(address(arg0) == address(this), CustomError_17858bbe());
        emit Event_afb79b09(address(unresolved_472a551d), address(arg0));
        unresolved_472a551d = (uint96(unresolved_472a551d)) | (address(arg0));
    }
    
    /// @custom:selector    0x7c5b4a37
    /// @custom:signature   adminWithdraw(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function adminWithdraw(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(store_c), CustomError_d93c0665());
        require(0 == (arg0 < unresolved_301e4ac1));
        require((unresolved_301e4ac1 - arg0) > unresolved_301e4ac1);
    }
    
    /// @custom:selector    0x7a978fb7
    /// @custom:signature   Unresolved_7a978fb7(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7a978fb7(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60, CustomError_118cdaa7());
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(arg0, CustomError_5f888e74());
        require(arg0 > 0x40, CustomError_5f888e74());
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        var_e = msg.data[36:36];
        require(0 == (!msg.data[arg1 + 0x44]));
        require(arg1 + (arg1) > 0xffffffffffffffff);
        require(!(arg1 + (arg1) == 0x14), CustomError_5f888e74());
        require(!(!(arg1 + (arg1)) == 0x14), CustomError_5f888e74());
        require(!(arg1 + (arg1) == 0x14), CustomError_5f888e74());
        require(arg1 + (arg1) > 0xffffffffffffffff);
        var_a = keccak256(var_e);
        if (!storage_map_f[var_a]) {
            require(!bytes1(storage_map_f[var_a]));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(((storage_map_f[var_a] >> 0x01) < 0x20) == (bytes1(storage_map_f[var_a])));
            require(storage_map_f[var_a] >> 0x01);
            var_a = keccak256(var_a);
            require(0x01 == ((storage_map_f[var_a] >> 0x01) > 0x1f));
        }
        require(!(arg0), CustomError_5f888e74());
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public payable
    function acceptOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(address(store_c) - msg.sender, CustomError_118cdaa7());
        store_c = uint96(store_c);
        store_c = (address(msg.sender)) | (uint96(store_c));
        emit OwnershipTransferred(address(store_c), address(msg.sender));
    }
    
    /// @custom:selector    0xd4f5f83b
    /// @custom:signature   setFeeRecipient(uint8 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setFeeRecipient(uint8 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (bytes1(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(!bytes1(arg0)), CustomError_17858bbe());
        require(address(this) == (address(arg1)), CustomError_17858bbe());
        bool var_a = bytes1(arg0);
        emit FeeRecipientUpdated(bytes1(arg0), address(storage_map_f[var_a]), address(arg1));
        var_a = bytes1(arg0);
        storage_map_f[var_a] = (address(arg1)) | (uint96(storage_map_f[var_a]));
        return ;
    }
    
    /// @custom:selector    0x51c6590a
    /// @custom:signature   addLiquidity(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function addLiquidity(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_3ee5aeb5());
        require(!(msg.sender == (address(store_c))), CustomError_3ee5aeb5());
        require(!(msg.sender == (address(unresolved_ca17f7aa))), CustomError_3ee5aeb5());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_f[var_a])), CustomError_3ee5aeb5());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(store_c), CustomError_d93c0665());
        require(!arg0);
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(initialized).Unresolved_70a08231(var_d); // staticcall
        address var_f = address(msg.sender);
        require(((var_i + 0xa0) < var_i) | ((var_i + 0xa0) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(initialized).Unresolved_23b872dd(var_f); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(initialized).code.length), CustomError_5274afe7());
        address var_l = address(this);
        (bool success, bytes memory ret0) = address(initialized).Unresolved_70a08231(var_l); // staticcall
        require(0 > (0 + arg0), CustomError_c6a0217f());
        require((0 + arg0) - 0, CustomError_c6a0217f());
        var_a = 0xc6a0217f00000000000000000000000000000000000000000000000000000000;
        if (0x20 > ret0.length) {
        }
        require(!(0x01 == var_a), CustomError_5274afe7());
        if (0x20 > ret0.length) {
        }
        require(!(msg.sender == (address(unresolved_ca17f7aa))), CustomError_740fbe61());
    }
    
    /// @custom:selector    0x2d88af4a
    /// @custom:signature   setPauser(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setPauser(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        pauser = (address(arg0)) | (uint96(pauser));
        emit PauserUpdated(address(pauser), address(arg0));
    }
    
    /// @custom:selector    0x363a5039
    /// @custom:signature   Unresolved_363a5039(uint256 arg0, uint32 arg1, uint256 arg2, uint32 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    function Unresolved_363a5039(uint256 arg0, uint32 arg1, uint256 arg2, uint32 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg1 - (uint32(arg1)));
        require(arg3 - (uint32(arg3)));
        require(!(msg.sender == (address(store_c))), CustomError_740fbe61());
        require(!(msg.sender == (address(unresolved_ca17f7aa))), CustomError_740fbe61());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(store_c), CustomError_d93c0665());
        require(!arg0);
        require(!address(cctpTokenMessenger));
        uint32 var_a = uint32(arg1);
        require(!storage_map_f[var_a]);
        require(!(uint32(arg3)) == 0x03e8);
        require(!(uint32(arg3)) == 0x03e8);
        require(!arg2 < arg0);
        address var_e = address(this);
        (bool success, bytes memory ret0) = address(initialized).Unresolved_70a08231(var_e); // staticcall
        require(0 == (0 > watermark), CustomError_cf479181());
        require((0 - watermark) > 0, CustomError_cf479181());
        require(arg0 > (0 - watermark), CustomError_cf479181());
        require(0 == (arg0 < unresolved_301e4ac1));
        require((unresolved_301e4ac1 - arg0) > unresolved_301e4ac1);
        require(0x20 > ret0.length);
        require(((var_g + 0x20) < var_g) | ((var_g + 0x20) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        if (0 == (var_g.length > watermark)) {
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   pendingOwner() public view returns (address)
    function pendingOwner() public view returns (address) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        return address(store_c);
    }
    
    /// @custom:selector    0x54e8318f
    /// @custom:signature   Unresolved_54e8318f(uint32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_54e8318f(uint32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        return storage_map_f[var_a];
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   owner() public view returns (address)
    function owner() public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return address(store_c);
    }
    
    /// @custom:selector    0x99703703
    /// @custom:signature   Unresolved_99703703(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_99703703(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(arg0 - (arg1), CustomError_b21051df());
        require(0 < (arg0));
        require(!0 < (arg1));
        require(0 + (arg1 + 0x20));
        require(!0 < (arg1));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (uint32(0 + (arg0 + 0x20))));
    }
    
    /// @custom:selector    0x539fc9dd
    /// @custom:signature   Unresolved_539fc9dd(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_539fc9dd(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0x31e1508d
    /// @custom:signature   Unresolved_31e1508d(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_31e1508d(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(arg0, CustomError_055e4903());
        require(watermark == arg0, CustomError_055e4903());
        watermark = arg0;
        emit Event_397ec483(watermark, arg0);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   paused() public view returns (bool)
    function paused() public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        return !(!bytes1(store_c));
    }
    
    /// @custom:selector    0x4dd1ed90
    /// @custom:signature   setSwapTarget(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setSwapTarget(address arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_f[var_a] = (address(arg1)) | (uint96(storage_map_f[var_a]));
        emit SwapTargetUpdated(address(arg0), address(arg1));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public view
    function renounceOwnership() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
    }
    
    /// @custom:selector    0xbe3ffa47
    /// @custom:signature   Unresolved_be3ffa47(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, address arg5, address arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_be3ffa47(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, address arg5, address arg6, uint256 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160);
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(store_c), CustomError_d93c0665());
        require(msg.data[arg0 + 0x44]);
        require(!msg.data[arg0 + 0xc4]);
        require(arg0 - (address(arg0)));
        require(arg0 - (address(arg0)));
        uint256 var_a = address(arg0);
        require(!(address(arg0)), CustomError_88b39043());
        require(bytes1(storage_map_f[var_a]), CustomError_88b39043());
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require((arg0 + 0xe0) - (address(arg0 + 0xe0)));
        require((arg0 + 0x0120) - (address(arg0 + 0x0120)));
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) > 0xffffffffffffffff));
        require((arg0 + 0xa0) - (bytes1(arg0 + 0xa0)));
    }
    
    /// @custom:selector    0x3a75f9d5
    /// @custom:signature   feeRecipients(uint8 arg0) public view returns (address)
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function feeRecipients(uint8 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        bool var_a = bytes1(arg0);
        return address(storage_map_f[var_a]);
    }
    
    /// @custom:selector    0xe6c6e0e6
    /// @custom:signature   Unresolved_e6c6e0e6(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_e6c6e0e6(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!((arg1 + 0x23) < msg.data.length), CustomError_e07c8dba());
        require(arg1 > 0xffffffffffffffff, CustomError_e07c8dba());
        require(((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f))) > 0xffffffffffffffff), CustomError_e07c8dba());
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg1))) + 0x1f));
        uint256 var_d = (arg1);
        require((arg1 + 0x24) + var_d > msg.data.length, CustomError_e07c8dba());
        require(!(0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757 == address(this)), CustomError_e07c8dba());
        require(0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757 == address(this), CustomError_e07c8dba());
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        (bool success, bytes memory ret0) = address(arg0).proxiableUUID(); // staticcall
        var_a = var_a;
        require(0 - var_a, CustomError_4c9c8ce3());
        require(!address(arg0).code.length, CustomError_4c9c8ce3());
        store_c = (address(arg0)) | (uint96(store_c));
        emit Upgraded(address(arg0));
        require(!var_c.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_(var_g); // delegatecall
        require(!ret0.length);
        require(!var_h);
        require(!var_h, CustomError_9996b315());
        require(!var_h, CustomError_9996b315());
        require(!address(arg0).code.length, CustomError_9996b315());
        require(ret0.length > 0xffffffffffffffff, CustomError_d6bda275());
        require(((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff), CustomError_d6bda275());
        var_c = var_c + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f));
        require(!var_c.length, CustomError_d6bda275());
        require(!var_c.length, CustomError_9996b315());
        require(!address(arg0).code.length, CustomError_9996b315());
        require(msg.value, CustomError_b398979f());
        require(0x20 > ret0.length);
        require(((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        require(!(address(store_c) == 0x920d3d8a9407d0c4cebc68daaaf33ea4f8059757), CustomError_e07c8dba());
    }
    
    /// @custom:selector    0x84643eff
    /// @custom:signature   setOperator(address[] arg0, bool[] arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setOperator(address[] arg0, bool[] arg1) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(arg0 - (arg1), CustomError_b21051df());
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!address(0 + (arg0 + 0x20)));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (0 + (arg1 + 0x20)));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
    }
    
    /// @custom:selector    0x1b7834cf
    /// @custom:signature   Unresolved_1b7834cf(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1b7834cf(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(arg0, CustomError_b21051df());
        require(arg1, CustomError_b21051df());
        require(!(arg0 == (arg1)), CustomError_b21051df());
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!address(0 + (arg0 + 0x20)));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (0 + (arg1 + 0x20)));
        uint256 var_a = address(0 + (arg0 + 0x20));
        storage_map_f[var_a] = (bytes1(0 + (arg1 + 0x20))) | (uint248(storage_map_f[var_a]));
        require(!0 < (arg1));
        require((0 + (arg1 + 0x20)) - (0 + (arg1 + 0x20)));
        require(!(arg1), CustomError_b21051df());
    }
    
    /// @custom:selector    0x99503ad7
    /// @custom:signature   Unresolved_99503ad7(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_99503ad7(uint256 arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_a + 0x60) > 0xffffffffffffffff) | ((var_a + 0x60) < var_a));
        uint256 var_a = var_a + 0x60;
        require(arg0 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x0f7105e5
    /// @custom:signature   Unresolved_0f7105e5(uint256 arg0, address arg1, bool arg2, address arg3, address arg4, uint256 arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_0f7105e5(uint256 arg0, address arg1, bool arg2, address arg3, address arg4, uint256 arg5) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0160);
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require((arg0 + 0xe0) - (address(arg0 + 0xe0)));
        require((arg0 + 0x0120) - (address(arg0 + 0x0120)));
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0140) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0140)))) + 0x1f))) > 0xffffffffffffffff));
        require((arg0 + 0xa0) - (bytes1(arg0 + 0xa0)));
    }
    
    /// @custom:selector    0xe2820a42
    /// @custom:signature   Unresolved_e2820a42(uint256 arg0, address arg1, bool arg2, address arg3, uint256 arg4, uint32 arg5, uint32 arg6) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint32", "bytes4", "int32"]
    function Unresolved_e2820a42(uint256 arg0, address arg1, bool arg2, address arg3, uint256 arg4, uint32 arg5, uint32 arg6) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x01a0);
        require(arg1 - (address(arg1)));
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require((arg0 + 0x0100) - (address(arg0 + 0x0100)));
        require(arg0 + (arg0 + 0x0120) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0120) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0120)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0120)))) + 0x1f))) > 0xffffffffffffffff));
        require((arg0 + 0xa0) - (bytes1(arg0 + 0xa0)));
        require((arg0 + 0x0140) - (uint32(arg0 + 0x0140)));
        require((arg0 + 0x0160) - (uint32(arg0 + 0x0160)));
    }
    
    /// @custom:selector    0xe530366c
    /// @custom:signature   swapTargetAllowed(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function swapTargetAllowed(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_f[var_a]);
    }
    
    /// @custom:selector    0x6cfd1553
    /// @custom:signature   setRebalancer(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRebalancer(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        unresolved_ca17f7aa = (address(arg0)) | (uint96(unresolved_ca17f7aa));
        emit Event_e1e7b41a(address(unresolved_ca17f7aa), address(arg0));
    }
    
    /// @custom:selector    0x2a3dbf5d
    /// @custom:signature   Unresolved_2a3dbf5d(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2a3dbf5d(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!store_c, "EIP712: Uninitialized");
        require(store_c, "EIP712: Uninitialized");
        if (!store_c) {
            if (((store_c >> 0x01) < 0x20) == (store_c)) {
                if (!store_c) {
                    if (0x01 == (store_c)) {
                        if (0 < (store_c >> 0x01)) {
                            if (((var_g + (uint248((((var_g + 0) + 0x20) - var_g) + 0x1f))) < var_g) | ((var_g + (uint248((((var_g + 0) + 0x20) - var_g) + 0x1f))) > 0xffffffffffffffff)) {
                                uint248 var_g = var_g + (uint248((((var_g + 0) + 0x20) - var_g) + 0x1f));
                                if (!store_c) {
                                    if (((store_c >> 0x01) < 0x20) == (store_c)) {
                                        if (!store_c) {
                                            if (0x01 == (store_c)) {
                                                if (0 < (store_c >> 0x01)) {
                                                    if (((var_g + (uint248((((var_g + 0) + 0x20) - var_g) + 0x1f))) < var_g) | ((var_g + (uint248((((var_g + 0) + 0x20) - var_g) + 0x1f))) > 0xffffffffffffffff)) {
                                                        var_g = var_g + (uint248((((var_g + 0) + 0x20) - var_g) + 0x1f));
                                                        if (((var_g + 0x20) < var_g) | ((var_g + 0x20) > 0xffffffffffffffff)) {
                                                            var_g = var_g + 0x20;
                                                            return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_g.length) + (var_g + 0xe0) + 0x20) - var_g, block.chainid, address(this), 0, (uint248(0x1f + var_g.length) + (uint248(0x1f + var_g.length) + (var_g + 0xe0) + 0x20) + 0x20) - var_g, var_g.length, var_g.length, var_g.length);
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
        }
    }
    
    /// @custom:selector    0xe5711e8b
    /// @custom:signature   rescueToken(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function rescueToken(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(!(address(arg0) == (address(initialized))), CustomError_ec016484());
        require(address(arg0) == address(this), CustomError_ec016484());
        require(!address(arg0).code.length, CustomError_ec016484());
        require(address(arg1));
        require(address(arg1) == address(this));
        require(!arg2);
        address var_d = address(arg1);
        require(((var_g + (uint248(((0x40 + (var_g + 0x24)) - var_g) + 0x1f))) < var_g) | ((var_g + (uint248(((0x40 + (var_g + 0x24)) - var_g) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_d); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        emit TokenRescued(address(arg0), address(arg1), arg2);
        var_a = var_a;
        store_c = 0x01;
        return ;
        require(!(0x01 == var_a), CustomError_5274afe7());
        emit TokenRescued(address(arg0), address(arg1), arg2);
        store_c = 0x01;
        return ;
    }
    
    /// @custom:selector    0x8d8d0da7
    /// @custom:signature   Unresolved_8d8d0da7(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8d8d0da7(uint256 arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(arg0, CustomError_5f1955ee());
        require(arg0 > 0x40, CustomError_5f1955ee());
        require(!(bytes1(store_k)), CustomError_5f1955ee());
        require(((store_k >> 0x01) < 0x20) == (bytes1(store_k)), CustomError_5f1955ee());
        require(!(bytes1(store_k)), CustomError_5f1955ee());
        require(0x01 == (bytes1(store_k)), CustomError_5f1955ee());
        require(0 < (store_k >> 0x01), CustomError_5f1955ee());
        emit Event_c0cfbc98(0x40, (((var_f + 0x40) + 0) + 0x20) - var_f, store_k >> 0x01, (arg0));
        require(arg0 > 0xffffffffffffffff, CustomError_5f1955ee());
        require(!(arg0), CustomError_5f1955ee());
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public payable
    function pause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(!(msg.sender == (address(store_c))), CustomError_ae3b56d5());
        require(!(msg.sender == (address(pauser))), CustomError_ae3b56d5());
        require(bytes1(store_c), CustomError_d93c0665());
        store_c = (uint248(store_c)) | 0x01;
        emit Paused(msg.sender);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        store_c = (address(arg0)) | (uint96(store_c));
        emit OwnershipTransferStarted(address(store_c), address(arg0));
        return ;
    }
    
    /// @custom:selector    0xf7e34e67
    /// @custom:signature   Unresolved_f7e34e67(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_f7e34e67(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(!0 < (arg0 + (arg0 + 0x80)));
        require((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0) + ((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0)) + ((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0) + ((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0))) > 0xffffffffffffffff);
        require((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0) + ((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0)) + ((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0) + ((0x20 + (arg0 + (arg0 + 0x80))) + ((0x20 + (arg0 + (arg0 + 0x80))) + 0))) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x070c904d
    /// @custom:signature   Unresolved_070c904d() public view returns (bytes memory)
    function Unresolved_070c904d() public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (!store_k) {
            if (((store_k >> 0x01) < 0x20) == (store_k)) {
                if (!store_k) {
                    if (0x01 == (store_k)) {
                        if (0 < (store_k >> 0x01)) {
                            if (((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                uint248 var_d = var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f));
                                return abi.encodePacked(0x20, var_d.length);
                                if (((var_d + (uint248((0 - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                    var_d = var_d + (uint248((0 - var_d) + 0x1f));
                                    var_d = 0;
                                    return abi.encodePacked(0x20, var_d.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x850f417b
    /// @custom:signature   setRelayDepository(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRelayDepository(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(!address(arg0)), CustomError_ec016484());
        require(!address(arg0).code.length, CustomError_ec016484());
        relayDepository = (address(arg0)) | (uint96(relayDepository));
        emit RelayDepositoryUpdated(address(relayDepository), address(arg0));
    }
    
    /// @custom:selector    0x9a307391
    /// @custom:signature   operator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function operator(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_f[var_a]));
    }
    
    /// @custom:selector    0xce4bcd90
    /// @custom:signature   Unresolved_ce4bcd90(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_ce4bcd90(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 > 0xffffffffffffffff);
        require(((msg.data.length - arg1) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xe0);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(!(msg.sender == (address(store_c))), CustomError_740fbe61());
        require(!(msg.sender == (address(unresolved_ca17f7aa))), CustomError_740fbe61());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(store_c), CustomError_d93c0665());
        require(!arg0);
        require(!address(unresolved_472a551d));
        require(arg1 + (arg1) > 0xffffffffffffffff);
        require(arg1 + (arg1) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (0x1f + (arg1 + (arg1)))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg1 + (arg1)))) + 0x1f))) > 0xffffffffffffffff));
        var_e = msg.data[36:36];
        require(keccak256(var_e) == 0x0984d5efd47d99151ae1be065a709e56c602102f24c1abc4008eb3f815a8d217);
        require(msg.data[arg1 + 0x44] - (address(msg.data[arg1 + 0x44])));
        uint256 var_a = address(msg.data[arg1 + 0x44]);
        require(bytes1(storage_map_f[var_a]));
        require(arg1 + (msg.data[arg1 + 0x84]) > 0xffffffffffffffff);
        require(arg1 + (msg.data[arg1 + 0x84]) == 0x01);
        require(arg1 + (msg.data[arg1 + 0x84]) == 0x01);
        require(arg1 + (msg.data[arg1 + 0x84]) == 0x01);
        require(!(arg1 + (msg.data[arg1 + 0x84])) == 0x01);
        require((arg1 + (msg.data[arg1 + 0xa4]) + 0x40) - (uint32(arg1 + (msg.data[arg1 + 0xa4]) + 0x40)));
        if (!(uint32(arg1 + (msg.data[arg1 + 0xa4]) + 0x40)) > block.timestamp) {
            require(!(uint32(arg1 + (msg.data[arg1 + 0xa4]) + 0x40) > block.timestamp), CustomError_8e9cb300());
            require(!(bytes1(store_k)), CustomError_8e9cb300());
            require(((store_k >> 0x01) < 0x20) == (bytes1(store_k)), CustomError_8e9cb300());
            require(!(bytes1(store_k)), CustomError_8e9cb300());
            require(0x01 == (bytes1(store_k)), CustomError_8e9cb300());
        }
    }
    
    /// @custom:selector    0x320e1699
    /// @custom:signature   setCctpTokenMessenger(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCctpTokenMessenger(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(!address(arg0)), CustomError_ec016484());
        require(!address(arg0).code.length, CustomError_ec016484());
        cctpTokenMessenger = (address(arg0)) | (uint96(cctpTokenMessenger));
        emit Event_381cb092(address(cctpTokenMessenger), address(arg0));
    }
    
    /// @custom:selector    0xc4d66de8
    /// @custom:signature   initialize(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        if (!uint64(store_c)) {
            require(!(uint64(store_c)), CustomError_d7e6bcf8());
            require(0x01 == (uint64(store_c)), CustomError_d7e6bcf8());
            require(!(!uint64(store_c)), CustomError_d7e6bcf8());
            store_c = 0x01 | (uint192(store_c));
            require(address(this).code.length, CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            store_c = uint96(store_c);
            store_c = (address(arg0)) | (uint96(store_c));
            emit OwnershipTransferred(address(store_c), address(arg0));
            require(!(address(arg0)), CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            store_c = 0x01;
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            uint256 var_c = var_c + 0x40;
            require(((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff), CustomError_d7e6bcf8());
            var_c = var_c + 0x40;
            require(((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff), CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            require(!(bytes1(store_c >> 0x40)), CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
            require(!(bytes1(store_c)), CustomError_d7e6bcf8());
            require(((store_c >> 0x01) < 0x20) == (bytes1(store_c)), CustomError_d7e6bcf8());
            var_a = var_a;
            require((store_c >> 0x01) > 0x1f, CustomError_d7e6bcf8());
            require(var_c.length < 0x20, CustomError_d7e6bcf8());
            require((var_a + ((var_c.length + 0x1f) >> 0x05)) < (((0x1f + (store_c >> 0x01)) >> 0x05) + var_a), CustomError_d7e6bcf8());
            require(0x01 == (var_c.length > 0x1f), CustomError_d7e6bcf8());
            require(0 < (uint248(var_c.length)), CustomError_d7e6bcf8());
            store_c = (var_c.length << 0x01) + 0x01;
            require(uint248(var_c.length) < var_c.length, CustomError_d7e6bcf8());
            require(var_c.length > 0xffffffffffffffff, CustomError_d7e6bcf8());
        }
        require(!(!uint64(store_c)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0x5e889bb3
    /// @custom:signature   Unresolved_5e889bb3(address arg0, uint256 arg1, address arg2, address arg3, uint256 arg4) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_5e889bb3(address arg0, uint256 arg1, address arg2, address arg3, uint256 arg4) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(bytes1(initialized >> 0xa0), CustomError_0dc149f0());
        require(!(address(arg0) == address(this)), CustomError_ec016484());
        require(!address(arg0).code.length, CustomError_ec016484());
        require(!arg1, CustomError_ec016484());
        require(!(!address(arg3)), CustomError_ec016484());
        require(!address(arg3).code.length, CustomError_ec016484());
        require(!(!address(arg2)), CustomError_ec016484());
        require(!address(arg2).code.length, CustomError_ec016484());
        require(arg4, CustomError_5f1955ee());
        require(arg4 > 0x40, CustomError_5f1955ee());
        emit Event_397ec483(watermark, arg1);
        emit Event_381cb092(address(cctpTokenMessenger), address(arg2));
        emit RelayDepositoryUpdated(address(relayDepository), address(arg3));
        require(!(bytes1(store_k)), CustomError_5f1955ee());
        require(((store_k >> 0x01) < 0x20) == (bytes1(store_k)), CustomError_5f1955ee());
        require(!(bytes1(store_k)), CustomError_5f1955ee());
        require(0x01 == (bytes1(store_k)), CustomError_5f1955ee());
        require(0 < (store_k >> 0x01), CustomError_5f1955ee());
        emit Event_c0cfbc98(0x40, (((var_f + 0x40) + 0) + 0x20) - var_f, store_k >> 0x01, (arg4));
        initialized = (uint96(initialized)) | (address(arg0));
        watermark = arg1;
        relayDepository = (uint96(relayDepository)) | (address(arg3));
        cctpTokenMessenger = (uint96(cctpTokenMessenger)) | (address(arg2));
        require(arg4 > 0xffffffffffffffff, CustomError_5f1955ee());
        require(!(arg4), CustomError_5f1955ee());
        require(!(address(arg3)), CustomError_ec016484());
        require(address(arg0) == address(this), CustomError_ec016484());
    }
    
    /// @custom:selector    0xd12189e8
    /// @custom:signature   Unresolved_d12189e8(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint32 arg8, uint32 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint32", "bytes4", "int32"]
    /// @param              arg11 ["uint32", "bytes4", "int32"]
    function Unresolved_d12189e8(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, uint32 arg8, uint32 arg9) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x01a0);
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(store_c), CustomError_d93c0665());
        require(msg.data[arg0 + 0x44]);
        require(!msg.data[arg0 + 0xc4]);
        require(arg0 - (address(arg0)));
        require(arg0 - (address(arg0)));
        uint256 var_a = address(arg0);
        require(!(address(arg0)), CustomError_88b39043());
        require(bytes1(storage_map_f[var_a]), CustomError_88b39043());
        require(msg.data[arg0 + 0x24] - (address(msg.data[arg0 + 0x24])));
        require(!(address(msg.data[arg0 + 0x24]) == (address(initialized))), CustomError_ec016484());
        require(address(msg.data[arg0 + 0x24]) == address(this), CustomError_ec016484());
        require(!(address(msg.data[arg0 + 0x24]).code.length), CustomError_ec016484());
        require(msg.data[arg0 + 0x0104] - (address(msg.data[arg0 + 0x0104])));
        var_a = address(msg.data[arg0 + 0x0104]);
        require(!(address(storage_map_f[var_a])), CustomError_ec016484());
        require(!(address(msg.data[arg0 + 0x0104]).code.length), CustomError_ec016484());
        require(!(msg.data[arg0 + 0xe4]) < block.timestamp);
        require((msg.data[arg0 + 0xe4] - block.timestamp) > (msg.data[arg0 + 0xe4]));
        require((msg.data[arg0 + 0xe4] - block.timestamp) > 0x0e10);
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require((arg0 + 0x0100) - (address(arg0 + 0x0100)));
        require(arg0 + (arg0 + 0x0120) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0120) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0120)))) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (0x1f + (arg0 + (arg0 + 0x0120)))) + 0x1f))) > 0xffffffffffffffff));
        require((arg0 + 0xa0) - (bytes1(arg0 + 0xa0)));
        require((arg0 + 0x0140) - (uint32(arg0 + 0x0140)));
        require((arg0 + 0x0160) - (uint32(arg0 + 0x0160)));
    }
    
    /// @custom:selector    0xe6f124c2
    /// @custom:signature   spendable() public payable returns (uint256)
    function spendable() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(initialized).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public payable
    function unpause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(store_c)), CustomError_118cdaa7());
        require(!(bytes1(store_c)), CustomError_8dfc202b());
        store_c = uint248(store_c);
        emit Unpaused(msg.sender);
    }
    
    /// @custom:selector    0xa67ca156
    /// @custom:signature   Unresolved_a67ca156(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a67ca156(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_f[var_a]));
    }
}