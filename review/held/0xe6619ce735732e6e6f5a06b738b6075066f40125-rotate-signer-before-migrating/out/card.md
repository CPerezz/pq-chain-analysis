[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Token launcher stops creating tokens if its signer moves to real code

Contract: ParlayCoreSimple 0xe6619ce735732e6e6f5a06b738b6075066f40125
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xe6619ce735732e6e6f5a06b738b6075066f40125#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can install a new signer key first.

What happens: This token launcher creates a token only when the request carries an ECDSA signature from one stored signer key. If that signer's account moves to real code, new launches fail until the owner sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- The [deployed code](https://etherscan.io/address/0xe6619ce735732e6e6f5a06b738b6075066f40125#code) recovers the signer with ecrecover and reverts "invalid signature" unless it equals the stored signer.
- A [launch in July 2024](https://etherscan.io/tx/0xa7242f7a307806bfda4b22850c831a08355158596c0aae6330a25d8583d90351) succeeded with a request signed by the same stored signer key.
- Only the [owner](https://etherscan.io/address/0x4000e0ecb37a3917b93f82cea2dcf0052da480ed), an account that has sent transactions, can call setSigner to replace the key.
