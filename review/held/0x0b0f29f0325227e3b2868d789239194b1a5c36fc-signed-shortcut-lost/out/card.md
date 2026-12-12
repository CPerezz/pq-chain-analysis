[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
KuKuJiao's permit stops working for an account that takes real code

Contract: KuKuJiao 0x0b0f29f0325227e3b2868d789239194b1a5c36fc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x0b0f29f0325227e3b2868d789239194b1a5c36fc#code)

Why this severity: Only the signed approval is lost, and only by taking real code; approve by direct call still works.

What happens: KuKuJiao is an ERC-20 token. A holder can approve a spender by ECDSA signature (permit) or by calling approve. An account with real code loses permit; approve still works, and an EIP-7702 delegation keeps signing. Its whole supply sits with one holder, a contract, so no EOA holds it today.

What the team can do: Warn holders that permit stops working once their account takes real code; they should approve directly.

Evidence:
- [Code](https://etherscan.io/address/0x0b0f29f0325227e3b2868d789239194b1a5c36fc#code): permit recovers the signer with ECDSA and requires the named owner; approve needs no signature.
- [Deployment](https://etherscan.io/tx/0xa2d90d906bfed21f3ad1b3b64b3fd7d6700ed93cea222163f7a13636a1bc2cda) minted the whole supply to one address, a contract that still holds all of it.
