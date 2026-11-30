[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-two spend wallet locks once its second fixed owner takes real code

Contract: unnamed 0xc191c777a1d8185e139805fc90d4282b1ac58db0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $8,991, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x26e3512a06d4b28ff6745c596c2cdb6456300ffe9fa612fa6e16e0e384caf587.sol)

Why this severity: Nothing replaces an owner; the two owners must move funds before the second takes real code.

What happens: This wallet moves ETH or a token once both of its two fixed owners sign the call with ECDSA, checked against an increasing nonce. A signer whose account takes real code stops counting (an EIP-7702 delegation still counts), so one more owner taking real code locks it.

What the team can do: Move this wallet's funds to a wallet with replaceable owners before its second owner's account takes real code.

Evidence:
- [A real spend](https://etherscan.io/tx/0x1d69bd278bd09dedcc7b42cdf2633356e57350e758e25809df1dde07ef4d0b79) on this wallet recovered both stored owners.
- [The wallet](https://etherscan.io/address/0xc191c777a1d8185e139805fc90d4282b1ac58db0) holds no ETH and $8,991 of USDT; both owners hold no code.
