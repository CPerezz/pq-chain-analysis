[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks its ETH if two owners take real code

Contract: unnamed 0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $577, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x25f39d522c2fb7369c116c3e3ff1d72ac655973b3c8d5c9d04b08d21b0baa286.sol)

Why this severity: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.32 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6f26a9dae77e0a0bf1527ae4abafcb2c78287ac0#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [A signed payout](https://etherscan.io/tx/0x331ef0c1d674ea3c662d3dcb60d1a529cf1fa37bb53d8930558d3aa47b38c771) succeeded; the three owners hold no code at the block.
