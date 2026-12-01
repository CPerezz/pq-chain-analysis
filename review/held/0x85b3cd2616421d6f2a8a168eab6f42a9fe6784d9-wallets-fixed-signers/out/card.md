[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet proxy locks its ETH if all three signers take real code

Contract: unnamed 0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $148, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xb6dbc907b2e694d145e031137bed3963ab0924131bcce5665c1e959069829c06.sol)

Why this severity: A signer with real code can still call; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves. A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before all three signer accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x4a94d2a45374e3c071df1db39c9d206b45412be1) requires the caller to be a signer and recovers a second signer's ECDSA signature, which must differ from the caller.
- [The three signers](https://etherscan.io/address/0x85b3cd2616421d6f2a8a168eab6f42a9fe6784d9) hold no code; two have sent 789 and 1,299 transactions. The wallet holds 0.082 ETH.
