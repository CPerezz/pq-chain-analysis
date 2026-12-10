// heimdall 0.9.2 decompile of 0xa4e3a9651113047803eb447947ad750b0165c394, runtime code at block 26,590,000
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
    address public treasury;
    mapping(bytes32 => bytes32) storage_map_h;
    bytes32 store_a;
    uint256 public quorum;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public epoch;
    mapping(bytes32 => bytes32) storage_map_i;
    uint256 public depositFee;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_k;
    bytes32 store_d;
    
    event Event_19d9f4c7();
    error SafeERC20FailedOperation(address);
    event FeeUpdated(uint256, uint256);
    event Event_106602fb();
    
    /// @custom:selector    0x2c19cfca
    /// @custom:signature   Unresolved_2c19cfca(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2c19cfca(uint256 arg0, address arg1) public pure {
        require(arg1 == (address(arg1)));
    }
    
    /// @custom:selector    0x5b69a7d8
    /// @custom:signature   oracles(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function oracles(uint256 arg0) public view returns (address) {
        require(arg0 < store_a);
        var_a = 0x04;
        return address(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0x2f58919d
    /// @custom:signature   Unresolved_2f58919d(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_2f58919d(uint256 arg0, uint256 arg1) public {
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!quorum);
        require(!bytes1(store_d));
        store_d = 0x01 | (uint248(store_d));
        uint256 var_e = 0x80 + var_e;
        require(arg1 == quorum);
        var_e = var_e + 0xc0;
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!((arg1 + 0x20) + ((arg1 + 0x20) + 0)) > 0xffffffffffffffff);
        var_e = var_e + (0x20 + (((0x1f + ((arg1 + 0x20) + ((arg1 + 0x20) + 0))) / 0x20) * 0x20));
        require(0x41 - var_e.length);
        require(!(var_s) > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0);
        require(!0x03 > 0x03);
        require(0x03);
        require(!0 > 0);
        uint256 var_t = 0;
        var_v = 0x05;
        require(bytes1(storage_map_f[var_t]));
        require(!(0x03 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x03 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x03 > 0x03), CustomError_d78bce0c());
        require(0, CustomError_d78bce0c());
        require(var_v);
        if (address(var_ae)) {
        }
        depositFee = arg0;
        require(epoch + 0x01);
        epoch = 0x01 + epoch;
        emit FeeUpdated(0x01 + epoch, arg0);
        store_d = uint248(store_d);
        require(quorum);
    }
    
    /// @custom:selector    0x995ed0a8
    /// @custom:signature   Unresolved_995ed0a8(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_995ed0a8(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xa97e5c93
    /// @custom:signature   isOracle(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOracle(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_h[var_b]));
    }
    
    /// @custom:selector    0x3cb352b3
    /// @custom:signature   digest(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function digest(bytes32 arg0) public view returns (uint256) {
        uint256 var_g = var_g + 0xc0;
        return keccak256(var_n);
    }
    
    /// @custom:selector    0xf11b8188
    /// @custom:signature   assets(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function assets(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return abi.encodePacked(!(!bytes1(storage_map_h[var_b])), bytes1(storage_map_h[var_b] / 0x0100), bytes1(storage_map_h[var_b] / 0x010000));
    }
    
    /// @custom:selector    0xeb2243f8
    /// @custom:signature   deposit(address arg0, bytes32 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function deposit(address arg0, bytes32 arg1, uint256 arg2) public payable {
        require(arg0 == (address(arg0)));
        require(!quorum);
        require(!bytes1(store_d));
        store_d = 0x01 | (uint248(store_d));
        address var_a = address(arg0);
        require(bytes1(storage_map_i[var_a]));
        require(!(bytes1(var_g) - (bytes1(var_h))) > 0xff);
        require(bytes1(var_g - (var_h)));
        require(0x0a);
        require(0);
        require(!arg1);
        require(!(arg2 / 0) > 0);
        require((arg2 / 0) > 0xffffffffffffffff);
        require(!(arg2 / 0) > 0xffffffffffffffff);
        require(!address(arg0));
        require(!depositFee > (0 + depositFee));
        require(msg.value == (0 + depositFee));
        require(!address(arg0));
        address var_k = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_k); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        address var_l = address(msg.sender);
        var_c = 0x84 + var_c;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_l); // call
        require(!ret0.length, CustomError_5274afe7());
        require(!(!address(arg0).code.length), CustomError_5274afe7());
        require(!var_c.length > (arg2 + var_c.length));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_s = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_s); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (arg2 + var_c.length));
        require(!depositFee);
        (bool success, bytes memory ret0) = address(treasury).transfer(depositFee);
        require(ret0.length == 0);
        emit Event_19d9f4c7(address(arg0), msg.sender, arg1, uint64(arg2 / 0));
        store_d = uint248(store_d);
        emit Event_19d9f4c7(address(arg0), msg.sender, arg1, uint64(arg2 / 0));
        store_d = uint248(store_d);
        require(!(!0x01 == var_a), CustomError_5274afe7());
        require(0);
        require(!(arg2 / 0) > 0);
        require((arg2 / 0) > 0);
        if (0x0a == 0x01) {
            if (0x01) {
                require(0x0a == 0x01);
            }
            require(0x01);
            require(0x0a == 0x02);
            require(!(bytes1(var_g - (var_h))) > 0xff);
            require(!((0x0a < 0x0b) & (bytes1(var_g - (var_h)) < 0x4e)) | ((0x0a < 0x0133) & (bytes1(var_g - (var_h)) < 0x20)));
            require(!(bytes1(var_g - (var_h))) > 0x01);
            require(!0x0a > 0x1999999999999999999999999999999999999999999999999999999999999999);
        }
        require(!0x01 > 0x1999999999999999999999999999999999999999999999999999999999999999);
        require(quorum);
    }
    
    /// @custom:selector    0xa6d68ecd
    /// @custom:signature   released(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function released(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_h[var_b]));
    }
    
    /// @custom:selector    0xd312998f
    /// @custom:signature   registerAsset(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function registerAsset(address arg0) public {
        require(arg0 == (address(arg0)));
        require(!quorum);
        require(!bytes1(store_d));
        store_d = 0x01 | (uint248(store_d));
        require(!address(arg0).code.length);
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        uint256 var_b = var_b + (uint248(ret0.length + 0x1f));
        require(!((var_b + ret0.length) - var_b) < 0x20);
        require(var_b.length == (bytes1(var_b.length)));
        require(!(bytes1(var_b.length)) > 0x4d);
        require(bytes1(var_b.length) > 0x08);
        var_b = var_b + 0x60;
        address var_f = address(arg0);
        storage_map_k[var_f] = (uint248(uint240(storage_map_k[var_f]) | (var_b.length) | (0x0100 * (bytes1(var_h))))) | (0x010000 * (bytes1(var_i)));
        emit Event_106602fb(address(arg0), bytes1(var_b.length), 0x08);
        store_d = uint248(store_d);
        var_b = var_b + 0x60;
        var_f = address(arg0);
        storage_map_k[var_f] = (uint248(uint240(storage_map_k[var_f]) | (var_b.length) | (0x0100 * (bytes1(var_h))))) | (0x010000 * (bytes1(var_i)));
        emit Event_106602fb(address(arg0), bytes1(var_b.length), bytes1(var_b.length));
        store_d = uint248(store_d);
        require(quorum);
    }
    
    /// @custom:selector    0x1794bb3c
    /// @custom:signature   Unresolved_1794bb3c(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1794bb3c(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}