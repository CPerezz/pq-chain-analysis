// heimdall 0.9.2 decompile of 0x9380a66619b5f6ca17629054bfceda879db4268c, runtime code read at block 26,588,000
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
    string public constant name = "PFeast2";
    bytes public constant deposit = ;
    bytes public constant v = 0xBytes([50, 46, 48, 46, 48]);
    
    uint256 coutier_b;
    mapping(bytes32 => bytes32) storage_map_ao;
    mapping(bytes32 => bytes32) storage_map_as;
    uint256 public stage;
    mapping(bytes32 => bytes32) storage_map_bl;
    uint256 store_p;
    bytes32 coutier_d;
    mapping(bytes32 => bytes32) storage_map_ap;
    bytes32 store_bd;
    mapping(bytes32 => bytes32) storage_map_bo;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ba;
    mapping(bytes32 => bytes32) storage_map_at;
    address public burnToken_;
    mapping(bytes32 => bytes32) storage_map_bz;
    mapping(bytes32 => bytes32) storage_map_x;
    mapping(bytes32 => bytes32) storage_map_bj;
    mapping(bytes32 => bytes32) storage_map_ce;
    mapping(bytes32 => bytes32) storage_map_d;
    uint256 store_r;
    bytes32 coutier_c;
    bytes32 coutier_l;
    mapping(bytes32 => bytes32) storage_map_br;
    mapping(bytes32 => bytes32) storage_map_bc;
    mapping(bytes32 => bytes32) storage_map_ch;
    mapping(bytes32 => bytes32) storage_map_ca;
    bytes public getCurrentRoundInfo424;
    mapping(bytes32 => bytes32) storage_map_bb;
    mapping(bytes32 => bytes32) storage_map_bh;
    mapping(bytes32 => bytes32) storage_map_cc;
    mapping(bytes32 => bytes32) storage_map_cg;
    address store_bx;
    mapping(bytes32 => bytes32) storage_map_az;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    uint256 public rID_;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_be;
    mapping(bytes32 => bytes32) storage_map_g;
    bool public activated_;
    mapping(bytes32 => bytes32) storage_map_n;
    uint256 public tdestroy_;
    uint256 public getTimeLeft;
    mapping(bytes32 => bytes32) storage_map_cf;
    uint256 store_i;
    mapping(bytes32 => bytes32) storage_map_ar;
    uint256 public unresolved_085f131b;
    mapping(bytes32 => bytes32) storage_map_ci;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_bn;
    bytes32 coutier_m;
    uint256 store_w;
    mapping(bytes32 => bytes32) storage_map_bm;
    address public unresolved_506e7bcc;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_ay;
    mapping(bytes32 => bytes32) storage_map_bp;
    bytes32 store_bf;
    mapping(bytes32 => bytes32) storage_map_bs;
    mapping(bytes32 => bytes32) storage_map_bt;
    mapping(bytes32 => bytes32) storage_map_by;
    uint256 store_v;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ax;
    uint256 store_s;
    mapping(bytes32 => bytes32) storage_map_y;
    uint256 store_h;
    mapping(bytes32 => bytes32) storage_map_ae;
    bytes32 coutier_k;
    mapping(bytes32 => bytes32) storage_map_bi;
    bytes public getExtData;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_af;
    uint256 public unresolved_f4282583;
    uint256 store_bk;
    mapping(bytes32 => bytes32) storage_map_bu;
    uint256 store_u;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_cb;
    address public coutier_;
    mapping(bytes32 => bytes32) storage_map_aw;
    address store_b;
    bytes32 store_l;
    uint256 public burnTokenTimes_;
    bytes32 store_t;
    mapping(bytes32 => bytes32) storage_map_cd;
    bytes public getGper;
    
    event Event_e981ae53();
    
    /// @custom:selector    0x6bd394d1
    /// @custom:signature   Unresolved_6bd394d1(uint256 arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6bd394d1(uint256 arg0, uint256 arg1, uint256 arg2) public {
        var_a = 0x20 + ((0x20 * (arg2)) + var_a);
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        require(!(!var_a.length > 0x0a), "length is incorrent");
        require(!(var_a.length > 0x0a), "length is incorrent");
        var_i = getCurrentRoundInfo424;
        require(!(block.timestamp > (storage_map_d[var_i])), "!end and execute ended!");
        require(!(!block.timestamp > (storage_map_d[var_i])), "!end and execute ended!");
        var_i = var_i;
        var_a = var_a + 0x80;
        var_i = getCurrentRoundInfo424;
        require(!(block.timestamp > (storage_map_d[var_i])), "SafeMath add failed");
        require(!(block.timestamp > (storage_map_d[var_i])), "SafeMath add failed");
        require(!(address(arg0)), "SafeMath add failed");
        require(!(var_k > 0), "SafeMath add failed");
        uint256 var_i = address(arg0);
        require(!(var_l + (storage_map_d[var_i]) < (storage_map_d[var_i])), "SafeMath add failed");
        var_i = address(arg0);
        storage_map_d[var_i] = (var_l) + (storage_map_d[var_i]);
        var_i = getCurrentRoundInfo424;
        storage_map_e[var_i] = var_l;
        if (address(var_k) == 0) {
            require(!(!(address(var_k)) == 0), "SafeMath add failed");
            require(!(var_q > 0), "SafeMath add failed");
            require(!(!(address(var_k)) == 0), "SafeMath add failed");
            require(!(!(address(var_k)) == 0), "SafeMath add failed");
            require(!(!0x02 < var_a.length), "SafeMath add failed");
            require(!(!0x02 < var_a.length), "SafeMath add failed");
        }
        var_i = getCurrentRoundInfo424;
        storage_map_f[var_i] = 0;
        var_i = getCurrentRoundInfo424;
        storage_map_g[var_i] = 0x01 | (uint248(storage_map_g[var_i]));
        getCurrentRoundInfo424 = getCurrentRoundInfo424 + 0x01;
        var_i = getCurrentRoundInfo424 + 0x01;
        storage_map_e[var_i] = block.timestamp;
        require(!((store_h + block.timestamp) < block.timestamp), "SafeMath add failed");
        var_i = getCurrentRoundInfo424;
        storage_map_d[var_i] = store_h + block.timestamp;
        var_i = getCurrentRoundInfo424;
        storage_map_f[var_i] = 0;
        var_i = getCurrentRoundInfo424;
        if (!(storage_map_f[var_i]) > 0) {
            if (0x03) {
            }
        }
    }
    
    /// @custom:selector    0x0148fbc0
    /// @custom:signature   fixRetW2_(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function fixRetW2_(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_i) {
            var_a = 0x09;
            return storage_map_j[var_a];
        }
    }
    
    /// @custom:selector    0x159090bd
    /// @custom:signature   take() public
    function take() public {
        require(0x01 == (bytes1(activated_)), "its not ready yet.  check ?");
        var_b = 0x20;
        var_d = var_d;
        require(!address(msg.sender).code.length, "SafeMath add failed");
        uint256 var_j = var_b + (0x14 + (0x20 + (0x20 + (0x20 + var_j))));
        require(var_j.length < 0x20, "SafeMath add failed");
        require(0x64, "SafeMath add failed");
        require(!((keccak256(var_m) % 0x64) < 0x32), "SafeMath add failed");
        store_l = 0x05 + store_l;
        address var_d = address(msg.sender);
        require(!(storage_map_m[var_d] + (storage_map_n[var_d]) < (storage_map_n[var_d])), "SafeMath add failed");
        var_d = var_d;
    }
    
    /// @custom:selector    0x0f15f4c0
    /// @custom:signature   activate() public
    function activate() public {
        require(msg.sender == (address(store_b)));
        require(!(bytes1(activated_)), "e9 already activated");
        activated_ = 0x01 | (uint248(activated_));
        rID_ = 0x01;
        store_p = block.timestamp - getTimeLeft;
        store_r = block.timestamp + store_s;
        store_t = 0x0a968163f0a57b400000;
        getCurrentRoundInfo424 = 0x01;
        store_u = block.timestamp;
        store_v = store_h + block.timestamp;
    }
    
    /// @custom:selector    0x58658064
    /// @custom:signature   setFixRetBet(uint256[] arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFixRetBet(uint256[] arg0) public {
        uint256 var_a = 0x20 + (var_a + (arg0 * 0x20));
        require(msg.sender == (address(store_b)));
        store_w = var_a.length;
        var_d = 0x0a;
        if (!var_a.length) {
            if (!((var_a + 0x20) + (0x20 * var_a.length)) > (var_a + 0x20)) {
                if (!(keccak256(var_d) + store_w) > keccak256(var_d)) {
                }
            }
        }
    }
    
    /// @custom:selector    0x7ddb080f
    /// @custom:signature   setSpoolOpenTime4Min(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setSpoolOpenTime4Min(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        store_h = arg0 * 0x3c;
        var_a = getCurrentRoundInfo424;
        require(block.timestamp > (storage_map_x[var_a]), "SafeMath add failed");
        var_a = getCurrentRoundInfo424;
        require(!((store_h + storage_map_y[var_a]) < storage_map_y[var_a]), "SafeMath add failed");
        var_a = getCurrentRoundInfo424;
        storage_map_x[var_a] = store_h + storage_map_y[var_a];
    }
    
    /// @custom:selector    0x5c4be57e
    /// @custom:signature   take4Parter() public
    function take4Parter() public {
        require(0x01 == (bytes1(activated_)), "its not ready yet.  check ?");
        var_d = var_d;
        require(!address(msg.sender).code.length);
        address var_d = msg.sender;
        require(!(storage_map_z[var_d]) > 0);
        var_d = address(msg.sender);
        storage_map_z[var_d] = 0;
        (bool success, bytes memory ret0) = address(msg.sender).transfer(storage_map_z[var_d]);
        var_d = var_d;
    }
    
    /// @custom:selector    0x72bfd111
    /// @custom:signature   outAnglegen(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function outAnglegen(address arg0, uint256 arg1) public {
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        address var_a = address(arg0);
        require(!(!storage_map_aa[var_a]), "SafeMath add failed");
        var_a = address(arg0);
        require(!((arg1 + (storage_map_aa[var_a])) < (storage_map_aa[var_a])), "SafeMath add failed");
        var_a = address(arg0);
        storage_map_aa[var_a] = arg1 + (storage_map_aa[var_a]);
    }
    
    /// @custom:selector    0x9925bb56
    /// @custom:signature   Unresolved_9925bb56(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9925bb56(uint256 arg0) public view returns (uint256) {
        if (arg0 < coutier_b) {
            var_a = 0x08;
            return storage_map_j[var_a];
        }
    }
    
    /// @custom:selector    0xfa6435d4
    /// @custom:signature   getFixRet() public view returns (bytes memory)
    function getFixRet() public view returns (bytes memory) {
        if (0 < coutier_c) {
            if (0 < coutier_d) {
                if (0x01 < coutier_c) {
                    if (0x01 < coutier_d) {
                        if (0x02 < coutier_c) {
                            if (0x02 < coutier_d) {
                                var_a = 0x0b;
                                return abi.encodePacked(storage_map_ae[var_a], storage_map_ae[var_a], storage_map_af[var_a], storage_map_af[var_a], storage_map_ag[var_a], storage_map_ag[var_a]);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x3eb1d777
    /// @custom:signature   setStage(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setStage(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        require(!(arg0 < block.timestamp), "stage value error.");
        require(!(!arg0 < block.timestamp), "stage value error.");
        coutier_h = arg0;
        require(!(0x4f1a00 > block.timestamp), "SafeMath sub failed");
        require(!(!arg0 > (block.timestamp - 0x4f1a00)), "stage value error.");
        coutier_h = arg0;
    }
    
    /// @custom:selector    0xef435a40
    /// @custom:signature   startNextRound4Bpool() public
    function startNextRound4Bpool() public {
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        var_a = rID_;
        require(!(block.timestamp > storage_map_y[var_a]), "!end and execute ended!");
        var_a = rID_;
        require(!(bytes1(storage_map_ai[var_a])), "!end and execute ended!");
        var_a = var_a;
        var_a = rID_;
        storage_map_ai[var_a] = 0x01 | (uint248(storage_map_ai[var_a]));
        rID_ = 0x01 + rID_;
        uint256 var_a = 0x01 + rID_;
        storage_map_x[var_a] = block.timestamp;
        require(!((store_s + block.timestamp) < block.timestamp), "SafeMath add failed");
        require(!(!block.timestamp > storage_map_y[var_a]), "!end and execute ended!");
        var_a = var_a;
    }
    
    /// @custom:selector    0x787827e5
    /// @custom:signature   outPool242Win(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function outPool242Win(address arg0, uint256 arg1) public {
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        var_a = getCurrentRoundInfo424;
        require(!(block.timestamp > (storage_map_x[var_a])), "!end and execute ended!");
        var_a = getCurrentRoundInfo424;
        require(!(bytes1(storage_map_ai[var_a])), "!end and execute ended!");
        var_a = var_a;
        var_a = getCurrentRoundInfo424;
        require(!arg1 > (storage_map_an[var_a]));
        address var_a = address(arg0);
        require(!((arg1 + (storage_map_x[var_a])) < (storage_map_x[var_a])), "SafeMath add failed");
        var_a = address(arg0);
        storage_map_x[var_a] = arg1 + (storage_map_x[var_a]);
        var_a = getCurrentRoundInfo424;
        require(!(arg1 > (storage_map_an[var_a])), "SafeMath sub failed");
        var_a = getCurrentRoundInfo424;
        storage_map_an[var_a] = (storage_map_an[var_a]) - arg1;
        var_a = getCurrentRoundInfo424;
        storage_map_y[var_a] = arg1;
        require(!(!block.timestamp > (storage_map_x[var_a])), "!end and execute ended!");
        var_a = var_a;
    }
    
    /// @custom:selector    0x67f5d919
    /// @custom:signature   take4Angle() public
    function take4Angle() public {
        require(0x01 == (bytes1(activated_)), "its not ready yet.  check ?");
        var_d = var_d;
        require(!address(msg.sender).code.length);
        address var_d = msg.sender;
        require(!(storage_map_ao[var_d]) > 0x01);
        var_d = address(msg.sender);
        storage_map_ap[var_d] = 0x01;
        require(!0x01 > (storage_map_ao[var_d]));
        (bool success, bytes memory ret0) = address(msg.sender).transfer(storage_map_ao[var_d] - 0x01);
        var_d = var_d;
    }
    
    /// @custom:selector    0xbcab4245
    /// @custom:signature   fixRetWBet_(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function fixRetWBet_(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_w) {
            var_a = 0x0a;
            return storage_map_j[var_a];
        }
    }
    
    /// @custom:selector    0xc319ec63
    /// @custom:signature   recommandCount(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function recommandCount(address arg0) public view returns (uint256) {
        address var_a = address(arg0);
        return storage_map_y[var_a];
    }
    
    /// @custom:selector    0xc6b96c96
    /// @custom:signature   setFixRet4Eth(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function setFixRet4Eth(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public {
        require(msg.sender == (address(store_b)));
        require(arg0, "SafeMath mul failed");
        require(arg0, "SafeMath mul failed");
        require(((0x0de0b6b3a7640000 * arg0) / arg0) == 0x0de0b6b3a7640000, "SafeMath mul failed");
        require(0 < coutier_c, "SafeMath mul failed");
        var_a = 0x07;
        storage_map_ae[var_a] = 0x0de0b6b3a7640000 * arg0;
        require(!(!0 < coutier_d), "SafeMath mul failed");
    }
    
    /// @custom:selector    0x97ed6fc2
    /// @custom:signature   setBpoolBlock4Min(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setBpoolBlock4Min(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        getTimeLeft = 0x3c * arg0;
    }
    
    /// @custom:selector    0xa11b3861
    /// @custom:signature   getLeftTime24() public view returns (uint256)
    function getLeftTime24() public view returns (uint256) {
        var_a = getCurrentRoundInfo424;
        require(!(block.timestamp > (storage_map_x[var_a])), "SafeMath sub failed");
        return 0;
        var_a = getCurrentRoundInfo424;
        require(!(block.timestamp > (storage_map_x[var_a])), "SafeMath sub failed");
        return (storage_map_x[var_a]) - block.timestamp;
    }
    
    /// @custom:selector    0x614b76f4
    /// @custom:signature   Unresolved_614b76f4(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_614b76f4(uint256 arg0) public payable {
        require(0x01 == (bytes1(activated_)), "its not ready yet.  check ?");
        var_d = var_d;
        require(!address(msg.sender).code.length, "rich!");
        require(!(msg.value < 0x3b9aca00), "rich!");
        require(!(msg.value > 0x152d02c7e14af6800000), "rich!");
        require(!(msg.value < getExtData), "min limit!");
        require(msg.sender == tx.origin, "sorry humans only");
        var_d = var_d;
        address var_d = address(msg.sender);
        require(!(msg.value < (storage_map_ar[var_d])), "must be greater than the last investment");
        var_d = address(msg.sender);
        require(!(storage_map_as[var_d] > block.timestamp), "SafeMath sub failed");
        require(!((block.timestamp - (storage_map_as[var_d])) < 0xb4), "more than 3 minutes between 2 investments");
        require(!0);
        require(address(msg.sender) == 0);
        var_d = 0;
        require(!(storage_map_at[var_d]) > 0);
        var_d = address(msg.sender);
        require(storage_map_at[var_d]);
        require(arg0);
        require(0x0a);
        require(!0x01 == coutier_u);
        require(address(coutier_v / 0x01).code.length);
        (bool success, bytes memory ret0) = address(coutier_v / 0x01).{ value: msg.value / 0x0a }deposit(); // call
        require(!((msg.value / 0x0a) > msg.value), "SafeMath sub failed");
        var_d = address(msg.sender);
        storage_map_aw[var_d] = block.timestamp;
        storage_map_as[var_d] = block.timestamp;
        var_d = rID_;
        require(!(block.timestamp > (storage_map_ax[var_d] + getTimeLeft)), "SafeMath add failed");
        var_d = rID_;
        require(!(!block.timestamp > storage_map_ay[var_d]), "SafeMath add failed");
        var_d = address(msg.sender);
        require(!((msg.value - (msg.value / 0x0a)) > (storage_map_az[var_d])), "SafeMath add failed");
        var_d = address(msg.sender);
        storage_map_az[var_d] = msg.value - (msg.value / 0x0a);
        var_d = address(msg.sender);
        require(!(!storage_map_at[var_d]), "SafeMath add failed");
        require(!(!storage_map_at[var_d]), "SafeMath add failed");
        var_d = address(msg.sender);
        require(!(storage_map_at[var_d] + (msg.value - (msg.value / 0x0a)) < (msg.value - (msg.value / 0x0a))), "SafeMath add failed");
        var_d = address(msg.sender);
        storage_map_ba[var_d] = (storage_map_at[var_d]) + (msg.value - (msg.value / 0x0a));
        storage_map_ar[var_d] = msg.value - (msg.value / 0x0a);
        var_d = address(msg.sender);
        require(!(storage_map_az[var_d] > 0), "SafeMath mul failed");
        require(0 < coutier_c, "SafeMath mul failed");
        var_d = 0x07;
        require(!(!(storage_map_az[var_d]) > (storage_map_bb[var_d])), "SafeMath mul failed");
        require(0x01 < coutier_c, "SafeMath mul failed");
        var_d = 0x07;
        require(!(!(storage_map_az[var_d]) > (storage_map_n[var_d])), "SafeMath mul failed");
        require(0x02 < coutier_d, "SafeMath mul failed");
        var_d = address(msg.sender);
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / (msg.value - (msg.value / 0x0a)) == (storage_map_m[var_d]), "SafeMath mul failed");
        require(0x0a, "SafeMath add failed");
        require(!(storage_map_bc[var_d] + (storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / 0x0a) < (storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / 0x0a)), "SafeMath add failed");
        var_d = address(msg.sender);
        storage_map_bc[var_d] = (storage_map_bc[var_d]) + (storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / 0x0a);
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require((getGper * (msg.value - (msg.value / 0x0a))) / (msg.value - (msg.value / 0x0a)) == getGper, "SafeMath mul failed");
        require(0x64, "SafeMath mul failed");
        require(!(0 < 0x03), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require((coutier_m * (msg.value - (msg.value / 0x0a))) / (msg.value - (msg.value / 0x0a)) == coutier_m, "SafeMath mul failed");
        if (0x64) {
            require(0x64, "SafeMath add failed");
            require(!(0 < store_bd), "SafeMath add failed");
            var_d = address(storage_map_be[var_d]);
            require(0 < store_bd, "SafeMath add failed");
            require(!(address(storage_map_be[var_d])), "SafeMath add failed");
        }
        var_d = address(msg.sender);
        require(!(address(storage_map_ay[var_d])), "SafeMath add failed");
        require(!(address(storage_map_ay[var_d]) == (address(msg.sender))), "SafeMath add failed");
        require(!(!0 < store_bf), "SafeMath add failed");
        var_d = 0x06;
        require(!(storage_map_bb[var_d] > 0), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(storage_map_bc[var_d] > 0), "SafeMath add failed");
        require(!(!storage_map_ay[var_d] < 0x01), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(unresolved_f4282583 > (storage_map_bh[var_d])), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(0 < (storage_map_at[var_d])), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(!(storage_map_as[var_d]) < coutier_h), "SafeMath add failed");
        require(!(0 > 0), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!((storage_map_z[var_d] + 0) < 0), "SafeMath add failed");
        require(!(!0 < store_bf), "SafeMath mul failed");
        var_d = 0x06;
        require(!(!(getGper * (msg.value - (msg.value / 0x0a))) / 0x64), "SafeMath mul failed");
        require(!(!(getGper * (msg.value - (msg.value / 0x0a))) / 0x64), "SafeMath mul failed");
        require(storage_map_bb[var_d] * ((getGper * (msg.value - (msg.value / 0x0a))) / 0x64) / ((getGper * (msg.value - (msg.value / 0x0a))) / 0x64) == (storage_map_bb[var_d]), "SafeMath mul failed");
        require(0x64, "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(unresolved_f4282583 > (storage_map_bh[var_d])), "SafeMath add failed");
        require(block.timestamp > 0, "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(0 < (storage_map_at[var_d])), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(!(storage_map_as[var_d]) < coutier_h), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(storage_map_bi[var_d] + (storage_map_bj[var_d]) < (storage_map_bj[var_d])), "SafeMath add failed");
        if (!0 < (storage_map_at[var_d])) {
        }
        if (block.timestamp > 0) {
        }
        require(!(unresolved_f4282583 > block.timestamp), "SafeMath sub failed");
        require(store_bk, "SafeMath add failed");
        require(!(((block.timestamp - unresolved_f4282583) / store_bk) > 0), "SafeMath add failed");
        require(block.timestamp > 0, "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(storage_map_bi[var_d] + (storage_map_bj[var_d]) < (storage_map_bj[var_d])), "SafeMath add failed");
        require(!(storage_map_bl[var_d] > (storage_map_bi[var_d] + (storage_map_bj[var_d]))), "SafeMath sub failed");
        require(!(storage_map_bi[var_d] + (storage_map_bj[var_d]) > (storage_map_bl[var_d])), "SafeMath sub failed");
        if (!(storage_map_bl[var_d] - (storage_map_bi[var_d] + (storage_map_bj[var_d]))) > 0) {
            if (!((block.timestamp - unresolved_f4282583) / store_bk) > 0) {
                var_d = address(storage_map_ay[var_d]);
                if (!0) {
                }
                if (0x01 < coutier_d) {
                    require(!(storage_map_bl[var_d] - (storage_map_bi[var_d] + (storage_map_bj[var_d])) > 0), "broken!");
                    require(!(((block.timestamp - unresolved_f4282583) / store_bk) > 0), "broken!");
                    require(0x01 < coutier_d, "broken!");
                }
                require(0 < coutier_d, "broken!");
            }
            require(0 < coutier_d, "broken!");
        }
        var_d = var_d;
    }
    
    /// @custom:selector    0x38fc1090
    /// @custom:signature   getNodeData(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getNodeData(address arg0) public view returns (bytes memory) {
        address var_a = address(arg0);
        return abi.encodePacked(address(storage_map_y[var_a]), storage_map_af[var_a], 0, storage_map_ag[var_a]);
    }
    
    /// @custom:selector    0x45dc3dd8
    /// @custom:signature   setMin(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMin(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        getExtData = arg0;
    }
    
    /// @custom:selector    0x557c77e3
    /// @custom:signature   getRecomCount() public view returns (uint256)
    function getRecomCount() public view returns (uint256) {
        address var_a = address(msg.sender);
        return storage_map_y[var_a];
    }
    
    /// @custom:selector    0xd4229020
    /// @custom:signature   isExitsRecommander(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isExitsRecommander(address arg0) public view returns (bool) {
        address var_a = address(arg0);
        return !(!address(storage_map_y[var_a]));
    }
    
    /// @custom:selector    0xfaca9fb5
    /// @custom:signature   Unresolved_faca9fb5(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_faca9fb5(address arg0) public {
        require(msg.sender == (address(store_b)));
        require(address(arg0));
        store_b = (address(arg0)) | (uint96(store_b));
    }
    
    /// @custom:selector    0x466de65e
    /// @custom:signature   isOverFixResCount(address arg0, uint256 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function isOverFixResCount(address arg0, uint256 arg1) public view returns (bool) {
        require(arg1 > 0, "SafeMath add failed");
        address var_a = address(arg0);
        require(!(!storage_map_bm[var_a]), "SafeMath add failed");
        var_a = address(arg0);
        require(!(storage_map_bn[var_a] + (storage_map_bo[var_a]) < (storage_map_bo[var_a])), "SafeMath add failed");
        require(storage_map_bn[var_a] + (storage_map_bo[var_a]) < (storage_map_bp[var_a]), "SafeMath add failed");
        return 0;
        return 0x01;
        return 0x01;
        var_a = address(arg0);
        require(!(!storage_map_bm[var_a]), "SafeMath add failed");
        var_a = address(arg0);
        require(!(storage_map_bn[var_a] + (storage_map_bo[var_a]) < (storage_map_bo[var_a])), "SafeMath add failed");
        if (storage_map_bn[var_a] + (storage_map_bo[var_a]) < (storage_map_bp[var_a])) {
            return 0;
            return 0x01;
            return 0x01;
        }
    }
    
    /// @custom:selector    0xa2d57853
    /// @custom:signature   Unresolved_a2d57853(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a2d57853(address arg0, uint256 arg1, uint256 arg2) public {
        require(address(burnToken_));
        require(msg.sender == (address(burnToken_)));
        address var_b = address(arg0);
        require(address(burnToken_).code.length);
        (bool success, bytes memory ret0) = address(burnToken_).{ value: 0 ether }Unresolved_79cc6790(var_b); // call
        require(!ret0.length < 0x20);
        emit Event_e981ae53(address(arg0), arg1, 0x60, (arg2 ));
    }
    
    /// @custom:selector    0xdb13771d
    /// @custom:signature   pool24_(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pool24_(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(storage_map_br[var_b], storage_map_bs[var_b], storage_map_bt[var_b], (bytes1(storage_map_bu[var_b])));
    }
    
    /// @custom:selector    0xfeb6217c
    /// @custom:signature   pool24Open() public
    function pool24Open() public {
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        var_a = getCurrentRoundInfo424;
        require(!(block.timestamp > (storage_map_x[var_a])), "!end and execute ended!");
        var_a = getCurrentRoundInfo424;
        require(!(bytes1(storage_map_ai[var_a])), "!end and execute ended!");
        var_a = var_a;
        var_a = getCurrentRoundInfo424;
        storage_map_an[var_a] = 0;
        var_a = getCurrentRoundInfo424;
        storage_map_ai[var_a] = 0x01 | (uint248(storage_map_ai[var_a]));
        getCurrentRoundInfo424 = getCurrentRoundInfo424 + 0x01;
        uint256 var_a = getCurrentRoundInfo424 + 0x01;
        storage_map_y[var_a] = block.timestamp;
        require(!((store_h + block.timestamp) < block.timestamp), "SafeMath add failed");
        var_a = getCurrentRoundInfo424;
        storage_map_x[var_a] = store_h + block.timestamp;
        var_a = getCurrentRoundInfo424;
        storage_map_an[var_a] = 0;
        require(!(!block.timestamp > (storage_map_x[var_a])), "!end and execute ended!");
        var_a = var_a;
    }
    
    /// @custom:selector    0xcce7ec13
    /// @custom:signature   buy(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function buy(address arg0, uint256 arg1) public payable {
        require(0x01 == (bytes1(activated_)), "its not ready yet.  check ?");
        var_d = var_d;
        require(!address(msg.sender).code.length, "rich!");
        require(!(msg.value < 0x3b9aca00), "rich!");
        require(!(msg.value > 0x152d02c7e14af6800000), "rich!");
        require(!(msg.value < getExtData), "min limit!");
        require(!(msg.sender == (address(arg0))), "must be greater than the last investment");
        address var_d = address(msg.sender);
        require(!(msg.value < (storage_map_ar[var_d])), "must be greater than the last investment");
        var_d = address(msg.sender);
        require(!(storage_map_as[var_d] > block.timestamp), "SafeMath sub failed");
        require(!((block.timestamp - (storage_map_as[var_d])) < 0xb4), "more than 3 minutes between 2 investments");
        require(!address(arg0));
        require(address(msg.sender) == (address(arg0)));
        var_d = address(arg0);
        require(!(storage_map_at[var_d]) > 0);
        var_d = address(msg.sender);
        require(storage_map_at[var_d]);
        require(arg1);
        require(0x0a);
        require(!0x01 == coutier_u);
        require(address(coutier_v / 0x01).code.length);
        (bool success, bytes memory ret0) = address(coutier_v / 0x01).{ value: msg.value / 0x0a }deposit(); // call
        require(!((msg.value / 0x0a) > msg.value), "SafeMath sub failed");
        var_d = address(msg.sender);
        storage_map_aw[var_d] = block.timestamp;
        storage_map_as[var_d] = block.timestamp;
        var_d = rID_;
        require(!(block.timestamp > (storage_map_ax[var_d] + getTimeLeft)), "SafeMath add failed");
        var_d = rID_;
        require(!(!block.timestamp > storage_map_ay[var_d]), "SafeMath add failed");
        var_d = address(msg.sender);
        require(!((msg.value - (msg.value / 0x0a)) > (storage_map_az[var_d])), "SafeMath add failed");
        var_d = address(msg.sender);
        storage_map_az[var_d] = msg.value - (msg.value / 0x0a);
        var_d = address(msg.sender);
        require(!(!storage_map_at[var_d]), "SafeMath add failed");
        require(!(!storage_map_at[var_d]), "SafeMath add failed");
        var_d = address(msg.sender);
        require(!(storage_map_at[var_d] + (msg.value - (msg.value / 0x0a)) < (msg.value - (msg.value / 0x0a))), "SafeMath add failed");
        var_d = address(msg.sender);
        storage_map_ba[var_d] = (storage_map_at[var_d]) + (msg.value - (msg.value / 0x0a));
        storage_map_ar[var_d] = msg.value - (msg.value / 0x0a);
        var_d = address(msg.sender);
        require(!(storage_map_az[var_d] > 0), "SafeMath mul failed");
        require(0 < coutier_c, "SafeMath mul failed");
        var_d = 0x07;
        require(!(!(storage_map_az[var_d]) > (storage_map_bb[var_d])), "SafeMath mul failed");
        require(0x01 < coutier_c, "SafeMath mul failed");
        var_d = 0x07;
        require(!(!(storage_map_az[var_d]) > (storage_map_n[var_d])), "SafeMath mul failed");
        require(0x02 < coutier_d, "SafeMath mul failed");
        var_d = address(msg.sender);
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / (msg.value - (msg.value / 0x0a)) == (storage_map_m[var_d]), "SafeMath mul failed");
        require(0x0a, "SafeMath add failed");
        require(!(storage_map_bc[var_d] + (storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / 0x0a) < (storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / 0x0a)), "SafeMath add failed");
        var_d = address(msg.sender);
        storage_map_bc[var_d] = (storage_map_bc[var_d]) + (storage_map_m[var_d] * (msg.value - (msg.value / 0x0a)) / 0x0a);
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require((getGper * (msg.value - (msg.value / 0x0a))) / (msg.value - (msg.value / 0x0a)) == getGper, "SafeMath mul failed");
        require(0x64, "SafeMath mul failed");
        require(!(0 < 0x03), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require(!(!msg.value - (msg.value / 0x0a)), "SafeMath mul failed");
        require((coutier_m * (msg.value - (msg.value / 0x0a))) / (msg.value - (msg.value / 0x0a)) == coutier_m, "SafeMath mul failed");
        if (0x64) {
            require(0x64, "SafeMath add failed");
            require(!(0 < store_bd), "SafeMath add failed");
            var_d = address(storage_map_be[var_d]);
            require(0 < store_bd, "SafeMath add failed");
            require(!(address(storage_map_be[var_d])), "SafeMath add failed");
        }
        var_d = address(msg.sender);
        require(!(address(storage_map_ay[var_d])), "SafeMath add failed");
        require(!(address(storage_map_ay[var_d]) == (address(msg.sender))), "SafeMath add failed");
        require(!(!0 < store_bf), "SafeMath add failed");
        var_d = 0x06;
        require(!(storage_map_bb[var_d] > 0), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(storage_map_bc[var_d] > 0), "SafeMath add failed");
        require(!(!storage_map_ay[var_d] < 0x01), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(unresolved_f4282583 > (storage_map_bh[var_d])), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(0 < (storage_map_at[var_d])), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(!(storage_map_as[var_d]) < coutier_h), "SafeMath add failed");
        require(!(0 > 0), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!((storage_map_z[var_d] + 0) < 0), "SafeMath add failed");
        require(!(!0 < store_bf), "SafeMath mul failed");
        var_d = 0x06;
        require(!(!(getGper * (msg.value - (msg.value / 0x0a))) / 0x64), "SafeMath mul failed");
        require(!(!(getGper * (msg.value - (msg.value / 0x0a))) / 0x64), "SafeMath mul failed");
        require(storage_map_bb[var_d] * ((getGper * (msg.value - (msg.value / 0x0a))) / 0x64) / ((getGper * (msg.value - (msg.value / 0x0a))) / 0x64) == (storage_map_bb[var_d]), "SafeMath mul failed");
        require(0x64, "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(unresolved_f4282583 > (storage_map_bh[var_d])), "SafeMath add failed");
        require(block.timestamp > 0, "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(0 < (storage_map_at[var_d])), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(!(storage_map_as[var_d]) < coutier_h), "SafeMath add failed");
        var_d = address(storage_map_ay[var_d]);
        require(!(storage_map_bi[var_d] + (storage_map_bj[var_d]) < (storage_map_bj[var_d])), "SafeMath add failed");
        require(!(unresolved_f4282583 > block.timestamp), "SafeMath sub failed");
        if (!0 < (storage_map_at[var_d])) {
        }
        if (block.timestamp > 0) {
        }
        if (0x01 < coutier_d) {
            if (0 < coutier_d) {
                if (0 < coutier_d) {
                    require(0x01 < coutier_d, "broken!");
                }
                require(0 < coutier_d, "broken!");
            }
            require(0 < coutier_d, "broken!");
        }
        var_d = var_d;
    }
    
    /// @custom:selector    0xf673011d
    /// @custom:signature   Unresolved_f673011d(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f673011d(address arg0, uint256 arg1) public {
        require(msg.sender == (address(store_b)));
        require(!arg1 > address(this).balance);
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
    }
    
    /// @custom:selector    0x664a7d01
    /// @custom:signature   addOrSetNode(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function addOrSetNode(address arg0, uint256 arg1) public {
        require(msg.sender == (address(store_b)));
        address var_a = address(arg0);
        if (address(storage_map_y[var_a])) {
            var_a = address(arg0);
            storage_map_y[var_a] = (address(arg0)) | (uint96(storage_map_y[var_a]));
            storage_map_x[var_a] = arg1;
            store_bd = 0x01 + store_bd;
            store_bx = (address(arg0)) | (uint96(store_bx));
            uint256 var_c = var_c + 0x60;
            var_a = address(arg0);
            storage_map_y[var_a] = (uint96(storage_map_y[var_a])) | (address(var_c.length));
            storage_map_af[var_a] = var_g;
            storage_map_ag[var_a] = var_h;
        }
    }
    
    /// @custom:selector    0xf2c1585e
    /// @custom:signature   Unresolved_f2c1585e(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f2c1585e(uint256 arg0) public {
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        require(!arg0 > address(this).balance);
        require(address(coutier_v / 0x01).code.length);
        (bool success, bytes memory ret0) = address(coutier_v / 0x01).{ value: arg0 }deposit(); // call
    }
    
    /// @custom:selector    0xc3587980
    /// @custom:signature   setBurnToken(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setBurnToken(address arg0) public {
        require(msg.sender == (address(store_b)));
        burnToken_ = (address(arg0)) | (uint96(burnToken_));
    }
    
    /// @custom:selector    0x66ad0fa2
    /// @custom:signature   setStcPerior4Min(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setStcPerior4Min(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        store_bk = 0x3c * arg0;
    }
    
    /// @custom:selector    0x1406f612
    /// @custom:signature   take4Team() public
    function take4Team() public {
        require(0x01 == (bytes1(activated_)), "its not ready yet.  check ?");
        var_d = var_d;
        require(!address(msg.sender).code.length);
        address var_d = msg.sender;
        require(!(storage_map_by[var_d]) > 0x01);
        var_d = address(msg.sender);
        storage_map_bz[var_d] = 0x01;
        require(!0x01 > (storage_map_by[var_d]));
        (bool success, bytes memory ret0) = address(msg.sender).transfer(storage_map_by[var_d] - 0x01);
        var_d = var_d;
    }
    
    /// @custom:selector    0x32e59133
    /// @custom:signature   getWinRecord(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getWinRecord(address arg0) public view {
        if (!0x02) {
            var_b = var_b + 0x60;
            if (!rID_ > 0x01) {
                var_j = var_l;
                if (!rID_ > 0x02) {
                    var_j = var_l;
                    if (!rID_ > 0x03) {
                        var_j = var_l;
                        if (!getCurrentRoundInfo424 > 0x01) {
                            var_j = var_l;
                            if (!getCurrentRoundInfo424 > 0x02) {
                                var_j = var_l;
                                if (!getCurrentRoundInfo424 > 0x03) {
                                    var_j = var_l;
                                    if (!0 < (0x20 * var_b.length)) {
                                        if (!0 < (0x20 * var_b.length)) {
                                            if (!0 < (0x20 * var_b.length)) {
                                                if (!0 < (0x20 * var_b.length)) {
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
        }
    }
    
    /// @custom:selector    0xee0b5d8b
    /// @custom:signature   getPlayerInfoByAddress(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getPlayerInfoByAddress(address arg0) public view returns (bytes memory) {
        uint256 var_b = var_b + 0x0140;
        address var_d = address(arg0);
        var_d = address(arg0);
        var_d = address(arg0);
        if (0x02 < var_b.length) {
            var_d = address(arg0);
            if (0x03 < var_b.length) {
                var_d = address(arg0);
                if (0x04 < var_b.length) {
                    var_d = address(arg0);
                    if (0x05 < var_b.length) {
                        var_d = address(arg0);
                        if (0x06 < var_b.length) {
                            var_d = address(arg0);
                            if (0x07 < var_b.length) {
                                var_d = address(arg0);
                                if (0x08 < var_b.length) {
                                    if (0x02 < var_b.length) {
                                        if (0x03 < var_b.length) {
                                            if (0x04 < var_b.length) {
                                                if (0x05 < var_b.length) {
                                                    if (0x06 < var_b.length) {
                                                        if (0x07 < var_b.length) {
                                                            if (0x08 < var_b.length) {
                                                                return abi.encodePacked(address(arg0), var_q, var_s, var_u, var_w, var_y, var_aa, var_ac, var_ae, var_ag);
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
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xcbb23f57
    /// @custom:signature   fixRet_(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function fixRet_(uint256 arg0) public view returns (uint256) {
        if (arg0 < coutier_c) {
            var_a = 0x07;
            return storage_map_j[var_a];
        }
    }
    
    /// @custom:selector    0x6995db02
    /// @custom:signature   getRecommanderByAddress(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getRecommanderByAddress(address arg0) public view returns (address) {
        address var_a = address(arg0);
        return address(storage_map_y[var_a]);
    }
    
    /// @custom:selector    0x071bfedf
    /// @custom:signature   setCoutier(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCoutier(address arg0) public {
        require(msg.sender == (address(store_b)));
        coutier_ = (address(arg0)) | (uint96(coutier_));
    }
    
    /// @custom:selector    0x453e4237
    /// @custom:signature   outTeamgen(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function outTeamgen(address arg0, uint256 arg1) public view {
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        address var_a = address(arg0);
        require(storage_map_bp[var_a] > (storage_map_ce[var_a]), "SafeMath sub failed");
        var_a = address(arg0);
        require(!(storage_map_ce[var_a] > (storage_map_bp[var_a])), "SafeMath sub failed");
        require(storage_map_bp[var_a] - (storage_map_ce[var_a]) > arg1, "SafeMath add failed");
        var_a = address(arg0);
        require(!(storage_map_cf[var_a]), "SafeMath add failed");
        var_a = address(arg0);
        require(!((arg1 + (storage_map_cf[var_a])) < (storage_map_cf[var_a])), "SafeMath add failed");
    }
    
    /// @custom:selector    0x520835e8
    /// @custom:signature   getRecommander(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getRecommander(address arg0) public view returns (address) {
        address var_a = address(arg0);
        return address(storage_map_y[var_a]);
    }
    
    /// @custom:selector    0x61011a07
    /// @custom:signature   Unresolved_61011a07(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_61011a07(address arg0) public {
        require(msg.sender == (address(store_b)));
        (bool success, bytes memory ret0) = address(arg0).transfer(address(this).balance);
    }
    
    /// @custom:selector    0x5cb7f43d
    /// @custom:signature   recomB_(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function recomB_(uint256 arg0) public view returns (uint256) {
        if (arg0 < store_bf) {
            var_a = 0x06;
            return storage_map_j[var_a];
        }
    }
    
    /// @custom:selector    0xba02edcf
    /// @custom:signature   getPlayerExtByAddress(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getPlayerExtByAddress(address arg0) public view {
        uint256 var_b = var_b + 0x01a0;
        address var_d = address(arg0);
        require(!(unresolved_f4282583 > (storage_map_bh[var_d])), "SafeMath sub failed");
        var_d = address(arg0);
        require(!(0 < (storage_map_at[var_d])), "SafeMath sub failed");
        require(!(unresolved_f4282583 > block.timestamp), "SafeMath sub failed");
        require(store_bk, "SafeMath add failed");
        require(!(!0 < store_w), "SafeMath add failed");
        var_d = address(arg0);
        require(!(0 < (storage_map_at[var_d])), "SafeMath add failed");
        var_d = address(arg0);
        require(!(!(storage_map_as[var_d]) < coutier_h), "SafeMath add failed");
        var_d = address(arg0);
        require(!(storage_map_az[var_d] > 0), "SafeMath add failed");
        require(0 < coutier_c, "SafeMath add failed");
        var_d = 0x07;
        require(!(!(storage_map_az[var_d]) > (storage_map_bb[var_d])), "SafeMath add failed");
        require(0x01 < coutier_c, "SafeMath add failed");
        var_d = 0x07;
        require(!(!(storage_map_az[var_d]) > (storage_map_n[var_d])), "SafeMath add failed");
        require(0x02 < coutier_d, "SafeMath add failed");
        var_d = 0x0b;
        require(!(!0x02 < var_b.length), "SafeMath add failed");
        var_d = address(arg0);
        require(!(!address(storage_map_ay[var_d])), "SafeMath add failed");
        require(!(!0x03 < var_b.length), "SafeMath add failed");
        require(block.timestamp > 0, "SafeMath add failed");
        var_d = address(arg0);
        require(!(storage_map_bi[var_d] + (storage_map_bj[var_d]) < (storage_map_bj[var_d])), "SafeMath add failed");
        require(!(storage_map_bl[var_d] > (storage_map_bi[var_d] + (storage_map_bj[var_d]))), "SafeMath sub failed");
        require(!(!0x04 < var_b.length), "SafeMath sub failed");
        var_d = address(arg0);
        require(0x01 < (storage_map_by[var_d]), "SafeMath sub failed");
        require(!(!0x05 < var_b.length), "SafeMath sub failed");
        var_d = address(arg0);
        require(0x06 < var_b.length, "SafeMath sub failed");
        var_d = address(arg0);
        require(0x07 < var_b.length, "SafeMath sub failed");
        var_d = address(arg0);
        require(0x01 < (storage_map_ao[var_d]), "SafeMath sub failed");
        require(!(!0x08 < var_b.length), "SafeMath sub failed");
        require(!(!0x01 < store_w), "SafeMath sub failed");
        require(0x01 < coutier_d, "SafeMath sub failed");
        require(!(!0x02 < var_b.length), "SafeMath sub failed");
        require(0 < coutier_d, "SafeMath sub failed");
        require(!(!0x02 < var_b.length), "SafeMath sub failed");
        require(0 < coutier_d, "SafeMath sub failed");
        require(!(unresolved_f4282583 > block.timestamp), "SafeMath sub failed");
        require(store_bk, "SafeMath add failed");
        require(!(((block.timestamp - unresolved_f4282583) / store_bk) > 0), "SafeMath add failed");
        require(block.timestamp > 0, "SafeMath add failed");
        var_d = address(arg0);
        require(!(storage_map_bi[var_d] + (storage_map_bj[var_d]) < (storage_map_bj[var_d])), "SafeMath add failed");
        require(!(storage_map_bl[var_d] > (storage_map_bi[var_d] + (storage_map_bj[var_d]))), "SafeMath sub failed");
        require(!(storage_map_bi[var_d] + (storage_map_bj[var_d]) > (storage_map_bl[var_d])), "SafeMath sub failed");
        require(!(storage_map_bl[var_d] - (storage_map_bi[var_d] + (storage_map_bj[var_d])) > 0), "SafeMath mul failed");
        require(!(((block.timestamp - unresolved_f4282583) / store_bk) > 0), "SafeMath mul failed");
        var_d = address(arg0);
        require(!(storage_map_bb[var_d]), "SafeMath mul failed");
        require(!(!storage_map_ar[var_d]), "SafeMath mul failed");
        require(!(!storage_map_ar[var_d]), "SafeMath mul failed");
        require(storage_map_bb[var_d] * (storage_map_ar[var_d]) / (storage_map_ar[var_d]) == (storage_map_bb[var_d]), "SafeMath mul failed");
        var_g = 0x20;
        var_b = var_g + (0x14 + (0x20 + (0x20 + (0x20 + var_b))));
        if (var_b.length < 0x20) {
            if (0x64) {
                if (!(keccak256(var_y) % 0x64) < 0x0a) {
                    var_b = var_g + (0x14 + (0x20 + (0x20 + (0x20 + var_b))));
                    if (var_b.length < 0x20) {
                        if (store_i) {
                            if ((keccak256(var_y) % store_i) < store_i) {
                                if (!0 < (storage_map_at[var_d])) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xfbcbf5ba
    /// @custom:signature   setFixRet1(uint256[] arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFixRet1(uint256[] arg0) public {
        uint256 var_a = 0x20 + (var_a + (arg0 * 0x20));
        require(msg.sender == (address(store_b)));
        coutier_b = var_a.length;
        var_d = 0x08;
        if (!var_a.length) {
            if (!((var_a + 0x20) + (0x20 * var_a.length)) > (var_a + 0x20)) {
                if (!(keccak256(var_d) + coutier_b) > keccak256(var_d)) {
                }
            }
        }
    }
    
    /// @custom:selector    0xc803bfff
    /// @custom:signature   getRegLimit(address arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getRegLimit(address arg0, address arg1) public view returns (bool) {
        var_a = address(arg1);
        return abi.encodePacked(!(!address(storage_map_y[var_a])), !(storage_map_bm[var_a]), 0);
    }
    
    /// @custom:selector    0x806404cc
    /// @custom:signature   Unresolved_806404cc(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_806404cc(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        burnTokenTimes_ = arg0;
    }
    
    /// @custom:selector    0x6f4acfbb
    /// @custom:signature   Unresolved_6f4acfbb(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_6f4acfbb(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.sender == (address(store_b)));
        require(!((arg1 + arg0) < arg0), "SafeMath add failed");
    }
    
    /// @custom:selector    0x6f5b2263
    /// @custom:signature   getRecomCountByAddress(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getRecomCountByAddress(address arg0) public view returns (uint256) {
        address var_a = address(arg0);
        return storage_map_y[var_a];
    }
    
    /// @custom:selector    0x4eca9928
    /// @custom:signature   Unresolved_4eca9928(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_4eca9928(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        coutier_u = arg0;
    }
    
    /// @custom:selector    0x72d4728f
    /// @custom:signature   finishStc() public view
    function finishStc() public view {
        address var_a = address(msg.sender);
        require(!(unresolved_f4282583 > (storage_map_cg[var_a])), "SafeMath add failed");
        var_a = address(msg.sender);
        require(!(0 < (storage_map_bm[var_a])), "SafeMath add failed");
        var_a = address(msg.sender);
        require(!(!(storage_map_ch[var_a]) < coutier_h), "SafeMath add failed");
        require(!(0 > 0), "SafeMath add failed");
        var_a = address(msg.sender);
        require(!((storage_map_an[var_a] + 0) < 0), "SafeMath add failed");
        require(!(unresolved_f4282583 > block.timestamp), "SafeMath sub failed");
        require(store_bk, "SafeMath add failed");
        require(!(((block.timestamp - unresolved_f4282583) / store_bk) > 0), "SafeMath add failed");
        require(block.timestamp > 0, "SafeMath add failed");
        var_a = address(msg.sender);
        require(!(storage_map_bn[var_a] + (storage_map_bo[var_a]) < (storage_map_bo[var_a])), "SafeMath add failed");
        require(!(storage_map_bp[var_a] > (storage_map_bn[var_a] + (storage_map_bo[var_a]))), "SafeMath sub failed");
        require(!(storage_map_bn[var_a] + (storage_map_bo[var_a]) > (storage_map_bp[var_a])), "SafeMath sub failed");
        require(!(storage_map_bp[var_a] - (storage_map_bn[var_a] + (storage_map_bo[var_a])) > 0), "SafeMath mul failed");
        require(!(((block.timestamp - unresolved_f4282583) / store_bk) > 0), "SafeMath mul failed");
        var_a = address(msg.sender);
        require(!0, "SafeMath mul failed");
        require(!(!storage_map_ci[var_a]), "SafeMath mul failed");
        require(!(!storage_map_ci[var_a]), "SafeMath mul failed");
        require((0 * (storage_map_ci[var_a])) / (storage_map_ci[var_a]) == 0, "SafeMath mul failed");
        var_d = 0x20;
        uint256 var_k = var_d + (0x14 + (0x20 + (0x20 + (0x20 + var_k))));
        if (var_k.length < 0x20) {
            if (0x64) {
                if (!(keccak256(var_n) % 0x64) < 0x0a) {
                    var_k = var_d + (0x14 + (0x20 + (0x20 + (0x20 + var_k))));
                    if (var_k.length < 0x20) {
                        if (store_i) {
                            if ((keccak256(var_n) % store_i) < store_i) {
                                if (!0 < (storage_map_bm[var_a])) {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xad87cfbb
    /// @custom:signature   Unresolved_ad87cfbb(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ad87cfbb(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        require(!(arg0 < block.timestamp), "stage-settle value error.");
        require(!(arg0 < block.timestamp), "stage-settle value error.");
        require(!(!arg0 < block.timestamp), "stage-settle value error.");
        unresolved_f4282583 = arg0;
        require(!(!arg0 > unresolved_f4282583), "stage-settle value error.");
        unresolved_f4282583 = arg0;
        require(!(0x4f1a00 > block.timestamp), "SafeMath sub failed");
        if (!arg0 > (block.timestamp - 0x4f1a00)) {
        }
    }
    
    /// @custom:selector    0x24c33d33
    /// @custom:signature   round_(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function round_(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return abi.encodePacked(storage_map_br[var_b], storage_map_bs[var_b], storage_map_bt[var_b], (bytes1(storage_map_bu[var_b])));
    }
    
    /// @custom:selector    0x8e88fde4
    /// @custom:signature   Unresolved_8e88fde4() public view returns (bytes memory)
    function Unresolved_8e88fde4() public view returns (bytes memory) {
        uint256 var_b = var_b + 0x80;
        var_d = getCurrentRoundInfo424;
        if (!block.timestamp > (storage_map_ax[var_d])) {
            if (!block.timestamp > (storage_map_ax[var_d])) {
                if (!0 < (var_b.length * 0x20)) {
                    return abi.encodePacked(0x20, var_b.length);
                    var_d = getCurrentRoundInfo424;
                    if (!(storage_map_z[var_d]) > 0) {
                        if (0x03) {
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x35c185b9
    /// @custom:signature   setFixRet2(uint256[] arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setFixRet2(uint256[] arg0) public {
        uint256 var_a = 0x20 + (var_a + (arg0 * 0x20));
        require(msg.sender == (address(store_b)));
        store_i = var_a.length;
        var_d = 0x09;
        if (!var_a.length) {
            if (!((var_a + 0x20) + (0x20 * var_a.length)) > (var_a + 0x20)) {
                if (!(keccak256(var_d) + store_i) > keccak256(var_d)) {
                }
            }
        }
    }
    
    /// @custom:selector    0x8fc0a0b5
    /// @custom:signature   setBpool4Min(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setBpool4Min(uint256 arg0) public {
        require(msg.sender == (address(store_b)));
        store_s = arg0 * 0x3c;
        var_a = rID_;
        require(block.timestamp > storage_map_y[var_a], "SafeMath add failed");
        var_a = rID_;
        require(!((store_s + (storage_map_x[var_a])) < (storage_map_x[var_a])), "SafeMath add failed");
        var_a = rID_;
        storage_map_y[var_a] = store_s + (storage_map_x[var_a]);
    }
    
    /// @custom:selector    0xbd3b2603
    /// @custom:signature   outBPool2Win(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function outBPool2Win(address arg0, uint256 arg1) public {
        require(msg.sender == (address(coutier_)));
        require(msg.sender == (address(store_b)));
        var_a = rID_;
        require(!(block.timestamp > storage_map_y[var_a]), "!end and execute ended!");
        require(!(!block.timestamp > storage_map_y[var_a]), "!end and execute ended!");
        var_a = var_a;
        var_a = rID_;
        require(!arg1 > (storage_map_an[var_a]));
        address var_a = address(arg0);
        require(!((arg1 + (storage_map_x[var_a])) < (storage_map_x[var_a])), "SafeMath add failed");
        var_a = address(arg0);
        storage_map_x[var_a] = arg1 + (storage_map_x[var_a]);
        var_a = rID_;
        require(!(arg1 > (storage_map_an[var_a])), "SafeMath sub failed");
        var_a = rID_;
        storage_map_an[var_a] = (storage_map_an[var_a]) - arg1;
        var_a = rID_;
        storage_map_y[var_a] = arg1;
    }
    
    /// @custom:selector    0xfc82d064
    /// @custom:signature   Unresolved_fc82d064(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_fc82d064(address arg0) public {
        require(msg.sender == (address(store_b)));
        coutier_v = (address(arg0)) | (uint96(coutier_v));
    }
    
    /// @custom:selector    0x019b47e8
    /// @custom:signature   getRecommander() public view returns (address)
    function getRecommander() public view returns (address) {
        address var_a = address(msg.sender);
        return address(storage_map_y[var_a]);
    }
}