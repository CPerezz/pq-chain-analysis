[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Claim vault stops paying if the owner account takes real code

Contract: unnamed 0xad179dbba1fac6c839c6827d072672250bcbc991
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 14 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xad179dbba1fac6c839c6827d072672250bcbc991#code)

Why this severity: Nothing breaks until the owner account takes real code; then claims stop until the key is replaced.

What happens: Users draw the vault's QBX with an ECDSA signature that must recover to the owner address it stores. The owner signs each claim: caller, amount, counter, deadline. If the owner's account takes real code, claims stop; an EIP-7702 delegation keeps signing, and the owner can rotate the key first.

What the team can do: Replace the owner key with transferOwnership, or move the balance out with withdraw, before that account takes real code.

Evidence:
- A [real claim](https://etherscan.io/tx/0xe2e3fa433acc8237033c4c20c252891fd2c925070b33e1246dcc396b58c874e2) paid the caller 254.918356164383124 QBX; the vault's balance fell by the same amount.
- The [vault's code](https://etherscan.io/address/0xad179dbba1fac6c839c6827d072672250bcbc991#code) recovers the signature and compares it with the owner it stores.
