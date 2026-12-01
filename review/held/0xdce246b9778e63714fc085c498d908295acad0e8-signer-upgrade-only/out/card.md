[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Withdrawal co-signers stop counting once their accounts take real code

Contract: unnamed 0xdce246b9778e63714fc085c498d908295acad0e8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 12 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x0701ec7fd2c74a0898afae01b8b1462b9441e19e9dc5cb5b8a9f8728945afff9.sol)

Why this severity: Breaks only if withdrawers move to real code; the admins can add new withdrawers first.

What happens: One withdrawer sends a withdrawal or swap; a different withdrawer must sign it with ECDSA. It holds no ETH. A co-signer whose account takes real code stops counting (an EIP-7702 delegation keeps working); withdrawals stop once every withdrawer has real code, unless admins add one.

What the team can do: Add a withdrawer whose account has no real code with setWithdrawer before the last such withdrawer moves its account to real code.

Evidence:
- [The contract's code](https://etherscan.io/address/0xdce246b9778e63714fc085c498d908295acad0e8#code) recovers a co-signer with ecrecover and refuses the caller itself (SAME_SIGNER) or anyone off its list (INVALID_COSIGNER).
- [An admin's setWithdrawer call](https://etherscan.io/tx/0xd5409090ee04afb682d991978c8374669f7d6d82c1aace469e682f2a6163feb9) succeeded shortly before the block.
