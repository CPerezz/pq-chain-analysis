[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
A 1,168-copy wallet's two-signature payout fails for good under EIP-8151

Contract: unnamed 0x5ee190e83ed4f83182da958c10582d60849486af
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $9, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x08b417379dea69621e151474a028a33ed19219a26491e1387695cf7e130d59e1.sol)

Why this severity: The STATICCALL to the precompile gets a fixed 3,072 gas; no proxy or upgrade path exists.

What happens: A copy of a 1,168-wallet family: an owner and a privileged co-signer must each sign a payout. Both go through a STATICCALL given a fixed 3,072 gas, so every recovery fails and no payout runs. The owner setters run only through that same gated call, so a key cannot be rotated either.

What the team can do: Sign a transfer of the 0.005 ETH to a new wallet before EIP-8151 activates; this code has no upgrade path.

Evidence:
- [Runtime bytecode](https://etherscan.io/address/0x5ee190e83ed4f83182da958c10582d60849486af#code) gives the ecrecover precompile a fixed 3,072 gas at a STATICCALL.
- [0x9d55b53f](https://etherscan.io/address/0x5ee190e83ed4f83182da958c10582d60849486af#code) checks one recovered address against any owner flag and a second against flag 3, then calls the signed destination.
