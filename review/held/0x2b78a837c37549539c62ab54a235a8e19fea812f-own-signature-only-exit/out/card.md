[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Cent wallets lock if all linked keys take real code first

Contract: CentWallet 0x2b78a837c37549539c62ab54a235a8e19fea812f
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $70,053, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code)

Why this severity: Breaks only if a wallet's linked keys move to real code; withdrawals need a linked key's signature.

What happens: It holds 38.82 ETH credited to user wallets. An admin pays a wallet out only on the ECDSA signature of a key linked to it. Once all of a wallet's linked keys take real code, its balance stays here; an EIP-7702 delegation keeps working. No calls in the last 90 days.

What the team can do: Tell wallet holders to withdraw, or link a key without real code, before moving their linked keys' accounts to real code.

Evidence:
- [withdraw and link](https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code) accept only an ecrecover signature from a key already linked to the wallet.
