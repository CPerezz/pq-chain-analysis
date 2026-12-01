[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Smart account's owner key can only be replaced by upgrading its code

Contract: unnamed 0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,452, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40#code)

Why this severity: Signed calls stop once the owner's account takes real code; only a self-authorized upgrade replaces the key.

What happens: This smart account forwards every call to a shared implementation and executes a user operation only when it recovers the stored owner's ECDSA signature. No function can replace that owner; once its account takes real code, the recovery fails for good, and nothing stored here can move again.

What the team can do: Before the owner's account takes real code, authorize an upgrade to post-quantum verification, or move the funds out.

Evidence:
- [The account's code](https://etherscan.io/address/0x1609cca90126a4f51b4800418ba5bbd81d4b9ac6) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40) recovers signatures with the ECDSA precompile; none of its 30 dispatched functions sets a new owner.
- The stored owner has signed 10 recoveries, the latest in a [user operation](https://etherscan.io/tx/0x78a53dc58c168dc9289fbb5d01637101649073d9793e25aeb184a852583a5080) that succeeded; the account holds 1.91 ETH, and its owner has sent no transaction.
