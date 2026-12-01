[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks ETH only once all three signers take real code

Contract: unnamed 0x160cacf4be5c682c5021565c7f7829a56ae6a5c8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $534, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x160cacf4be5c682c5021565c7f7829a56ae6a5c8#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.296 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x160cacf4be5c682c5021565c7f7829a56ae6a5c8#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.
- [A signed payout](https://etherscan.io/tx/0x156f4e50224d3148f47b7a464ddccaacf9e628933534ff7ed32608272d3fdf62) succeeded; the three signers hold no code at the block.
