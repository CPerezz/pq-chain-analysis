[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo-style wallet locks only if all three signers take real code

Contract: SmartWallet 0x9c91c5f24fd494487d09c42f7a81818f8f558761
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $45, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9c91c5f24fd494487d09c42f7a81818f8f558761#code)

Why this severity: Breaks only if signers move to real code; the three signers are fixed, and funds lock once all three have.

What happens: Each send needs one signer to call and a different signer's ECDSA signature; the three signers, keys with no code today, are fixed. A signer with real code can still call but not sign, so the 0.012 ETH it holds locks once all three signers have real code.

What the team can do: Move the funds to a new wallet before the last signer key moves its account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0x9c91c5f24fd494487d09c42f7a81818f8f558761#code) needs a signer caller and an ECDSA co-signer; signers are set once by init.
- [init](https://etherscan.io/tx/0x452e1fbbbe19f7d16e794647898922c68f79fe0b88f969ba30a79aa42a3cee59) set the three signers.
