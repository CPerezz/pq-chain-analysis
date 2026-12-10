[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Yodl router's fixed rate signer must keep a plain account to keep rates valid

Contract: YodlRouter 0xd89f15383385a492a86005af4accd9486312a3f3 · project yodl
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd89f15383385a492a86005af4accd9486312a3f3#code)

Why this severity: Signed exchange rates stop verifying only if the fixed rate signer moves its account to real code.

What happens: Yodl's router converts payment amounts with a signed exchange rate when a payer picks an external price feed. The rate must be signed with ECDSA by one signer fixed in the code, with no setter. If that signer's account takes real code, these payments fail; an EIP-7702 delegation keeps working.

What the team can do: Deploy a router with a replaceable rate verifier before the rate signer's account moves to real code.

Evidence:
- [verifyRateSignature](https://etherscan.io/address/0xd89f15383385a492a86005af4accd9486312a3f3#code) recovers the rate signature with ECDSA and compares it with the constant RATE_VERIFIER.
