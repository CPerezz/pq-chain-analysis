# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pearl bridge attesters must be replaced before moving to real code

Contract: BridgeController 0xa6571b73489d4ebfa269a107208665df7c80aef5 · deployed by PearlBridge Bridged WPRL (Ethereum): Deployer
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 4,264 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code)

Why this severity: Works until two attesters move to real code; the admin can grant the role to new keys first.

What happens: This bridge mints wrapped Pearl when at least two of its three attesters sign the mint with ECDSA. An attester whose account takes real code stops counting, while an EIP-7702 delegation keeps working; if two attesters move, mints stop until the admin grants the role to new keys.

What the team can do: Grant the attester role to a new key and revoke the old one before an attester moves its account to real code.

Evidence:
- [executeMint](https://etherscan.io/address/0xf73ed14e53c834ad06353b44be3dbcac74d96620#code) recovers each signature with ECDSA, requires the attester role, and needs at least the threshold, 2.
- The [admin](https://etherscan.io/address/0xc07c5b10fa35c0db94ab47484b9f667b7b649762), a contract with a one-day minimum delay, can grant and revoke the attester role.
- A [real mint](https://etherscan.io/tx/0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663) still succeeds under the change, and reverts once one of its signing attesters has real code.

# Sentences of What happens

- what-1: This bridge mints wrapped Pearl when at least two of its three attesters sign the mint with ECDSA.  (checks: mint, recover, role, count, threshold, members)
- what-2: An attester whose account takes real code stops counting, while an EIP-7702 delegation keeps working; if two attesters move, mints stop until the admin grants the role to new keys.  (checks: recover, threshold, members, floor, grant, grantoz, roleadmin, admin, rcode, rdeleg)

# Other parts and their checks

- evidence-1: checks mint, recover, role, count, threshold
- evidence-2: checks admin, mindelay, roleadmin, grant, grantoz, revoke, revokeoz, admincode
- evidence-3: checks tx, rplain, rcode, rdeleg
- justification: checks recover, role, threshold, members, grant, grantoz, roleadmin, admin
- action: checks grant, grantoz, revoke, revokeoz, roleadmin, admin
- whose (users): checks mint, mintto
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed
- facts the author states beside the tool's: {"label": "deployed by PearlBridge Bridged WPRL (Ethereum): Deployer"}

# The author's checks, as run

- [ok] mint: executeMint verifies the attester signatures before minting
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "line": 838, "has": "_verifyMintSignatures(pearlTxId, recipient, grossAmount, deadline, signatures);"}
    found: contracts/BridgeController.sol lines 838-838: _verifyMintSignatures(pearlTxId, recipient, grossAmount, deadline, signatures);
- [ok] recover: each signature is recovered with ECDSA
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "line": 1492, "has": "address signer = ECDSA.recover(digest, signatures[i]);"}
    found: contracts/BridgeController.sol lines 1492-1492: address signer = ECDSA.recover(digest, signatures[i]);
- [ok] role: the recovered address must hold the attester role
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "line": 1493, "has": "if (!hasRole(RELAYER_ROLE, signer)) revert BC_NotAttester();"}
    found: contracts/BridgeController.sol lines 1493-1493: if (!hasRole(RELAYER_ROLE, signer)) revert BC_NotAttester();
- [ok] count: at least threshold signatures are required
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "line": 1482, "has": "if (signatures.length < threshold) revert BC_BelowThreshold();"}
    found: contracts/BridgeController.sol lines 1482-1482: if (signatures.length < threshold) revert BC_BelowThreshold();
- [ok] floor: the threshold cannot be set below the minimum of 2
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "line": 1090, "has": "if (newThreshold < MIN_THRESHOLD) revert BC_ThresholdTooLow();"}
    found: contracts/BridgeController.sol lines 1090-1090: if (newThreshold < MIN_THRESHOLD) revert BC_ThresholdTooLow();
- [ok] mintto: the minted WPRL goes to the recipient named in the signed mint
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "line": 1029, "has": "wpearl.mint(recipient, netAmount);"}
    found: contracts/BridgeController.sol lines 1029-1029: wpearl.mint(recipient, netAmount);
- [ok] grant: grantRole is public and delegates to OpenZeppelin's role-admin-gated grantRole
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "lines": [1587, 1593], "has": "AccessControlDefaultAdminRulesUpgradeable.grantRole(role, account);"}
    found: contracts/BridgeController.sol lines 1587-1593: function grantRole(bytes32 role, address account) public virtual override(AccessControlUpgradeable, AccessControlDefault
- [ok] grantoz: the role's admin role may grant it
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 141, "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 141-141: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] revoke: revokeRole is public and delegates to OpenZeppelin's role-admin-gated revokeRole
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "contracts/BridgeController.sol", "lines": [1595, 1601], "has": "AccessControlDefaultAdminRulesUpgradeable.revokeRole(role, account);"}
    found: contracts/BridgeController.sol lines 1595-1601: function revokeRole(bytes32 role, address account) public virtual override(AccessControlUpgradeable, AccessControlDefaul
- [ok] revokeoz: the role's admin role may revoke it
    {"source": "0xf73ed14e53c834ad06353b44be3dbcac74d96620", "file": "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 156, "has": "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 156-156: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] roleadmin: the attester role (RELAYER_ROLE) is administered by the default admin role
    {"call": "0xa6571b73489d4ebfa269a107208665df7c80aef5", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: the default admin at the block
    {"call": "0xa6571b73489d4ebfa269a107208665df7c80aef5", "fn": "defaultAdmin()(address)", "is": "0xc07c5b10fa35c0db94ab47484b9f667b7b649762"}
    found: 0xc07c5b10fa35c0db94ab47484b9f667b7b649762
- [ok] admincode: the admin is a contract
    {"code": "0xc07c5b10fa35c0db94ab47484b9f667b7b649762", "is": "contract"}
    found: contract, 5,060 bytes
- [ok] mindelay: the admin contract's minimum delay is one day
    {"call": "0xc07c5b10fa35c0db94ab47484b9f667b7b649762", "fn": "getMinDelay()(uint256)", "is": 86400}
    found: 86400
- [ok] threshold: two attester signatures are needed at the block
    {"call": "0xa6571b73489d4ebfa269a107208665df7c80aef5", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] members: three addresses hold the attester role
    {"call": "0xa6571b73489d4ebfa269a107208665df7c80aef5", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"], "is": 3}
    found: 3
- [ok] tx: a real executeMint sent straight to this bridge succeeded
    {"tx": "0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663", "to": "0xa6571b73489d4ebfa269a107208665df7c80aef5", "ok": true}
    found: block 26,393,524, to 0xa6571b73489d4ebfa269a107208665df7c80aef5, succeeded
- [ok] rplain: under EIP-8151 alone the mint still succeeds
    {"replay": "0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] rcode: with real code at a signing attester the mint reverts
    {"replay": "0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] rdeleg: with an EIP-7702 delegation at the attester the mint succeeds
    {"replay": "0x88e523dc1ebcd19235da058ef694a34f92e4ea697c68920fb63ab1023b9b6663", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
