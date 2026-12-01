[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo wallet locks funds only once all three fixed signers get real code

Contract: unnamed 0x6e52681fe40fb0778b387e5d75646afcf0e9496c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,485, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x6402b30062ebab7219e5ca08153b78bba7b62963519fcc65ae06d8e4ce70acdb.sol)

Why this severity: A real-code signer still approves by calling the wallet; funds lock only once all three signers have real code.

What happens: This wallet pays out when a fixed signer calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; a delegation keeps working. Its 0.455 ETH locks only once all three signers have real code.

What the team can do: Have a signer move the funds to a wallet with replaceable signers before the last of the three signer accounts takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x6e52681fe40fb0778b387e5d75646afcf0e9496c#code) requires a signer as caller, recovers a second signer with ECDSA and requires it to differ from the caller.
- [A signed payout](https://etherscan.io/tx/0x67c4d5e1fbd131e9408483e6c5c88e7f38e635516402705a771911f8c4e512cd) succeeded; the three signers hold no code at the block.
