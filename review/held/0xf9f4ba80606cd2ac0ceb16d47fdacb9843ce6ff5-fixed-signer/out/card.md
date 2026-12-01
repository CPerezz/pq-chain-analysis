[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PrimaBlock pool: its cosigning key is fixed in code

Contract: unnamed 0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,273, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5#code)

Why this severity: Breaks only if key 0xaa0afc85 takes real code; the pool's code fixes it with no setter.

What happens: This PrimaBlock pool holds 5.14 ETH from investors; admin calls need a cosignature from 0xaa0afc85, an address fixed in its code. If 0xaa0afc85 takes real code, cosigned calls stop for good (an EIP-7702 delegation keeps working); an investor payout anyone can call needs no signature.

What the team can do: Holder of 0xaa0afc85: cosign any needed pool admin calls before moving that account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0xc87d2f7fc840c3c70b029f2d75b49a052de241fa#code): the code the pool delegates to holds 0xaa0afc85 as a constant and the 'signByAdmin' marker.
- [Deposit](https://etherscan.io/tx/0xfe3fec1bbd03d1a44588a793b6d8f7d051c7532e1bf713de34f5dd1edd3a90bf): an investor paid in with a signed deposit.
