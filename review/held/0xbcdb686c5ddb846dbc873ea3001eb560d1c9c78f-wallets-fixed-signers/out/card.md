[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo WalletSimple locks once all 3 signers move to real code

Contract: WalletSimple 0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $243, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f#code)

Why this severity: Breaks only if signers move to real code; each spend needs one ECDSA co-signer, so it locks once all three do.

What happens: A spend needs one of three fixed signers to call and another to sign with ECDSA; all three have no code today. A signer with real code can still call. Once all three accounts take real code, nobody can co-sign and the 0.1345 ETH locks.

What the team can do: Move the funds to a new wallet before the last signer still on a plain key moves its account to real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0xbcdb686c5ddb846dbc873ea3001eb560d1c9c78f#code) needs a signer as caller and a different signer recovered by ecrecover; signers are set only at creation.
