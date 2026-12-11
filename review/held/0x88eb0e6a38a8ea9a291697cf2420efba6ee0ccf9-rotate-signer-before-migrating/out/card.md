[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Attestation checker signer must rotate its key before moving to real code

Contract: AttestationChecker 0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9#code)

Why this severity: Works until the one accepted signer's account takes real code; its owner-run, delayed key change must come first.

What happens: The checker accepts a signature that recovers with ECDSA to an address its registry lists. The registry lists one signer: no code, no transactions sent. An account that takes real code stops recovering; an EIP-7702 delegation keeps working.

What the team can do: Add a new attester and remove the old key through the registry before the signer's account takes real code.

Evidence:
- [check](https://etherscan.io/address/0x88eb0e6a38a8ea9a291697cf2420efba6ee0ccf9#code) recovers the signer and returns 5 unless the registry lists it.
