[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit-style 2-of-3 wallet locks once two of three owners take real code

Contract: unnamed 0x2b8b79b28ece0b2919b4084a20a8bffbb666e356
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x7de35163910f5bc402ca64dcbd068439c3438a50251c9e3b332bc04bc4ef65d9.sol)

Why this severity: Breaks only once two of the three owners move to real code; until then two owners can still sign the funds out.

What happens: This wallet spends only when two distinct owners of its three stored owners sign with ECDSA; the caller need not be an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. Its 0.0007754 ETH and tokens lock once two owners have real code.

What the team can do: Before a second owner takes real code, have two owners sign the funds out to a new wallet that accepts a 2,300-gas ETH transfer.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x2b8b79b28ece0b2919b4084a20a8bffbb666e356#code) recovers each signature with ecrecover and requires distinct owners from its stored mapping.
