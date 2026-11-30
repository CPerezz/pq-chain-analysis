[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two spend wallet locks once its second fixed signer takes real code

Contract: unnamed 0x8a996346c16619398c1f229c55c65aa7a84e77c8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $22,584, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xc1eb652889732907420adb39143d5af7cf3f79f58df2c09380735a273babaa39.sol)

Why this severity: Nothing replaces a signer; the owners must move funds before the second signer takes real code.

What happens: This wallet pays an ETH or token transfer once both of its two fixed signers sign it with ECDSA, checked against each recipient's spendNonce. A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so one more signer taking real code locks it.

What the team can do: Move this wallet's funds to a wallet with replaceable signers before its second signer's account takes real code.

Evidence:
- [A real spend](https://etherscan.io/tx/0x9ad622d70b68aec9c2e0c1757491beab5851c0480ec296070e5c520e9fedba3b) on this wallet recovered both of its stored owners.
- [The wallet](https://etherscan.io/address/0x8a996346c16619398c1f229c55c65aa7a84e77c8) holds 12.5 ETH; both of its owners hold no code.
