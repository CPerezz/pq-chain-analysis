[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Robonomics liability: promisor must finalize before taking real code

Contract: RobotLiability 0x367b3f1a56970628fe9318c721506bb6ca3475ea · project robonomics
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $541, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x367b3f1a56970628fe9318c721506bb6ca3475ea#code)

Why this severity: Breaks only if the promisor moves its own account to real code; it can already withhold its result signature.

What happens: This liability holds 0.3 WETH and has not been finalized since 2018. Finalizing needs the stored promisor's ECDSA signature on the result; if that account takes real code, the liability can no longer be finalized.

What the team can do: Sign the result and have the lighthouse finalize this liability before moving the promisor account to real code.

Evidence:
- [The liability](https://etherscan.io/address/0x367b3f1a56970628fe9318c721506bb6ca3475ea#code) forwards every call to unverified code at 0x02b133a8, whose finalize recovers the result signer.
