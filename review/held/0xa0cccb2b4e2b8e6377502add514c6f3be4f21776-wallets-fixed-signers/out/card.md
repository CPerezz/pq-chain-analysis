[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Old BitGo-style wallet locks if all three signers move to real code

Contract: WalletSimple 0xa0cccb2b4e2b8e6377502add514c6f3be4f21776
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 7 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa0cccb2b4e2b8e6377502add514c6f3be4f21776#code)

Why this severity: A signer whose account takes real code still sends as the caller; funds lock only once all three signers have real code.

What happens: This wallet, still in use but holding almost no ETH, pays out when one of three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still be the caller; funds lock only once all three signer accounts take real code. An EIP-7702 delegation keeps working.

What the team can do: Have a signer move the wallet's funds to a wallet with changeable signers before all three signer accounts take real code.

Evidence:
- [sendMultiSig](https://etherscan.io/address/0xa0cccb2b4e2b8e6377502add514c6f3be4f21776#code) requires the caller to be a signer and recovers a second signer with ecrecover.
