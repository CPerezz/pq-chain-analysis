[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT referral mints stop if the affiliate signer key takes real code

Contract: Archetype 0xfed18c828277e3bd8610f9bae432e65a651706f7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,988, whose funds not established (this address)
Activity: 148 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x4f855a1db3038d0ce37b99da2a555ad8fceace3d#code)

Why this severity: Only referral mints need the key, no function replaces it, and the sale is minted out today.

What happens: Mints that name an affiliate need a signature from one key set at deployment. If that key's account takes real code, those mints fail; an EIP-7702 delegation keeps working, and mints without an affiliate need no signature. All 5,656 tokens are minted; the owner can raise the cap.

What the team can do: (left empty)

Evidence:
- [validateAffiliate](https://etherscan.io/address/0x4f855a1db3038d0ce37b99da2a555ad8fceace3d#code) recovers the signer of the affiliate's address and requires the configured affiliate signer.
