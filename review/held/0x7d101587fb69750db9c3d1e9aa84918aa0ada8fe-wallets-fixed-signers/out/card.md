[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH only if all three signers move to real code

Contract: unnamed 0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $18, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xf8fb6f18bdfca09a706f65b17f190a14005e44befc57ec254ffb2c5c0c0fccde.sol)

Why this severity: A signer with real code still calls the spend itself; funds lock only once all three signers have real code.

What happens: This wallet holds 0.01 ETH and pays out when one of three fixed signers calls and a different signer's ECDSA signature approves. A signer with real code can still be the caller, so funds lock only once all three signers take real code. An EIP-7702 delegation still works.

What the team can do: Before all three signers take real code, have one signer send the ETH, with another's signature, to a wallet with changeable signers.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
