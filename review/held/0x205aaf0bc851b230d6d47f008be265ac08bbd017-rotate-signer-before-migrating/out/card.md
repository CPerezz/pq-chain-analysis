[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hooksensor oracle refuses its validator's signals once that key takes real code

Contract: Oracle 0x205aaf0bc851b230d6d47f008be265ac08bbd017 · project hooksensor
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x205aaf0bc851b230d6d47f008be265ac08bbd017#code)

Why this severity: Works until the validator moves its account to real code; the owner can add a new validator key first.

What happens: This oracle accepts a price and stress signal only when its one validator signs it with ECDSA. It is dormant: no signal has been accepted, and the path is open. If that validator's account takes real code, every signal is refused until the owner adds a new key; an EIP-7702 delegation keeps working.

What the team can do: Add a new validator key with addValidator before the validator's account moves to real code, then remove the old key with removeValidator.

Evidence:
- The [verified source](https://etherscan.io/address/0x205aaf0bc851b230d6d47f008be265ac08bbd017#code) recovers each signature with ECDSA and reverts unless the signer is a stored validator.
- Validator [0xb3a6…c5b6](https://etherscan.io/address/0xb3a607aae20b9ae92c72576dd3ede359d76cc5b6) is the only one, with a threshold of one, and its account has no code.
- The [owner](https://etherscan.io/address/0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74), an account without code, can add and remove validators.
