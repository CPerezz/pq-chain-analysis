[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Transit orders stop if the quote signer's account takes real code

Contract: TransitStation 0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,690 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code)

Why this severity: Breaks only if the quote signer moves to real code; an authorised caller can replace that key first.

What happens: Every order submitted to this Transit station needs a quote signed with ECDSA by one stored backend key. If that key's account takes real code, new orders here are refused until an authorised caller sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Replace the quote signer with setQuoteSigner before moving that key's account to real code.

Evidence:
- [_verifyAndCollect](https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code) recovers the quote's signer and reverts unless it equals the stored quoteSigner.
- A real [order](https://etherscan.io/tx/0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc) reverts when replayed with real code at the quote signer, and succeeds with a delegation.
