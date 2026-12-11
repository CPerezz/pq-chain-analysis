# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ondo KYC signed approvals are dormant and stop for signers with real code

Contract: KYCRegistry 0x71923a93a1f4837e931d888c90a10de4e3678336 · project ondo-finance
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#code)

Why this severity: Nothing breaks unless a role holder moves to real code, and it can still add users by a direct call.

What happens: Ondo's KYC registry adds a user to a group on an ECDSA signature from that group's role holder, or by the holder's direct call. Every group read is gated by the admin role, held only by a Safe, so no key signs today; a key granted later loses only the signed path on real code.

What the team can do: If the Safe grants a group role to an ECDSA key, rotate it or use addKYCAddresses before that key's account takes real code.

Evidence:
- [addKYCAddressViaSignature](https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#code) recovers the signer with ECDSA and requires the group's role.
- [addKYCAddresses](https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#code) lets a holder of the same role add users directly, with no signature.
- Groups 0 and 1 are gated by the [admin role](https://etherscan.io/address/0x71923a93a1f4837e931d888c90a10de4e3678336#readContract), held only by a Safe multisig contract.

# Sentences of What happens

- what-1: Ondo's KYC registry adds a user to a group on an ECDSA signature from that group's role holder, or by the holder's direct call.  (checks: recover, role, direct)
- what-2: Every group read is gated by the admin role, held only by a Safe, so no key signs today; a key granted later loses only the signed path on real code.  (checks: role, admin0, admincount, safecode, recover, no1271, no1271oz)

# Other parts and their checks

- evidence-1: checks recover, role
- evidence-2: checks direct
- evidence-3: checks g0, g1, admin0, admincount, safecode
- justification: checks recover, direct
- action: checks direct, grant, admin0, safethreshold
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "ondo-finance"}

# The author's checks, as run

- [ok] recover: the signed path recovers the signer with ECDSA
    {"source": "0x71923a93a1f4837e931d888c90a10de4e3678336", "file": "contracts/kyc/KYCRegistry.sol", "line": 100, "has": "address signer = ECDSA.recover(expectedMessage, v, r, s);"}
    found: contracts/kyc/KYCRegistry.sol lines 100-100: address signer = ECDSA.recover(expectedMessage, v, r, s);
- [ok] role: the recovered signer must hold the group's role
    {"source": "0x71923a93a1f4837e931d888c90a10de4e3678336", "file": "contracts/kyc/KYCRegistry.sol", "line": 101, "has": "_checkRole(kycGroupRoles[kycRequirementGroup], signer);"}
    found: contracts/kyc/KYCRegistry.sol lines 101-101: _checkRole(kycGroupRoles[kycRequirementGroup], signer);
- [ok] direct: a holder of the group's role adds users by a direct call
    {"source": "0x71923a93a1f4837e931d888c90a10de4e3678336", "file": "contracts/kyc/KYCRegistry.sol", "lines": [158, 165], "has": "external onlyRole(kycGroupRoles[kycRequirementGroup])"}
    found: contracts/kyc/KYCRegistry.sol lines 158-165: function addKYCAddresses( uint256 kycRequirementGroup, address[] calldata addresses ) external onlyRole(kycGroupRoles[ky
- [ok] grant: the role's admin grants a role to a new key
    {"source": "0x71923a93a1f4837e931d888c90a10de4e3678336", "file": "contracts/external/openzeppelin/contracts/access/AccessControl.sol", "lines": [150, 154], "has": "onlyRole(getRoleAdmin(role))"}
    found: contracts/external/openzeppelin/contracts/access/AccessControl.sol lines 150-154: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
- [ok] g0: group 0 is gated by the admin role
    {"call": "0x71923a93a1f4837e931d888c90a10de4e3678336", "fn": "kycGroupRoles(uint256)(bytes32)", "args": ["0"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] g1: group 1 is gated by the admin role
    {"call": "0x71923a93a1f4837e931d888c90a10de4e3678336", "fn": "kycGroupRoles(uint256)(bytes32)", "args": ["1"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admincount: the admin role has one member
    {"call": "0x71923a93a1f4837e931d888c90a10de4e3678336", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 1}
    found: 1
- [ok] admin0: the admin role's member is the Safe 0x7eba8a9c
    {"call": "0x71923a93a1f4837e931d888c90a10de4e3678336", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"], "is": "0x7EBa8a9cAcb4bFbf7e1258b402A8e7aA004ED9FD"}
    found: 0x7eba8a9cacb4bfbf7e1258b402a8e7aa004ed9fd
- [ok] safecode: the admin is a contract (a Safe proxy)
    {"code": "0x7eba8a9cacb4bfbf7e1258b402a8e7aa004ed9fd", "is": "contract"}
    found: contract, 170 bytes
- [ok] no1271: no ERC-1271 selector in the code
    {"bytecode": "0x71923a93a1f4837e931d888c90a10de4e3678336", "has": "1626ba7e", "absent": true}
    found: absent in 5,770 bytes
- [ok] no1271oz: no shifted ERC-1271 selector in the code
    {"bytecode": "0x71923a93a1f4837e931d888c90a10de4e3678336", "has": "0b135d3f", "absent": true}
    found: absent in 5,770 bytes
- [ok] team: the verified source names Ondo Finance as its author
    {"source": "0x71923a93a1f4837e931d888c90a10de4e3678336", "file": "contracts/kyc/KYCRegistry.sol", "line": 26, "has": "@author Ondo Finance"}
    found: contracts/kyc/KYCRegistry.sol lines 26-26: * @author Ondo Finance
- [ok] regadmin: REGISTRY_ADMIN is held by the Safe
    {"call": "0x71923a93a1f4837e931d888c90a10de4e3678336", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xbece676c514da111c8b3698f9a0424811c5c874fd0667943c7e3c04054274a3e", "0"], "is": "0x7EBa8a9cAcb4bFbf7e1258b402A8e7aA004ED9FD"}
    found: 0x7eba8a9cacb4bfbf7e1258b402a8e7aa004ed9fd
- [ok] safethreshold: the Safe is live with threshold 3
    {"call": "0x7eba8a9cacb4bfbf7e1258b402a8e7aa004ed9fd", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
