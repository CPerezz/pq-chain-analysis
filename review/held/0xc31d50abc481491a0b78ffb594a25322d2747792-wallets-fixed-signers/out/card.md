[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Admin-quorum contract can drop a migrated admin before its threshold locks

Contract: unnamed 0xc31d50abc481491a0b78ffb594a25322d2747792
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xe55bac87563faf1cbd97d7a0ea43c0b6ba67543a9b1e56b177403eaeeea2b185.sol)

Why this severity: Breaks once a fourth of six admins moves to real code; admins can remove one or lower the threshold first.

What happens: This unverified contract is controlled by 6 admins who authorize config changes and a 0.001 ETH withdrawal with 3 ECDSA signatures. An admin whose account takes real code stops signing; the quorum can drop that admin or lower the threshold before 4 of 6 have real code and lock it.

What the team can do: Before a fourth admin's account takes real code, have the quorum call the admin-update function to drop that admin or lower the threshold.

Evidence:
- [The contract's bytecode](https://etherscan.io/address/0xc31d50abc481491a0b78ffb594a25322d2747792#code) runs the ecrecover precompile before its admin-update and withdrawal selectors.
- [The same bytecode](https://etherscan.io/address/0xc31d50abc481491a0b78ffb594a25322d2747792#code) shows the admin-update path overwriting the admin-count and threshold slots and emitting an AdminUpdated-style log.
