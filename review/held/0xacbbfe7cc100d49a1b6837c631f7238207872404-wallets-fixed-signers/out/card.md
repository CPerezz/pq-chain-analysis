[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Old BitGo-style wallet locks its funds if all three signers move to real code

Contract: unnamed 0xacbbfe7cc100d49a1b6837c631f7238207872404
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $118, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x7be420f5ae338aeacb39cfd1fa3a33f6bea87f5ae661bfce8bb78f3cb07ffa90.sol)

Why this severity: A signer with real code can still call; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of three fixed signers calls it and a second, different signer's ECDSA signature approves. A signer whose account takes real code can still call but no longer signs; an EIP-7702 delegation keeps working.

What the team can do: Have two signers move the funds to a wallet with replaceable signers before all three signer accounts take real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xacbbfe7cc100d49a1b6837c631f7238207872404) requires the caller to be a signer and recovers a second signer's ECDSA signature, which must differ from the caller.
- [A token send](https://etherscan.io/tx/0x7a66ec4178d18c407039270d54a9819de7cbd7ae6decc0d246031b58213342c2) by signer 0 succeeded; the three signers hold no code.
