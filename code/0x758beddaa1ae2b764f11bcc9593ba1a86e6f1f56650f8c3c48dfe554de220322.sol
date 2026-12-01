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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_h; // storage slot: 0x00
    uint256 store_a; // storage slot: 0x01
    address public daoAdr; // storage slot: 0x04
    bytes32 store_g; // storage slot: 0x04
    address public defaultSigner; // storage slot: 0x05
    
    mapping(address => uint256) public unresolved_d1d3e6dc; // storage slot: 0x02
    mapping(address => uint8) storage_map_c; // storage slot: 0x03
    
    event Event_48fdc7e4();
    event Event_8be0079c();
    event WithdrawLog(address, uint256);
    
    /// @custom:selector    0x7f6664f9
    /// @custom:signature   claim3(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claim3(address arg0) public {
        require(true);
        require(store_a != 0x02, "ReentrancyGuard: reentrant call");
        store_a = 0x02;
        require(unresolved_d1d3e6dc[msg.sender], "user no balance can claim");
        unresolved_d1d3e6dc[msg.sender] = 0;
        payable(address(arg0)).transfer(unresolved_d1d3e6dc[msg.sender]);
        require(success);
        emit Event_48fdc7e4(msg.sender, arg0, unresolved_d1d3e6dc[msg.sender]);
        store_a = 0x01;
    }
    
    /// @custom:selector    0xc0bd1fc8
    /// @custom:signature   claimRecord(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function claimRecord(address arg0) public view returns (bool) {
        require(true);
        return storage_map_c[arg0].field_0;
    }
    
    /// @custom:selector    0x6411e284
    /// @custom:signature   setDaoAdr(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setDaoAdr(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
    }
    
    /// @custom:selector    0x2e1a7d4d
    /// @custom:signature   Unresolved_2e1a7d4d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2e1a7d4d(uint256 arg0) public {
        require(msg.sender == daoAdr, "caller is not the daoAdr");
        require(arg0 <= address(this).balance, "amount must be greater than balance");
        payable(address(daoAdr)).transfer(arg0);
        require(success);
        emit WithdrawLog(daoAdr, arg0);
    }
    
    /// @custom:selector    0x4c7a8554
    /// @custom:signature   Unresolved_4c7a8554(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_4c7a8554(address arg0, uint256 arg1, uint256 arg2) public {
        require(true);
        require(arg2 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg2] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & msg.data[0x04 + arg2] + 0x1f) + 0x1f);
            uint256 var_c = msg.data[0x04 + arg2 + 0x20:0x04 + arg2 + 0x20 + msg.data[0x04 + arg2]];
            require(store_a != 0x02, "ReentrancyGuard: reentrant call");
            store_a = 0x02;
            require(!storage_map_c[msg.sender].field_0, "user already cliam");
            if (0x41 != var_i) {
                if (0x1b <= ~(var_j >> 0xff) && 0x1b != uint8(0x1b + (var_j >> 0xff))) {
                    uint256 var_a = var_a + 0x20;
                    require(memory[0x20]);
                }
            } else {
                if (var_j <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                    uint256 var_a = var_a + 0x20;
                    require(memory[0x20]);
                } else {
                    if (0x03 <= 0x04) {
                        if (0x03 != 0) {
                            if (0x03 <= 0x04) {
                                require(0x03 != 0x01, "ECDSA: invalid signature");
                                if (0x03 <= 0x04) {
                                    require(0x03 != 0x02, "ECDSA: invalid signature length");
                                    require(0x03 > 0x04, "ECDSA: invalid signature 's' value");
                                }
                            }
                        } else {
                            if (defaultSigner == 0) {
                                revert("checkSign: signer is 0");
                            } else {
                                revert("checkSign: invalid signature");
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x71ebd8f9
    /// @custom:signature   Unresolved_71ebd8f9(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_71ebd8f9(uint256 arg0, uint256 arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xe3b1edac
    /// @custom:signature   Unresolved_e3b1edac(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_e3b1edac(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
            uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg0] << 0x05) + 0x1f);
            if (0 >= msg.data[0x04 + arg0]) {
                require(arg1 <= 0xffffffffffffffff);
                if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f) < var_a | var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x20 + (msg.data[0x04 + arg1] << 0x05) + 0x1f) > 0xffffffffffffffff)) {
                    if (0 >= msg.data[0x04 + arg1]) {
                        require(arg2 <= 0xffffffffffffffff);
                        require(msg.data.length > 0x04 + arg2 + 0x1f);
                    } else {
                        require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
                    }
                }
            } else {
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, "Ownable: caller is not the owner");
        require(arg0, "Ownable: new owner is the zero address");
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}