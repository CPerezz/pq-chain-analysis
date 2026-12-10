[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
thirdweb Account admin key to rotate before its account takes real code

Contract: Account 0x9bf1fde54be790a5e33815b72987673223468328 · project thirdweb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $183,175, whose funds not established (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code)

Why this severity: Breaks only if the admin moves its account to real code; it can sign in another admin first.

What happens: This thirdweb Account wallet runs user operations and admin changes on its one admin's ECDSA signature; the admin, a plain address, can also call execute directly. If the admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

What the team can do: Have the admin sign a setPermissionsForSigner request adding another plain-address admin before its account takes real code.

Evidence:
- [_validateSignature](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) recovers a user operation's signer with ECDSA and accepts a stored admin.
- [setPermissionsForSigner](https://etherscan.io/address/0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67#code) adds or removes admins on a request whose ECDSA signer is an admin.
- The wallet [holds 183,357 USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x9bf1fde54be790a5e33815b72987673223468328), the same at blocks 24,000,000 and 26,000,000: it is idle.
