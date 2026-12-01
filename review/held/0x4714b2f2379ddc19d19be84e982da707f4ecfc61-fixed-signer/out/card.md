[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow's fixed signer must settle bids before taking real code

Contract: unnamed 0x4714b2f2379ddc19d19be84e982da707f4ecfc61
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xab09d187056cfe698f4a49e464a56a53c34a9420758fc035e6f31d1f91726d19.sol)

Why this severity: Breaks only if the signer moves its own account to real code; the signer is fixed in the code.

What happens: Bidders deposit ETH with makeBid, and it leaves only by cancelBid or claimBid; all three need an ECDSA signature of a signer written into the code. If that account takes real code, the deposits stay locked; an EIP-7702 delegation keeps working.

What the team can do: Sign the cancel or claim of every open bid before moving the signer account to real code; an EIP-7702 delegation keeps working.

Evidence:
- The [bytecode](https://etherscan.io/address/0x4714b2f2379ddc19d19be84e982da707f4ecfc61#code) compares the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b and reverts with bad-signature.
