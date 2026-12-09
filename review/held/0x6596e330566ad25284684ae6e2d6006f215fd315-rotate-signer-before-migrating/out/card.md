[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Multisig owners must be replaced before their accounts move to real code

Contract: unnamed 0x6596e330566ad25284684ae6e2d6006f215fd315
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,290, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x6596e330566ad25284684ae6e2d6006f215fd315#code)

Why this severity: Payouts need three owner ECDSA signatures; the admin can replace an owner whose account takes real code.

What happens: This multisig pays out when three of its five owners sign with ECDSA, and it asks no signer through ERC-1271. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. The admin can add and remove owners.

What the team can do: Replace an owner with the admin's owner functions before that owner moves its account to real code.

Evidence:
- The [contract's bytecode](https://etherscan.io/address/0x6596e330566ad25284684ae6e2d6006f215fd315#code) checks owner signatures with ECDSA and lets only its admin add or remove owners.
- A [signed payout](https://etherscan.io/tx/0x61de10fe6af54964b801f3f4ba491c3aa0247c90c2bff34406cda982820d73ec) succeeded through the signed function.
