# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Permit and relayed deposits stop when a holder's account takes real code

Contract: StaticATokenLM 0x2972e60e3a9036c8068d48d052a5a81dcad2af2b · project dtrinity
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)

Why this severity: A holder whose account takes real code loses the signed approve, deposit and withdraw; the direct calls still work.

What happens: It wraps a dLEND WETH aToken: a holder can approve, deposit, withdraw and redeem directly or by ECDSA signature. A holder whose account takes real code loses those signed paths under EIP-8151; direct calls work, and an EIP-7702 delegation still recovers. No wrapper tokens are outstanding.

What the team can do: Warn holders that permit and relayed deposits stop once their account takes real code; direct approve, deposit and withdraw still work.

Evidence:
- The [contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code) has permit, metaDeposit and metaWithdraw beside direct approve, deposit, withdraw and redeem.
- A permit signed by the holder passes at the block; naming another account reverts INVALID_SIGNER. [Contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)
- Total supply and total assets are zero at the block: no wrapper tokens exist. [Contract](https://etherscan.io/address/0x2972e60e3a9036c8068d48d052a5a81dcad2af2b#code)

# Sentences of What happens

- what-1: It wraps a dLEND WETH aToken: a holder can approve, deposit, withdraw and redeem directly or by ECDSA signature.  (checks: name-src, asset, atoken, atoken-name, atoken-underlying, permit-sel, md-sel, mw-sel, approve-sel, deposit-sel, withdraw-sel, redeem-sel)
- what-2: A holder whose account takes real code loses those signed paths under EIP-8151; direct calls work, and an EIP-7702 delegation still recovers.  (checks: permit-src, md-src, mw-src, zero-src, permit-ok, permit-bad, mw-ok, mw-bad, md-ok, md-bad, no-1271, no-1271-legacy, ecdsa, ecdsa-err, approve-ok, max-deposit)
- what-3: No wrapper tokens are outstanding.  (checks: supply, assets)

# Other parts and their checks

- evidence-1: checks permit-sel, md-sel, mw-sel, approve-sel, deposit-sel, withdraw-sel, redeem-sel
- evidence-2: checks permit-ok, permit-bad, permit-src
- evidence-3: checks supply, assets
- justification: checks permit-src, md-src, mw-src, zero-src, permit-bad, md-bad, mw-bad, approve-ok, max-deposit, approve-sel, deposit-sel, withdraw-sel, redeem-sel
- action: checks permit-src, md-src, mw-src, zero-src, permit-bad, md-bad, mw-bad, approve-ok, max-deposit, approve-sel, deposit-sel, withdraw-sel, redeem-sel
- whose (users): checks asset, atoken, deposit-sel, redeem-sel, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "StaticATokenLM", "project": "dtrinity"}

# The author's checks, as run

- [ok] code: 16,193 bytes of code at the address
    {"code": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "is": "contract", "bytes": 16193}
    found: contract, 16,193 bytes
- [ok] name-src: the verified source names the contract StaticATokenLM
    {"source": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "file": "contracts/vaults/atoken_wrapper/StaticATokenLM.sol", "line": 34, "has": "contract StaticATokenLM is ERC20, IStaticATokenLM, IERC4626 {"}
    found: contracts/vaults/atoken_wrapper/StaticATokenLM.sol lines 34-34: contract StaticATokenLM is ERC20, IStaticATokenLM, IERC4626 {
- [ok] asset: it wraps WETH
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "asset()(address)", "is": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"}
    found: 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
- [ok] atoken: the aToken it wraps
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "aToken()(address)", "is": "0xab035f35f3e9891f5756f54bc26dd4a51cd02989"}
    found: 0xab035f35f3e9891f5756f54bc26dd4a51cd02989
- [ok] atoken-name: the aToken it wraps is the dLEND WETH aToken
    {"call": "0xab035f35f3e9891f5756f54bc26dd4a51cd02989", "fn": "name()(string)", "is": "dLEND Wrapped Ether"}
    found: dLEND Wrapped Ether
- [ok] atoken-underlying: that aToken is backed by WETH
    {"call": "0xab035f35f3e9891f5756f54bc26dd4a51cd02989", "fn": "UNDERLYING_ASSET_ADDRESS()(address)", "is": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"}
    found: 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
- [ok] supply: no wrapper tokens are outstanding
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] assets: the wrapper holds no aTokens
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "totalAssets()(uint256)", "is": 0}
    found: 0
- [ok] max-deposit: the deposit path is open: the wrapper still accepts WETH
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "maxDeposit(address)(uint256)", "args": ["0x0000000000000000000000000000000000000000"], "is": 872733739832346562}
    found: 872733739832346562
- [ok] permit-sel: permit is in the dispatcher
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] md-sel: metaDeposit is in the dispatcher
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))"}
    found: 0xea9be77c present
- [ok] mw-sel: metaWithdraw is in the dispatcher
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))"}
    found: 0x60266557 present
- [ok] approve-sel: approve is in the dispatcher
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] deposit-sel: deposit is in the dispatcher
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "deposit(uint256,address)"}
    found: 0x6e553f65 present
- [ok] withdraw-sel: withdraw is in the dispatcher
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "withdraw(uint256,address,address)"}
    found: 0xb460af94 present
- [ok] redeem-sel: redeem is in the dispatcher
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "redeem(uint256,address,address)"}
    found: 0xba087652 present
- [ok] permit-recover: permit recovers the signer with the ECDSA library
    {"source": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "file": "contracts/vaults/atoken_wrapper/ERC20.sol", "line": 113, "has": "address signer = ECDSA.recover("}
    found: contracts/vaults/atoken_wrapper/ERC20.sol lines 113-113: address signer = ECDSA.recover(
- [ok] permit-src: permit requires the recovered signer to be the owner
    {"source": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "file": "contracts/vaults/atoken_wrapper/ERC20.sol", "line": 126, "has": "require(signer == owner, \"INVALID_SIGNER\");"}
    found: contracts/vaults/atoken_wrapper/ERC20.sol lines 126-126: require(signer == owner, "INVALID_SIGNER");
- [ok] md-src: metaDeposit requires the recovered address to be the depositor
    {"source": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "file": "contracts/vaults/atoken_wrapper/StaticATokenLM.sol", "line": 117, "has": "require(depositor == ECDSA.recover(digest, sigParams.v, sigParams.r, sigParams.s), StaticATokenErrors.INVALID_SIGNATURE);"}
    found: contracts/vaults/atoken_wrapper/StaticATokenLM.sol lines 117-117: require(depositor == ECDSA.recover(digest, sigParams.v, sigParams.r, sigParams.s), StaticATokenErrors.INVALID_SIGNATURE)
- [ok] mw-src: metaWithdraw requires the recovered address to be the owner
    {"source": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "file": "contracts/vaults/atoken_wrapper/StaticATokenLM.sol", "line": 162, "has": "require(owner == ECDSA.recover(digest, sigParams.v, sigParams.r, sigParams.s), StaticATokenErrors.INVALID_SIGNATURE);"}
    found: contracts/vaults/atoken_wrapper/StaticATokenLM.sol lines 162-162: require(owner == ECDSA.recover(digest, sigParams.v, sigParams.r, sigParams.s), StaticATokenErrors.INVALID_SIGNATURE);
- [ok] zero-src: the library calls ecrecover and treats an empty answer as an invalid signature
    {"source": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "file": "contracts/vaults/atoken_wrapper/ECDSA.sol", "lines": [137, 139], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));"}
    found: contracts/vaults/atoken_wrapper/ECDSA.sol lines 137-139: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] permit-ok: a permit signed by the holder is accepted at the block
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x6629d4d3bec68c071a671c1e4bd4d3226391da62", "0x000000000000000000000000000000000000dead", 0, 2000000000, 28, "0x0aa36c923421c9910cc5f74ad24804230089b043c3a929c2d4a51b6c74b2f5a6", "0x1338f7b0a372db9b2bbba51c57d717be48730e19a69242286e4d24ae4d6460c9"], "is": "0x"}
    found: 
- [ok] permit-bad: the same signature naming another owner reverts INVALID_SIGNER
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0xff05072644b15e4e5f2d63601dff2c275555ddac", "0x000000000000000000000000000000000000dead", 0, 2000000000, 28, "0x0aa36c923421c9910cc5f74ad24804230089b043c3a929c2d4a51b6c74b2f5a6", "0x1338f7b0a372db9b2bbba51c57d717be48730e19a69242286e4d24ae4d6460c9"], "reverts_with": "INVALID_SIGNER"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e49)
- [ok] mw-ok: the owner's own signature passes the check and fails later on the zero amount
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))()", "args": ["0x6629d4d3bec68c071a671c1e4bd4d3226391da62", "0x6629d4d3bec68c071a671c1e4bd4d3226391da62", 0, 0, false, 2000000000, [28, "0x97448e27c9431901b0f04b5371c20795eb382004afab5b22276a5846b0661b42", "0x461fa7789d65360ba692e4681e91e04b1e25f1a34262e196af01ec2e75e9206a"]], "reverts_with": "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013800000000000000000000000000000000000000000000000000000000000000"}
    found: reverted (eth_call: {'message': 'execution reverted: 8', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000)
- [ok] mw-bad: another account named as owner reverts INVALID_SIGNATURE (3)
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "metaWithdraw(address,address,uint256,uint256,bool,uint256,(uint8,bytes32,bytes32))()", "args": ["0xff05072644b15e4e5f2d63601dff2c275555ddac", "0x6629d4d3bec68c071a671c1e4bd4d3226391da62", 0, 0, false, 2000000000, [28, "0x97448e27c9431901b0f04b5371c20795eb382004afab5b22276a5846b0661b42", "0x461fa7789d65360ba692e4681e91e04b1e25f1a34262e196af01ec2e75e9206a"]], "reverts_with": "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013300000000000000000000000000000000000000000000000000000000000000"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000133)
- [ok] md-ok: the depositor's own signature passes the check and fails later on the zero amount
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))()", "args": ["0x6629d4d3bec68c071a671c1e4bd4d3226391da62", "0x6629d4d3bec68c071a671c1e4bd4d3226391da62", 0, 0, false, 2000000000, ["0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", 0, 0, 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"], [27, "0xb4bff7b12e747dd271a17ef0288272e1ecefe9a64c1d4cf34a7840b958850e21", "0x0a762fb9565c58e862cdb1f97373d687c83d136144a35d5f26ee25831ca96da6"]], "reverts_with": "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013800000000000000000000000000000000000000000000000000000000000000"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: 8', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000)
- [ok] md-bad: another account named as depositor reverts INVALID_SIGNATURE (3)
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "metaDeposit(address,address,uint256,uint16,bool,uint256,(address,address,uint256,uint256,uint8,bytes32,bytes32),(uint8,bytes32,bytes32))()", "args": ["0xff05072644b15e4e5f2d63601dff2c275555ddac", "0x6629d4d3bec68c071a671c1e4bd4d3226391da62", 0, 0, false, 2000000000, ["0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", 0, 0, 0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"], [27, "0x650e9e74c494cc51db5ae8fe376c518492b3e06329e91b8cef225183e3ea0982", "0x07650dd6f6e619c51d35926dba225eb0b2aa60cfde3b892bb056c43a863af8f7"]], "reverts_with": "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013300000000000000000000000000000000000000000000000000000000000000"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: 3', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000)
- [ok] approve-ok: a plain approve call from any account returns true, with no signature
    {"call": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "approve(address,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000001", 1], "from": "0x000000000000000000000000000000000000dead", "is": true}
    found: True
- [ok] no-1271: no ERC-1271 entry point
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the legacy ERC-1271 entry point is absent too
    {"selector": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] ecdsa: the secp256k1 half-order constant of the ECDSA library
    {"bytecode": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "has": "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"}
    found: present in 16,193 bytes
- [ok] ecdsa-err: the ECDSAInvalidSignature error of that library
    {"bytecode": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "has": "f645eedf"}
    found: present in 16,193 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] creation: created by dTRINITY's StaticATokenFactory
    {"tx": "0xd27357dd1e4c6d48e8695fc6a6b7a5a6dfc70eb68cfd86a83333b05915a9b819", "to": "0xcb8f92b9e8b368bfe690a5c6f39a0d6920e1d877", "ok": true}
    found: block 23,987,039, to 0xcb8f92b9e8b368bfe690a5c6f39a0d6920e1d877, succeeded
- [ok] team-src: a source file of this compilation names the dTRINITY protocol
    {"source": "0x2972e60e3a9036c8068d48d052a5a81dcad2af2b", "file": "contracts/dlend/core/interfaces/IPool.sol", "line": 15, "has": "dTRINITY Protocol: https://github.com/dtrinity"}
    found: contracts/dlend/core/interfaces/IPool.sol lines 15-15: * dTRINITY Protocol: https://github.com/dtrinity *
- [skip] team: the team's own repository holds this wrapper's source
    {"ref": "https://github.com/dtrinity/ethereum-solidity-contracts/blob/1a81befd612c001eddfb6b602c11603d2e009eba/contracts/vaults/atoken_wrapper/StaticATokenLM.sol"}
    found: a written record, not re-run
- [skip] factory-ref: the team's deployment names the factory that created it
    {"ref": "https://github.com/dtrinity/ethereum-solidity-contracts/blob/1a81befd612c001eddfb6b602c11603d2e009eba/deployments/ethereum_mainnet/dLend_StaticATokenFactory.json"}
    found: a written record, not re-run
