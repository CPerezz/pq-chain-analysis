[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three multisig with fixed owners locks once two owners move to real code

Contract: unnamed 0x7b36869ca50b6a90655890199b5fe0998028cd6c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $52, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xfbe98beb124cbdf1da832d38e008428e716157232b7c33f185b44aa6e033feb9.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH out.

What happens: This wallet moves funds only on ECDSA signatures of two of its three owners, stored at setup with no function to change them; anyone can relay them. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, its 0.029 ETH is locked.

What the team can do: Before a second owner moves to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's logic](https://etherscan.io/address/0xdbb60b8ae494bd4976ab36a601250e48cdb1bcb0#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A signed execute](https://etherscan.io/tx/0xe7905469f017c76aea8d408e8487929c8b770fad11d760c9013c8a2f53aebb32) on this wallet succeeded.
