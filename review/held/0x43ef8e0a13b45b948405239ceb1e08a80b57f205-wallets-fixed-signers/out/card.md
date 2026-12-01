[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Wallet with seven fixed owners locks its ETH if five move to real code

Contract: unnamed 0x43ef8e0a13b45b948405239ceb1e08a80b57f205
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $436, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x10c8ad8a6cfa5b3a4315336a43abda1584e4021c41df767baa36848d3aec970c.sol)

Why this severity: Breaks only if owners move their accounts to real code; three owners can first sign the funds out.

What happens: This wallet pays out only when three of its seven fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once five owners take real code, the 0.2418 ETH is locked.

What the team can do: Before a fifth owner moves its account to real code, have three owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x43ef8e0a13b45b948405239ceb1e08a80b57f205#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [The wallet](https://etherscan.io/address/0x43ef8e0a13b45b948405239ceb1e08a80b57f205) holds 0.2418 ETH after 2 signed executions; none of its seven owners holds code.
