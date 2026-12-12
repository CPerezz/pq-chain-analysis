[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
AIDaUSBD holders whose accounts take real code lose permit

Contract: AIDollarAlphaUSBD 0x34713d215b51325188fe1e4d4128be6e8aaa87ce
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct approve call still works.

What happens: This vault takes USBD and issues AIDaUSBD shares. A holder approves a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. The permit path is live; no shares exist and withdrawals are off.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) sets the caller's own allowance without a signature.
- [The vault](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) has issued no shares and its withdrawals are switched off; the admin's toggleWithdraw can switch them back on.
