[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
TAP pool locks unreleased deposits if its fixed signer takes real code

Contract: unnamed 0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 23 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xde4d718457a07daf0ad9cf9bc9b0079bf633aa874340e225e5dd92b28de987e3.sol)

Why this severity: Breaks only if the governance signer moves its own account to real code.

What happens: The owner can post a claim root, change the epoch cap or rescue tokens only with an ECDSA signature of a signer fixed in the code. If that signer takes real code, none pass: of 2,207 TAP held, all beyond the 62.4 posted roots cover stays locked. An EIP-7702 delegation keeps working.

What the team can do: Before signer 0x199e54a7... moves to real code, post claim roots that release the deposits; a rescue takes only the surplus.

Evidence:
- [The pool's code](https://etherscan.io/address/0xcfea9a256f1f96269d848cabf1ecb00fd2dd6a28#code) reverts with "bad governance signature" unless the recovered address is the constant signer.
