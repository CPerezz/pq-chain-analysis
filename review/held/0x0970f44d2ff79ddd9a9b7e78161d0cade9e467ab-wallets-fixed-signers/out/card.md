[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ownbit wallet locks its ETH only once all three owners take real code

Contract: unnamed 0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x9d979363b27d96bd9e6bf0ce1269e2db5181a86d0dd0fd7df25e84ed01374639.sol)

Why this severity: Breaks only once all three owners take real code; one owner's signature already suffices now.

What happens: This wallet holds 0.00066 ETH and spends only on ECDSA signatures of its three fixed owners; anyone can relay them. No owner has been active for 300 blocks, so one signature suffices now; it locks once all three take real code, paid by a 2,300-gas transfer.

What the team can do: Before all three owners take real code, spend the ETH to an address that accepts a plain 2,300-gas transfer, like an EOA.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x0970f44d2ff79ddd9a9b7e78161d0cade9e467ab#code) recovers each signature with the ecrecover precompile and accepts only the three owners fixed at deployment.
- [A past signed spend](https://etherscan.io/tx/0x1f0975529f11804858f3120f990fb022ce69c3d58c495db33e2edfbe5c05b93e) recovered one of the three stored owners.
