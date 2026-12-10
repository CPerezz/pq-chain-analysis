// heimdall 0.9.2 decompile of 0x87fe629175800465bab2b2ae0c320ac0147b6a3b, runtime code at block 26,590,000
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
    uint256 public constant FUNDS_MANAGER_ROLE = 71283139872627033272169795514178172349867713094718855057824771758088735893497;
    uint256 public constant BOT_PAUSER_ROLE = 86637368547762855863931812239421675925543419742346663711531892096160458801842;
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    uint256 public constant GUARDIAN_ROLE = 38565618417199902773051943526088628524471517387241857154768371431684916793409;
    uint256 public constant WHITELISTER_ROLE = 60655520188017082276030570262911256108008727126509025142773675151807628201098;
    uint256 public constant OPERATOR_ROLE = 68480234572564484000009739288816226232004483193032960564416004514937613957417;
    
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_n;
    mapping(bytes32 => bytes32) storage_map_b;
    bytes32 store_q;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_k;
    
    event Event_21041a6f();
    event RoleRevoked(bytes32, address, address);
    event RoleGranted(bytes32, address, address);
    error ZeroAddress();
    event Event_c7fbd13a();
    
    /// @custom:selector    0xf87d2c5c
    /// @custom:signature   Unresolved_f87d2c5c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_f87d2c5c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        uint256 var_e = 0x20 + (0x20 + var_e);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0x9fc32125d3c008e35d07c850afc8651cc756bd18e5acfa92662e1771dd070363);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x9e4b5183
    /// @custom:signature   Unresolved_9e4b5183(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9e4b5183(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x9dd21d58
    /// @custom:signature   isProtocolAdmin(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isProtocolAdmin(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = var_a;
        var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x61a2ee1f
    /// @custom:signature   Unresolved_61a2ee1f(address arg0, uint0 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    function Unresolved_61a2ee1f(address arg0, uint0 arg1) public view returns (bool) {
        require(arg0 == (address(arg0)));
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        address var_a = address(arg0);
        return !(!(storage_map_a[var_a] | (storage_map_b[uint248(keccak256(var_g))]) | storage_map_a[var_a]) & (arg1));
    }
    
    /// @custom:selector    0xacd0defe
    /// @custom:signature   Unresolved_acd0defe(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_acd0defe(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x97cf362b
    /// @custom:signature   Unresolved_97cf362b(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_97cf362b(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x2def0289
    /// @custom:signature   updateWhitelisted(address[] arg0, bool[] arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function updateWhitelisted(address[] arg0, bool[] arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x36fd7d7a
    /// @custom:signature   setDefaultLockupPeriod(uint48 arg0) public payable
    /// @param              arg0 ["uint48", "bytes6", "int48"]
    function setDefaultLockupPeriod(uint48 arg0) public payable {
        require(arg0 == (uint48(arg0)));
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        require(!(0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a), CustomError_e2517d3f());
        storage_map_c[uint248(keccak256(var_g))] = (uint48(arg0)) | (uint208(storage_map_c[uint248(keccak256(var_g))]));
    }
    
    /// @custom:selector    0x9a38f466
    /// @custom:signature   Unresolved_9a38f466(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_9a38f466(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        uint256 var_e = 0x20 + (0x20 + var_e);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0xf6b8aecdc1be3deb78efc5e4984e9eb730bb7ccda0976095205149975440bc7d);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x41590123
    /// @custom:signature   Unresolved_41590123(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_41590123(address arg0) public payable {
        require(arg0 == (address(arg0)));
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_d92e233d());
        require(address(arg0), CustomError_d92e233d());
        require(!(0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a), CustomError_d92e233d());
        storage_map_d[uint248(keccak256(var_g))] = (address(arg0)) | (uint96(storage_map_d[uint248(keccak256(var_g))]));
        emit Event_21041a6f(address(arg0));
    }
    
    /// @custom:selector    0xc5ab6218
    /// @custom:signature   Unresolved_c5ab6218(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c5ab6218(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(arg0 < 0x03);
        require(arg1 == (address(arg1)));
        var_a = var_a;
        address var_a = address(msg.sender);
        require(!(!bytes1(storage_map_a[var_a])), CustomError_560bfdd6());
        require(!(!bytes1(storage_map_a[var_a])), CustomError_560bfdd6());
        require(!arg2, CustomError_560bfdd6());
        require(!(uint240(arg2)), CustomError_560bfdd6());
        require(!(arg0 > 0x02), CustomError_948a50cd());
        require((arg0 == 0) == (!address(arg1)), CustomError_948a50cd());
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            if (!arg0 > 0x02) {
                if (arg0 == 0x01) {
                    if (!arg0 > 0x02) {
                        require(!(0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a), CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        require(arg0 == 0x01, CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        var_a = address(arg1);
                        storage_map_a[var_a] = (storage_map_a[var_a]) & (~(arg2));
                        require(arg0 == 0, CustomError_560bfdd6());
                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], (storage_map_a[var_a]) & (~(arg2)));
                        require(0x01, CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        var_a = address(arg1);
                        storage_map_a[var_a] = storage_map_a[var_a] | arg2;
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], storage_map_a[var_a] | arg2);
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        require(0x01, CustomError_560bfdd6());
                    }
                }
                require(!(arg0 > 0x02), CustomError_560bfdd6());
                require(!(arg0 > 0x02), CustomError_560bfdd6());
            }
        }
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 == 0, CustomError_560bfdd6());
        require(0x01, CustomError_560bfdd6());
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = (storage_map_a[var_a]) & (~(arg2));
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], (storage_map_a[var_a]) & (~(arg2)));
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = storage_map_a[var_a] | arg2;
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], storage_map_a[var_a] | arg2);
        require(0x01, CustomError_560bfdd6());
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = (storage_map_e[uint248(keccak256(var_g))]) & (~(arg2));
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_e[uint248(keccak256(var_g))], (storage_map_e[uint248(keccak256(var_g))]) & (~(arg2)));
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = (storage_map_e[uint248(keccak256(var_g))]) | arg2;
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_e[uint248(keccak256(var_g))], (storage_map_e[uint248(keccak256(var_g))]) | arg2);
        require(arg2, CustomError_560bfdd6());
        var_a = var_a;
        var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a])), CustomError_ea8e4eb5());
        require(!(arg0 > 0x02), CustomError_ea8e4eb5());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg0 == 0x02, CustomError_ea8e4eb5());
        require(!(arg0 == 0x02), CustomError_ea8e4eb5());
        if (!storage_map_a[var_a]) {
        }
    }
    
    /// @custom:selector    0x7a9bd5e4
    /// @custom:signature   getPoolRegistry() public view returns (address)
    function getPoolRegistry() public view returns (address) {
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            return address(storage_map_f[uint248(keccak256(var_g))]);
        }
    }
    
    /// @custom:selector    0x39952ba5
    /// @custom:signature   getDeployerVaults(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getDeployerVaults(address arg0) public view returns (bytes memory) {
        require(arg0 == (address(arg0)));
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            address var_a = address(arg0);
            require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
            require(0 - storage_map_a[var_a]);
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!storage_map_a[var_a] > 0xffffffffffffffff);
            var_e = 0x0140 + var_e;
            require(!storage_map_a[var_a]);
            require(storage_map_a[var_a] - 0x01);
            require(!0 < storage_map_a[var_a]);
            var_a = storage_map_g[var_a];
            require(0 < storage_map_a[var_a]);
            require(bytes1(storage_map_j[var_a]));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            var_e = var_e + (0x20 + (((0x1f + (storage_map_j[var_a] >> 0x01)) / 0x20) * 0x20));
            require(bytes1(storage_map_j[var_a]) - ((storage_map_j[var_a] >> 0x01) < 0x20));
            require(bytes1(storage_map_j[var_a]));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(bytes1(storage_map_j[var_a]) - ((storage_map_j[var_a] >> 0x01) < 0x20));
            require(!(storage_map_j[var_a]) >> 0x01);
            var_a = keccak256(var_a) + 0x03;
            require(0x1f < (storage_map_j[var_a] >> 0x01));
        }
        return abi.encodePacked(0x20, var_e.length);
    }
    
    /// @custom:selector    0xe216ad1c
    /// @custom:signature   seniorToken() public view returns (address)
    function seniorToken() public view returns (address) {
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            return address(storage_map_k[keccak256(var_g)]);
        }
    }
    
    /// @custom:selector    0xa2df827c
    /// @custom:signature   Unresolved_a2df827c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a2df827c(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        if (!(arg1) > 0xffffffffffffffff) {
            require(!(arg1) > 0xffffffffffffffff);
            var_e = msg.data[36:36];
            var_c = 0x0140 + var_c;
            var_o = 0x60;
            require(!((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) > 0xffffffffffffffff));
            var_c = 0x20 + (0x20 + var_c);
            var_a = keccak256(var_w);
            require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
            require(bytes1(storage_map_j[var_a]));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(bytes1(storage_map_j[var_a]) - ((storage_map_j[var_a] >> 0x01) < 0x20));
            require(bytes1(storage_map_j[var_a]));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(bytes1(storage_map_j[var_a]) - ((storage_map_j[var_a] >> 0x01) < 0x20));
            require(!(storage_map_j[var_a]) >> 0x01);
            uint256 var_a = keccak256(var_a) + 0x03;
            require(0x1f < (storage_map_j[var_a] >> 0x01));
        }
    }
    
    /// @custom:selector    0xbba9b9c4
    /// @custom:signature   Unresolved_bba9b9c4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_bba9b9c4(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        uint256 var_e = 0x20 + (0x20 + var_e);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0xc6cd109b8be01bf56d5bd766d765e95a0c6a0c21cb6ded7aadc13d5b29073cb5);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x6f9170f6
    /// @custom:signature   isWhiteListed(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isWhiteListed(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = arg0;
        var_a = address(arg1);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0xe1c237ac
    /// @custom:signature   Unresolved_e1c237ac(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e1c237ac(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x9e802f59
    /// @custom:signature   Unresolved_9e802f59(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_9e802f59(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]));
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        address var_h = address(arg0);
        require(!0 < (arg1));
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        require(address(storage_map_m[uint248(keccak256(var_k))]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[uint248(keccak256(var_k))]).Unresolved_b8581370(var_h); // call
    }
    
    /// @custom:selector    0xa71316e3
    /// @custom:signature   Unresolved_a71316e3(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a71316e3(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x78898693
    /// @custom:signature   Unresolved_78898693(address arg0, uint0 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint0", "bytes0", "int0"]
    function Unresolved_78898693(address arg0, uint0 arg1) public view {
        require(arg0 == (address(arg0)));
        require(!(0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a), CustomError_6324170c());
        address var_a = address(arg0);
        require(!(storage_map_a[var_a] | (storage_map_b[uint248(keccak256(var_g))]) | storage_map_a[var_a] & (arg1)), CustomError_6324170c());
    }
    
    /// @custom:selector    0x5a13c450
    /// @custom:signature   Unresolved_5a13c450(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_5a13c450(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        uint256 var_e = 0x20 + (0x20 + var_e);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0x4ac9275821dd693dd05601571c56e514c9ffa633de95e3870b29e2a05037ffac);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view
    function eip712Domain() public view {
        if (store_n) {
            if (store_n - ((store_n >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_n >> 0x01)) / 0x20) * 0x20));
                if (store_n) {
                    if (store_n - ((store_n >> 0x01) < 0x20)) {
                        if (!store_n >> 0x01) {
                            if (0x1f < (store_n >> 0x01)) {
                                var_a = 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d102;
                                if ((0x20 + var_c) + (store_n >> 0x01) > (0x20 + (0x20 + var_c))) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(arg0 == (uint32(arg0)));
        require(0x7965db0b00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!0x7965db0b00000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
        return !(!(uint32(arg0)) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x33be4384
    /// @custom:signature   Unresolved_33be4384(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_33be4384(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xb730fdad
    /// @custom:signature   Unresolved_b730fdad(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b730fdad(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        require(!arg1, CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg0);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit RoleGranted(var_a, address(arg0), address(msg.sender));
        var_a = var_a;
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit RoleRevoked(var_a, address(arg0), msg.sender);
    }
    
    /// @custom:selector    0xe2b4ed5e
    /// @custom:signature   Unresolved_e2b4ed5e() public view returns (address)
    function Unresolved_e2b4ed5e() public view returns (address) {
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            return address(storage_map_d[uint248(keccak256(var_g))]);
        }
    }
    
    /// @custom:selector    0x777172bb
    /// @custom:signature   Unresolved_777172bb(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_777172bb(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        var_a = var_a;
        return storage_map_l[var_a];
    }
    
    /// @custom:selector    0x518713d2
    /// @custom:signature   isFundsManager(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isFundsManager(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = var_a;
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xf7968a26
    /// @custom:signature   Unresolved_f7968a26(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f7968a26(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(arg0 < 0x03);
        require(arg1 == (address(arg1)));
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_560bfdd6());
        require(!arg2, CustomError_560bfdd6());
        require(!(uint240(arg2)), CustomError_560bfdd6());
        require(!(arg0 > 0x02), CustomError_948a50cd());
        require((arg0 == 0) == (!address(arg1)), CustomError_948a50cd());
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            if (!arg0 > 0x02) {
                if (arg0 == 0x01) {
                    if (!arg0 > 0x02) {
                        require(!(0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a), CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        require(arg0 == 0x01, CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        var_a = address(arg1);
                        storage_map_a[var_a] = storage_map_a[var_a] | arg2;
                        require(arg0 == 0, CustomError_560bfdd6());
                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], storage_map_a[var_a] | arg2);
                        require(0, CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        var_a = address(arg1);
                        storage_map_a[var_a] = (storage_map_a[var_a]) & (~(arg2));
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], (storage_map_a[var_a]) & (~(arg2)));
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        require(!(arg0 > 0x02), CustomError_560bfdd6());
                        require(0, CustomError_560bfdd6());
                    }
                }
                require(!(arg0 > 0x02), CustomError_560bfdd6());
                require(!(arg0 > 0x02), CustomError_560bfdd6());
            }
        }
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 == 0, CustomError_560bfdd6());
        require(0, CustomError_560bfdd6());
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = storage_map_a[var_a] | arg2;
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], storage_map_a[var_a] | arg2);
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = (storage_map_a[var_a]) & (~(arg2));
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_a[var_a], (storage_map_a[var_a]) & (~(arg2)));
        require(0, CustomError_560bfdd6());
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = (storage_map_e[uint248(keccak256(var_g))]) | arg2;
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_e[uint248(keccak256(var_g))], (storage_map_e[uint248(keccak256(var_g))]) | arg2);
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        require(arg0 - 0, CustomError_560bfdd6());
        var_a = address(arg1);
        storage_map_a[var_a] = (storage_map_e[uint248(keccak256(var_g))]) & (~(arg2));
        require(!(arg0 > 0x02), CustomError_560bfdd6());
        emit Event_c7fbd13a(arg0, address(arg1), storage_map_e[uint248(keccak256(var_g))], (storage_map_e[uint248(keccak256(var_g))]) & (~(arg2)));
        require(arg2, CustomError_560bfdd6());
    }
    
    /// @custom:selector    0xbc8976ea
    /// @custom:signature   Unresolved_bc8976ea(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_bc8976ea(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0x89039934568c2cc9ca825dfad23da19a0c176c85a1e6ceeb3ef3e89290a8cafd);
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_e = var_e + (0x20 + (((0x1f + (arg0 + (arg0))) / 0x20) * 0x20));
        var_h = msg.data[36:36];
        var_a = keccak256(var_h);
        require(bytes1(storage_map_o[var_a]));
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(address(msg.sender) == (address(arg0 + 0xa0)));
        var_a = var_a;
        address var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]));
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_81f564e6(var_q); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x40);
        require(var_e.length == (bytes1(var_e.length)));
        require(var_o == (var_o));
        require(bytes1(var_e.length) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        require(!(!(address(msg.sender)) == (address(arg0 + 0xa0))), CustomError_ea8e4eb5());
    }
    
    /// @custom:selector    0x595c6a67
    /// @custom:signature   pauseAll() public payable
    function pauseAll() public payable {
        var_a = var_a;
        address var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_560bfdd6());
        require(!0x13ff, CustomError_560bfdd6());
        require(0x13ff, CustomError_560bfdd6());
        require(!(0 > 0x02), CustomError_948a50cd());
        require((0 == 0) == !0, CustomError_948a50cd());
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            if (!0 > 0x02) {
                if (0 == 0x01) {
                    if (!0 > 0x02) {
                        require(!(0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a), CustomError_e2517d3f());
                        require(!(0 > 0x02), CustomError_e2517d3f());
                        require(0 == 0x01, CustomError_e2517d3f());
                        require(!(0 > 0x02), CustomError_e2517d3f());
                        var_a = 0;
                        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
                        require(0 == 0, CustomError_e2517d3f());
                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        emit Event_c7fbd13a(0, 0, storage_map_a[var_a], uint248(storage_map_a[var_a]));
                        require(0x01, CustomError_e2517d3f());
                        require(!(0 > 0x02), CustomError_e2517d3f());
                        var_a = 0;
                        storage_map_a[var_a] = storage_map_a[var_a] | 0x13ff;
                        require(!(0 > 0x02), CustomError_e2517d3f());
                        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
                        emit Event_c7fbd13a(0, 0, storage_map_a[var_a], storage_map_a[var_a] | 0x13ff);
                        require(!(0 > 0x02), CustomError_e2517d3f());
                        require(!(0 > 0x02), CustomError_e2517d3f());
                        require(0x01, CustomError_e2517d3f());
                    }
                }
                require(!(0 > 0x02), CustomError_e2517d3f());
                require(!(0 > 0x02), CustomError_e2517d3f());
            }
        }
        require(!(0 > 0x02), CustomError_e2517d3f());
        require(0 == 0, CustomError_e2517d3f());
        require(0x01, CustomError_e2517d3f());
        require(!(0 > 0x02), CustomError_e2517d3f());
        require(0, CustomError_e2517d3f());
        var_a = 0;
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        require(!(0 > 0x02), CustomError_e2517d3f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit Event_c7fbd13a(0, 0, storage_map_a[var_a], uint248(storage_map_a[var_a]));
        require(!(0 > 0x02), CustomError_e2517d3f());
        require(0, CustomError_e2517d3f());
        var_a = 0;
        storage_map_a[var_a] = storage_map_a[var_a] | 0x13ff;
        require(!(0 > 0x02), CustomError_e2517d3f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit Event_c7fbd13a(0, 0, storage_map_a[var_a], storage_map_a[var_a] | 0x13ff);
        require(0x01, CustomError_e2517d3f());
        require(!(0 > 0x02), CustomError_e2517d3f());
        require(0, CustomError_e2517d3f());
        var_a = 0;
        storage_map_a[var_a] = uint248(storage_map_p[keccak256(var_g)]);
        require(!(0 > 0x02), CustomError_e2517d3f());
        emit Event_c7fbd13a(0, 0, storage_map_e[uint248(keccak256(var_g))], uint248(storage_map_p[keccak256(var_g)]));
        require(!(0 > 0x02), CustomError_e2517d3f());
        require(0, CustomError_e2517d3f());
        var_a = 0;
        storage_map_a[var_a] = (storage_map_e[uint248(keccak256(var_g))]) | 0x13ff;
        require(!(0 > 0x02), CustomError_e2517d3f());
        emit Event_c7fbd13a(0, 0, storage_map_e[uint248(keccak256(var_g))], (storage_map_e[uint248(keccak256(var_g))]) | 0x13ff);
    }
    
    /// @custom:selector    0x31abe150
    /// @custom:signature   Unresolved_31abe150(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_31abe150(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13) public payable {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0x998cfb36c508234106f056949a864ed55f3b582293679968fdd071e73992541d);
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_e = var_e + (0x20 + (((0x1f + (arg0 + (arg0))) / 0x20) * 0x20));
        var_h = msg.data[36:36];
        var_a = keccak256(var_h);
        require(bytes1(storage_map_o[var_a]));
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(address(msg.sender) == (address(arg0 + 0xa0)));
        var_a = var_a;
        address var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]));
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_81f564e6(var_q); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x40);
        require(var_e.length == (bytes1(var_e.length)));
        require(var_o == (var_o));
        require(bytes1(var_e.length) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        require(!(!(address(msg.sender)) == (address(arg0 + 0xa0))), CustomError_ea8e4eb5());
    }
    
    /// @custom:selector    0xc452339e
    /// @custom:signature   Unresolved_c452339e(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c452339e(address arg0) public payable {
        require(uint64(store_q));
        require(!0x01 == (uint64(store_q)));
        require(!uint64(store_q));
        require(!address(this).code.length);
        store_q = 0x01 | (uint192(store_q));
        require(bytes1(store_q / 0x010000000000000000));
        require(!0x20 < 0x20);
        require(arg0 == (address(arg0)));
        require(address(arg0) == 0);
        require(!0x20 < 0x20);
        require(address(arg0) == 0);
        require(!0x20 < 0x20);
        require(address(arg0) == 0);
        require(!0x20 < 0x20);
        require(address(arg0) == 0);
        require(!0x20 < 0x20);
        require(address(arg0) == 0);
        require(!0x20 < 0x20);
        require(address(arg0) == 0);
        require(!0x20 < 0x20);
        if (!(address(arg0)) == 0) {
            if (store_q / 0x010000000000000000) {
                var_a = 0x40 + var_a;
                var_d = 0x01;
                require(!(address(arg0) == 0), CustomError_d7e6bcf8());
                require(bytes1(store_q / 0x010000000000000000), CustomError_d7e6bcf8());
                require(bytes1(store_q / 0x010000000000000000), CustomError_d7e6bcf8());
                require(bytes1(store_q / 0x010000000000000000), CustomError_d7e6bcf8());
                require(!(var_a.length > 0xffffffffffffffff), CustomError_d7e6bcf8());
                require(bytes1(store_n), CustomError_d7e6bcf8());
                require(bytes1(store_n) - ((store_n >> 0x01) < 0x20), CustomError_d7e6bcf8());
                require(!((store_n >> 0x01) > 0x1f), CustomError_d7e6bcf8());
                require(!(var_a.length < 0x20), CustomError_d7e6bcf8());
                var_f = 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d102;
                require(!(keccak256(var_f) + ((var_a.length + 0x1f) >> 0x05) < (keccak256(var_f) + (((store_n >> 0x01) + 0x1f) >> 0x05))), CustomError_d7e6bcf8());
                require((var_a.length > 0x1f) == 0x01, CustomError_d7e6bcf8());
            }
            require(!(0 < (uint248(var_a.length))), CustomError_d7e6bcf8());
        }
        require(!(uint64(store_q)), CustomError_f92ee8a9());
        require(!(uint64(store_q)), CustomError_f92ee8a9());
        require(!(uint64(store_q)), CustomError_f92ee8a9());
        store_q = var_d | (uint192(store_q));
        require(bytes1(store_q / 0x010000000000000000));
        require(!0x20 < 0x20);
        if (!0x01 == (uint64(store_q))) {
        }
    }
    
    /// @custom:selector    0xe29f50ce
    /// @custom:signature   Unresolved_e29f50ce(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_e29f50ce(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        uint256 var_e = 0x20 + (0x20 + var_e);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0x7a3f6ee6b7729ebac9bcac9e532ccc9007d4df15ec3fa968cbca89955108c13e);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        var_a = var_a;
        var_a = address(arg1);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        var_a = arg0;
        var_a = address(arg1);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit RoleGranted(arg0, address(arg1), address(msg.sender));
    }
    
    /// @custom:selector    0x95beec88
    /// @custom:signature   Unresolved_95beec88(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_95beec88(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   hasRole(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasRole(bytes32 arg0, address arg1) public view returns (bool) {
        require(arg1 == (address(arg1)));
        var_a = var_a;
        var_a = address(arg1);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xdbc502cc
    /// @custom:signature   Unresolved_dbc502cc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_dbc502cc(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!(((0x04 + arg0) + 0x20) - (0x04 + arg0)) < 0x20);
        require(arg0 == (address(arg0)));
        require(address(msg.sender) == (address(arg0)), CustomError_ea8e4eb5());
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        uint256 var_e = 0x20 + (0x20 + var_e);
        require(!(((0x04 + arg0) + 0x20) - (0x04 + arg0)) < 0x20);
        require(arg0 == (address(arg0)));
        require(!(arg0 + (arg0 + 0x20)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        var_e = 0xe0 + var_e;
        var_e = (0xe0 + var_e) + 0xc0;
        if (store_n) {
            require(bytes1(store_n));
            require(bytes1(store_n) - ((store_n >> 0x01) < 0x20));
            require(bytes1(store_n));
            require(bytes1(store_n) - ((store_n >> 0x01) < 0x20));
            require(!store_n >> 0x01);
            var_b = 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d102;
            require(0x1f < (store_n >> 0x01));
        }
    }
    
    /// @custom:selector    0x61a552dc
    /// @custom:signature   globalPaused() public view returns (uint248)
    function globalPaused() public view returns (uint248) {
        if (!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a) {
            return storage_map_e[uint248(keccak256(var_g))];
        }
    }
    
    /// @custom:selector    0xa30bd4db
    /// @custom:signature   vaultPaused(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function vaultPaused(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x01fd7d04
    /// @custom:signature   Unresolved_01fd7d04(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    function Unresolved_01fd7d04(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        uint256 var_e = 0x20 + (0x20 + var_e);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(keccak256(var_f) == 0x72d476fe9280ab4e5eff9f7be03ed4b067ac5254ce99ce853d30830d760f1ec1);
        require(!(arg0 + (arg0)) > 0xffffffffffffffff);
        var_f = msg.data[36:36];
        require(!(((0x04 + arg0) + 0xc0) - ((0x04 + arg0) + 0xa0)) < 0x20);
        require((arg0 + 0xa0) == (address(arg0 + 0xa0)));
        require(!(((0x04 + arg0) + 0x0120) - ((0x04 + arg0) + 0x0100)) < 0x20);
        require((arg0 + 0x0100) == (arg0 + 0x0100));
        require(!(arg0 + (arg0 + 0x0120)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0200)) > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   renounceRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function renounceRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(msg.sender == (address(arg1)), CustomError_6697b232());
        var_b = var_b;
        var_b = address(arg1);
        require(!bytes1(storage_map_r[var_b]));
        var_b = arg0;
        var_b = address(arg1);
        storage_map_r[var_b] = uint248(storage_map_r[var_b]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0x32822011
    /// @custom:signature   Unresolved_32822011(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_32822011(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]));
        uint256 var_d = arg1;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_6d71d0ec(var_d); // call
    }
    
    /// @custom:selector    0x8492ba54
    /// @custom:signature   Unresolved_8492ba54(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_8492ba54(address arg0, uint256 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        var_a = var_a;
        var_a = address(msg.sender);
        require(bytes1(storage_map_a[var_a]));
        require(!0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a810093739 > 0xa6b72c30bcd99411bf30c498329e1ae2d32e743e34e9338f3da1c1a81009373a);
        address var_h = address(arg0);
        require(!0 < (arg1));
        require((arg1 + 0x20) == (address(arg1 + 0x20)));
        require(address(storage_map_m[uint248(keccak256(var_k))]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_m[uint248(keccak256(var_k))]).Unresolved_d81f71ca(var_h); // call
    }
}