[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow's fixed signer must settle bids before taking real code

Contract: unnamed 0x85107bc4d1895939a0d72b9fd557f5f88927003c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xf387c3eaefe3c392824e9961110ebd182652ce28c6431e4e6aee1370fafc335d.sol)

Why this severity: Breaks only if the signer moves its own account to real code; the signer is fixed in the code.

What happens: This bid escrow pays out ETH or tokens only after an ECDSA signature that recovers to a signer address written into its code. If that account takes real code, no payout is accepted and nothing else moves the funds; an EIP-7702 delegation keeps working.

What the team can do: Sign the release of every open bid before moving the signer account to real code; an EIP-7702 delegation keeps working.

Evidence:
- The [bytecode](https://etherscan.io/address/0x85107bc4d1895939a0d72b9fd557f5f88927003c#code) compares the recovered address with the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f and reverts with bad-signature.
