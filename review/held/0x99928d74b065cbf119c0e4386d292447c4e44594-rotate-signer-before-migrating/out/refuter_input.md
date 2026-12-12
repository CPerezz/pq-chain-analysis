# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
SynX router admin must replace an operator key before it moves to real code

Contract: unnamed 0x99928d74b065cbf119c0e4386d292447c4e44594
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x99928d74b065cbf119c0e4386d292447c4e44594#code)

Why this severity: Works until an operator account moves to real code; the live admin can then grant the operator role to a new key.

What happens: This SynX factory router accepts signed requests only when an ECDSA signature recovers to a holder of its operator role. An operator that moves its account to real code stops counting; an EIP-7702 delegation keeps working. The admin can grant the role to a new key.

What the team can do: Grant the operator role to a new key and revoke the old one before moving an operator account to real code.

Evidence:
- The [router's code](https://etherscan.io/address/0x2612bee03f94ba2a00f31c34e587e8d4d5f85085#code) recovers each request signature with ECDSA and reverts unless the signer holds the operator role.
- The [admin account](https://etherscan.io/address/0x00000e6b0c133c0cd0d78f9741c94911d3054773) holds the default admin role, which grants and revokes the operator role.

# Sentences of What happens

- what-1: This SynX factory router accepts signed requests only when an ECDSA signature recovers to a holder of its operator role.  (checks: domain, init, ecdsa, recover, role-a, role-b, unauthorized, operator-role)
- what-2: An operator that moves its account to real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, no-1271)
- what-3: The admin can grant the role to a new key.  (checks: grant, role-admin, admin)

# Other parts and their checks

- evidence-1: checks ecdsa, recover, role-a, role-b, unauthorized
- evidence-2: checks admin, role-admin, grant, revoke, admin-live
- justification: checks role-a, grant, role-admin, admin, admin-live
- action: checks grant, revoke, only-role, role-admin, admin, admin-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] domain: eip712Domain() names the signing domain SynX.FactoryRouter, version 1, on this address
    {"call": "0x99928d74b065cbf119c0e4386d292447c4e44594", "data": "0x84b0196e", "is": "0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099928d74b065cbf119c0e4386d292447c4e4459400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001253796e582e466163746f7279526f757465720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000
- [ok] init: the proxy is initialized (OpenZeppelin Initializable version 1)
    {"storage": "0x99928d74b065cbf119c0e4386d292447c4e44594", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] ecdsa: the implementation calls the ecrecover precompile (address 1) forwarding all gas
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 21,366 bytes
- [ok] recover: ECDSA.recover calls tryRecover on the digest and signature
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "5b5f5f5f5f612bee868661336756"}
    found: present in 21,366 bytes
- [ok] role-a: after ECDSA.recover, the recovered address is passed with OPERATOR_ROLE to the role check (first request path)
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "612be092505050565b90506126c77f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92982612a3c565b"}
    found: present in 21,366 bytes
- [ok] role-b: after ECDSA.recover, the recovered address is passed with OPERATOR_ROLE to the role check (second request path)
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "612be092505050565b90506128587f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92982612a3c565b"}
    found: present in 21,366 bytes
- [ok] unauthorized: the role check reverts with AccessControlUnauthorizedAccount when the account lacks the role
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "7fe2517d3f"}
    found: present in 21,366 bytes
- [ok] operator-role: the role the signature checks use is OPERATOR_ROLE
    {"call": "0x99928d74b065cbf119c0e4386d292447c4e44594", "fn": "OPERATOR_ROLE()(bytes32)", "is": "0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"}
    found: 0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929
- [ok] no-1271: the implementation never asks a signer through ERC-1271
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "1626ba7e", "absent": true}
    found: absent in 21,366 bytes
- [ok] grant: grantRole reads the role's admin role, checks that the caller holds it, then grants the role
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "60205260409020600101546108bc81612401565b6108c6838361246f56"}
    found: present in 21,366 bytes
- [ok] revoke: revokeRole reads the role's admin role, checks that the caller holds it, then revokes the role
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "602052604090206001015461225d81612401565b6108c6838361253b56"}
    found: present in 21,366 bytes
- [ok] only-role: onlyRole checks the caller (msg.sender), not a signature
    {"bytecode": "0x2612bee03f94ba2a00f31c34e587e8d4d5f85085", "has": "5b61240b8133612a3c56"}
    found: present in 21,366 bytes
- [ok] role-admin: the default admin role administers OPERATOR_ROLE
    {"call": "0x99928d74b065cbf119c0e4386d292447c4e44594", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: 0x00000e6b... holds the default admin role
    {"call": "0x99928d74b065cbf119c0e4386d292447c4e44594", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00000e6b0c133c0cd0d78f9741c94911d3054773"], "is": true}
    found: True
- [ok] admin-live: the admin account has sent 272 transactions, so it is a live key
    {"nonce": "0x00000e6b0c133c0cd0d78f9741c94911d3054773", "min": 272}
    found: 272
- [ok] admin-eoa: the admin is an account without code
    {"code": "0x00000e6b0c133c0cd0d78f9741c94911d3054773", "is": "empty"}
    found: empty, 0 bytes
