[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks only once all three fixed signers take real code

Contract: unnamed 0x3834ff1dbfa896c474b626ea461c415eb00e023e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x22ff61ce8a4acf8fe140e8ddd628daa8a58c147f2ed388320182b79e2b8113ec.sol)

Why this severity: A signer with real code can still call; it locks only once all three signers have real code.

What happens: This wallet, last used in August 2026 and holding no ETH, pays out when one of three fixed signers calls and a different signer's ECDSA signature approves. A signer with real code can still call but not sign; a delegation keeps working. Funds lock once all three signers have real code.

What the team can do: Before the last signer gains real code, have two signers move the wallet's funds to a wallet whose signers can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x3834ff1dbfa896c474b626ea461c415eb00e023e#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- [Its last payout](https://etherscan.io/tx/0xeab02ccc7351406bccef85c8f7ab135f87a8b072273fce6a2d51a290cb40e431) was sent by one signer with another signer's signature.
