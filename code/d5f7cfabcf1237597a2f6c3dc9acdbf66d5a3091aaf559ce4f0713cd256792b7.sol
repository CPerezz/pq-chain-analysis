// heimdall 0.9.2 (decompile), runtime code of 0x487933c0a80da996d7bcb304666fe8b09a666719, read at block 26,590,000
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
    uint256 public constant CONFIG = 768030220530215167457057869621244607079187909486;
    uint256 public constant LENS = 1138898130220779337909300450386459549477980590846;
    uint256 public constant FEE_MODULE = 97150594930241175188759817416155019347641428619;
    uint256 public constant unresolved_0742d8c4 = 739265184290634649193598552881507569225642474866;
    uint256 public constant unresolved_f5eac918 = 1313127270827447036238726659239535689360703668770;
    uint256 public constant unresolved_1b5d8576 = 427752791816709547046135672444845376371569884597;
    uint256 public constant ENGINE = 121339061741717696816323920266359853247696939088;
    uint256 public constant SANCTIONS_ORACLE = 369779208827775430478256951885915397659668695291;
    uint256 public constant MIGRATOR = 1210930753472217986454886553977740898131110444895;
    bool public constant inOperation = 0xBool(false);
    uint256 public constant VALUATION = 691017796454835932847782287637789243160615451301;
    uint256 public constant unresolved_5d48f81f = 207039900887709123462729331408163570981524396800;
    uint256 public constant TELLER = 437946466258081871542445491353102412318152047921;
    uint256 public constant QUEUE = 220532041181279052346758324376900463880979655983;
    uint256 public constant HOLDINGS = 300705131265245616504600432402568588640099833405;
    uint256 public constant unresolved_b1b600b3 = 37706613805734384533324496368849730423563136483353865526373995439581064547942;
    uint256 public constant unresolved_34c27d71 = 665280412674850320201506870619471316332269548572;
    uint256 public constant unresolved_fb1a8756 = 14368337412186212288688922311657098483575923159;
    uint256 public constant LANE = 1313491353298652217431954436189293011873627802411;
    uint256 public constant decimals = 18;
    uint256 public constant asset = 917551056842671309452305380979543736893630245704;
    uint256 public constant FACTORY = 575848402920617055224190644462678795880337224356;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_c;
    uint256 public accountedIdle;
    bytes32 store_p;
    bytes32 store_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_n;
    bytes32 store_a;
    uint256 public reservedUsdc;
    uint256 public totalSupply;
    bytes32 store_h;
    address store_i;
    bool public active;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_d;
    bytes32 store_q;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event NonceInvalidated(address, uint256);
    event Transfer(address, address, uint256);
    event Event_00000000();
    event Approval(address, address, uint256);
    event LossRecognized(address, uint256);
    error ERC20InvalidSender(address);
    event Event_1c6148d5();
    
    /// @custom:selector    0x18178358
    /// @custom:signature   poke() public payable returns (uint256)
    function poke() public payable returns (uint256) {
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x8973b5b4
    /// @custom:signature   Unresolved_8973b5b4(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8973b5b4(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0, CustomError_c1c70e5f());
        var_a = var_a;
        require(!transient[var_a], CustomError_c1c70e5f());
        address var_d = msg.sender << 0x60;
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_c1c70e5f(var_d); // staticcall
        return 0xc1c70e5f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x0c02ec3d
    /// @custom:signature   Unresolved_0c02ec3d(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0c02ec3d(uint256 arg0) public payable returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xc051fbb3
    /// @custom:signature   Unresolved_c051fbb3(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c051fbb3(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xe70dc114
    /// @custom:signature   Unresolved_e70dc114(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e70dc114(uint256 arg0) public payable returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x402d267d
    /// @custom:signature   maxDeposit(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function maxDeposit(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0xe6415758
    /// @custom:signature   Unresolved_e6415758(uint256 arg0) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e6415758(uint256 arg0) public view {
        if (msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850) {
            if (msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850) {
                require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_d86ad9cf());
                require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                var_a = var_a;
                require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                require(transient[var_a], CustomError_d86ad9cf());
                require(block.timestamp < (uint64(store_a / 0x01000000000000000000000000000000000000000000000000)), CustomError_d86ad9cf());
                require(!((uint64(var_g) - block.timestamp) > (uint64(var_g))), CustomError_d86ad9cf());
                require(!(uint64(var_g) - (uint64(var_h)) > 0xffffffffffffffff), CustomError_d86ad9cf());
                require(!(0x01 > 0x03), CustomError_d86ad9cf());
                require(0x02, CustomError_d86ad9cf());
                require(!(0x01 == 0x01), CustomError_d86ad9cf());
                require(0 - ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - ((uint64(var_g) - block.timestamp) * (address(var_j))) - ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < ((uint64(var_g) - block.timestamp) * (address(var_j))))), CustomError_d86ad9cf());
                require(uint64(var_g - (var_h)) > ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - ((uint64(var_g) - block.timestamp) * (address(var_j))) - ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < ((uint64(var_g) - block.timestamp) * (address(var_j))))), CustomError_d86ad9cf());
                require(uint64(var_g - (var_h)), CustomError_d86ad9cf());
                require(!((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h))) > ((0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h)))))), CustomError_d86ad9cf());
                require(!((0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h))))), CustomError_d86ad9cf());
            }
            require(!(!(0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h))))), CustomError_d86ad9cf());
            require(arg0, CustomError_d86ad9cf());
            require(uint64(var_g - (var_h)), CustomError_d86ad9cf());
        }
    }
    
    /// @custom:selector    0xc6e6f592
    /// @custom:signature   convertToShares(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function convertToShares(uint256 arg0) public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0x26807290
    /// @custom:signature   Unresolved_26807290(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_26807290(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xe9969b96
    /// @custom:signature   Unresolved_e9969b96(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e9969b96(uint256 arg0) public payable returns (uint256) {
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x4cb632e09f55687ee3224dd282fa7aff8ed7bd31).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xe61a5b80
    /// @custom:signature   vBurn(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function vBurn(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_664e17df());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        var_a = var_a;
        require(transient[var_a], CustomError_664e17df());
        require(address(arg0), CustomError_664e17df());
        require(!(address(arg0)), CustomError_664e17df());
        address var_a = address(arg0);
        require(!(block.number == (uint64(storage_map_c[var_a]))), CustomError_664e17df());
        require(!(uint192(var_f)), CustomError_664e17df());
        require(!(arg1 > (uint192(var_f) + arg1)), CustomError_664e17df());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((uint192(var_f) + arg1) > storage_map_c[var_a]), CustomError_664e17df());
        require(!0, CustomError_e450d38c());
        require(!(!(address(arg0)) == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72), CustomError_e450d38c());
        require(!(!(address(arg0)) == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72), CustomError_e450d38c());
        require(address(arg0), CustomError_e450d38c());
        var_a = address(arg0);
        require(!(storage_map_c[var_a] < arg1), CustomError_e450d38c());
        uint256 var_k = arg1;
        var_a = address(arg0);
        storage_map_c[var_a] = storage_map_c[var_a] - arg1;
        require(0);
        var_a = 0;
        storage_map_c[var_a] = var_k + storage_map_c[var_a];
        emit Transfer(address(arg0), 0, arg1);
        require(!arg1);
        require(!0);
        require(0 == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72);
        var_i = 0;
        require(address(0x8687aa8bbc3360e7ebbbc3562914ab4a343e8b6e).code.length);
        (bool success, bytes memory ret0) = address(0x8687aa8bbc3360e7ebbbc3562914ab4a343e8b6e).Unresolved_fcdd3dac(var_i); // call
        if (!0) {
            if (!totalSupply > (arg1 + totalSupply)) {
                if (!0) {
                    require(!(totalSupply > (arg1 + totalSupply)), CustomError_96c6fd1e());
                }
            }
        }
    }
    
    /// @custom:selector    0x6e553f65
    /// @custom:signature   deposit(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function deposit(uint256 arg0, address arg1) public payable returns (uint256) {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xe336ac44
    /// @custom:signature   lockedShares(address arg0) public view returns (uint192)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function lockedShares(address arg0) public view returns (uint192) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        require(block.number == (uint64(storage_map_c[var_a])));
        return uint192(var_g);
        return 0;
    }
    
    /// @custom:selector    0x662b8603
    /// @custom:signature   Unresolved_662b8603(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_662b8603(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x59b774f4
    /// @custom:signature   Unresolved_59b774f4() public payable returns (uint256)
    function Unresolved_59b774f4() public payable returns (uint256) {
        require(!0, CustomError_c1c70e5f());
        var_a = var_a;
        require(!transient[var_a], CustomError_c1c70e5f());
        address var_d = msg.sender << 0x60;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).Unresolved_c1c70e5f(var_d); // staticcall
        return 0xc1c70e5f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x0e88478e
    /// @custom:signature   Unresolved_0e88478e(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0e88478e(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x60f75e1a
    /// @custom:signature   Unresolved_60f75e1a(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_60f75e1a(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0x01e1d114
    /// @custom:signature   totalAssets() public payable returns (uint256)
    function totalAssets() public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0xd6c611cc
    /// @custom:signature   Unresolved_d6c611cc(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint16 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint16", "bytes2", "int16"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_d6c611cc(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint16 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        require(!arg7 > 0xffffffffffffffff);
        require(!(arg7) > 0xffffffffffffffff);
        require(arg8 == arg8);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        var_a = var_a;
        require(transient[var_a]);
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(arg2).Unresolved_70a08231(var_c); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        address var_f = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_f); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(!0x20 < 0x20);
        require(arg2 == (address(arg2)));
        var_a = 0x095ea7b300000000000000000000000000000000000000000000000000000000;
        var_g = 0x34ac159da9f71840a6513642f270dc85ad81163d;
        uint256 var_h = arg5;
        (bool success, bytes memory ret0) = address(arg2).Unresolved_095ea7b3(var_g, var_h); // call
        require(success & ((ret0.length > 0x1f) & (var_a == 0x01)), CustomError_21cfe1e8());
        var_j = arg0;
        require(arg2 == (address(arg2)));
        require(arg3 < 0x05);
        require(arg4 == (uint16(arg4)));
        (bool success, bytes memory ret0) = address(0x34ac159da9f71840a6513642f270dc85ad81163d).Unresolved_91b0c1e8(var_j); // call
        require(success & ((!ret0.length) & (address(arg2).code.length > 0)), CustomError_21cfe1e8());
    }
    
    /// @custom:selector    0xa318c1a4
    /// @custom:signature   Unresolved_a318c1a4(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a318c1a4(uint256 arg0, address arg1) public pure {
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0x74244d0d
    /// @custom:signature   Unresolved_74244d0d() public view
    function Unresolved_74244d0d() public view {
        require(!(0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72 == msg.sender), CustomError_d86ad9cf());
        var_a = var_a;
        require(!transient[var_a], CustomError_d86ad9cf());
        var_a = var_a;
        transient[var_a] = 0x01;
        require(!(!0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72 == msg.sender), CustomError_d86ad9cf());
        var_a = var_a;
        transient[var_a] = 0x01;
    }
    
    /// @custom:selector    0x835076c1
    /// @custom:signature   Unresolved_835076c1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_835076c1(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xa333f4fb
    /// @custom:signature   Unresolved_a333f4fb(uint256 arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_a333f4fb(uint256 arg0, uint256 arg1) public payable returns (uint256) {
        require(!arg8 > 0xffffffffffffffff);
        require(!(arg8) > 0xffffffffffffffff);
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x4cb632e09f55687ee3224dd282fa7aff8ed7bd31).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x93de4895
    /// @custom:signature   Unresolved_93de4895(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_93de4895(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x4cb632e09f55687ee3224dd282fa7aff8ed7bd31).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xba087652
    /// @custom:signature   Unresolved_ba087652(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ba087652(uint256 arg0, address arg1) public pure {
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0xebccf24e
    /// @custom:signature   Unresolved_ebccf24e(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_ebccf24e(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        var_a = var_a;
        require(transient[var_a]);
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_c); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!(((var_d + ret0.length) - var_d) < 0x20), CustomError_5274afe7());
        var_a = 0x23b872dd00000000000000000000000000000000000000000000000000000000;
        address var_e = address(arg0);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).gasprice_bit_ether(var_e); // call
        require(success & (var_a == 0x01), CustomError_5274afe7());
        address var_j = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_j); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(!(var_d.length - var_d.length) > var_d.length);
        require(!accountedIdle > ((var_d.length - var_d.length) + accountedIdle));
        accountedIdle = (var_d.length - var_d.length) + accountedIdle;
        emit Event_1c6148d5(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48, var_d.length - var_d.length, 0x01, arg2);
        return var_d.length - var_d.length;
        require(!bytes1(!success));
        require(success & ((!ret0.length) & (address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).code.length > 0)), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xb460af94
    /// @custom:signature   Unresolved_b460af94(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b460af94(uint256 arg0, address arg1) public pure {
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0x161a76bf
    /// @custom:signature   Unresolved_161a76bf(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_161a76bf(uint256 arg0, address arg1) public pure {
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0xc63d75b6
    /// @custom:signature   maxMint(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function maxMint(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0x0ee4bde0
    /// @custom:signature   Unresolved_0ee4bde0(uint256 arg0, uint256 arg1, address arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_0ee4bde0(uint256 arg0, uint256 arg1, address arg2) public payable returns (uint256) {
        require(arg2 == (address(arg2)));
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        var_a = var_a;
        require(transient[var_a]);
        uint256 var_c = arg0;
        (bool success, bytes memory ret0) = address(0x11046222cc7ea05b5c42e74d8acd13a0739aea8b).Unresolved_414f826d(var_c); // call
        require(!0);
        require(!arg1 > (0 + arg1));
        require(!0x01 > (arg0 + 0x01));
        require((0x0c9f2c9cd04674edea40000000 == ((0x0c9f2c9cd04674edea40000000 * (arg0 + 0x01)) / (arg0 + 0x01))) | (!arg0 + 0x01));
        require(0 + arg1);
        return 0;
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x40);
        require(!0x01);
        require(!var_g);
    }
    
    /// @custom:selector    0x28b590c6
    /// @custom:signature   Unresolved_28b590c6(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_28b590c6(uint256 arg0) public payable returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x4cb632e09f55687ee3224dd282fa7aff8ed7bd31).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x96713686
    /// @custom:signature   Unresolved_96713686(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_96713686(uint256 arg0) public payable returns (uint256) {
        require(!arg0 > 0xffffffffffffffff);
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x1b8d0010
    /// @custom:signature   Unresolved_1b8d0010(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1b8d0010(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x8adba4fb
    /// @custom:signature   Unresolved_8adba4fb() public payable
    function Unresolved_8adba4fb() public payable {
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_0dc149f0());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_0dc149f0());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_0dc149f0());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_0dc149f0());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_0dc149f0());
        var_a = var_a;
        require(transient[var_a], CustomError_0dc149f0());
        require(!(bytes1(active)), CustomError_0dc149f0());
        active = 0x01 | (uint248(active));
    }
    
    /// @custom:selector    0xf3205dfa
    /// @custom:signature   depositStatus(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function depositStatus(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0, CustomError_c1c70e5f());
        var_a = var_a;
        require(!transient[var_a], CustomError_c1c70e5f());
        address var_d = msg.sender << 0x60;
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_c1c70e5f(var_d); // staticcall
        return 0xc1c70e5f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x5dc197bf
    /// @custom:signature   Unresolved_5dc197bf(uint256 arg0, address arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5dc197bf(uint256 arg0, address arg1) public payable returns (bytes memory) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(arg0 == ((arg0 * 0x03) / 0x03) | !0x03);
        require(!0x09 > ((arg0 * 0x03) + 0x09));
        require(!((arg0 * 0x03) + 0x09) > 0xffffffffffffffff);
        require(!(arg0 * 0x03) + 0x09);
        var_d = var_d + 0x60;
        require(block.timestamp < (uint64(store_a / 0x01000000000000000000000000000000000000000000000000)));
        require(!(uint64(var_j) - block.timestamp) > (uint64(var_j)));
        require(!(uint64(var_j) - (uint64(var_k))) > 0xffffffffffffffff);
        require(!0x01 > 0x03);
        require(0x02);
        require(!0x01 == 0x01);
        require(0 - ((address(var_l) * (uint64(var_j) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - ((uint64(var_j) - block.timestamp) * (address(var_l))) - ((address(var_l) * (uint64(var_j) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < ((uint64(var_j) - block.timestamp) * (address(var_l))))));
        require(uint64(var_j - (var_k)) > ((address(var_l) * (uint64(var_j) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - ((uint64(var_j) - block.timestamp) * (address(var_l))) - ((address(var_l) * (uint64(var_j) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < ((uint64(var_j) - block.timestamp) * (address(var_l))))));
        require(uint64(var_j - (var_k)));
        require(!((uint64(var_j) - block.timestamp) * (address(var_l)) / (uint64(var_j - (var_k)))) > ((0x01 == 0x01) + ((uint64(var_j) - block.timestamp) * (address(var_l)) / (uint64(var_j - (var_k))))));
        require(0x02 < var_d.length);
        require(0x03 < var_d.length);
        require(0x04 < var_d.length);
        require(0x05 < var_d.length);
        address var_s = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).Unresolved_70a08231(var_s); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(0x06 < var_d.length);
        require(0x07 < var_d.length);
        require(!0 < (arg0));
        require(0 < (arg0));
        require(!(((0 + ((0x04 + arg0) + 0x20)) + 0x20) - (0 + ((0x04 + arg0) + 0x20))) < 0x20);
        require((0 + (arg0 + 0x20)) == (address(0 + (arg0 + 0x20))));
        (bool success, bytes memory ret0) = address(0 + (arg0 + 0x20)).Unresolved_{ gas: 0x0186a0 }(var_v); // staticcall
        require(success & (ret0.length > 0x1f));
        var_a = address(0 + (arg0 + 0x20));
        require((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a])) > storage_map_c[var_a]);
        require(!((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a])) - storage_map_c[var_a]) > ((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a]))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_c[var_a] > (success & (ret0.length > 0x1f) * var_a));
        require(!(storage_map_c[var_a] - (success & (ret0.length > 0x1f) * var_a)) > storage_map_c[var_a]);
        require((0 == 0) | !0x03);
        return abi.encodePacked(0x20, var_d.length);
        require(uint64(var_j - (var_k)));
    }
    
    /// @custom:selector    0x0a28a477
    /// @custom:signature   previewWithdraw(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function previewWithdraw(uint256 arg0) public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0x61db02f3
    /// @custom:signature   Unresolved_61db02f3(address arg0, bool arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_61db02f3(address arg0, bool arg1) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_1f6d5aef());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_1f6d5aef());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_1f6d5aef());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_1f6d5aef());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_1f6d5aef());
        var_a = var_a;
        require(transient[var_a], CustomError_1f6d5aef());
        var_a = arg1 >> 0x08;
        require(!((0x01 << (bytes1(arg1))) & (storage_map_c[var_a])), CustomError_1f6d5aef());
        var_a = arg1 >> 0x08;
        storage_map_c[var_a] = storage_map_c[var_a] | (0x01 << (bytes1(arg1)));
    }
    
    /// @custom:selector    0x8d1a43b1
    /// @custom:signature   Unresolved_8d1a43b1(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8d1a43b1(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x4265cc3f
    /// @custom:signature   Unresolved_4265cc3f(bool arg0, address arg1) public pure
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4265cc3f(bool arg0, address arg1) public pure {
        require(arg0 == (bytes1(arg0)));
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0x1647795e
    /// @custom:signature   Unresolved_1647795e(address arg0, bool arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_1647795e(address arg0, bool arg1) public view returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = arg1 >> 0x08;
        return !(!(0x01 << (bytes1(arg1))) & (storage_map_c[var_a]));
    }
    
    /// @custom:selector    0xb260c42a
    /// @custom:signature   activate(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function activate(uint256 arg0) public payable returns (uint256) {
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x4cb632e09f55687ee3224dd282fa7aff8ed7bd31).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x72b72843
    /// @custom:signature   Unresolved_72b72843(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    function Unresolved_72b72843(uint256 arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(!arg14 > 0xffffffffffffffff);
        require(!(arg14) > 0xffffffffffffffff);
        require(!arg15 > 0xffffffffffffffff);
        require(!(arg15) > 0xffffffffffffffff);
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x3dc12c49
    /// @custom:signature   Unresolved_3dc12c49(address arg0, uint256 arg1, uint256 arg2, bool arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_3dc12c49(address arg0, uint256 arg1, uint256 arg2, bool arg3) public pure {
        require(arg0 == (address(arg0)));
        require(arg2 == arg2);
        require(arg3 == (bytes1(arg3)));
    }
    
    /// @custom:selector    0x8b14dfe0
    /// @custom:signature   Unresolved_8b14dfe0(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8b14dfe0(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x29a88c66
    /// @custom:signature   Unresolved_29a88c66(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_29a88c66(uint256 arg0) public view returns (bool) {
        uint256 var_h = arg0;
        var_a = var_a + 0xc0;
        return abi.encodePacked(address(var_a.length), address(var_aa), var_ab, var_ac, bytes1(var_ad), (var_ae));
    }
    
    /// @custom:selector    0x7cc477f5
    /// @custom:signature   Unresolved_7cc477f5() public payable returns (uint256)
    function Unresolved_7cc477f5() public payable returns (uint256) {
        require(!0, CustomError_c1c70e5f());
        var_a = var_a;
        require(!transient[var_a], CustomError_c1c70e5f());
        address var_d = msg.sender << 0x60;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).Unresolved_c1c70e5f(var_d); // staticcall
        return 0xc1c70e5f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xbc157ac1
    /// @custom:signature   deposit(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function deposit(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xfd641ba1
    /// @custom:signature   Unresolved_fd641ba1(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fd641ba1(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        var_a = var_a;
        require(transient[var_a], CustomError_d86ad9cf());
        address var_a = address(arg0);
        storage_map_c[var_a] = 0;
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x884e0f8e
    /// @custom:signature   Unresolved_884e0f8e() public payable returns (uint256)
    function Unresolved_884e0f8e() public payable returns (uint256) {
        require(!0, CustomError_c1c70e5f());
        var_a = var_a;
        require(!transient[var_a], CustomError_c1c70e5f());
        address var_d = msg.sender << 0x60;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).Unresolved_c1c70e5f(var_d); // staticcall
        return 0xc1c70e5f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x489560a3
    /// @custom:signature   Unresolved_489560a3(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_489560a3(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        require(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850);
        var_a = var_a;
        require(transient[var_a]);
        uint256 var_c = arg1;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_5add224d(var_c); // call
    }
    
    /// @custom:selector    0xdda1cd10
    /// @custom:signature   Unresolved_dda1cd10(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dda1cd10(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x4cdad506
    /// @custom:signature   previewRedeem(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function previewRedeem(uint256 arg0) public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0x9f40a7b3
    /// @custom:signature   Unresolved_9f40a7b3(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9f40a7b3(uint256 arg0, address arg1) public pure {
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0xd4018e25
    /// @custom:signature   accountedUnits(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function accountedUnits(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0x15bec040
    /// @custom:signature   Unresolved_15bec040(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_15bec040(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_d[var_b];
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(msg.sender), CustomError_94280d62());
        require(address(arg0), CustomError_94280d62());
        var_a = address(arg0);
        storage_map_c[var_a] = arg1;
        require(!0x01, CustomError_94280d62());
        return 0x01;
        emit Approval(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x0190538e
    /// @custom:signature   previewRedeemFor(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function previewRedeemFor(address arg0, uint256 arg1) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_n); // staticcall
        return ;
        var_p = var_p;
        require(!transient[var_p], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0xdafa3d00
    /// @custom:signature   Unresolved_dafa3d00(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_dafa3d00(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        var_a = var_a;
        require(transient[var_a], CustomError_d86ad9cf());
        require(arg0 == 0x01, CustomError_d86ad9cf());
        emit Event_00000000(); // anonymous event
        require(arg0 == 0x02, CustomError_d86ad9cf());
        emit Event_00000000((arg0 + 0x20) + 0x20); // anonymous event
        require(arg0 == 0x03, CustomError_d86ad9cf());
        emit Event_00000000(((arg0 + 0x20) + 0x20), ((arg0 + 0x20) + 0x40)); // anonymous event
        emit Event_00000000(((arg0 + 0x20) + 0x20), ((arg0 + 0x20) + 0x40), ((arg0 + 0x20) + 0x60)); // anonymous event
    }
    
    /// @custom:selector    0x07a2d13a
    /// @custom:signature   convertToAssets(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function convertToAssets(uint256 arg0) public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0x91f4f252
    /// @custom:signature   Unresolved_91f4f252() public payable returns (uint256)
    function Unresolved_91f4f252() public payable returns (uint256) {
        require(!0, CustomError_c1c70e5f());
        var_a = var_a;
        require(!transient[var_a], CustomError_c1c70e5f());
        address var_d = msg.sender << 0x60;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).Unresolved_c1c70e5f(var_d); // staticcall
        return 0xc1c70e5f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x4641257d
    /// @custom:signature   harvest() public payable returns (uint256)
    function harvest() public payable returns (uint256) {
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xc427f3f0
    /// @custom:signature   Unresolved_c427f3f0(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c427f3f0(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x1541081e075692faae41b630b12c7e08e8272850).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        if (store_p) {
            if (store_p - ((store_p >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_p >> 0x01)) / 0x20) * 0x20));
                if (store_p) {
                    if (store_p - ((store_p >> 0x01) < 0x20)) {
                        if (!store_p >> 0x01) {
                            if (0x1f < (store_p >> 0x01)) {
                                var_a = 0x04;
                                if ((0x20 + var_c) + (store_p >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked(0x20, var_c.length);
                                    return abi.encodePacked(0x20, var_c.length);
                                    return abi.encodePacked(0x20, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd22a34df
    /// @custom:signature   Unresolved_d22a34df(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d22a34df(address arg0, uint256 arg1) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x4369b4a8
    /// @custom:signature   previewRedeemInKind(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function previewRedeemInKind(uint256 arg0) public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   fopwCDKKK() public view returns (uint256)
    function fopwCDKKK() public view returns (uint256) {
        if (!0x487933c0a80da996d7bcb304666fe8b09a666719 == address(this)) {
            if (!block.chainid == 0x01) {
                uint256 var_g = 0xc0 + var_g;
                return keccak256(var_i);
                return 0x4ff807348214a7e770dfe0ff02b819abc1e9b20909453ca65ba49637db20a494;
                if (!0x487933c0a80da996d7bcb304666fe8b09a666719 == address(this)) {
                    return 0x4ff807348214a7e770dfe0ff02b819abc1e9b20909453ca65ba49637db20a494;
                    return keccak256(var_i);
                }
            }
        }
    }
    
    /// @custom:selector    0xd4503761
    /// @custom:signature   Unresolved_d4503761(uint256 arg0) public payable returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d4503761(uint256 arg0) public payable returns (bool) {
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_f3dc2772());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_f3dc2772());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_f3dc2772());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_f3dc2772());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_f3dc2772());
        var_h = var_h;
        require(transient[var_h], CustomError_f3dc2772());
        uint256 var_h = arg0;
        require(!(storage_map_m[var_h]), CustomError_f3dc2772());
        require(!(bytes1(storage_map_o[var_h] / 0x0100)), CustomError_f3dc2772());
        storage_map_o[var_h] = 0x0100 | (uint248(storage_map_o[var_h]));
        var_a = var_a + 0xc0;
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + (bytes1(storage_map_o[var_h])), CustomError_f3dc2772());
        require(var_q - 0x535d2fe67f8d744b38dae7408ce9cf981644e78df4ae2663d70fca385b2b4e66, CustomError_f3dc2772());
        require(!((store_h - (var_r)) > store_h), CustomError_f3dc2772());
        store_h = store_h - (var_r);
        require(!(store_h - (var_r)), CustomError_f3dc2772());
        store_j = 0x0de0b6b3a7640000;
        return abi.encodePacked(address(var_a.length), address(var_ae), var_af, var_ag, bytes1(var_ah), (var_ai));
        var_h = address(var_aj);
        require(!(storage_map_k[var_h] - (var_r) > storage_map_k[var_h]), CustomError_f3dc2772());
        var_h = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_k[var_h] = storage_map_k[var_h] - (var_r);
        return abi.encodePacked(address(var_a.length), address(var_ae), var_af, var_ag, bytes1(var_ah), (var_ai));
        return abi.encodePacked(address(var_a.length), address(var_ae), var_af, var_ag, bytes1(var_ah), (var_ai));
        require(!(!storage_map_m[var_h]), CustomError_f3dc2772());
    }
    
    /// @custom:selector    0x6d9b32d4
    /// @custom:signature   vEnd() public view
    function vEnd() public view {
        require(0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72 == msg.sender, CustomError_d86ad9cf());
        var_a = var_a;
        transient[var_a] = 0;
    }
    
    /// @custom:selector    0x94bf804d
    /// @custom:signature   mint(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function mint(uint256 arg0, address arg1) public payable returns (uint256) {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        if (store_q) {
            if (store_q - ((store_q >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_q >> 0x01)) / 0x20) * 0x20));
                if (store_q) {
                    if (store_q - ((store_q >> 0x01) < 0x20)) {
                        if (!store_q >> 0x01) {
                            if (0x1f < (store_q >> 0x01)) {
                                var_a = 0x03;
                                if ((0x20 + var_c) + (store_q >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    return abi.encodePacked(0x20, var_c.length);
                                    return abi.encodePacked(0x20, var_c.length);
                                    return abi.encodePacked(0x20, var_c.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb3d7f6b9
    /// @custom:signature   previewMint(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function previewMint(uint256 arg0) public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0xd8215830
    /// @custom:signature   claimUsdc(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claimUsdc(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0x4cb632e09f55687ee3224dd282fa7aff8ed7bd31).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xe3e88241
    /// @custom:signature   Unresolved_e3e88241(uint256 arg0, uint256 arg1, address arg2, uint32 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    function Unresolved_e3e88241(uint256 arg0, uint256 arg1, address arg2, uint32 arg3) public view {
        require(arg2 == (address(arg2)));
        require(arg3 == (uint32(arg3)));
        if (msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850) {
            if (msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850) {
                require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_d86ad9cf());
                require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                var_a = var_a;
                require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
                require(transient[var_a], CustomError_d86ad9cf());
                require(!arg1, CustomError_d86ad9cf());
                require(block.timestamp < (uint64(store_a / 0x01000000000000000000000000000000000000000000000000)), CustomError_d86ad9cf());
                require(!((uint64(var_g) - block.timestamp) > (uint64(var_g))), CustomError_d86ad9cf());
                require(!(uint64(var_g) - (uint64(var_h)) > 0xffffffffffffffff), CustomError_d86ad9cf());
                require(!(0x01 > 0x03), CustomError_d86ad9cf());
                require(0x02, CustomError_d86ad9cf());
                require(!(0x01 == 0x01), CustomError_d86ad9cf());
                require(0 - ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - ((uint64(var_g) - block.timestamp) * (address(var_j))) - ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < ((uint64(var_g) - block.timestamp) * (address(var_j))))), CustomError_d86ad9cf());
                require(uint64(var_g - (var_h)) > ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - ((uint64(var_g) - block.timestamp) * (address(var_j))) - ((address(var_j) * (uint64(var_g) - block.timestamp) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < ((uint64(var_g) - block.timestamp) * (address(var_j))))), CustomError_d86ad9cf());
                require(uint64(var_g - (var_h)), CustomError_d86ad9cf());
                emit LossRecognized(address(arg2), arg1);
                require(!((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h))) > ((0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h)))))), CustomError_d86ad9cf());
                require(!((0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h))))), CustomError_d86ad9cf());
                require(!arg0, CustomError_d86ad9cf());
                require(block.timestamp < (uint64(store_a / 0x01000000000000000000000000000000000000000000000000)), CustomError_d86ad9cf());
            }
            require((0x2710 == ((0x2710 * arg0) / arg0)) | !arg0, CustomError_d86ad9cf());
            require((0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h)))) > arg1, CustomError_d86ad9cf());
            require(!(((0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h)))) - arg1) > ((0x01 == 0x01) + ((uint64(var_g) - block.timestamp) * (address(var_j)) / (uint64(var_g - (var_h)))))), CustomError_d86ad9cf());
            require(uint64(var_g - (var_h)), CustomError_d86ad9cf());
            require(!0, CustomError_d86ad9cf());
        }
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   nonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nonces(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(!(0x07 > 0x1f), CustomError_b3512b0c());
        require(!(0x01 > 0x1f), CustomError_b3512b0c());
        var_b = var_b + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, ((var_b + 0xe0) + (uint248(var_b.length + 0x1f)) + 0x20) - var_b, block.chainid, address(this), 0, (((var_b + 0xe0) + (uint248(var_b.length + 0x1f)) + 0x20) + (uint248(var_b.length + 0x1f)) + 0x20) - var_b, var_b.length, var_b.length, var_b.length);
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   transfer(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transfer(address arg0, uint256 arg1) public payable returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        require(address(msg.sender), CustomError_664e17df());
        require(address(arg0), CustomError_664e17df());
        require(!(address(msg.sender)), CustomError_664e17df());
        address var_a = address(msg.sender);
        require(!(block.number == (uint64(storage_map_c[var_a]))), CustomError_664e17df());
        require(!(uint192(var_f)), CustomError_664e17df());
        require(!(arg1 > (uint192(var_f) + arg1)), CustomError_664e17df());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((uint192(var_f) + arg1) > storage_map_c[var_a]), CustomError_664e17df());
        require(!(address(arg0)), CustomError_e450d38c());
        require(!(!(address(msg.sender)) == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72), CustomError_e450d38c());
        require(!(!(address(msg.sender)) == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72), CustomError_e450d38c());
        require(address(msg.sender), CustomError_e450d38c());
        var_a = address(msg.sender);
        require(!(storage_map_c[var_a] < arg1), CustomError_e450d38c());
        uint256 var_k = arg1;
        var_a = address(msg.sender);
        storage_map_c[var_a] = storage_map_c[var_a] - arg1;
        require(address(arg0));
        var_a = address(arg0);
        storage_map_c[var_a] = var_k + storage_map_c[var_a];
        emit Transfer(address(msg.sender), address(arg0), arg1);
        require(!arg1);
        require(!address(arg0));
        require(address(arg0) == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72);
        return 0x01;
        var_i = address(arg0);
        require(address(0x8687aa8bbc3360e7ebbbc3562914ab4a343e8b6e).code.length);
        (bool success, bytes memory ret0) = address(0x8687aa8bbc3360e7ebbbc3562914ab4a343e8b6e).Unresolved_fcdd3dac(var_i); // call
        return 0x01;
        if (!address(arg0)) {
            return 0x01;
            if (!totalSupply > (arg1 + totalSupply)) {
                if (!address(arg0)) {
                    require(!(totalSupply > (arg1 + totalSupply)), CustomError_ec442f05());
                }
            }
        }
    }
    
    /// @custom:selector    0xce96cb77
    /// @custom:signature   maxWithdraw(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function maxWithdraw(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0xef8b30f7
    /// @custom:signature   previewDeposit(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function previewDeposit(uint256 arg0) public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0xb70e36f0
    /// @custom:signature   Unresolved_b70e36f0(bool arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_b70e36f0(bool arg0) public payable {
        var_a = arg0 >> 0x08;
        require(!((0x01 << (bytes1(arg0))) & (storage_map_c[var_a])), CustomError_1f6d5aef());
        var_a = arg0 >> 0x08;
        storage_map_c[var_a] = storage_map_c[var_a] | (0x01 << (bytes1(arg0)));
        emit NonceInvalidated(msg.sender, arg0);
    }
    
    /// @custom:selector    0x29d071b1
    /// @custom:signature   Unresolved_29d071b1(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg1 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_29d071b1(address arg0, address arg1) public payable {
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_d86ad9cf());
        var_a = var_a;
        require(transient[var_a], CustomError_d86ad9cf());
        store_i = (address(arg0)) | (0x0100000000000000000000000000000000 * (address(arg1)));
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0xce51ca1e
    /// @custom:signature   Unresolved_ce51ca1e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_ce51ca1e(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 == (address(arg0)));
        require(arg3 == arg3);
        require(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850, CustomError_664e17df());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        require(!(!msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        require(!(msg.sender == 0x1541081e075692faae41b630b12c7e08e8272850), CustomError_664e17df());
        var_a = var_a;
        require(transient[var_a], CustomError_664e17df());
        address var_a = address(arg0);
        require(!(storage_map_c[var_a] > (arg1 + storage_map_c[var_a])), CustomError_664e17df());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0 - (arg1 + storage_map_c[var_a]), CustomError_664e17df());
        require((arg1 == ((arg1 * arg2) / arg2)) | !arg2, CustomError_664e17df());
        var_a = address(arg0);
        require(storage_map_c[var_a] == (storage_map_c[var_a] * storage_map_c[var_a] / storage_map_c[var_a]) | !storage_map_c[var_a], CustomError_664e17df());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_c[var_a] * storage_map_c[var_a] > ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))), CustomError_664e17df());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_c[var_a] > (arg1 + storage_map_c[var_a])), CustomError_664e17df());
        require(!(0x01 > 0x03), CustomError_664e17df());
        require(0x02, CustomError_664e17df());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0x01 == 0x01), CustomError_664e17df());
        require(0 - ((((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]) * 0x01) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (0x01 * ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))) - ((((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]) * 0x01) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (0x01 * ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))))), CustomError_664e17df());
        require((arg1 + storage_map_c[var_a]) > ((((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]) * 0x01) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (0x01 * ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))) - ((((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]) * 0x01) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (0x01 * ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))))), CustomError_664e17df());
        var_a = 0x4e487b71;
        require(arg1 + storage_map_c[var_a], CustomError_664e17df());
        require(!((0x01 * ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))) / (arg1 + storage_map_c[var_a]) > ((0x01 == 0x01) + ((0x01 * ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))) / (arg1 + storage_map_c[var_a])))), CustomError_664e17df());
        var_a = address(arg0);
        storage_map_c[var_a] = (0x01 == 0x01) + ((0x01 * ((arg1 * arg2) + (storage_map_c[var_a] * storage_map_c[var_a]))) / (arg1 + storage_map_c[var_a]));
        require(address(arg0), CustomError_664e17df());
        require(!0, CustomError_664e17df());
        var_a = 0;
        require(!(block.number == (uint64(storage_map_c[var_a]))), CustomError_664e17df());
        require(!(uint192(var_g)), CustomError_664e17df());
        require(!(uint192(var_g)), CustomError_664e17df());
        require(!(address(arg0)), CustomError_e450d38c());
        require(!(!0 == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72), CustomError_e450d38c());
        require(!(!0 == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72), CustomError_e450d38c());
        require(0, CustomError_e450d38c());
        var_a = 0;
        require(!(storage_map_c[var_a] < arg1), CustomError_e450d38c());
        address var_j = storage_map_c[var_a];
        uint256 var_k = arg1;
        var_a = 0;
        storage_map_c[var_a] = storage_map_c[var_a] - arg1;
        if (address(arg0)) {
            var_a = address(arg0);
            storage_map_c[var_a] = var_k + storage_map_c[var_a];
            emit Transfer(0, address(arg0), arg1);
            require(address(arg0));
            require(!arg1);
            require(!address(arg0));
            require(address(arg0) == 0x817dcc1fbbac2a57200f48e9d0cdf131d77afd72);
            var_a = address(arg0);
            require(!arg3);
        }
        var_i = address(arg0);
        require(address(0x8687aa8bbc3360e7ebbbc3562914ab4a343e8b6e).code.length);
        (bool success, bytes memory ret0) = address(0x8687aa8bbc3360e7ebbbc3562914ab4a343e8b6e).Unresolved_fcdd3dac(var_i, var_j); // call
        if (!address(arg0)) {
        }
        if (!totalSupply > (arg1 + totalSupply)) {
            if (!address(arg0)) {
                require(!(totalSupply > (arg1 + totalSupply)), CustomError_ec442f05());
            }
        }
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg1 + storage_map_c[var_a], CustomError_d86ad9cf());
    }
    
    /// @custom:selector    0x38819606
    /// @custom:signature   Unresolved_38819606(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_38819606(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xd905777e
    /// @custom:signature   maxRedeem(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function maxRedeem(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x6ba7216b
    /// @custom:signature   Unresolved_6ba7216b() public payable returns (uint256)
    function Unresolved_6ba7216b() public payable returns (uint256) {
        require(!0x01);
        require(!0x01);
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).Unresolved_(var_c); // staticcall
        return ;
        var_e = var_e;
        require(!transient[var_e], CustomError_c1c70e5f());
    }
    
    /// @custom:selector    0x54982a46
    /// @custom:signature   Unresolved_54982a46(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_54982a46(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x836a1040
    /// @custom:signature   mint(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function mint(uint256 arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        require(!transient[var_a], CustomError_3ee5aeb5());
        var_a = var_a;
        transient[var_a] = 0x01;
        var_a = var_a;
        (bool success, bytes memory ret0) = address(0xc77df55b976b3ea3fa22617cca63f4cd2dc7d2fe).ReentrancyGuardReentrantCall(); // call
        transient[var_a] = 0;
        return 0x3ee5aeb500000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xc4cf5927
    /// @custom:signature   Unresolved_c4cf5927(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c4cf5927(address arg0) public payable returns (uint256) {
        require(arg0 == (address(arg0)));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_{ gas: 0x0186a0 }(var_c); // staticcall
        require(success & (ret0.length > 0x1f));
        var_a = address(arg0);
        require((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a])) > storage_map_c[var_a]);
        require(!((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a])) - storage_map_c[var_a]) > ((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a]))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_c[var_a] > (success & (ret0.length > 0x1f) * var_a));
        require(!(storage_map_c[var_a] - (success & (ret0.length > 0x1f) * var_a)) > storage_map_c[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return ((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a]))) - storage_map_c[var_a];
        return ((success & (ret0.length > 0x1f) * var_a) ^ (storage_map_c[var_a] < (success & (ret0.length > 0x1f) * var_a) * ((success & (ret0.length > 0x1f) * var_a) ^ storage_map_c[var_a]))) - storage_map_c[var_a];
    }
}