[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BitGo-style wallet locks once all three fixed signers take real code

Contract: WalletSimple 0x30b71d015f60e2f959743038ce0aaec9b4c1ea44
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x30b71d015f60e2f959743038ce0aaec9b4c1ea44#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds 1,000 wei. A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.

What the team can do: Have a signer move any funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [A real payout](https://etherscan.io/tx/0x684b720184979b5133defab3b701e7f872f5c8f087935e42677523bc56cf2a79) reverts on a fork once its co-signer has real code, and passes with a delegation.
- [sendMultiSig](https://etherscan.io/address/0x30b71d015f60e2f959743038ce0aaec9b4c1ea44#code) requires a signer as caller and recovers a different second signer with ecrecover.
