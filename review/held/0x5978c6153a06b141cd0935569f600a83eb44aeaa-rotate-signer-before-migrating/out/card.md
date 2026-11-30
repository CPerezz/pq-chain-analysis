[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Custody vault signer is fixed and must not move to real code

Contract: unnamed 0x5978c6153a06b141cd0935569f600a83eb44aeaa
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $737,808, users' funds
Activity: 354 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x18cbb504c557338d7044846202cec2f57992feffdd06396451bfcf6693a6a51e.sol)

Why this severity: Breaks only if the signer moves its account to real code; the trusted address is fixed.

What happens: This vault releases ETH and tokens when one signature recovers to the signer address it stores. If that key's account takes real code, withdrawals stop; an EIP-7702 delegation keeps working.

What the team can do: Move the funds to a vault with a replaceable signer before the signer key 0x1620e292… moves its account to real code.

Evidence:
- [Runtime code](https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code) compares the recovered address with storage slot 0x0b, which holds 0x1620e292…
