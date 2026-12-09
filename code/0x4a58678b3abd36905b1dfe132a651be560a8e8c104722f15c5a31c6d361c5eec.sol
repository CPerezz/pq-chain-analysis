// heimdall 0.9.2 decompile of 0x7ce1079149934e10bc8812a8cf58fede1b133c6f, runtime code read at block 26,588,000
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
    uint256 public constant OPERATOR_ROLE = 68480234572564484000009739288816226232004483193032960564416004514937613957417;
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    
    mapping(bytes32 => bytes32) storage_map_u;
    address public vault;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_am;
    bytes32 ownerb;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    bytes32 storage_map_ae[ownerb + keccak256(var_c)];
    bytes32 ownera;
    mapping(bytes32 => bytes32) storage_map_ac;
    address ownerh;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_ap;
    mapping(bytes32 => bytes32) storage_map_m;
    uint256 public battleCount;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_q;
    address storage_map_z[storage_map_h[var_a]];
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_y;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_d;
    uint256 storage_map_f[uint32(bytes1(bytes1(bytes1(bytes1(storage_map_e[var_a])) * (bytes1(bytes1(storage_map_d[var_a]))))) + 0) / 0x08];
    mapping(bytes32 => bytes32) storage_map_v;
    uint256 public recordCount;
    mapping(bytes32 => bytes32) storage_map_as;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_au;
    uint32 public VRF_CALLBAK_GAS;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_al;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_g;
    address public fee_vault;
    address public owner;
    mapping(bytes32 => bytes32) storage_map_n;
    bool public STATE;
    address public redeemToken;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event RoleRevoked(bytes32, address, address);
    event BattleStarted(uint256);
    event BattleVrfReady(uint256, uint256, address);
    event RecordVrfReady(uint256, uint8, address);
    event BattleStopped(uint256);
    event RoleGranted(bytes32, address, address);
    event RecordCreated(uint256, uint8, address, uint256, string);
    error OwnableUnauthorizedAccount(address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x56de96db
    /// @custom:signature   Unresolved_56de96db(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_56de96db(uint256 arg0) public payable {
        require(arg0 < 0x02);
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(!arg0 > 0x01);
        STATE = (arg0 * 0x01) | (uint248(STATE));
    }
    
    /// @custom:selector    0x6fde2b2e
    /// @custom:signature   fulfillBattleRandomWords(uint256 arg0, uint256[] arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function fulfillBattleRandomWords(uint256 arg0, uint256[] arg1) public payable {
        require(!arg1 > 0xffffffffffffffff);
        require(!(((arg1) > 0xffffffffffffffff)), "Only the Supra Router can call this function.");
        require(!((((var_c + (uint248((((arg1) << 0x05) + 0x3f)))) > 0xffffffffffffffff) | ((var_c + (uint248((((arg1) << 0x05) + 0x3f)))) < var_c))), "Only the Supra Router can call this function.");
        require(!((((0x04 + arg1) + 0x20) < (0x20 + ((0x04 + arg1) + ((arg1) << 0x05))))), "Only the Supra Router can call this function.");
        require(msg.sender == (address((VRF_CALLBAK_GAS / 0x01000000000000000000000000))), "Only the Supra Router can call this function.");
        var_a = storage_map_d[var_a] >> 0x08;
        require(bytes1(storage_map_e[var_a]) * (bytes1(storage_map_d[var_a])) == (bytes1(storage_map_e[var_a] * (storage_map_d[var_a]))));
        var_a = storage_map_d[var_a] >> 0x08;
        require(!0 < (bytes1(storage_map_e[var_a])));
        require(!(uint32(bytes1(bytes1(bytes1(bytes1(storage_map_e[var_a])) * (bytes1(bytes1(storage_map_d[var_a])))))) + 0) > 0xffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint32(bytes1(bytes1(bytes1(bytes1(storage_map_e[var_a])) * (bytes1(bytes1(storage_map_d[var_a]))))) + 0) < storage_map_d[var_a]);
        var_a = keccak256(var_a);
        storage_map_f[uint32(bytes1(bytes1(bytes1(bytes1(storage_map_e[var_a])) * (bytes1(bytes1(storage_map_d[var_a]))))) + 0) / 0x08] = (uint32(var_k) * (0x0100 ** (0x04 * (uint32(bytes1(bytes1(bytes1(bytes1(storage_map_e[var_a])) * (bytes1(bytes1(storage_map_d[var_a]))))) + 0) % 0x08)))) | (~(0xffffffff * (0x0100 ** (0x04 * (uint32(bytes1(bytes1(bytes1(bytes1(storage_map_e[var_a])) * (bytes1(bytes1(storage_map_d[var_a]))))) + 0) % 0x08)))) & (storage_map_f[uint32(bytes1(bytes1(bytes1(bytes1(storage_map_e[var_a])) * (bytes1(bytes1(storage_map_d[var_a]))))) + 0) / 0x08]));
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000001);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_g[var_a] = 0x01 | (uint248(storage_map_g[var_a]));
        var_a = storage_map_d[var_a] >> 0x08;
        require(bytes1(storage_map_d[var_a]) < (storage_map_h[var_a]));
        var_a = keccak256(var_a) + 0x01;
        emit BattleVrfReady(address(storage_map_i[var_a]), arg0, storage_map_d[var_a] >> 0x08);
    }
    
    /// @custom:selector    0x17b2a049
    /// @custom:signature   playerBattles(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function playerBattles(address arg0) public view returns (uint32) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return uint32(storage_map_j[var_b]);
    }
    
    /// @custom:selector    0x73f88513
    /// @custom:signature   setFeeVault(address arg0, uint16 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    function setFeeVault(address arg0, uint16 arg1) public payable {
        require(arg0 == (address(arg0)));
        require(arg1 == (uint16(arg1)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        fee_vault = (address(arg0) | (uint80(fee_vault))) | (0x010000000000000000000000000000000000000000 * (uint16(arg1)));
    }
    
    /// @custom:selector    0xe104678f
    /// @custom:signature   playerBattlesRndsMapping(uint256 arg0, uint256 arg1) public view returns (uint32)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function playerBattlesRndsMapping(uint256 arg0, uint256 arg1) public view returns (uint32) {
        uint256 var_b = arg0;
        require(arg1 < storage_map_j[var_b]);
        return uint32(storage_map_l[arg1 / 0x08] / (0x0100 ** (0x04 * (arg1 % 0x08))));
    }
    
    /// @custom:selector    0x03e9e609
    /// @custom:signature   getRecord(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRecord(uint256 arg0) public view returns (bool) {
        uint256 var_m = arg0;
        require(!(bytes1(storage_map_m[var_m])) > 0x04);
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_m[var_m])) > 0x04);
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_m[var_m] / 0x0100)) > 0x01);
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_m[var_m] / 0x0100)) > 0x01);
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = 0x20 + (var_a + (0x20 * (storage_map_r[var_m])));
        require(!storage_map_r[var_m]);
        var_m = keccak256(var_m) + 0x05;
        require((var_a + 0x20) + (0x20 * (storage_map_r[var_m])) > (0x20 + (var_a + 0x20)));
        require(bytes1(storage_map_t[var_m]));
        require(bytes1(storage_map_t[var_m]) - ((storage_map_t[var_m] >> 0x01) < 0x20));
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + (0x20 + (((0x1f + (storage_map_t[var_m] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_t[var_m]));
        require(bytes1(storage_map_t[var_m]) - ((storage_map_t[var_m] >> 0x01) < 0x20));
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_t[var_m]) >> 0x01);
        require(0x1f < (storage_map_t[var_m] >> 0x01));
        var_m = keccak256(var_m) + 0x07;
        require((0x20 + var_a) + (storage_map_t[var_m] >> 0x01) > (0x20 + (0x20 + var_a)));
        require(var_a.length < 0x05);
        require(var_ae < 0x02);
        require(!0 < (var_as));
        return abi.encodePacked(0x20, var_a.length, var_bb, address(var_bc), var_bd, var_be, var_bf, address(var_bg), 0x0160, bytes1(var_bh), !(!var_bi), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (((var_a + 0x0180) + 0x20) - var_a), var_bj, var_bk);
    }
    
    /// @custom:selector    0x3ccfd60b
    /// @custom:signature   withdraw() public payable
    function withdraw() public payable {
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        (bool success, bytes memory ret0) = address(owner).transfer(address(this).balance);
        require(ret0.length == 0, "withdraw failed");
    }
    
    /// @custom:selector    0xaa6b9abe
    /// @custom:signature   setVRFConfig(uint16 arg0, uint32 arg1) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function setVRFConfig(uint16 arg0, uint32 arg1) public payable {
        require(arg0 == (uint16(arg0)));
        require(arg1 == (uint32(arg1)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        VRF_CALLBAK_GAS = (uint208(VRF_CALLBAK_GAS) | (uint224(0x01000000000000 * (uint16(arg0))))) | (0x010000000000000000 * (uint32(arg1)));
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
    
    /// @custom:selector    0x99777f87
    /// @custom:signature   startBattleByOperator(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function startBattleByOperator(uint256 arg0) public payable {
        address var_a = address(msg.sender);
        require(bytes1(storage_map_d[var_a]), "battle is not in ready state");
        var_a = arg0;
        require(storage_map_u[var_a], "battle is not in ready state");
        var_a = 0x01 + keccak256(var_a);
        require(address(storage_map_v[var_a]) - 0, "battle is not in ready state");
        var_a = arg0;
        require(!(bytes1(storage_map_d[var_a]) > 0x04), "battle is not in ready state");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_d[var_a]) == 0x01, "battle is not in ready state");
        var_a = arg0;
        storage_map_d[var_a] = 0x02 | (uint248(storage_map_d[var_a]));
        emit BattleStopped(arg0);
    }
    
    /// @custom:selector    0x6817031b
    /// @custom:signature   setVault(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setVault(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        vault = (address(arg0)) | (uint96(vault));
    }
    
    /// @custom:selector    0xc230b0d1
    /// @custom:signature   playerBattlesMapping(address arg0, uint32 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function playerBattlesMapping(address arg0, uint32 arg1) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(arg1 == (uint32(arg1)));
        address var_b = arg0;
        var_b = arg1;
        return storage_map_j[var_b];
    }
    
    /// @custom:selector    0x60794b48
    /// @custom:signature   Unresolved_60794b48(address arg0, bool arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_60794b48(address arg0, bool arg1) public pure {
        require(arg0 == (address(arg0)));
        require(arg1 == (bytes1(arg1)));
    }
    
    /// @custom:selector    0x4a042f0d
    /// @custom:signature   joinBattle(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function joinBattle(uint256 arg0) public payable {
        require(!(bytes1(STATE) > 0x01), "player already in");
        require(bytes1(STATE) == 0x01, "player already in");
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_d[var_a]) > 0x04), "player already in");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_d[var_a]) == 0x01, "player already in");
        var_a = arg0;
        require(bytes1(storage_map_d[var_a] / 0x01000000000000000000000000000000000000000000) > (storage_map_h[var_a]), "player already in");
        var_a = arg0;
        require(!(0 < (storage_map_u[var_a])), "player already in");
        var_a = arg0;
        require(0 < (storage_map_u[var_a]), "player already in");
        var_a = 0x01 + keccak256(var_a);
        require(address(storage_map_v[var_a]) - msg.sender, "player already in");
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff01, "player already in");
        var_a = arg0;
        address var_e = address(msg.sender);
        (bool success, bytes memory ret0) = address(storage_map_d[var_a] / 0x0100).Unresolved_dd62ed3e(var_e); // staticcall
        uint256 var_h = var_h + (uint248(ret0.length + 0x1f));
        require(!(((var_h + ret0.length) - var_h) < 0x20), "have to approve usage first");
        require(!(var_h.length < (storage_map_x[var_a])), "have to approve usage first");
        require(!address(vault));
        require(!address(fee_vault));
        require(uint16(fee_vault / 0x010000000000000000000000000000000000000000) == (uint16(fee_vault / 0x010000000000000000000000000000000000000000) * (storage_map_x[var_a]) / (storage_map_x[var_a])) | (!storage_map_x[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint16(fee_vault / 0x0100000000000000000000000000000000000000000000));
        require(!(storage_map_x[var_a] - (uint16(fee_vault / 0x010000000000000000000000000000000000000000) * (storage_map_x[var_a]) / (uint16(fee_vault / 0x0100000000000000000000000000000000000000000000)))) > (storage_map_x[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(storage_map_d[var_a] / 0x0100) - (address(STATE / 0x0100)));
        var_f = address(msg.sender);
        (bool success, bytes memory ret0) = address(storage_map_d[var_a] / 0x0100).Unresolved_23b872dd(var_f); // call
        var_h = var_h + (uint248(ret0.length + 0x1f));
        require(!((var_h + ret0.length) - var_h) < 0x20);
        require(var_h.length == var_h.length);
        var_g = address(msg.sender);
        (bool success, bytes memory ret0) = address(storage_map_d[var_a] / 0x0100).Unresolved_23b872dd(var_g); // call
        var_f = address(msg.sender);
        require(address(storage_map_d[var_a] / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(storage_map_d[var_a] / 0x0100).gasprice_bit_ether(var_f); // call
        var_f = address(msg.sender);
        require(address(storage_map_d[var_a] / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(storage_map_d[var_a] / 0x0100).gasprice_bit_ether(var_f); // call
        var_a = arg0;
        require(uint16(fee_vault / 0x010000000000000000000000000000000000000000) * (storage_map_x[var_a]) / (uint16(fee_vault / 0x0100000000000000000000000000000000000000000000)) == (storage_map_y[var_a]), "unexpected fee amount");
        var_a = arg0;
        storage_map_h[var_a] = (storage_map_h[var_a]) + 0x01;
        var_a = keccak256(var_a) + 0x01;
        storage_map_z[storage_map_h[var_a]] = (uint96(storage_map_z[storage_map_h[var_a]])) | msg.sender;
        var_a = arg0;
        var_f = 0x80;
        var_g = bytes1(storage_map_e[var_a]);
        (bool success, bytes memory ret0) = address(VRF_CALLBAK_GAS / 0x01000000000000000000000000).Unresolved_d291ba09(var_f, var_g); // call
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(address(storage_map_d[var_a] / 0x0100) - (address(STATE / 0x0100)));
        var_f = address(msg.sender);
        (bool success, bytes memory ret0) = address(storage_map_d[var_a] / 0x0100).gasprice_bit_ether(var_f); // call
        var_f = address(msg.sender);
        require(address(storage_map_d[var_a] / 0x0100).code.length);
        (bool success, bytes memory ret0) = address(storage_map_d[var_a] / 0x0100).gasprice_bit_ether(var_f); // call
    }
    
    /// @custom:selector    0x4971b0b3
    /// @custom:signature   Unresolved_4971b0b3(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4971b0b3(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_d[var_a]), CustomError_e2517d3f());
        var_a = address(arg1);
        require(bytes1(storage_map_d[var_a]), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_d[var_a] = 0x01 | (uint248(storage_map_d[var_a]));
        emit RoleGranted(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0xf05aca94
    /// @custom:signature   getBattlePlayers(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getBattlePlayers(uint256 arg0) public view returns (bytes memory) {
        uint256 var_a = arg0;
        uint256 var_c = 0x20 + (var_c + (0x20 * (storage_map_u[var_a])));
        require(!storage_map_u[var_a]);
        var_a = 0x01 + keccak256(var_a);
        require((var_c + 0x20) + (0x20 * (storage_map_u[var_a])) > (0x20 + (var_c + 0x20)));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   hasRole(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasRole(bytes32 arg0, address arg1) public view returns (bool) {
        require(arg1 == (address(arg1)));
        var_a = address(arg1);
        return !(!bytes1(storage_map_d[var_a]));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x3a1b306a
    /// @custom:signature   getBattleRnds(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getBattleRnds(uint256 arg0) public view returns (bytes memory) {
        uint256 var_a = arg0;
        uint256 var_c = 0x20 + (var_c + (0x20 * storage_map_d[var_a]));
        require(!storage_map_d[var_a]);
        var_a = keccak256(var_a);
        require((var_c + 0x20) + (0x20 * storage_map_d[var_a]) > (0x20 + (var_c + 0x20)));
        return abi.encodePacked(0x20, var_c.length);
    }
    
    /// @custom:selector    0x76319190
    /// @custom:signature   removeSupportedToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeSupportedToken(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(!0 < ownerb);
        require(0 < ownerb);
        var_c = 0x05;
        require(address(storage_map_ac[var_c]) - (address(arg0)));
        require(!(ownerb - 0x01) > ownerb);
        require((ownerb - 0x01) < ownerb);
        require(0 < ownerb);
        var_c = 0x05;
        storage_map_ac[var_c] = (address(storage_map_ad[var_c]) * 0x01) | (uint96(storage_map_ac[var_c]));
        require(ownerb);
        var_c = 0x05;
        storage_map_ae[ownerb + keccak256(var_c)] = uint96(storage_map_ae[ownerb + keccak256(var_c)]);
        ownerb = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + ownerb;
    }
    
    /// @custom:selector    0xc6255626
    /// @custom:signature   supportedTokens(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function supportedTokens(uint256 arg0) public view returns (address) {
        require(arg0 < ownerb);
        var_a = 0x05;
        return address(storage_map_ag[var_a]);
    }
    
    /// @custom:selector    0x2b409c20
    /// @custom:signature   vrfBattleMapping(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function vrfBattleMapping(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_j[var_b];
    }
    
    /// @custom:selector    0x4eeea2f2
    /// @custom:signature   Unresolved_4eeea2f2(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_4eeea2f2(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        STATE = (uint96(STATE)) | (0x0100 * (address(arg0)));
    }
    
    /// @custom:selector    0x870fa5c5
    /// @custom:signature   Unresolved_870fa5c5(uint16 arg0) public pure
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_870fa5c5(uint16 arg0) public pure {
        require(arg0 == (uint16(arg0)));
    }
    
    /// @custom:selector    0x7c01800d
    /// @custom:signature   playerRecords(address arg0) public view returns (uint32)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function playerRecords(address arg0) public view returns (uint32) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return uint32(storage_map_j[var_b]);
    }
    
    /// @custom:selector    0x6d69fcaf
    /// @custom:signature   addSupportedToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addSupportedToken(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        ownerb = ownerb + 0x01;
        ownerh = (address(arg0)) | (uint96(ownerh));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        require(address(arg0), CustomError_1e4fbdf7());
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0x34461067
    /// @custom:signature   records(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function records(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        require(bytes1(storage_map_ai[var_b]));
        require(bytes1(storage_map_ai[var_b]) - ((storage_map_ai[var_b] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + (0x20 + (((0x1f + (storage_map_ai[var_b] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_ai[var_b]));
        require(bytes1(storage_map_ai[var_b]) - ((storage_map_ai[var_b] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_ai[var_b]) >> 0x01);
        require(0x1f < (storage_map_ai[var_b] >> 0x01));
        var_b = keccak256(var_b) + 0x07;
        require((0x20 + var_d) + (storage_map_ai[var_b] >> 0x01) > (0x20 + (0x20 + var_d)));
        require(bytes1(storage_map_j[var_b]) < 0x05);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_j[var_b] / 0x0100) < 0x02);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(bytes1(storage_map_j[var_b]), bytes1(storage_map_j[var_b] / 0x0100), address(storage_map_j[var_b] / 0x010000), storage_map_aj[var_b], storage_map_ak[var_b], storage_map_al[var_b], address(storage_map_am[var_b]), bytes1(storage_map_an[var_b]), !(!bytes1(storage_map_an[var_b] / 0x0100)), 0x0140, var_d.length);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        uint256 var_a = arg0;
        return storage_map_h[var_a];
    }
    
    /// @custom:selector    0xb9a028b6
    /// @custom:signature   Unresolved_b9a028b6(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_b9a028b6(uint256 arg0, address arg1, uint256 arg2, bool arg3, uint256 arg4) public payable {
        require(arg0 < 0x02);
        require(arg1 == (address(arg1)));
        require(arg3 == (bytes1(arg3)));
        require(!arg4 > 0xffffffffffffffff);
        require(!(arg4) > 0xffffffffffffffff);
        require(!(0 < ownerb), "Token not supported");
        require(0 < ownerb, "Token not supported");
        var_a = 0x05;
        require(address(storage_map_v[var_a]) - (address(arg1)), "Token not supported");
        require(0x01, "Token not supported");
        require(!(bytes1(STATE) > 0x01), "rnd count is too large");
        require(bytes1(STATE) == 0x01, "rnd count is too large");
        require(!(bytes1(arg3) > (uint16(VRF_CALLBAK_GAS / 0x0100000000))), "rnd count is too large");
        address var_c = address(msg.sender);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_dd62ed3e(var_c); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), "have to approve usage first");
        require(!(var_g.length < arg2), "have to approve usage first");
        require(!address(vault));
        require(!address(fee_vault));
        require(uint16(fee_vault / 0x010000000000000000000000000000000000000000) == ((uint16(fee_vault / 0x010000000000000000000000000000000000000000) * arg2) / arg2) | !arg2);
        require(uint16(fee_vault / 0x0100000000000000000000000000000000000000000000));
        require(!(arg2 - ((uint16(fee_vault / 0x010000000000000000000000000000000000000000) * arg2) / (uint16(fee_vault / 0x0100000000000000000000000000000000000000000000)))) > arg2);
        require(address(arg1) - (address(STATE / 0x0100)));
        var_d = address(msg.sender);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_23b872dd(var_d); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == var_g.length);
        var_e = address(msg.sender);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_23b872dd(var_e); // call
        var_d = address(msg.sender);
        require(address(arg1).code.length);
        (bool success, bytes memory ret0) = address(arg1).gasprice_bit_ether(var_d); // call
        var_d = address(msg.sender);
        require(address(arg1).code.length);
        (bool success, bytes memory ret0) = address(arg1).gasprice_bit_ether(var_d); // call
        require(!0x01 > 0x04);
        var_h = 0x01;
        require(!arg0 > 0x01);
        var_g = var_g + (0x20 + (((0x1f + (arg4)) / 0x20) * 0x20));
        require(!var_g.length > 0x04);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = (var_g.length * 0x01) | (uint248(storage_map_d[var_a]));
        require(!(var_y) > 0x01);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_a] = (var_y * 0x0100) | (uint248(storage_map_d[var_a]));
        storage_map_d[var_a] = (address(var_z) * 0x010000) | (uint96(storage_map_d[var_a]));
        storage_map_h[var_a] = var_aa;
        storage_map_e[var_a] = var_ab;
        storage_map_x[var_a] = var_ac;
        storage_map_ao[var_a] = (address(var_ad)) | (uint96(storage_map_ao[var_a]));
        storage_map_g[var_a] = var_ae;
        uint256 var_a = keccak256(var_a) + 0x05;
        require(!var_ae);
        require(!((var_af + 0x20) + (0x20 * (var_ag))) > (var_af + 0x20));
        require(!(keccak256(var_a) + (storage_map_g[var_a])) > keccak256(var_a));
        storage_map_ap[var_a] = (0x0100 * (var_ah)) | (uint240(storage_map_ap[var_a]) | (bytes1(var_ai)));
        require(!(var_aj) > 0xffffffffffffffff);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_aq[var_a]));
        require(bytes1(storage_map_aq[var_a]) - ((storage_map_aq[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_aq[var_a] >> 0x01) > 0x1f);
        var_a = keccak256(var_a) + 0x07;
        require(!(var_aj) < 0x20);
        require(!(keccak256(var_a) + ((var_aj + 0x1f) >> 0x05)) < (keccak256(var_a) + (((storage_map_aq[var_a] >> 0x01) + 0x1f) >> 0x05)));
        require((var_aj > 0x1f) == 0x01);
        var_a = keccak256(var_a) + 0x07;
        require(!0 < (uint248(var_aj)));
        require(!(uint248(var_aj)) < (var_aj));
        storage_map_d[var_a] = (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (bytes1(var_aj << 0x03)))) & (var_ak);
        storage_map_aq[var_a] = (var_aj << 0x01) + 0x01;
        var_a = msg.sender;
        require(!(uint32(storage_map_d[var_a]) + 0x01) > 0xffffffff);
        var_a = msg.sender;
        storage_map_d[var_a] = (uint32(storage_map_d[var_a] + 0x01)) | (uint224(storage_map_d[var_a]));
        require(!(uint32(storage_map_d[var_a]) + 0x01) > 0xffffffff);
        var_a = uint32(storage_map_d[var_a] + 0x01);
        storage_map_d[var_a] = ownerf;
        require(!bytes1(arg3));
        uint256 var_al = 0x80;
        (bool success, bytes memory ret0) = address(VRF_CALLBAK_GAS / 0x01000000000000000000000000).Unresolved_d291ba09(var_al); // call
        if (arg0 < 0x02) {
            emit RecordCreated(address(msg.sender), ownerf, arg0, arg2, 0x80, (arg4));
            require(arg0 < 0x02);
            ownerf = var_h + ownerf;
            require(ownerf + 0x01);
        }
        require(address(arg1) - (address(STATE / 0x0100)));
        var_d = address(msg.sender);
        var_e = address(this);
        var_i = arg2;
        (bool success, bytes memory ret0) = address(arg1).transferFrom(var_d, var_e, var_i); // call
        var_d = address(msg.sender);
        var_e = address(this);
        var_i = arg2;
        require(address(arg1).code.length);
        (bool success, bytes memory ret0) = address(arg1).transferFrom(var_d, var_e, var_i); // call
        require(0, "Token not supported");
    }
    
    /// @custom:selector    0x8e6807f8
    /// @custom:signature   startBattle(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function startBattle(uint256 arg0) public payable {
        uint256 var_a = arg0;
        require(storage_map_u[var_a], "not the battle owner");
        var_a = 0x01 + keccak256(var_a);
        require(address(storage_map_v[var_a]) == msg.sender, "not the battle owner");
        var_a = arg0;
        require(!(bytes1(storage_map_d[var_a]) > 0x04), "battle is not ready");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_d[var_a]) == 0x01, "battle is not ready");
        var_a = arg0;
        storage_map_d[var_a] = 0x02 | (uint248(storage_map_d[var_a]));
        emit BattleStarted(arg0);
    }
    
    /// @custom:selector    0x066ccef1
    /// @custom:signature   fulfillRecordRandomWords(uint256 arg0, uint256[] arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function fulfillRecordRandomWords(uint256 arg0, uint256[] arg1) public payable {
        require(!arg1 > 0xffffffffffffffff);
        require(!(((arg1) > 0xffffffffffffffff)), "Only the Supra Router can call this function.");
        require(!((((var_c + (uint248((((arg1) << 0x05) + 0x3f)))) > 0xffffffffffffffff) | ((var_c + (uint248((((arg1) << 0x05) + 0x3f)))) < var_c))), "Only the Supra Router can call this function.");
        uint256 var_c = var_c + (uint248((arg1 << 0x05) + 0x3f));
        require(!((((0x04 + arg1) + 0x20) < (0x20 + ((0x04 + arg1) + ((arg1) << 0x05))))), "Only the Supra Router can call this function.");
        require(msg.sender == (address((VRF_CALLBAK_GAS / 0x01000000000000000000000000))), "Only the Supra Router can call this function.");
        var_a = storage_map_d[var_a];
        storage_map_g[var_a] = var_c.length;
        var_a = keccak256(var_a) + 0x05;
        require(!var_c.length);
        require(!((var_c + 0x20) + (0x20 * var_c.length)) > (var_c + 0x20));
        require(!(keccak256(var_a) + (storage_map_g[var_a])) > keccak256(var_a));
        var_a = storage_map_d[var_a];
        storage_map_ap[var_a] = 0x0100 | (uint248(storage_map_ap[var_a]));
        storage_map_d[var_a] = (uint248(storage_map_d[var_a])) | 0x02;
        require(bytes1((uint248(storage_map_d[var_a]) | 0x02) / 0x0100) < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        emit RecordVrfReady(address(storage_map_ao[var_a]), storage_map_d[var_a], bytes1((uint248(storage_map_d[var_a]) | 0x02) / 0x0100));
    }
    
    /// @custom:selector    0x5c413fa8
    /// @custom:signature   playerRecordsMapping(address arg0, uint32 arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint32", "bytes4", "int32"]
    function playerRecordsMapping(address arg0, uint32 arg1) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        require(arg1 == (uint32(arg1)));
        address var_b = arg0;
        var_b = arg1;
        return storage_map_j[var_b];
    }
    
    /// @custom:selector    0x6dd0ce7a
    /// @custom:signature   getBattle(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getBattle(uint256 arg0) public view returns (bool) {
        uint256 var_m = arg0;
        require(!(bytes1(storage_map_m[var_m])) > 0x04);
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_m[var_m])) > 0x04);
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = 0x20 + (var_a + (0x20 * (storage_map_n[var_m])));
        require(!storage_map_n[var_m]);
        var_m = keccak256(var_m) + 0x01;
        require((var_a + 0x20) + (0x20 * (storage_map_n[var_m])) > (0x20 + (var_a + 0x20)));
        require(bytes1(storage_map_as[var_m]));
        require(bytes1(storage_map_as[var_m]) - ((storage_map_as[var_m] >> 0x01) < 0x20));
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + (0x20 + (((0x1f + (storage_map_as[var_m] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_as[var_m]));
        require(bytes1(storage_map_as[var_m]) - ((storage_map_as[var_m] >> 0x01) < 0x20));
        var_m = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_as[var_m]) >> 0x01);
        require(0x1f < (storage_map_as[var_m] >> 0x01));
        var_m = keccak256(var_m) + 0x08;
        require((0x20 + var_a) + (storage_map_as[var_m] >> 0x01) > (0x20 + (0x20 + var_a)));
        require(var_a.length < 0x05);
        require(!0 < (var_ak));
        return abi.encodePacked(0x20, var_a.length, address(var_bb), bytes1(var_bc), 0x0160, bytes1(var_bd), var_be, var_bf, !(!var_bg), var_bh, address(var_bi), 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 + (((var_a + 0x0180) + 0x20) - var_a), var_bj, var_bk);
    }
    
    /// @custom:selector    0x0b5cec95
    /// @custom:signature   setRedeemToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRedeemToken(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        ownert = (address(arg0)) | (uint96(ownert));
    }
    
    /// @custom:selector    0xc9c8e5ed
    /// @custom:signature   vrfRecordMapping(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function vrfRecordMapping(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_j[var_b];
    }
    
    /// @custom:selector    0x89476069
    /// @custom:signature   withdrawToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawToken(address arg0) public payable {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), CustomError_118cdaa7());
        var_b = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "out of balance in contract");
        require(var_c.length > 0, "out of balance in contract");
        address var_e = address(owner);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_e); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "withdraw failed");
        require(var_c.length == var_c.length, "withdraw failed");
        require(var_c.length, "withdraw failed");
    }
    
    /// @custom:selector    0x606d2e96
    /// @custom:signature   battles(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function battles(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        require(bytes1(storage_map_au[var_b]));
        require(bytes1(storage_map_au[var_b]) - ((storage_map_au[var_b] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + (0x20 + (((0x1f + (storage_map_au[var_b] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_au[var_b]));
        require(bytes1(storage_map_au[var_b]) - ((storage_map_au[var_b] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_au[var_b]) >> 0x01);
        require(0x1f < (storage_map_au[var_b] >> 0x01));
        var_b = keccak256(var_b) + 0x08;
        require((0x20 + var_d) + (storage_map_au[var_b] >> 0x01) > (0x20 + (0x20 + var_d)));
        require(bytes1(storage_map_j[var_b]) < 0x05);
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(bytes1(storage_map_j[var_b]), address(storage_map_j[var_b] / 0x0100), bytes1(storage_map_j[var_b] / 0x01000000000000000000000000000000000000000000), bytes1(storage_map_ak[var_b]), storage_map_al[var_b], storage_map_am[var_b], !(!bytes1(storage_map_av[var_b])), storage_map_an[var_b], address(storage_map_ai[var_b]), 0x0140, var_d.length);
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        var_a = address(msg.sender);
        require(bytes1(storage_map_d[var_a]), CustomError_e2517d3f());
        var_a = address(arg1);
        require(!(bytes1(storage_map_d[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_d[var_a] = uint248(storage_map_d[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   renounceRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function renounceRole(bytes32 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(msg.sender == (address(arg1)), CustomError_6697b232());
        var_b = address(arg1);
        require(!bytes1(storage_map_j[var_b]));
        var_b = address(arg1);
        storage_map_j[var_b] = uint248(storage_map_j[var_b]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
}