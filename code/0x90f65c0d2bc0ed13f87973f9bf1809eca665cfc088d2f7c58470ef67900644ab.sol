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
    uint256 public constant BALANCER_V3_PERMIT2 = 0;
    uint256 public constant BALANCER_V3_ROUTER = 0;
    uint256 public constant BENCHMARK_ATTESTOR = 1393583644918345628497399335947103205125812249966;
    uint256 public constant EXPECTED_UNIV4_FACET_CODEHASH = 67402783540758887061763217775074429138111995821233220132990747271561618568327;
    uint256 public constant EXPECTED_VENUE_FACET_CODEHASH = 1411037606292050396056579673116584121075843088302418267418958158081113821306;
    uint256 public constant FEE_RECIPIENT = 1109263117900802189292595242396394952142063094867;
    uint256 public constant GUARDIAN = 22022496532382514190999555875636850286450475753;
    uint256 public constant MAX_ATTESTATION_WINDOW = 300;
    uint256 public constant PROTO_BALANCER = 2;
    uint256 public constant PROTO_BEBOP = 13;
    uint256 public constant PROTO_BV1 = 7;
    uint256 public constant PROTO_FLUID = 9;
    uint256 public constant PROTO_PSM = 6;
    uint256 public constant PROTO_RINGSWAP = 11;
    uint256 public constant PROTO_UNIV4 = 5;
    uint256 public constant RECIPIENT_DELIVERY_WEI_TOLERANCE = 8;
    uint256 public constant unresolved_15887a0e = 15;
    uint256 public constant unresolved_1c2261d1 = 0;
    uint256 public constant unresolved_200404a9 = 0;
    uint256 public constant unresolved_23e89ea6 = 697152743293782816576815560713114466633668890530;
    uint256 public constant unresolved_23edfee3 = 5000;
    uint256 public constant unresolved_29f1b659 = 8;
    uint256 public constant unresolved_41b95a06 = 180847076211518657644945212059388835;
    uint256 public constant unresolved_583d434f = 10000;
    uint256 public constant unresolved_5da1cfc0 = 4;
    uint256 public constant unresolved_618b634f = 17;
    uint256 public constant unresolved_6cc10eb4 = 948843260186538099073140497984660388921587269154;
    uint256 public constant unresolved_72f40456 = 12;
    uint256 public constant unresolved_7be40127 = 0;
    uint256 public constant unresolved_93d01c18 = 14;
    uint256 public constant unresolved_94a683e9 = 1;
    uint256 public constant unresolved_97c1fbc3 = 41272333010687403108182272929114034248570273957712058560501811206795805976511;
    uint256 public constant unresolved_9b8f8d81 = 12;
    uint256 public constant unresolved_9bf51e4f = 10;
    uint256 public constant unresolved_a64316b5 = 0;
    uint256 public constant unresolved_b3463577 = 600;
    uint256 public constant unresolved_bb6a797b = 0;
    uint256 public constant unresolved_bc163846 = 1062276670219503018717391839032010498165418226376;
    uint256 public constant unresolved_bda00535 = 55170333203391335575367331264451424202287116896524607193196549865993133925541;
    uint256 public constant unresolved_c1b83d1d = 16;
    uint256 public constant unresolved_c7977be7 = 63076024560530113402979550242307453568063438748328787417531900361828837441551;
    uint256 public constant unresolved_d3b78442 = 3;
    uint256 public constant unresolved_d999984d = 1097077688018008265106216665536940668749033598146;
    uint256 public constant unresolved_db5088a4 = 100;
    uint256 public constant unresolved_e726e34e = 1310620586257487374012534461768647161943012283748;
    uint256 public constant VENUE_FACET = 0;
    
    bytes32 store_g; // storage slot: 0x00
    bytes32 store_i; // storage slot: 0x01
    bytes32 store_e; // storage slot: 0x02
    bytes32 store_o; // storage slot: 0x04
    bytes32 store_n; // storage slot: 0x06
    uint8 store_a; // storage slot: 0x06
    uint8 store_k; // storage slot: 0x06
    address store_l; // storage slot: 0x8f4d05ab56e68f1dd85270d70927e6f9e1aa215f8e19a943e535621bd2b4e542
    bytes32 store_m; // storage slot: 0x8f4d05ab56e68f1dd85270d70927e6f9e1aa215f8e19a943e535621bd2b4e542
    address store_f; // storage slot: 0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace + arg0
    address store_h; // storage slot: 0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563 + arg0
    address store_j; // storage slot: 0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6 + arg0
    address store_p; // storage slot: 0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b + arg0
    uint256 store_b; // storage slot: var_a
    
    mapping(address => mapping(address => uint256)) storage_map_d; // storage slot: 0x08
    mapping(address => uint256) storage_map_c; // storage slot: 0x09
    
    error CustomError_00000000();
    event Rescued(address, uint256);
    
    /// @custom:selector    0x9afb7c9b
    /// @custom:signature   computeFee(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function computeFee(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (bytes memory) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        if (!0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53 && arg0 <= arg0) {
            if (arg0 <= arg1) {
                return abi.encodePacked(0, arg0, 0);
            } else {
                if (arg0 - arg1 <= arg0) {
                    return abi.encodePacked(0, arg0, arg0 - arg1);
                }
            }
        }
    }
    
    /// @custom:selector    0x2b9b6043
    /// @custom:signature   permit2DirectPaused() public view returns (bool)
    function permit2DirectPaused() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_a;
    }
    
    /// @custom:selector    0x839006f2
    /// @custom:signature   rescue(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function rescue(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 == msg.sender, CustomError_ef6d0f02());
        require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9, CustomError_ef6d0f02());
        require(!store_b, CustomError_ab143c06());
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
            }
        } else {
            if (0 > storage_map_c[arg0]) {
                uint256 var_g = 0 - storage_map_c[arg0];
                (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53); // call
                require((!ret0.length | ret0.length > 0x1f & var_h == 0x01) & success);
                emit Rescued(arg0, var_g);
            }
        }
    }
    
    /// @custom:selector    0x6ea056a9
    /// @custom:signature   sweep(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function sweep(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!store_b, CustomError_ab143c06());
        require(address(this) != msg.sender, CustomError_9c8d2cd2());
        if (storage_map_d[arg0][msg.sender]) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e >= 0x20);
                }
            } else {
                if (storage_map_d[arg0][msg.sender] && storage_map_d[arg0][msg.sender] >= arg1 && storage_map_d[arg0][msg.sender] - storage_map_d[arg0][msg.sender] <= storage_map_d[arg0][msg.sender]) {
                    storage_map_d[arg0][msg.sender] -= storage_map_d[arg0][msg.sender];
                    if (storage_map_c[arg0] - storage_map_c[arg0] <= storage_map_c[arg0]) {
                        storage_map_c[arg0] -= storage_map_c[arg0];
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(msg.sender); // call
                        require((!ret0.length | ret0.length > 0x1f & var_h == 0x01) & success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xae485d94
    /// @custom:signature   sweepTo(address arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function sweepTo(address arg0, uint256 arg1, address arg2) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x60);
        require(!(arg0 - arg0));
        require(!(arg2 - arg2));
        require(!store_b, CustomError_ab143c06());
        require(address(this) != arg2, CustomError_9c8d2cd2());
        if (storage_map_d[arg0][msg.sender]) {
            (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
            require(success);
            if (success) {
                if (!(var_e + 0x20 > 0xffffffffffffffff | var_e + 0x20 < var_e)) {
                    uint256 var_e = var_e + 0x20;
                    require(var_e + 0x20 - var_e >= 0x20);
                }
            } else {
                if (storage_map_d[arg0][msg.sender] && storage_map_d[arg0][msg.sender] >= arg1 && storage_map_d[arg0][msg.sender] - storage_map_d[arg0][msg.sender] <= storage_map_d[arg0][msg.sender]) {
                    storage_map_d[arg0][msg.sender] -= storage_map_d[arg0][msg.sender];
                    if (storage_map_c[arg0] - storage_map_c[arg0] <= storage_map_c[arg0]) {
                        storage_map_c[arg0] -= storage_map_c[arg0];
                        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(arg2); // call
                        require((!ret0.length | ret0.length > 0x1f & var_h == 0x01) & success);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x704c43e5
    /// @custom:signature   trustedStablePools(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function trustedStablePools(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < store_e);
        return store_f;
    }
    
    /// @custom:selector    0xced874d4
    /// @custom:signature   trustedV2Factories(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function trustedV2Factories(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < store_g);
        return store_h;
    }
    
    /// @custom:selector    0xd01067be
    /// @custom:signature   trustedV3Factories(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function trustedV3Factories(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < store_i);
        return store_j;
    }
    
    /// @custom:selector    0x08b1c516
    /// @custom:signature   Unresolved_08b1c516(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_08b1c516(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(!store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(!store_k, CustomError_ab35696f());
        require(block.timestamp <= msg.data[0x04 + arg1 + 0xe0], CustomError_70f65caa());
        require(address(msg.data[0x04 + arg1 + 0xc0]) - msg.data[0x04 + arg1 + 0xc0], CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x23a69e75
    /// @custom:signature   Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_23a69e75(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - store_l), CustomError_c4f43d8d());
        (bool success, bytes memory ret0) = address(store_l).Unresolved_0dfe1681(var_c); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(address(var_f) - var_f);
            }
        } else {
            (bool success, bytes memory ret0) = address(0).Unresolved_a9059cbb(store_m); // call
            require((!ret0.length | ret0.length > 0x1f & var_f == 0x01) & success);
            if (arg1 > 0) {
                (bool success, bytes memory ret0) = address(store_l).token1(); // staticcall
                require(success);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    require(var_d + 0x20 - var_d >= 0x20);
                    require(address(var_f) - var_f);
                }
            }
        }
    }
    
    /// @custom:selector    0x318c3568
    /// @custom:signature   Unresolved_318c3568(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_318c3568(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        if (0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 == msg.sender) {
            require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9, CustomError_ef6d0f02());
        } else {
            require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 == msg.sender, CustomError_ef6d0f02());
        }
        store_n = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff & store_n | arg0 << 0x08 & 0xff00;
        return ;
    }
    
    /// @custom:selector    0x31e2ba55
    /// @custom:signature   Unresolved_31e2ba55(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_31e2ba55(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - store_l), CustomError_c4f43d8d());
        (bool success, bytes memory ret0) = address(store_l).Unresolved_0dfe1681(var_c); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(address(var_f) - var_f);
            }
        } else {
            (bool success, bytes memory ret0) = address(0).Unresolved_a9059cbb(store_m); // call
            require((!ret0.length | ret0.length > 0x1f & var_f == 0x01) & success);
            if (arg1 > 0) {
                (bool success, bytes memory ret0) = address(store_l).token1(); // staticcall
                require(success);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    require(var_d + 0x20 - var_d >= 0x20);
                    require(address(var_f) - var_f);
                }
            }
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 == msg.sender) {
            require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9, CustomError_ef6d0f02());
        } else {
            require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 == msg.sender, CustomError_ef6d0f02());
        }
        store_n = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_n;
    }
    
    /// @custom:selector    0x4b884f3e
    /// @custom:signature   Unresolved_4b884f3e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_4b884f3e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(!store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(!store_k, CustomError_ab35696f());
        require(block.timestamp <= msg.data[0x04 + arg1 + 0xe0], CustomError_70f65caa());
        require(address(msg.data[0x04 + arg1 + 0xc0]) - msg.data[0x04 + arg1 + 0xc0], CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_k;
    }
    
    /// @custom:selector    0x6a5ac18f
    /// @custom:signature   Unresolved_6a5ac18f(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6a5ac18f(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - store_l), CustomError_c4f43d8d());
        (bool success, bytes memory ret0) = address(store_l).Unresolved_0dfe1681(var_c); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(address(var_f) - var_f);
            }
        } else {
            (bool success, bytes memory ret0) = address(0).Unresolved_a9059cbb(store_m); // call
            require((!ret0.length | ret0.length > 0x1f & var_f == 0x01) & success);
            if (arg1 > 0) {
                (bool success, bytes memory ret0) = address(store_l).token1(); // staticcall
                require(success);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    require(var_d + 0x20 - var_d >= 0x20);
                    require(address(var_f) - var_f);
                }
            }
        }
    }
    
    /// @custom:selector    0x76656421
    /// @custom:signature   Unresolved_76656421(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_76656421(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(arg3 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg3] <= 0xffffffffffffffff);
        require(!store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(!store_k, CustomError_ab35696f());
        require(0x22d473030f116ddee9f6b43ac78ba3, CustomError_4673142b());
        require(!store_a, CustomError_4673142b());
        require(block.timestamp <= msg.data[0x04 + arg1 + 0xe0], CustomError_70f65caa());
        require(address(msg.data[0x04 + arg1 + 0xc0]) - msg.data[0x04 + arg1 + 0xc0], CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x82dcbc4f
    /// @custom:signature   Unresolved_82dcbc4f(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_82dcbc4f(uint256 arg0) public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 < store_o);
        return store_p;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        if (0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 == msg.sender) {
            require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9, CustomError_ef6d0f02());
        } else {
            require(0x03db85dca97bf47ab4f8dc23d360a700d9a882e9 == msg.sender, CustomError_ef6d0f02());
        }
        store_n = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_n;
    }
    
    /// @custom:selector    0x86ee1941
    /// @custom:signature   Unresolved_86ee1941(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_86ee1941(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(!store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(!store_k, CustomError_ab35696f());
        require(block.timestamp <= msg.data[0x04 + arg1 + 0xe0], CustomError_70f65caa());
        require(address(msg.data[0x04 + arg1 + 0xc0]) - msg.data[0x04 + arg1 + 0xc0], CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0x8bc1d750
    /// @custom:signature   Unresolved_8bc1d750(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_8bc1d750(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x80);
        require(arg0 <= 0xffffffffffffffff);
        require(!(arg3 - arg3));
        if (!0xf41a73aeffe7154f4752ed6251db7221c055e56e) {
            if (!0x01) {
                return abi.encodePacked(0, 0x01);
            } else {
                if (!0xc24d1419ab76617a29eeb32b944b8f9fe7e34c53) {
                    return abi.encodePacked(0, 0x01);
                } else {
                    if (msg.data[0x04 + arg0 + 0xa0] > 0x068db8bac710cb295e9e1b089a027525460aa64c2f837b4a2339c0ebedfa43) {
                        return abi.encodePacked(0, 0x01);
                    } else {
                        if (msg.data[0x04 + arg0 + 0xa0] <= msg.data[0x04 + arg0 + 0x80]) {
                            return abi.encodePacked(0, 0x01);
                        } else {
                            if (msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80] <= msg.data[0x04 + arg0 + 0xa0] && msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80]) {
                                if ((msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80]) * 0x1388 / (msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80]) - 0x1388) {
                                    if (!msg.data[0x04 + arg0 + 0xa0] | 0x64 == msg.data[0x04 + arg0 + 0xa0] * 0x64 / msg.data[0x04 + arg0 + 0xa0] && (msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0xa0] * 0x64 / 0x2710 <= msg.data[0x04 + arg0 + 0xa0] && arg1 < msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0xa0] * 0x64 / 0x2710)) {
                                        return abi.encodePacked(0, 0x01);
                                    }
                                } else {
                                    if (!msg.data[0x04 + arg0 + 0xa0] | 0x64 == msg.data[0x04 + arg0 + 0xa0] * 0x64 / msg.data[0x04 + arg0 + 0xa0] && msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0xa0] * 0x64 / 0x2710 <= msg.data[0x04 + arg0 + 0xa0]) {
                                        if (arg1 < msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0xa0] * 0x64 / 0x2710) {
                                            return abi.encodePacked(0, 0x01);
                                        } else {
                                            if (!arg1 | 0x2710 == arg1 * 0x2710 / arg1 && (msg.data[0x04 + arg0 + 0xa0] && ((msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80]) * 0x1388 / 0x2710 * 0x2710 / ((msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80]) * 0x1388 / 0x2710) == 0x2710 | !((msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80]) * 0x1388 / 0x2710) && !arg1 | 0x0258 == arg1 * 0x0258 / arg1))) {
                                                if ((msg.data[0x04 + arg0 + 0xa0] - msg.data[0x04 + arg0 + 0x80]) * 0x1388 / 0x2710 * 0x2710 / 0x2710 >= arg1 * 0x0258 / 0x2710) {
                                                    return abi.encodePacked(arg1 * 0x0258 / 0x2710, 0x01);
                                                } else {
                                                    return abi.encodePacked((var_i - var_h) * 0x1388 / 0x2710 * 0x2710 / 0x2710, 0x01);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            if (block.timestamp <= block.timestamp + 0x012c) {
                if (msg.data[0x04 + arg0 + 0x0100] > block.timestamp + 0x012c) {
                    return abi.encodePacked(0, 0);
                } else {
                    require(msg.data[0x04 + arg0 + 0x0120] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]] <= 0xffffffffffffffff);
                    require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]]);
                    require(!(address(msg.data[0x04 + arg0]) - msg.data[0x04 + arg0]));
                    require(!(address(msg.data[0x04 + arg0 + 0x40]) - msg.data[0x04 + arg0 + 0x40]));
                    if (!(var_m + 0x0140 > 0xffffffffffffffff | var_m + 0x0140 < var_m)) {
                        uint256 var_m = var_m + 0x0140;
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_91dd7346(uint256 arg0) public payable returns (uint256) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0xa6339a7269a649ba36dd39ab0d287b773dcffe22, CustomError_90826988());
        uint256 var_f = msg.data[0x04 + arg0];
        if (!(var_g + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + (var_g + 0x24 + 0x60) + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_g + ((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg0]) + (var_g + 0x24 + 0x60) + 0x20 - var_g + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_g)) {
            (bool success, bytes memory ret0) = address(0xa6339a7269a649ba36dd39ab0d287b773dcffe22).Unresolved_6a328abf(0x04444c5dc75cb358380d2e3de08a90); // delegatecall
            if (!ret0.length) {
                require(success);
                return ;
            }
        }
    }
    
    /// @custom:selector    0xb800396f
    /// @custom:signature   Unresolved_b800396f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_b800396f(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(!store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(!store_k, CustomError_ab35696f());
        require(block.timestamp <= msg.data[0x04 + arg1 + 0xe0], CustomError_70f65caa());
        require(address(msg.data[0x04 + arg1 + 0xc0]) - msg.data[0x04 + arg1 + 0xc0], CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0xc20f39e8
    /// @custom:signature   Unresolved_c20f39e8(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_c20f39e8(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01c0);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length - 0x44 >= 0x0100);
        require(arg12 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg12] <= 0xffffffffffffffff);
        require(arg13 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg13] <= 0xffffffffffffffff);
        require(!store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(!store_k, CustomError_ab35696f());
        require(0x22d473030f116ddee9f6b43ac78ba3, CustomError_4673142b());
        require(0xf41a73aeffe7154f4752ed6251db7221c055e56e, CustomError_4673142b());
        require(block.timestamp <= msg.data[0x04 + arg1 + 0xe0], CustomError_70f65caa());
        require(address(msg.data[0x04 + arg1 + 0xc0]) - msg.data[0x04 + arg1 + 0xc0], CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0xf0c397ee
    /// @custom:signature   Unresolved_f0c397ee(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    function Unresolved_f0c397ee(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x01c0);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require((msg.data[0x04 + arg0] << 0x05) + (0x04 + arg0) + 0x20 <= msg.data.length);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length - 0x44 >= 0x0100);
        require(arg12 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg12] <= 0xffffffffffffffff);
        require(arg13 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg13] <= 0xffffffffffffffff);
        require(!store_b, CustomError_ab143c06());
        store_b = 0x01;
        require(!store_k, CustomError_ab35696f());
        require(0x22d473030f116ddee9f6b43ac78ba3, CustomError_4673142b());
        require(0xf41a73aeffe7154f4752ed6251db7221c055e56e, CustomError_4673142b());
        require(block.timestamp <= msg.data[0x04 + arg1 + 0xe0], CustomError_70f65caa());
        require(address(msg.data[0x04 + arg1 + 0xc0]) - msg.data[0x04 + arg1 + 0xc0], CustomError_9c8d2cd2());
    }
    
    /// @custom:selector    0xfa461e33
    /// @custom:signature   Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_fa461e33(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        require(arg2 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(!(msg.sender - store_l), CustomError_c4f43d8d());
        (bool success, bytes memory ret0) = address(store_l).Unresolved_0dfe1681(var_c); // staticcall
        require(success);
        if (success) {
            if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                uint256 var_d = var_d + 0x20;
                require(var_d + 0x20 - var_d >= 0x20);
                require(address(var_f) - var_f);
            }
        } else {
            (bool success, bytes memory ret0) = address(0).Unresolved_a9059cbb(store_m); // call
            require((!ret0.length | ret0.length > 0x1f & var_f == 0x01) & success);
            if (arg1 > 0) {
                (bool success, bytes memory ret0) = address(store_l).token1(); // staticcall
                require(success);
                if (!(var_d + 0x20 > 0xffffffffffffffff | var_d + 0x20 < var_d)) {
                    uint256 var_d = var_d + 0x20;
                    require(var_d + 0x20 - var_d >= 0x20);
                    require(address(var_f) - var_f);
                }
            }
        }
    }
}