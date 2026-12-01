[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
A relayed-call wallet's fixed 3,000-gas owner check locks its tokens for good

Contract: unnamed 0x199b0999e2ead19d0f0e9d459071351de77a210d
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x7ba8390bfb56a852e29e348e39800ac09a09329fcb068293316f1a269fbd9798.sol)

Why this severity: The 3,000 gas is a constant; the wallet is no proxy, and changeOwner replaces the key, not the gas.

What happens: This wallet moves tokens only on its owner's signature, checked with a 3,000-gas ecrecover; it holds 0.4786 DAI. EIP-8151 raises the cost above 3,000, so every relayed call reverts with "Signer does not match owner" and the DAI stays stuck.

What the team can do: Owner 0x236e...781a: move the DAI out with a signed relayed transfer before EIP-8151; the wallet cannot be fixed.

Evidence:
- The [runtime code](https://etherscan.io/address/0x199b0999e2ead19d0f0e9d459071351de77a210d#code) calls address 1 with a constant 3,000 gas and compares the result with the stored owner.
- A [relayed call](https://etherscan.io/tx/0x12868c2ddd3ba65f77a5a12fc5cb1de1bec937d9a5be531b5dd41f9aff2be22c) recovered the owner and succeeded.
