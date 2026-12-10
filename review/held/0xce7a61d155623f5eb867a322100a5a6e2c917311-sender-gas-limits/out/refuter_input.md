# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
DePunk upgrade mints sent with tight gas limits fail under EIP-8151

Contract: DePunk 0xce7a61d155623f5eb867a322100a5a6e2c917311
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $9, whose funds not established (this address)
Activity: 2,497 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code)

Why this severity: Real upgrade mints revert under the change at their senders' own gas limits; senders can set higher limits.

What happens: DePunk lets a token holder upgrade a DePunk with attributes only with a quote signed by its signer key, checked with ecrecover on every upgradeMint call. Under EIP-8151 that check costs more gas, and two real upgrade mints sent with tight gas limits revert.

What the team can do: Re-estimate upgradeMint gas limits under EIP-8151 instead of reusing today's margin; two real upgrade mints ran out under it.

Evidence:
- [upgradeMint](https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code) recovers the quote's signer with ecrecover and requires the stored signer key.
- A [real upgrade mint](https://etherscan.io/tx/0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9) succeeds today and reverts under EIP-8151 with the gas limit it was sent with.

# Sentences of What happens

- what-1: DePunk lets a token holder upgrade a DePunk with attributes only with a quote signed by its signer key, checked with ecrecover on every upgradeMint call.  (checks: callpath, compare, ecrecover, signer)
- what-2: Under EIP-8151 that check costs more gas, and two real upgrade mints sent with tight gas limits revert.  (checks: replay-8151, replay2-8151, signer-eoa, replay-delegated, spec)

# Other parts and their checks

- evidence-1: checks callpath, compare, ecrecover, signer
- evidence-2: checks tx, replay-today, replay-8151, replay-delegated, signer-eoa
- justification: checks replay-today, replay-8151, replay2-today, replay2-8151, ecrecover, proxy-gas
- action: checks callpath, ecrecover, replay-8151, replay2-8151
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] callpath: every upgradeMint call checks the signature before burning attributes
    {"source": "0x18a2c00163140cb8c04ce0a948f9ec64165792d4", "file": "src/DePunk.sol", "lines": [378, 388], "has": "_verifyUpgradeSignature(dePunkTokenId, attributeIds, newMetadataURI, price, signature);"}
    found: src/DePunk.sol lines 378-388: function upgradeMint( uint256 dePunkTokenId, uint256[] calldata attributeIds, string calldata newMetadataURI, uint256 pr
- [ok] compare: the recovered address must equal the stored signerAddress
    {"source": "0x18a2c00163140cb8c04ce0a948f9ec64165792d4", "file": "src/DePunk.sol", "line": 423, "has": "if (_recoverSigner(ethSignedMessageHash, signature) != signerAddress) {"}
    found: src/DePunk.sol lines 423-423: if (_recoverSigner(ethSignedMessageHash, signature) != signerAddress) {
- [ok] ecrecover: the recovery is Solidity's ecrecover, which gives the precompile all remaining gas
    {"source": "0x18a2c00163140cb8c04ce0a948f9ec64165792d4", "file": "src/DePunk.sol", "line": 1100, "has": "return ecrecover(hash, v, r, s);"}
    found: src/DePunk.sol lines 1100-1100: return ecrecover(hash, v, r, s);
- [ok] proxy-gas: the proxy forwards all gas to the implementation, keeping back 1/64
    {"source": "0xce7a61d155623f5eb867a322100a5a6e2c917311", "file": "@openzeppelin/contracts/proxy/Proxy.sol", "line": 31, "has": "let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)"}
    found: @openzeppelin/contracts/proxy/Proxy.sol lines 31-31: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
- [ok] signer: the stored signer at the block is the key recovered in the real transactions
    {"call": "0xce7a61d155623f5eb867a322100a5a6e2c917311", "fn": "signerAddress()(address)", "is": "0x1d19b2f358cf27eb0b7adb9d924db47addfd7197"}
    found: 0x1d19b2f358cf27eb0b7adb9d924db47addfd7197
- [ok] signer-eoa: the signer has no code, so EIP-8151 changes only the price of its recovery
    {"code": "0x1d19b2f358cf27eb0b7adb9d924db47addfd7197", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: the contract is not paused at the block
    {"call": "0xce7a61d155623f5eb867a322100a5a6e2c917311", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] lock: lockTime is unset, so beforeLock passes
    {"call": "0xce7a61d155623f5eb867a322100a5a6e2c917311", "fn": "lockTime()(uint256)", "is": 0}
    found: 0
- [ok] owner: the owner who can upgrade and set the signer is the admin the tool read
    {"call": "0xce7a61d155623f5eb867a322100a5a6e2c917311", "fn": "owner()(address)", "is": "0xfe93d561a66c7f71862219bbd640bddb9f7eb1be"}
    found: 0xfe93d561a66c7f71862219bbd640bddb9f7eb1be
- [ok] rotate: the owner can replace the signer key
    {"source": "0x18a2c00163140cb8c04ce0a948f9ec64165792d4", "file": "src/DePunk.sol", "lines": [530, 533], "has": "function setSignerAddress(address _signerAddress) external onlyOwner {"}
    found: src/DePunk.sol lines 530-533: function setSignerAddress(address _signerAddress) external onlyOwner { require(_signerAddress != address(0), "DePunk: In
- [ok] tx: the upgrade mint was a direct call to this address and succeeded
    {"tx": "0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9", "to": "0xce7a61d155623f5eb867a322100a5a6e2c917311", "ok": true}
    found: block 26,362,497, to 0xce7a61d155623f5eb867a322100a5a6e2c917311, succeeded
- [ok] tx2: a second upgrade mint was a direct call to this address and succeeded
    {"tx": "0x1b003a020a71489547f8e2ade1e2b012d40b8f2487ef4f71659aa81d217ed564", "to": "0xce7a61d155623f5eb867a322100a5a6e2c917311", "ok": true}
    found: block 26,355,861, to 0xce7a61d155623f5eb867a322100a5a6e2c917311, succeeded
- [ok] replay-today: the engine reproduces the real receipt
    {"replay": "0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-8151: under EIP-8151 the same upgrade mint, with its own gas limit, reverts
    {"replay": "0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] replay-delegated: it fails the same way with a 7702 delegation at the signer: the price fails it, not code
    {"replay": "0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9", "run": "eip8151_signer_delegated", "ok": false}
    found: eip8151_signer_delegated: failed
- [ok] replay2-today: the engine reproduces the second real receipt
    {"replay": "0x1b003a020a71489547f8e2ade1e2b012d40b8f2487ef4f71659aa81d217ed564", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay2-8151: under EIP-8151 the second upgrade mint, with its own gas limit, reverts
    {"replay": "0x1b003a020a71489547f8e2ade1e2b012d40b8f2487ef4f71659aa81d217ed564", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [skip] spec: EIP-8151 at the study's commit: a successful recovery costs 200 gas more warm, 3,100 more cold
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
