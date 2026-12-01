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
    uint256 public constant unresolved_04622c2e = 23046518817527148410340357155239948772061767353193950522624695484046314434711;
    bytes public constant unresolved_0c8bd670 = 0xBytes([83, 73, 71, 78, 69, 82, 83, 32, 77, 85, 83, 84, 32, 66, 69, 32, 73, 78, 32, 73, 78, 67, 82, 69, 65, 83, 73, 78, 71, 32, 79, 82, 68, 69, 82]);
    uint256 public constant unresolved_1279991b = 28454314204387147976359266969898248901524066925063094151036707073568283645655;
    uint256 public constant unresolved_1ed23c8c = 97920147759993889540161998513754427098619805876608266467872800216067355272306;
    bytes public constant unresolved_5b768ee9 = 0xBytes([70, 85, 78, 67, 84, 73, 79, 78, 32, 67, 65, 76, 76, 32, 84, 79, 32, 78, 79, 82, 77, 65, 76, 32, 65, 67, 67, 79, 85, 78, 84]);
    bytes public constant unresolved_619c1295 = 0xBytes([87, 82, 79, 78, 71, 32, 69, 88, 69, 67, 85, 84, 79, 82]);
    bytes public constant unresolved_877ba46a = 0xBytes([73, 78, 86, 65, 76, 73, 68, 32, 84, 72, 82, 69, 83, 72, 79, 76, 68, 47, 83, 73, 71, 45, 76, 69, 78, 71, 84, 72]);
    bytes public constant unresolved_9babdd40 = 0xBytes([84, 72, 82, 69, 83, 72, 79, 76, 68, 47, 83, 73, 71, 78, 69, 82, 83]);
    uint256 public constant unresolved_9e4e7318 = 90743482286830539503240959006302832933333810038750515972785732718729991261126;
    uint256 public constant unresolved_ba9a91a5 = 51952576570399497023855289584489904062971156019258232843543945132973004496633;
    bytes public constant unresolved_cd2cc740 = 0xBytes([87, 82, 79, 78, 71, 32, 83, 73, 71, 78, 65, 84, 85, 82, 69]);
    bytes public constant unresolved_d1af6462 = 0xBytes([73, 78, 84, 69, 82, 78, 65, 76, 32, 84, 88, 32, 70, 65, 73, 76, 69, 68]);
    
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    bytes32 store_b; // storage slot: 0x01
    address store_e; // storage slot: 0x03
    bytes32 store_d; // storage slot: 0x04
    
    mapping(address => uint8) storage_map_a; // storage slot: 0x02
    
    event Execution(address, address, uint256, bytes);
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0xa0ab9653
    /// @custom:signature   Unresolved_a0ab9653(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_a0ab9653(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7) public {
        require(arg0 <= 0x0100000000);
        require(0x04 + arg0 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg0] > 0x0100000000 | 0x20 + (0x04 + arg0) + msg.data[0x04 + arg0] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg1 <= 0x0100000000);
        require(0x04 + arg1 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg1] > 0x0100000000 | 0x20 + (0x04 + arg1) + msg.data[0x04 + arg1] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg2 <= 0x0100000000);
        require(0x04 + arg2 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg2] > 0x0100000000 | 0x20 + (0x04 + arg2) + msg.data[0x04 + arg2] * 0x20 > 0x04 + (msg.data.length - 0x04)));
        require(arg5 <= 0x0100000000);
        require(0x04 + arg5 + 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(!(msg.data[0x04 + arg5] > 0x0100000000 | 0x20 + (0x04 + arg5) + msg.data[0x04 + arg5] > 0x04 + (msg.data.length - 0x04)));
        uint256 var_c = msg.data[0x20 + (0x04 + arg5):0x20 + (0x04 + arg5) + msg.data[0x04 + arg5]];
        if (var_i == store_b) {
            uint256 var_a = 0x40 + var_a;
            if (!arg6) {
                uint256 var_a = var_a + 0x0100;
                if (0 >= store_b) {
                    unresolved_affed0e0 += 0x01;
                    if (uint32(arg3.code.length)) {
                        payable(address(arg3)).transfer(arg4);
                        if (ret0.length == 0) {
                            uint256 var_a = 0x40 + var_a;
                            if (success) {
                                if (!(0x1f & var_i)) {
                                    emit Execution(msg.sender, arg3, arg4, 0x20 + (0x20 + (0x20 + (0x20 + var_a))) - var_a, var_i);
                                } else {
                                    emit Execution(msg.sender, arg3, arg4, 0x20 + (0x20 + (0x20 + (0x20 + var_a))) - var_a, var_i, ~(0x0100 ** (0x20 - (0x1f & var_i)) - 0x01) & var_ak);
                                }
                            }
                        }
                    }
                } else {
                    if (0 < var_i && (0 < var_i && 0 < var_i)) {
                        uint256 var_a = 0x20 + var_a;
                        address var_ap = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_i]), uint8(var_c), var_c, var_c);
                        require(memory[0x20]);
                        uint256 var_a = 0x40 + var_a;
                        require(var_i, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    }
                }
            }
        } else {
            require(0 < var_i, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   Unresolved_f698da25() public view returns (uint256)
    function Unresolved_f698da25() public view returns (uint256) {
        return store_d;
    }
}