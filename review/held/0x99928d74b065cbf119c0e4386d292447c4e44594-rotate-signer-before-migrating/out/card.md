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
