[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo WalletSimple locks its ETH once both fixed signers get real code

Contract: unnamed 0xe9684d8f18f87371fff41782cd764f4d62b70ddb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $465, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa2bc6ede37dbeeb44a1cf3ae45d5e7722531fc7b459aa28785fd4cb815e5af7f.sol)

Why this severity: A real-code signer still approves by calling the wallet; funds lock only once both signers have real code.

What happens: This old BitGo wallet holds its own sendMultiSig for two fixed signers: one calls, the other's ECDSA signature is recovered and must differ. A real-code signer can still call but no longer co-signs; a delegation still works. Funds lock once both signers have real code.

What the team can do: A signer should move the wallet's ETH to a new wallet with replaceable signers before the other signer's account takes real code.

Evidence:
- [The wallet](https://etherscan.io/address/0xe9684d8f18f87371fff41782cd764f4d62b70ddb#code) runs its own sendMultiSig: CALLER must be a signer, the recovered co-signer must be a signer too and differ from the caller.
- [Signer 0](https://etherscan.io/address/0xaa34c9150cc79f4a56478d7587b06b559fa275d8) has sent 114 transactions, signer 1 has sent 13; the wallet holds 0.257 ETH.
