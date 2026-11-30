[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with five fixed owners locks 105.7 ETH if three move to real code

Contract: unnamed 0xe2d86d998a497211648db0a18883e6b9d25d0400
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $190,702, whose funds not established (this address)
Activity: 37 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x0bb2ccffbd3e6c485baafcd3a683c54409aade43fb040f074509c594a346eb72.sol)

Why this severity: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.

What happens: This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 105.7 ETH is locked.

What the team can do: Before a third owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xe2d86d998a497211648db0a18883e6b9d25d0400#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [A signed payout](https://etherscan.io/tx/0xfb264d019fe8c0497222a0713490f7b87539bfb8eabc6c09c4a9f228074e98d4) succeeded; the wallet has made eight, and its five owners hold no code.
