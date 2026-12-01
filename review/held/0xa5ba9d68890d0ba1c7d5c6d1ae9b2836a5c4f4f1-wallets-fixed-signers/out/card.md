[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Multisig owners must replace their keys before two move to real code

Contract: unnamed 0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x07b3f53972c8db2350f1f20fa04161765e6ece5e15dcfb59241516130f98132c.sol)

Why this severity: Breaks only if owners move to real code; until then two owners can sign a call that replaces the owners.

What happens: This wallet executes calls on ECDSA signatures from two of its three owners; such a signed call to the wallet's own setOwners replaces the owners. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code unreplaced, its holdings are locked.

What the team can do: Before an owner moves to real code, have two owners sign an execute to the wallet itself calling setOwners to drop or replace that key.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1#code) recovers each signature with ecrecover and requires each to be a flagged owner.
