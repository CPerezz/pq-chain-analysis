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
    uint256 store_i; // storage slot: 0x00
    uint256 store_b; // storage slot: 0x02
    uint256 store_c; // storage slot: 0x03
    bytes32 store_e; // storage slot: 0x04
    bytes32 store_f; // storage slot: 0x05
    bytes32 store_d; // storage slot: 0x06
    bytes32 store_g; // storage slot: 0x07
    bytes32 store_h; // storage slot: 0x0a
    address public getPubKey; // storage slot: 0x0b
    
    event Deposited(address, uint256, uint256);
    
    /// @custom:selector    0x12065fe0
    /// @custom:signature   getBalance() public view returns (uint256)
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    /// @custom:selector    0x136439dd
    /// @custom:signature   pause(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pause(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(msg.sender == 0x96996f233c8449246c1f744d34f3e323bc5d87f3);
        store_b = block.timestamp;
        require(arg0 <= 0x093a80);
        if (arg0 != 0) {
            store_c = arg0;
        }
    }
    
    /// @custom:selector    0x9c9de1b7
    /// @custom:signature   resetWithdrawalLimit() public
    function resetWithdrawalLimit() public {
        if (store_d <= store_d + 0x015180) {
            require(store_d + 0x015180 < block.timestamp);
            store_e = store_f;
            store_d = block.timestamp;
        }
    }
    
    /// @custom:selector    0x046f7da2
    /// @custom:signature   Unresolved_046f7da2() public
    function Unresolved_046f7da2() public {
        require(msg.sender == 0x96996f233c8449246c1f744d34f3e323bc5d87f3);
        store_b = 0;
    }
    
    /// @custom:selector    0x11bd1621
    /// @custom:signature   Unresolved_11bd1621(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_11bd1621(uint256 arg0) public pure {
        revert();
    }
    
    /// @custom:selector    0x8b93f545
    /// @custom:signature   Unresolved_8b93f545(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8b93f545(uint256 arg0) public {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
            uint256 var_a = var_a + ((msg.data[0x04 + arg0] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] <= 0x04 + (msg.data.length - 0x04));
            uint256 var_c = msg.data[0x04 + arg0 + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0]];
            require(msg.sender == 0x96996f233c8449246c1f744d34f3e323bc5d87f3);
            if (store_g <= store_g + 0xed4e00) {
                require(store_g + 0xed4e00 <= block.timestamp);
                require(address(keccak256(memory[0x20 + var_a:0x20 + var_a + var_e])), "Validation: Invalid recovered address");
                if (var_e <= 0xffffffffffffffff && (store_h & 0x01) - (store_h / 0x02 < 0x20)) {
                    if (var_e > 0x1f == 0x01) {
                        if ((var_e & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_e) {
                            store_h[0] = var_c & ~(type(uint256).max >> 0x08 * (var_e & 0x1f));
                        }
                        store_h = var_e * 0x02 + 0x01;
                    } else {
                        if (!var_e) {
                            store_h = 0 & ~(type(uint256).max >> 0x08 * var_e) | 0x02 * var_e;
                        } else {
                            store_h = var_c & ~(type(uint256).max >> 0x08 * var_e) | 0x02 * var_e;
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb6b55f25
    /// @custom:signature   Unresolved_b6b55f25(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_b6b55f25(uint256 arg0) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        if (store_b <= store_b + store_c) {
            require(store_b + store_c < block.timestamp, "Contract is paused");
            require(store_i - 0x02, "ReentrancyGuard: reentrant call");
            store_i = 0x02;
            require(arg0 > 0, "User ID must be greater than 0");
            emit Deposited(msg.sender, msg.value, arg0);
            store_i = 0x01;
        }
    }
    
    /// @custom:selector    0xb70f307c
    /// @custom:signature   Unresolved_b70f307c(uint256 arg0, address arg1, bool arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_b70f307c(uint256 arg0, address arg1, bool arg2) public pure {
        if (!msg.value && 0x04 + (msg.data.length - 0x04) - 0x04 >= 0x80) {
            require(true);
            require(arg2 == uint8(arg2));
        }
        revert();
    }
    
    /// @custom:selector    0xc1678cd8
    /// @custom:signature   Unresolved_c1678cd8(uint256 arg0) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c1678cd8(uint256 arg0) public pure {
        revert();
    }
}