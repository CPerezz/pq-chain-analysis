[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A trading bot runs relayed instructions only if one fixed key signed

Contract: unnamed 0xe44a2179edab1e638eac86079fe4ed850ca77b6c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xf75fac13716649d3fba72d96fd6fe6886125a3a4b9768c3b294d906f0d16eafb.sol)

Why this severity: The signer is a code literal with no setter; the bot stops accepting it only if that key's account takes real code.

What happens: When 0x0feb...4b9d calls this bot, it runs the instruction only if ecrecover returns the key 0x1440...c961, fixed in the code. If that key's account takes real code, these calls revert; an EIP-7702 delegation keeps working, and 0xf61d...bd37 still moves ETH and WETH directly.

What the team can do: Deploy a successor bot with a replaceable signer before moving 0x1440...c961's account to real code; this one cannot replace it.

Evidence:
- [Runtime code](https://etherscan.io/address/0xe44a2179edab1e638eac86079fe4ed850ca77b6c#code) pushes 0x1440...c961 as a literal and compares it with the ecrecover result.
- [A relayed call](https://etherscan.io/tx/0xe149cd3e6371d22c42a1974e7aa42381ac914e1e48facc021b3df10a0a3a9a1f) from 0x0feb...4b9d to this bot succeeded.
