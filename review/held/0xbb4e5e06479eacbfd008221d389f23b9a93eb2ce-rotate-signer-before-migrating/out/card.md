[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Authorisation signer must be replaced before moving to real code

Contract: HyperMintERC721A_2_3_0 0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code)

Why this severity: Signed transfers refuse a signer on real code; the contract manager can replace the signer first.

What happens: Authorised transfers pass when the stored authorisation address signed them with ECDSA. If that address takes real code, its signatures stop counting; the manager can replace it. Signed transfers are live; signed purchases revert while the 500 cap is minted.

What the team can do: Replace the authorisation address with setAddresses before moving that key's account to real code.

Evidence:
- [transferAuthorised](https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code) recovers the signature with ECDSA and compares it with the stored authorisation address.
- [setAddresses](https://etherscan.io/address/0xbb4e5e06479eacbfd008221d389f23b9a93eb2ce#code) lets the contract manager store a new authorisation address.
