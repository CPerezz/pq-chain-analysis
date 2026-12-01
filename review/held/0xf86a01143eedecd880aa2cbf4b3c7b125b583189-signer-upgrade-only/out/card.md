[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT referral mints stop if the affiliate signer's account takes real code

Contract: Archetype 0xf86a01143eedecd880aa2cbf4b3c7b125b583189
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,101, users' and the operator's (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6aad73c8ca98b8e34f314f74875f88f9bdbee339#code)

Why this severity: The signer is fixed in code with no upgrade path, but a mint with no referrer stays open: nothing is locked.

What happens: This NFT clone pays a referral commission on a mint only if its affiliate signer, fixed at deployment, signed the referrer. If that signer's account takes real code, referral mints revert until it is redeployed; plain mints and withdrawals keep working.

What the team can do: None in the contract: mint without naming a referrer; referrers withdraw their commissions by their own call.

Evidence:
- [validateAffiliate](https://etherscan.io/address/0x6aad73c8ca98b8e34f314f74875f88f9bdbee339#code) recovers the signer with ECDSA and reverts unless it equals the stored affiliate signer.
- This clone has no proxy or admin slot: it is an [EIP-1167](https://etherscan.io/address/0xf86a01143eedecd880aa2cbf4b3c7b125b583189#code) minimal proxy with no way to replace the signer.
