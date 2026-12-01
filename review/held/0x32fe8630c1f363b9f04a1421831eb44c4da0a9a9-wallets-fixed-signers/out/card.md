[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its assets only once all three signers take real code

Contract: unnamed 0x32fe8630c1f363b9f04a1421831eb44c4da0a9a9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x11006d49a58d94726ec6cd04dd551fb9efabd55448d9527218877e0fbd39638d.sol)

Why this severity: Breaks only once all three signers move to real code; a signer with code still approves by calling in.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. It holds no ETH; its assets lock once all three have real code.

What the team can do: Have two signers move the wallet's tokens to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x32fe8630c1f363b9f04a1421831eb44c4da0a9a9#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
