[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot's signed call path stops once its fixed key takes real code

Contract: unnamed 0xe2f011b751bc2421ce0618bff526ad3de582ce7d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xe598baf8a1a109145f284f80a971278d01eae8965ff48885901a117dd834f05e.sol)

Why this severity: Breaks only if the key's own account moves to real code; the key is a constant in the code with no setter.

What happens: When account 0x0febccc5 calls it, the contract recovers an ECDSA signature and requires the fixed key 0x14400c74 before making its calls. The key is a plain account today; once it takes real code, that path stops for good. It was last used in 2025 and holds dust.

What the team can do: Deploy a new contract with a new key before account 0x14400c74 takes real code; an EIP-7702 delegation keeps working.

Evidence:
- The [runtime code](https://etherscan.io/address/0xe2f011b751bc2421ce0618bff526ad3de582ce7d#code) checks the caller 0x0febccc5, then recovers and compares with the constant key 0x14400c74.
