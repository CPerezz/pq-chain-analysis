[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Withdrawal co-signers stop counting once their accounts take real code

Contract: unnamed 0x53fe041aa9dbcba0a72ec778af83b10433559546
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 12 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x5d5064d3d4e531e24331b72862a68f3183ccff556ba2e7608660dd7b9e67aaa7.sol)

Why this severity: Breaks only if withdrawers move to real code; the admins can add new withdrawers first.

What happens: One withdrawer sends a withdrawal or swap; a different withdrawer must sign it with ECDSA. It holds no ETH. A co-signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); withdrawals stop once every withdrawer has real code, unless admins add one.

What the team can do: Add a withdrawer whose account has no real code with setWithdrawer before the last such withdrawer moves its account to real code.

Evidence:
- [The contract's code](https://etherscan.io/address/0x53fe041aa9dbcba0a72ec778af83b10433559546#code) recovers a co-signer with ecrecover and refuses the caller itself (SAME_SIGNER) or anyone off its list (INVALID_COSIGNER).
- [An admin's setWithdrawer call](https://etherscan.io/tx/0x8708532a5a4b808d80a369a6669405d3133f1156aa653ad054001de6a7592165) succeeded shortly before the block.
