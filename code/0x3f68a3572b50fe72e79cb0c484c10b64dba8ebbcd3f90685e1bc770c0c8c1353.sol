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
    uint256 public constant unresolved_2a6c53ec = 457919421558543735064184434140620338606145941753;
    uint256 public constant unresolved_5259248f = 883275556866884451504728852161522589447995693150;
    
    bytes32 store_d; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0xfc00000000000000000000000000000000000000000000000000000000000000
    bytes32 store_b; // storage slot: 0xfd00000000000000000000000000000000000000000000000000000000000000 + address(address(arg6))
    bytes32 store_e; // storage slot: 0xfd00000000000000000000000000000000000000000000000000000000000000 + address(address(arg0))
    bytes32 store_f; // storage slot: 0xfc00000000000000000000000000000000000000000000000000000000000000 + address(msg.sender)
    uint256 store_a; // storage slot: 0xfc00000000000000000000000000000000000000000000000000000000000000 + address(address(arg0))
    
    error CustomError_00000000();
    event OperatorSet(address, bool);
    
    /// @custom:selector    0x6d70f7ae
    /// @custom:signature   isOperator(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isOperator(address arg0) public view returns (address) {
        require(0x24 == msg.data.length, CustomError_05());
        require(true, CustomError_05());
        return store_a;
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, address arg5) public view returns (uint256) {
        if (0x40 != arg1) {
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        } else {
            if (0x82 == arg2) {
                if (!(0x0104 == msg.data.length | 0xe6 == msg.data.length)) {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                } else {
                    if (0 != arg5) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        require(block.timestamp <= arg5, CustomError_f1());
                        require(store_b, CustomError_06());
                        if (!0) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            if (!store_c) {
                                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                            } else {
                                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                            }
                        }
                    }
                }
            } else {
                if (0x42 == arg2) {
                    if (!(0xc4 == msg.data.length | 0xa6 == msg.data.length)) {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    } else {
                        if (0x01 != arg5) {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        } else {
                            if (!0) {
                                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                            } else {
                                if (!store_c) {
                                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                                } else {
                                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                                }
                            }
                        }
                    }
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            }
        }
    }
    
    /// @custom:selector    0x1f6eddba
    /// @custom:signature   Unresolved_1f6eddba(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1f6eddba(address arg0, uint256 arg1) public payable {
        require(0x44 == msg.data.length, CustomError_05());
        require(store_d == msg.sender);
        require(true, CustomError_05());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
        if (!((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success)) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            require((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success, CustomError_09());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            require((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success, CustomError_09());
        }
    }
    
    /// @custom:selector    0x34b73ef6
    /// @custom:signature   Unresolved_34b73ef6(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_34b73ef6(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable {
        require(0x40 == arg0, CustomError_05());
        require(arg2 <= msg.data.length, CustomError_05());
        require(arg1 == 0x60 + 0x20 * arg2, CustomError_05());
        require(msg.data.length == 0x84 + 0x40 * arg2, CustomError_05());
        require(arg2 == msg.data[0x04 + arg1], CustomError_05());
        require(store_d == msg.sender);
        uint256 var_e = 0x04 + arg1;
        if (0 < arg2) {
            require(address(msg.data[0x20 * 0 + (0x20 + 0x44)]) == msg.data[0x20 * 0 + (0x20 + 0x44)], CustomError_05());
            (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x9ab772204a845ae7192fc433b87055dc158a985e); // call
            (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x9ab772204a845ae7192fc433b87055dc158a985e); // call
            if ((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x9ab772204a845ae7192fc433b87055dc158a985e); // call
            }
            revert CustomError_09();
        }
    }
    
    /// @custom:selector    0x558a7297
    /// @custom:signature   Unresolved_558a7297(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_558a7297(address arg0, uint256 arg1) public payable {
        require(0x44 == msg.data.length, CustomError_05());
        require(store_d == msg.sender);
        require(true, CustomError_05());
        require(arg0, CustomError_06());
        require(arg1 <= 0x01, CustomError_05());
        store_a = arg1;
        emit OperatorSet(arg0, arg1);
    }
    
    /// @custom:selector    0x5f7510d2
    /// @custom:signature   Unresolved_5f7510d2(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5f7510d2(address arg0) public view returns (address) {
        require(0x24 == msg.data.length, CustomError_05());
        require(true, CustomError_05());
        return store_e;
    }
    
    /// @custom:selector    0x7546be62
    /// @custom:signature   Unresolved_7546be62(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7546be62(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x20 == arg0, CustomError_05());
        require(arg1 <= msg.data.length, CustomError_05());
        require(msg.data.length == 0x44 + 0x20 * arg1, CustomError_05());
        require(store_f, CustomError_06());
        if (0 < arg1) {
            require(msg.data[0x20 * 0 + (0x20 + 0x24)] <= 0xffffffffffffffff, CustomError_05());
            (bool success, bytes memory ret0) = address(0x5035d128ef482276aa3bcce4307fff8961ba30f9).fiverFiver_gwnqirj(); // call
            revert CustomError_1b();
        }
    }
    
    /// @custom:selector    0x758e963a
    /// @custom:signature   Unresolved_758e963a(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_758e963a(address arg0, uint256 arg1) public payable {
        require(0x44 == msg.data.length, CustomError_05());
        require(store_d == msg.sender);
        require(true, CustomError_05());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
        if (!((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success)) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            require((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success, CustomError_09());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            require((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success, CustomError_09());
        }
    }
    
    /// @custom:selector    0x7a1a6240
    /// @custom:signature   Unresolved_7a1a6240(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7a1a6240(address arg0, uint256 arg1) public payable {
        require(0x44 == msg.data.length, CustomError_05());
        require(store_d == msg.sender);
        require(true, CustomError_05());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x9ab772204a845ae7192fc433b87055dc158a985e); // call
        if (!((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success)) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x9ab772204a845ae7192fc433b87055dc158a985e); // call
            require((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success, CustomError_09());
            (bool success, bytes memory ret0) = address(arg0).Unresolved_095ea7b3(0x9ab772204a845ae7192fc433b87055dc158a985e); // call
            require((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success, CustomError_09());
        }
    }
    
    /// @custom:selector    0x9752ea12
    /// @custom:signature   Unresolved_9752ea12(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9752ea12(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public view {
        require(0x40 == arg0, CustomError_05());
        require(arg2 <= msg.data.length, CustomError_05());
        require(arg1 == 0x60 + 0x20 * arg2, CustomError_05());
        require(msg.data.length == 0x84 + 0x40 * arg2, CustomError_05());
        require(arg2 == msg.data[0x04 + arg1], CustomError_05());
        require(store_f, CustomError_06());
        require(0 >= arg2, CustomError_05());
    }
    
    /// @custom:selector    0x9ffae9d9
    /// @custom:signature   Unresolved_9ffae9d9(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_9ffae9d9(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(0x20 == arg0, CustomError_05());
        require(arg1 <= msg.data.length, CustomError_05());
        require(msg.data.length == 0x44 + 0x20 * arg1, CustomError_05());
        require(store_f, CustomError_06());
        if (0 < arg1) {
            require(msg.data[0x20 * 0 + (0x20 + 0x24)] <= type(uint256).max, CustomError_05());
            (bool success, bytes memory ret0) = address(0x9ab772204a845ae7192fc433b87055dc158a985e).fiverFiver_gwnqirj(); // call
            revert CustomError_1b();
        }
    }
    
    /// @custom:selector    0xb6f0a95e
    /// @custom:signature   Unresolved_b6f0a95e(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b6f0a95e(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable {
        require(0x40 == arg0, CustomError_05());
        require(arg2 <= msg.data.length, CustomError_05());
        require(arg1 == 0x60 + 0x20 * arg2, CustomError_05());
        require(msg.data.length == 0x84 + 0x40 * arg2, CustomError_05());
        require(arg2 == msg.data[0x04 + arg1], CustomError_05());
        require(store_d == msg.sender);
        uint256 var_e = 0x04 + arg1;
        if (0 < arg2) {
            require(address(msg.data[0x20 * 0 + (0x20 + 0x44)]) == msg.data[0x20 * 0 + (0x20 + 0x44)], CustomError_05());
            (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            if ((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            }
            revert CustomError_09();
        }
    }
    
    /// @custom:selector    0xd32d3659
    /// @custom:signature   Unresolved_d32d3659(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d32d3659(uint256 arg0, uint256 arg1, uint256 arg2, address arg3) public payable {
        require(0x40 == arg0, CustomError_05());
        require(arg2 <= msg.data.length, CustomError_05());
        require(arg1 == 0x60 + 0x20 * arg2, CustomError_05());
        require(msg.data.length == 0x84 + 0x40 * arg2, CustomError_05());
        require(arg2 == msg.data[0x04 + arg1], CustomError_05());
        require(store_d == msg.sender);
        uint256 var_e = 0x04 + arg1;
        if (0 < arg2) {
            require(address(msg.data[0x20 * 0 + (0x20 + 0x44)]) == msg.data[0x20 * 0 + (0x20 + 0x44)], CustomError_05());
            (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            if ((0x01 == 0x095ea7b300000000000000000000000000000000000000000000000000000000 | !ret0.length) & success) {
                (bool success, bytes memory ret0) = address(address(msg.data[0x20 * 0 + (0x20 + 0x44)])).Unresolved_095ea7b3(0x5035d128ef482276aa3bcce4307fff8961ba30f9); // call
            }
            revert CustomError_09();
        }
    }
}