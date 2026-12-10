[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DAI market borrowers whose accounts take real code lose signed withdrawals

Contract: Market 0x0971b1690d101169bfca4715897ad3a9b3c39b26
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code)

Why this severity: A borrower loses only the signed way, and only by moving its account to real code; a direct withdraw still works.

What happens: This market holds borrowers' DAI collateral in escrows; a borrower withdraws by a direct call or lets another party act on its ECDSA signature. Borrowing is paused; governance can unpause it. A borrower whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

What the team can do: Tell borrowers that signed withdrawals stop once their account takes real code; a direct withdraw call keeps working.

Evidence:
- [withdrawOnBehalf](https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code) recovers the signer with ECDSA and requires it to be the borrower; it never asks the borrower's account.
- [withdraw](https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code) pays out the caller's own collateral without a signature.
- In [this transaction](https://etherscan.io/tx/0x8f250134003ba4934305f5d8fd131eb3709e4dda16dae24090617b9beca01fb2) a helper contract withdrew a borrower's collateral on its signature.
