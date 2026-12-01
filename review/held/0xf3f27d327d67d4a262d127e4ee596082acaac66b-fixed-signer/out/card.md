[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
WithdrawContract signer must withdraw before its account takes real code

Contract: unnamed 0xf3f27d327d67d4a262d127e4ee596082acaac66b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $298, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x21581883169455ea7f70edbc369b3a3ae5d34aff0e06d24b55eb5ebd7a63b77f.sol)

Why this severity: Breaks only if the signer key's account takes real code before the tokens are withdrawn.

What happens: This unverified contract holds 297.9 USDT and checks ECDSA signatures against one signer address kept in storage slot 0. If that signer's account takes real code, its signatures stop recovering; an EIP-7702 delegation keeps working.

What the team can do: Sign out the remaining USDT withdrawals before moving the signer account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0xf3f27d327d67d4a262d127e4ee596082acaac66b#code): signer() returns slot 0, an account with no code at the block.
