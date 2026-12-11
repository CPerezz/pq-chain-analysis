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
