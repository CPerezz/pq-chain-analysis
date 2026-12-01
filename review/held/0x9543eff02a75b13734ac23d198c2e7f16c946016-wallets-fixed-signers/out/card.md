[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its funds only once all three signers take real code

Contract: unnamed 0x9543eff02a75b13734ac23d198c2e7f16c946016
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe425283a2f538b36f20c4c28c5c364adad1b6f019cd5b622f382e206f9326720.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0047 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x9543eff02a75b13734ac23d198c2e7f16c946016#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
