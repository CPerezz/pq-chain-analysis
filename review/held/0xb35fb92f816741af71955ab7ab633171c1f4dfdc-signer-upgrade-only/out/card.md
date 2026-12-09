[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Contract's signatures stop if a signer's account takes real code

Contract: unnamed 0xb35fb92f816741af71955ab7ab633171c1f4dfdc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xb35fb92f816741af71955ab7ab633171c1f4dfdc#code)

Why this severity: Breaks only if a signer moves to real code; each signer can still act by calling the contract directly.

What happens: This contract answers ERC-1271 signature checks by recovering an ECDSA signature and accepting it from one of three addresses written into its code. A signer whose account takes real code stops counting, and can still act by calling the contract directly; an EIP-7702 delegation keeps working.

What the team can do: Act through direct calls from the signer accounts instead of signatures before moving any of them to real code.

Evidence:
- The [code](https://etherscan.io/address/0xb35fb92f816741af71955ab7ab633171c1f4dfdc#code) recovers the signer with all gas and compares it with three constant addresses.
