[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Fair.xyz signed mints stop if the signer's account takes real code

Contract: FairxyzPolygonzkEVM 0x2bd938cf96430b7b0879f76b010b589aeec2127c · project fair-xyz
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 100 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xf01b7acce442950909d31328c6919e6be084ed35#code)

Why this severity: Breaks only if the signer's account takes real code; the key is fixed in the code, so only an upgrade can replace it.

What happens: The mint needs an ECDSA signature that recovers to a signer fixed in the code. If that account takes real code, signatures stop recovering to it and signed mints revert; a delegation works. The signed path is dormant: no stage is open, the owner can open one, and only an upgrade changes the signer.

What the team can do: Upgrade the implementation to a new signer key before the Fair.xyz signer's account takes real code.

Evidence:
- [mint](https://etherscan.io/address/0xf01b7acce442950909d31328c6919e6be084ed35#code) recovers the signature with ECDSA and requires the recovered address to equal the signer constant 0x7A6F...cb71.
- The signer [0x7A6F...cb71](https://etherscan.io/address/0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71) has no code at the block and has never sent a transaction: it can still sign.
- The owner, [0x1075...bdb7](https://etherscan.io/address/0x1075266C86Cd9b1B021Af63e09102AF3D2DCBDb7), has no code, has sent 422 transactions and can upgrade the implementation, the only way to change the signer.
