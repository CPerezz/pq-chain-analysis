[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with three fixed owners locks its ETH once two move to real code

Contract: unnamed 0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $36, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xb2bf69c3c39a8d7fd33a47e7f41ead698fb139771812c3ec54e1825b71e95c06.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds out.

What happens: This wallet pays out on two ECDSA signatures from its three fixed owners; anyone may send the call. It has never paid out. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.02 ETH is locked.

What the team can do: Before a second owner takes real code, have two owners sign a transfer of the ETH to an account that accepts a 2,300-gas transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x4dc04386fc6461ff16894d8e694ad50ccef4a7e6#code) recovers each signature with ecrecover and requires a stored owner, two in all.
