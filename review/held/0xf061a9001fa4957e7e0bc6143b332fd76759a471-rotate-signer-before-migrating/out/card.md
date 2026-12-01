[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
JurasickPets whitelist mint stops if its signer takes real code

Contract: JurasickPets 0xf061a9001fa4957e7e0bc6143b332fd76759a471
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $17,649, the operator's own
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf061a9001fa4957e7e0bc6143b332fd76759a471#code)

Why this severity: Breaks only if the whitelist key holder moves its own account to real code.

What happens: Whitelist minting needs an ECDSA signature from a signer fixed at deployment. If that account takes real code, whitelist minting stops for good; an EIP-7702 delegation keeps working. Sales are closed at the block; the live owner can reopen them, and the public mint needs no signature.

What the team can do: Keep whitelist signer 0x78733e0e without real code while whitelist minting may reopen; no function can replace it.

Evidence:
- [checkWL](https://etherscan.io/address/0xf061a9001fa4957e7e0bc6143b332fd76759a471#code) requires the recovered address to equal the stored whitelist signer.
