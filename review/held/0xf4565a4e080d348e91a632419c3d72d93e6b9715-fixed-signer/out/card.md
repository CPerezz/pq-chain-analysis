[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Amlok project wallet locks its USDC if the platform signer moves to real code

Contract: AmlokProjectWallet 0xf4565a4e080d348e91a632419c3d72d93e6b9715
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $535, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c#code)

Why this severity: Breaks only if the platform signer's account takes real code; the wallet has no way to replace that signer.

What happens: This Amlok project wallet holds 535 USDC that leave only through withdrawal, called by its owner with a signature from the platform signer. The signer is set once at setup; if its account takes real code the wallet's USDC is locked. An EIP-7702 delegation keeps working.

What the team can do: Have the project owner withdraw with a platform signature before the platform signer key moves its account to real code.

Evidence:
- [withdrawal](https://etherscan.io/address/0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c#code) recovers the signature and requires it to equal _signer.
