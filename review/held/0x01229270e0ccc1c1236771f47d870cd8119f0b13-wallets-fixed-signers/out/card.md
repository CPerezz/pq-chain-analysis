[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Three-of-three fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x01229270e0ccc1c1236771f47d870cd8119f0b13
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa606c087d4d94b996be57c72c8d763a2957245a8bcce7629a771adf6da3eff42.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, the three owners can sign the funds out.

What happens: This wallet spends only on ECDSA signatures of all three of its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 1.81 USDT is locked.

What the team can do: Before any owner moves its account to real code, have all three owners sign a transfer of the USDT to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x01229270e0ccc1c1236771f47d870cd8119f0b13#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is three.
- [A signed spend](https://etherscan.io/tx/0x158d59f94d097ebf10d800e2013d52a68250b457ba9afaad71d780600751bad9) on this wallet succeeded.
