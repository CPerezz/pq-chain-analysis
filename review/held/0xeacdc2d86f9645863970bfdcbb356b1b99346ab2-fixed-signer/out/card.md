[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow's hardcoded signer check locks its USDT once that key takes real code

Contract: unnamed 0xeacdc2d86f9645863970bfdcbb356b1b99346ab2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6840f9e25b7ec758be610e25d4207a6af1a978a6b42e186c1ed6f5f1f5c9729a.sol)

Why this severity: Breaks only once the signer moves to real code; the owner, who is the same address, has no setter for it.

What happens: Six money-moving calls on this bid escrow recover an ECDSA signature and require it match one hardcoded address. That address is also the contract's owner, but no owner function can change the hardcoded signer. Its 1.98 USDT locks once the key's account takes real code; a delegation still works.

What the team can do: Move the USDT out through a money-moving call signed by the key before that account takes real code.

Evidence:
- [The contract's bytecode](https://etherscan.io/address/0xeacdc2d86f9645863970bfdcbb356b1b99346ab2#code) recovers a signature and compares it with EQ to a PUSH20 constant.
- [A 2021 call](https://etherscan.io/tx/0xfc1f18c344ad9508a359d9b89bebdff8e7b38241a9260dc8cdf052697d834662) recovered that same address.
