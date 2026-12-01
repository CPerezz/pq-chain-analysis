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
    uint256 public constant authorizer = 597747338630935943661720556626588286799775825736;
    uint256 public constant RULE = 86092199290958124674552285204571285682793936277141655867416205053758141339102;
    uint256 public constant unresolved_61d027b3 = 994286545366595624489347436639269951988362518042;
    bytes public constant unresolved_715018a6 = 3c6b4b28;
    uint256 public constant unresolved_fc0c546a = 93088034522097944225242132241466185394432240614;
    
    uint256 store_e; // storage slot: 0x00
    address public unresolved_8da5cb5b; // storage slot: 0x01
    bytes32 store_d; // storage slot: 0x01
    address store_c; // storage slot: 0x02
    bytes32 store_b; // storage slot: 0x02
    
    mapping(uint256 => bytes32) storage_map_f; // storage slot: 0x03
    
    error CustomError_00000000();
    event Event_8be0079c();
    event OwnershipTransferStarted(address, address);
    event Paid(bytes32, address, uint256);
    event PauseChanged(bool);
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public payable {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_b = store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff | 0x010000000000000000000000000000000000000000 * arg0;
        emit PauseChanged(arg0);
    }
    
    /// @custom:selector    0x50539e9e
    /// @custom:signature   Unresolved_50539e9e(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_50539e9e(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public view returns (uint256) {
        require(true);
        uint256 var_i = 0x0100 + var_i;
        return keccak256(memory[0:0x3c]);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return uint8(store_b / 0x010000000000000000000000000000000000000000);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   Unresolved_79ba5097() public payable
    function Unresolved_79ba5097() public payable {
        require(msg.sender == store_c, CustomError_118cdaa7());
        store_b = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
        store_d = var_b | store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, var_b);
    }
    
    /// @custom:selector    0xc5fc4dd1
    /// @custom:signature   Unresolved_c5fc4dd1(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c5fc4dd1(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg3 + 0x1f);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(store_e - 0x02, CustomError_3ee5aeb5());
        store_e = 0x02;
        if (uint8(store_b / 0x010000000000000000000000000000000000000000) && uint8(store_b / 0x010000000000000000000000000000000000000000)) {
            require(uint8(store_b / 0x010000000000000000000000000000000000000000), CustomError_3c6b4b28());
            require(!uint8(store_b / 0x010000000000000000000000000000000000000000), CustomError_3c6b4b28());
            uint256 var_i = 0x0100 + var_i;
            if (var_p <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                require(memory[0x20]);
            } else {
                if (0x03 <= 0x03) {
                    if (0x03 <= 0x03) {
                        if (0x03 <= 0x03) {
                            require(0x03 > 0x03, CustomError_d78bce0c());
                            revert CustomError_fce698f7();
                        }
                        revert CustomError_f645eedf();
                    }
                    require(0 == 0x68b3eaed7305ab80140a9b5ebc06a028acb87f48, CustomError_3c6b4b28());
                    storage_map_f[arg0] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_f[arg0];
                    (bool success, bytes memory ret0) = address(0x104e363ac6521e55a24ae724855362acec3febe6).Unresolved_70a08231(0xae2959c6f14e6fd977e264c796dad45f92de1e1a, var_aa); // staticcall
                    require(success);
                    uint256 var_i = var_i + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_i + ret0.length - var_i >= 0x20);
                    (bool success, bytes memory ret0) = address(0x104e363ac6521e55a24ae724855362acec3febe6).Unresolved_23b872dd{ value: 0 }(msg.sender, 0xae2959c6f14e6fd977e264c796dad45f92de1e1a, arg1); // call
                    require(success);
                    require(!ret0.length, CustomError_5274afe7());
                    require(address(0x104e363ac6521e55a24ae724855362acec3febe6).code.length, CustomError_5274afe7());
                    if (var_l <= arg1 + var_l) {
                        (bool success, bytes memory ret0) = address(0x104e363ac6521e55a24ae724855362acec3febe6).Unresolved_70a08231(0xae2959c6f14e6fd977e264c796dad45f92de1e1a); // staticcall
                        require(success);
                        uint256 var_i = var_i + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_i + ret0.length - var_i >= 0x20);
                        require(var_l == arg1 + var_l, CustomError_3c6b4b28());
                        emit Paid(arg0, msg.sender, arg1);
                        store_e = 0x01;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xe30c3978
    /// @custom:signature   Unresolved_e30c3978() public view returns (address)
    function Unresolved_e30c3978() public view returns (address) {
        return store_c;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_b = arg0 | store_b & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OwnershipTransferStarted(unresolved_8da5cb5b, arg0);
    }
    
    /// @custom:selector    0x3fae803d
    /// @custom:signature   usedOrders(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedOrders(bytes32 arg0) public view returns (bool) {
        return storage_map_f[arg0].field_0;
    }
}