[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its assets only once all three signers take real code

Contract: unnamed 0x14d4ccf979ff98c364ca29d425716f0e2691cef5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xc86a679a448b52226c064b4315f4e4448b7e7d4ce3e0e35b8194bd727a5b6087.sol)

Why this severity: Breaks only once all three signers move to real code; a signer with code still approves by calling in.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. It holds no ETH; its assets lock once all three have real code.

What the team can do: Have two signers move the wallet's tokens to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x14d4ccf979ff98c364ca29d425716f0e2691cef5#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
