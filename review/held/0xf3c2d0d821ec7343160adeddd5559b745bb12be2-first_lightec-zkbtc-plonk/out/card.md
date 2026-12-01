[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Lightec zkBTC redeem verifier accepts PLONK proofs a quantum attacker can forge

Contract: unnamed 0xf3c2d0d821ec7343160adeddd5559b745bb12be2
Found by: top-callers-classification · Trusts zero-knowledge proofs whose setup a quantum computer could break, so false proofs would pass.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code)

Why this severity: One live deployer key can repoint the bridge to a new transaction verifier with a single call.

What happens: This contract checks the PLONK proof of a Bitcoin redemption for the zkBTC bridge's updateRedeem, which any account can call. With the setup trapdoor a quantum computer recovers, an attacker proves a redemption that never happened on Bitcoin; zkBTC supply is 0.01231898.

What the team can do: Deploy a BtcTxVerifier with a hash-based proof system and have the deployer key call updateBtcTxVerifier on the bridge.

Evidence:
- [Verify](https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code) is the gnark PLONK proof check; the code calls the modexp precompile.
- [The bridge](https://etherscan.io/address/0xf90966fd006a5b18cb0e3a0568226010ced426fd#code) uses BtcTxVerifier 0x1f0f891f, whose redeemVerifier is this contract.
