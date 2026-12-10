[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
thirdweb Account admin key to rotate before its account takes real code

Contract: Account 0xf28f6d582b29d26f3e99c67110324e35c1e273de · project thirdweb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8,375, whose funds not established (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code)

Why this severity: Breaks only if the admin moves its account to real code; it can sign in another admin first.

What happens: This thirdweb Account wallet takes user operations and admin changes on an admin's ECDSA signature; its one admin can also call execute directly. If that admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

What the team can do: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins only on a request whose ECDSA signer is an admin.
- The wallet holds 0.031 ETH [at the block](https://etherscan.io/address/0xf28f6d582b29d26f3e99c67110324e35c1e273de).
