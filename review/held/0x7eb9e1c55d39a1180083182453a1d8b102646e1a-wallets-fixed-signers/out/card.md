[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo wallet locks its funds only once all three signers take real code

Contract: WalletSimple 0x7eb9e1c55d39a1180083182453a1d8b102646e1a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7eb9e1c55d39a1180083182453a1d8b102646e1a#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.003 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [verifyMultiSig](https://etherscan.io/address/0x7eb9e1c55d39a1180083182453a1d8b102646e1a#code) recovers a second signer with ecrecover and requires it to be a signer other than the caller.
