[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Empty BitGo-style wallet would lock once all three signers take real code

Contract: unnamed 0x79513c52a771830fb97b3912e47cde50f0227f53
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x2ee9610dc4b5d29a9ce3981aa26bd19cab34cbe60ee46aed0e256239350093e0.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds no ETH at the block. A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.

What the team can do: Send no new funds here; have a signer move anything received to a wallet with replaceable signers before the last signer takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x79513c52a771830fb97b3912e47cde50f0227f53#code) requires a signer as caller and recovers a different second signer with ecrecover.
- [A signed send](https://etherscan.io/tx/0x0a0c3b26cff9e518a56e32eedf8a434e2f1f68a5843f094e90dba2b5f245f94a) on this wallet succeeded at block 25,864,021.
