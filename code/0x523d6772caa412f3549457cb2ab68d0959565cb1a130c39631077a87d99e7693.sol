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
    uint256 public constant ERC223_ID = 87264656169086856801109017008055312552708439590811444526477239461907166920704;
    
    bytes32 store_c; // storage slot: 0x00
    uint8 store_a; // storage slot: 0x00
    uint256 public spendNonce; // storage slot: 0x03
    uint256 public signerNum; // storage slot: 0x04
    
    mapping(address => uint8) storage_map_d; // storage slot: 0x01
    mapping(address => uint8) storage_map_f; // storage slot: 0x02
    
    event Initialized();
    event Spent(address, address, uint256);
    event Spent(address, uint256, address);
    
    /// @custom:selector    0xbba85f28
    /// @custom:signature   generateMessageToSign(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function generateMessageToSign(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256) {
        require(address(this) != arg0, "Destination cannot be this contract.");
        uint256 var_g = var_g + 0x9c;
        return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_i]);
    }
    
    /// @custom:selector    0x60b5bb3f
    /// @custom:signature   initialize(address[] arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function initialize(address[] arg0, uint256 arg1) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg0]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg0):0x20 + (0x04 + arg0) + 0x20 * msg.data[0x04 + arg0]];
        require(!store_a, "This contract has already been initialized.");
        if (0 >= var_e) {
            require(arg1 > 0, "SignerNum has to be greater than zero.");
            require(arg1 <= var_e, "SignerNum cannot be greater than owners.");
            signerNum = arg1;
            store_c = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_c;
            emit Initialized();
        } else {
            if (0 < var_e) {
                require(address(var_c) != 0, "Owner address cannot be zero address.");
                if (0 < var_e) {
                    require(!storage_map_d[address(var_c)].field_0, "Owners must be different address.");
                }
            }
        }
    }
    
    /// @custom:selector    0x0adcf464
    /// @custom:signature   Unresolved_0adcf464(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0adcf464(address arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg5]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + 0x20 * msg.data[0x04 + arg5]];
        require(address(this) != arg0, "Destination cannot be this contract.");
        uint256 var_a = 0x40 + var_a;
        require(var_p == signerNum, "Message was not signed by enough number of signers.");
        uint256 var_c = this.code[this.code.length:this.code.length + signerNum * 0x20];
        if (0 >= signerNum) {
            require(var_p == signerNum, "Invalid number of signer.");
            if (0 >= var_p) {
                if (0 >= var_p) {
                    spendNonce += 0x01;
                    if (0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee != arg2) {
                        require(arg2.code.length);
                        (bool success, bytes memory ret0) = address(arg2).Unresolved_a9059cbb{ value: 0 }(arg0); // call
                        require(success);
                        if (ret0.length != 0) {
                            require(ret0.length == 0x20);
                            require(var_z);
                            require(var_z, "Token transfer failed.");
                        }
                    } else {
                        require(arg1 <= address(this).balance, "Insufficient balance to send.");
                        payable(address(arg0)).transfer(arg1);
                        require(success, "Ether transfer failed.");
                    }
                    emit Spent(arg0, arg1, arg2);
                }
            } else {
                if (0 < var_p) {
                    require(address(var_c) != 0, "Invalid signature.");
                    if (0 < var_p) {
                        require(storage_map_d[address(var_c)].field_0, "Signer must be the owner.");
                        if (0 < var_p) {
                            require(!storage_map_f[address(var_c)].field_0, "Signing owners must be different.");
                        }
                    }
                }
            }
        } else {
            if (0 < var_p && (0 < var_p && 0 < var_p)) {
                uint256 var_a = 0x20 + var_a;
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_150b7a02(address arg0, address arg1, uint256 arg2, uint256 arg3) public pure returns (uint256) {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] > 0x04 + (msg.data.length - 0x04)));
        return 0x150b7a0200000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x158ef93e
    /// @custom:signature   Unresolved_158ef93e() public view returns (bool)
    function Unresolved_158ef93e() public view returns (bool) {
        return store_a;
    }
    
    /// @custom:selector    0x98ad68a7
    /// @custom:signature   Unresolved_98ad68a7(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_98ad68a7(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(arg3 <= 0x0100000000);
        require(0x04 + arg3 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg3] > 0x0100000000 | 0x20 + (0x04 + arg3) + msg.data[0x04 + arg3] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg4 <= 0x0100000000);
        require(0x04 + arg4 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg4] > 0x0100000000 | 0x20 + (0x04 + arg4) + msg.data[0x04 + arg4] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        uint256 var_a = var_a + (0x20 + 0x20 * msg.data[0x04 + arg5]);
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + 0x20 * msg.data[0x04 + arg5]];
        require(address(this) != arg0, "Destination cannot be this contract.");
        uint256 var_a = 0x40 + var_a;
        require(var_p == signerNum, "Message was not signed by enough number of signers.");
        uint256 var_c = this.code[this.code.length:this.code.length + signerNum * 0x20];
        if (0 >= signerNum) {
            require(var_p == signerNum, "Invalid number of signer.");
            if (0 >= var_p) {
                if (0 >= var_p) {
                    spendNonce += 0x01;
                    require(arg1.code.length);
                    (bool success, bytes memory ret0) = address(arg1).Unresolved_42842e0e{ value: 0 }(address(this)); // call
                    require(success);
                    emit Spent(arg0, arg1, arg2);
                }
            } else {
                if (0 < var_p) {
                    require(address(var_c) != 0, "Invalid signature.");
                    if (0 < var_p) {
                        require(storage_map_d[address(var_c)].field_0, "Signer must be the owner.");
                        if (0 < var_p) {
                            require(!storage_map_f[address(var_c)].field_0, "Signing owners must be different.");
                        }
                    }
                }
            }
        } else {
            if (0 < var_p && (0 < var_p && 0 < var_p)) {
                uint256 var_a = 0x20 + var_a;
                require(memory[0x20]);
            }
        }
    }
    
    /// @custom:selector    0xc0ee0b8a
    /// @custom:signature   Unresolved_c0ee0b8a(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_c0ee0b8a(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
    }
    
    /// @custom:selector    0xc1278cc5
    /// @custom:signature   Unresolved_c1278cc5(address arg0, uint256 arg1, address arg2, uint256 arg3) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_c1278cc5(address arg0, uint256 arg1, address arg2, uint256 arg3) public pure returns (uint256) {
        require(address(this) != arg0, "Destination cannot be this contract.");
        uint256 var_g = var_g + 0x9c;
        return keccak256(memory[var_g + 0x20:var_g + 0x20 + var_i]);
    }
    
    /// @custom:selector    0xf0b9e5ba
    /// @custom:signature   Unresolved_f0b9e5ba(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f0b9e5ba(address arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] > 0x04 + (msg.data.length - 0x04)));
        return 0xf0b9e5ba00000000000000000000000000000000000000000000000000000000;
    }
}