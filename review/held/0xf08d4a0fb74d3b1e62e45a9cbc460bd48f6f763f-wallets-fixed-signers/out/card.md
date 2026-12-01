[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks its funds only once all three signers take real code

Contract: unnamed 0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f#code)

Why this severity: A signer with real code still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 1 USDT locks only once all three signers have real code.

What the team can do: Have two signers move the USDT to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
