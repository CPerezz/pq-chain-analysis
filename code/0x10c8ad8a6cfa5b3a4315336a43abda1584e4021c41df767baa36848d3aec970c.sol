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
    bytes public constant unresolved_2dc41eae = 0xBytes([69, 88, 69, 67, 85, 84, 73, 79, 78, 32, 70, 65, 73, 76, 69, 68, 46, 32, 67, 72, 69, 67, 75, 32, 71, 65, 83, 32, 76, 73, 77, 73, 84, 32, 79, 82, 32, 82, 69, 67, 69, 73, 86, 73, 78, 71, 32, 65, 68, 68, 82, 69, 83, 83]);
    bytes public constant unresolved_5b768ee9 = 0xBytes([67, 65, 78, 84, 32, 77, 65, 75, 69, 32, 70, 85, 78, 67, 84, 73, 79, 78, 32, 67, 65, 76, 76, 32, 84, 79, 32, 78, 79, 78, 32, 67, 79, 78, 84, 82, 65, 67, 84]);
    bytes public constant unresolved_619c1295 = 0xBytes([87, 82, 79, 78, 71, 32, 69, 88, 69, 67, 85, 84, 79, 82]);
    bytes public constant unresolved_877ba46a = 0xBytes([80, 82, 79, 86, 73, 68, 69, 68, 32, 83, 73, 71, 78, 65, 84, 85, 82, 69, 83, 32, 73, 78, 86, 65, 76, 73, 68, 32, 76, 69, 78, 71, 84, 72]);
    bytes public constant unresolved_9babdd40 = 0xBytes([84, 72, 82, 69, 83, 72, 79, 76, 68, 47, 83, 73, 71, 78, 69, 82, 83, 32, 77, 73, 83, 77, 65, 84, 67, 72]);
    uint256 public constant unresolved_9e4e7318 = 90743482286830539503240959006302832933333810038750515972785732718729991261126;
    uint256 public constant unresolved_ba9a91a5 = 51952576570399497023855289584489904062971156019258232843543945132973004496633;
    bytes public constant unresolved_cd2cc740 = 0xBytes([70, 65, 73, 76, 69, 68, 32, 84, 79, 32, 82, 69, 67, 79, 86, 69, 82, 32, 83, 73, 71, 78, 65, 84, 85, 82, 69, 83]);
    
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    bytes32 store_c; // storage slot: 0x01
    address store_e; // storage slot: 0x03
    bytes32 store_b; // storage slot: 0x04
    
    mapping(address => uint8) storage_map_a; // storage slot: 0x02
    
    event Event_d4e9bb88();
    
    /// @custom:selector    0x2f54bf6e
    /// @custom:signature   Unresolved_2f54bf6e(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_2f54bf6e(address arg0) public view returns (bool) {
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        return store_b;
    }
    
    /// @custom:selector    0x42cde4e8
    /// @custom:signature   Unresolved_42cde4e8() public view returns (uint256)
    function Unresolved_42cde4e8() public view returns (uint256) {
        return store_c;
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
        if (var_h == store_c) {
            uint256 var_a = 0x40 + var_a;
            if (arg6 == 0) {
                uint256 var_a = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))));
                if (0 >= store_c) {
                    unresolved_affed0e0 += 0x01;
                    uint256 var_c = this.code[0x174e:0x174e + 0x27];
                    require(uint32(arg3.code.length) > 0, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    payable(address(arg3)).transfer(arg4);
                    if (ret0.length == 0) {
                        uint256 var_a = 0x60 + var_a;
                        require(success, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                        if (!(0x1f & var_al)) {
                            emit Event_d4e9bb88(msg.sender, arg3, arg4, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, 0x20 + (var_h + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - (0x1f & var_h)) - var_a, var_h, ~(0x0100 ** (0x20 - (0x1f & var_h)) - 0x01) & var_ai, var_al);
                        } else {
                            emit Event_d4e9bb88(msg.sender, arg3, arg4, 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))) - var_a, 0x20 + (var_h + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_a)))))) - (0x1f & var_h)) - var_a, var_h, ~(0x0100 ** (0x20 - (0x1f & var_h)) - 0x01) & var_ai, var_al, ~(0x0100 ** (0x20 - (0x1f & var_al)) - 0x01) & var_an);
                        }
                    } else {
                        uint256 var_c = this.code[0x17ba:0x17ba + 0x36];
                    }
                } else {
                    if (0 < var_h && (0 < var_h && 0 < var_h)) {
                        uint256 var_a = 0x20 + var_a;
                        address var_ax = ecrecover(keccak256(memory[0x20 + var_a:0x20 + var_a + var_h]), uint8(var_c), var_c, var_c);
                        require(memory[0x20]);
                        uint256 var_a = 0x40 + var_a;
                        require(0 < var_h, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                    }
                }
            } else {
                require(0 < var_h, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            }
        }
        revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
    }
    
    /// @custom:selector    0xa0e67e2b
    /// @custom:signature   Unresolved_a0e67e2b() public view returns (bytes memory)
    function Unresolved_a0e67e2b() public view returns (bytes memory) {
        uint256 var_a = var_a + (0x20 + 0x20 * store_e);
        return abi.encodePacked(0x20 + var_a - var_a, var_f);
    }
}