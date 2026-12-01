[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its ETH only once all three signers take real code

Contract: unnamed 0x3c9c20bda7553ed83f321ba380b1455bc9f0c7ad
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $36, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xddde5e2d440f0ee7a0db2da07563dfb2c5bdf1b92cada773a3581df2c50e445a.sol)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.02 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x841ef683ec4451ea52ad143a68ed1eb47326da1c#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- [A signed payout](https://etherscan.io/tx/0x93f3c0fb53c148e1945e6b405b37a8d68838c4ef590e15b888336e7607aa5659) succeeded on this wallet.
