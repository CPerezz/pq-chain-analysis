# The card, as a reader sees it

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

# Sentences of What happens

- what-1: This Amlok project wallet holds 535 USDC that leave only through withdrawal, called by its owner with a signature from the platform signer.  (checks: usdc, recover, owner, unlocked)
- what-2: The signer is set once at setup; if its account takes real code the wallet's USDC is locked. An EIP-7702 delegation keeps working.  (checks: set-once, signer)

# Other parts and their checks

- evidence-1: checks recover
- justification: checks recover, set-once
- action: checks recover, owner, signer
- whose (users): checks usdc, owner
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] recover: withdrawal recovers the signature and requires the stored signer
    {"source": "0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c", "file": "contracts/Amlok2/AmlokProjectWallet.sol", "lines": [56, 57], "has": "require(signer == _signer"}
    found: contracts/Amlok2/AmlokProjectWallet.sol lines 56-57: address signer = messageHash.recover(signature); require(signer == _signer, "withdrawal:invalid signature");
- [ok] set-once: _signer is set in initialize
    {"source": "0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c", "file": "contracts/Amlok2/AmlokProjectWallet.sol", "line": 46, "has": "_signer = signer;"}
    found: contracts/Amlok2/AmlokProjectWallet.sol lines 46-46: _signer = signer;
- [ok] signer: the stored signer
    {"call": "0xf4565a4e080d348e91a632419c3d72d93e6b9715", "fn": "_signer()(address)", "is": "0x76e9c5a7e91a4da13be2695de2fb3ee4a54c73e1"}
    found: 0x76e9c5a7e91a4da13be2695de2fb3ee4a54c73e1
- [ok] signer-eoa: the signer has no code today
    {"code": "0x76e9c5a7e91a4da13be2695de2fb3ee4a54c73e1", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner who calls withdrawal
    {"call": "0xf4565a4e080d348e91a632419c3d72d93e6b9715", "fn": "owner()(address)", "is": "0x7985e0cbaacbd5f47ba630744935ab575a70c1c9"}
    found: 0x7985e0cbaacbd5f47ba630744935ab575a70c1c9
- [ok] unlocked: the wallet is unlocked at the block
    {"call": "0xf4565a4e080d348e91a632419c3d72d93e6b9715", "fn": "getIsLocked()(bool)", "is": false}
    found: False
- [ok] usdc: the wallet holds 535 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xf4565a4e080d348e91a632419c3d72d93e6b9715"], "is": "535000100"}
    found: 535000100
