[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its ETH only once all three signers take real code

Contract: unnamed 0x21719167efe23e99c9fec8e6d72e5058a6240cc7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $4, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x5472bd44a478e30089e438daec473fec7b6f49cb17e5ad654b9dc79484cb584d.sol)

Why this severity: Breaks only once all three signers move to real code; a signer with code still approves by calling in.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0024 ETH locks only once all three signers have real code.

What the team can do: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x21719167efe23e99c9fec8e6d72e5058a6240cc7#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
