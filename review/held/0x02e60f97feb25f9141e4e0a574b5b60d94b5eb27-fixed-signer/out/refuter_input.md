# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SNP vault locks uncached deposits and reserve if two validators take real code

Contract: SNPBridgeReleaseVault 0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' and the operator's
Activity: 100 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code)

Why this severity: Breaks only if validators move their own accounts to real code; the set is fixed and the vault has no upgrade.

What happens: The vault pays SNP deposits and frees its reserve only on headers sealed by 3 of 4 validators fixed in the code. Once two validators' accounts take real code, no new header can be proven. Deposits under roots cached before still pay; other deposits and the company's surplus (31,331 SNPAD held) lock.

What the team can do: Keep at least three of validators V0-V3 without real code on Ethereum (an EIP-7702 delegation keeps working) while this vault pays.

Evidence:
- [_checkSeals and _validatorBit](https://etherscan.io/address/0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27#code) recover each seal and accept only the immutables V0 to V3.

# Sentences of What happens

- what-1: The vault pays SNP deposits and frees its reserve only on headers sealed by 3 of 4 validators fixed in the code.  (checks: imm, quorum, quorumsrc, verify, fresh, classic, batch, reserve)
- what-2: Once two validators' accounts take real code, no new header can be proven.  (checks: seal, bit, cached)
- what-3: Deposits under roots cached before still pay; other deposits and the company's surplus (31,331 SNPAD held) lock.  (checks: cached, batch, bal, surplus, rescue)

# Other parts and their checks

- evidence-1: checks seal, bit, imm
- justification: checks imm, seal, bit, noupgrade
- action: checks imm, quorum, c0, c1, c2, c3
- whose (mixed): checks todep, surplus, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] seal: each header seal is recovered with ECDSA
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/BridgeProofVerifier.sol", "line": 221, "has": "address signer = ecrecover(digest, v, r, s);"}
    found: contracts/eth/BridgeProofVerifier.sol lines 221-221: address signer = ecrecover(digest, v, r, s);
- [ok] bit: a recovered signer must be one of V0 to V3, else the call reverts
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/BridgeProofVerifier.sol", "lines": [231, 236], "has": "if (signer == V0) return 1;"}
    found: contracts/eth/BridgeProofVerifier.sol lines 231-236: function _validatorBit(address signer) private view returns (uint256) { if (signer == V0) return 1; if (signer == V1) re
- [ok] imm: the four validators are immutables fixed at deployment
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/BridgeProofVerifier.sol", "lines": [56, 59], "has": "address public immutable V0;"}
    found: contracts/eth/BridgeProofVerifier.sol lines 56-59: address public immutable V0; address public immutable V1; address public immutable V2; address public immutable V3;
- [ok] quorumsrc: a header needs at least QUORUM distinct validator seals
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/BridgeProofVerifier.sol", "line": 210, "has": "if (seals.length < QUORUM) revert InsufficientSeals(seals.length);"}
    found: contracts/eth/BridgeProofVerifier.sol lines 210-210: if (seals.length < QUORUM) revert InsufficientSeals(seals.length);
- [ok] quorum: three of the four validators must seal
    {"call": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "fn": "QUORUM()(uint256)", "is": "3"}
    found: 3
- [ok] verify: every header proof goes through the seal check
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/BridgeProofVerifier.sol", "line": 136, "has": "_checkSeals(keccak256(signingHeader), seals);"}
    found: contracts/eth/BridgeProofVerifier.sol lines 136-136: _checkSeals(keccak256(signingHeader), seals);
- [ok] noupgrade: the vault has no pause, no drain and no upgrade
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 27, "has": "no upgrade"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 27-27: /// copied claim reverts cheaply. No pause, no guardian, no emergency drain, no root revocation, no upgrade. The
- [ok] fresh: claim needs a sealed header
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 449, "has": "_provenRoot(p);"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 449-449: (bytes32 root, uint256 snpBlock) = _provenRoot(p);
- [ok] cached: claimCached needs a root cached earlier from a sealed header
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 458, "has": "_requireValidRoot(root);"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 458-458: _requireValidRoot(root);
- [ok] classic: claimClassic needs a sealed header
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 467, "has": "_verifyHeader(p.signingHeader, p.seals);"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 467-467: HeaderInfo memory h = _verifyHeader(p.signingHeader, p.seals);
- [ok] batch: claimBatch needs a sealed header or a cached root
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 23, "has": "root (fresh with exactly 3 seals, cached as a side effect; or cached)"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 23-23: /// root (fresh with exactly 3 seals, cached as a side effect; or cached) and one canonical multiproof; the
- [ok] reserve: withdrawReserve needs a sealed header too
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 555, "has": "_provenTotalDeposited(p);"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 555-555: (uint256 totalDeposited, uint256 snpBlock) = _provenTotalDeposited(p);
- [ok] surplus: the company may only take SNPAD above what is owed to depositors
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 559, "has": "uint256 reserve = balance > owed ? balance - owed : 0;"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 559-559: uint256 reserve = balance > owed ? balance - owed : 0;
- [ok] rescue: rescue cannot move SNPAD
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 626, "has": "if (token == address(SNPAD)) revert CannotRescueSnpad();"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 626-626: if (token == address(SNPAD)) revert CannotRescueSnpad();
- [ok] todep: claims pay the depositor
    {"source": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "file": "contracts/eth/SNPBridgeReleaseVault.sol", "line": 445, "has": "100% to `d.depositor`"}
    found: contracts/eth/SNPBridgeReleaseVault.sol lines 445-445: /// @notice Path 1: pays `d` (100% to `d.depositor`) under a fresh root, which it also caches; `siblings` = its
- [ok] bal: the vault holds about 31,331 SNPAD (18 decimals)
    {"call": "0x772358ef6ed3e18bde1263f7d229601c5fa81875", "fn": "balanceOf(address)(uint256)", "args": ["0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27"], "is": "31331263562810323588543"}
    found: 31331263562810323588543
- [ok] v0: validator V0
    {"call": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "fn": "V0()(address)", "is": "0xae50f12be86692743c6bcca33dc9805e9d50d452"}
    found: 0xae50f12be86692743c6bcca33dc9805e9d50d452
- [ok] c0: V0 has no code at the block
    {"code": "0xae50f12be86692743c6bcca33dc9805e9d50d452", "is": "empty"}
    found: empty, 0 bytes
- [ok] v1: validator V1
    {"call": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "fn": "V1()(address)", "is": "0xd36be45f9b8dad634e5c665539e492e4339c8788"}
    found: 0xd36be45f9b8dad634e5c665539e492e4339c8788
- [ok] c1: V1 has no code at the block
    {"code": "0xd36be45f9b8dad634e5c665539e492e4339c8788", "is": "empty"}
    found: empty, 0 bytes
- [ok] v2: validator V2
    {"call": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "fn": "V2()(address)", "is": "0xe9029b670601435ea0d35367f800aadc8623c800"}
    found: 0xe9029b670601435ea0d35367f800aadc8623c800
- [ok] c2: V2 has no code at the block
    {"code": "0xe9029b670601435ea0d35367f800aadc8623c800", "is": "empty"}
    found: empty, 0 bytes
- [ok] v3: validator V3
    {"call": "0x02e60f97feb25f9141e4e0a574b5b60d94b5eb27", "fn": "V3()(address)", "is": "0xef3a7614f2a57aed7ab71148e53022bd64f96bff"}
    found: 0xef3a7614f2a57aed7ab71148e53022bd64f96bff
- [ok] c3: V3 has no code at the block
    {"code": "0xef3a7614f2a57aed7ab71148e53022bd64f96bff", "is": "empty"}
    found: empty, 0 bytes
