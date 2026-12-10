[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
thirdweb Account admin key to rotate before its account takes real code

Contract: Account 0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a · project thirdweb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code)

Why this severity: Breaks only if the admin moves its account to real code; it can sign in another admin first.

What happens: This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature. The admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting and no admin can be added; an EIP-7702 delegation keeps working.

What the team can do: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) recovers a user operation's signer with ECDSA and accepts a stored admin; it has no ERC-1271 branch.
- [setPermissionsForSigner](https://etherscan.io/address/0xf22175c80c6e074c171811c59c6c0087e2a6a346#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The [wallet](https://etherscan.io/address/0xd4f8b5e5273a3b01ebcb136a5884caa40f59180a) holds 0.0007 ETH; its balance was 0.00073 ETH at block 24,000,000 and 0.00019 ETH at block 25,000,000, so it has moved.
