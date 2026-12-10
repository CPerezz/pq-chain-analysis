[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Proof of XP mints stop if its voucher signer moves to real code

Contract: ProofOfXP 0x47e69cbd049c4aa1bbeb74123737b91de95b238b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 4,211 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can set a new signer first.

What happens: Proof of XP mints a soulbound token only to a caller holding a voucher signed with ECDSA by its stored signer. If that signer's account takes real code, every mint fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Set a new signer with setSigner before the current signer's account moves to real code.

Evidence:
- [mint](https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code) recovers the voucher signer with ECDSA and reverts unless it equals the stored signer; setSigner is owner-only.
- A real [mint](https://etherscan.io/tx/0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5) succeeds under the change but reverts when the signer's account holds real code.
