[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT referral links stop if the affiliate signer takes real code

Contract: Archetype 0x1629da0810eb1ff313090e051f9a47e768353e51 · deployed by Xanthous Core: Deployer
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,200, whose funds not established (this address)
Activity: 3 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code)

Why this severity: Breaks only if the affiliate signer moves its account to real code, and no function can replace that key.

What happens: This NFT mint accepts an affiliate only with that affiliate's address signed by one key set when the collection was created. No function changes that key. If its account takes real code, mints with an affiliate fail; mints without one still work. An EIP-7702 delegation keeps working.

What the team can do: (left empty)

Evidence:
- [validateAffiliate](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) recovers the signature with ECDSA and reverts unless it matches the stored affiliate signer.
- [initialize](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) is the only place the affiliate signer is written; it is the stored config.
