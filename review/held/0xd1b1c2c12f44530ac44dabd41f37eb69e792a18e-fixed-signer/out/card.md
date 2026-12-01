[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bid escrow signer must release open bids before its account takes real code

Contract: unnamed 0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $14, users' funds
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code)

Why this severity: Works until the signer key, fixed in the code, moves its account to real code; the key holder can act first.

What happens: This bid escrow holds about 0.008 ETH and pays it out through cancelBid and claimBid, which require a signature recovered to one address fixed in the code. That address is also the owner and has no code today; once its account takes real code, no bid can leave. An EIP-7702 delegation keeps working.

What the team can do: Sign cancelBid or claimBid for every open bid before the fixed signer account moves to real code.

Evidence:
- The [contract code](https://etherscan.io/address/0xd1b1c2c12f44530ac44dabd41f37eb69e792a18e#code) compares the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b.
