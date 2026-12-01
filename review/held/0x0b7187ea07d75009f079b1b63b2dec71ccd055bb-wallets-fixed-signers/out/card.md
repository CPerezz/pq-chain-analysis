[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Fixed-signer wallet locks 0.42 ETH once all but one signer takes real code

Contract: unnamed 0x0b7187ea07d75009f079b1b63b2dec71ccd055bb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $764, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe02d5f04eeb89424076303790a5f14ee1381c62a3e78125466004cf7d09ca9f0.sol)

Why this severity: Breaks only if signers move to real code; two signers can first move the funds to another wallet.

What happens: This wallet pays out when a signer calls it and two signers' ECDSA signatures approve; the call is no signature, and no function changes signers. A signer whose account takes real code can call but not sign; a delegation still works. Once all but one signer take real code, the 0.42 ETH locks.

What the team can do: Before a second signer moves to real code, send the funds, with two signer signatures, to a wallet whose signers can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x0b7187ea07d75009f079b1b63b2dec71ccd055bb#code) requires a signer as caller, then counts ecrecover'd signer signatures up to required, which is two.
- [A signed transfer](https://etherscan.io/tx/0x3b2f236f2c164119416e403a8f3c86bd64f67b5835709c6287cacb1a188ae5f2) from a signer succeeded; the three signers seen hold no code.
