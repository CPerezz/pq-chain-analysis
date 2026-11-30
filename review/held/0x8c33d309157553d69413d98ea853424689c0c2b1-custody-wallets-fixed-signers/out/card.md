[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Multisig with fixed owners locks funds if three owners move to real code

Contract: unnamed 0x8c33d309157553d69413d98ea853424689c0c2b1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,739,334, whose funds not established (this address)
Activity: 23 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x8c33d309157553d69413d98ea853424689c0c2b1#code)

Why this severity: Breaks only if owners move their accounts to real code; three owners can first move the funds out.

What happens: This wallet runs a call only when three of its owners sign it with ECDSA. No function changes the owners or the threshold. An owner whose account takes real code stops counting; if fewer than three owners can still sign, the funds are locked. An EIP-7702 delegation keeps working.

What the team can do: Before any owner moves its account to real code, have three owners sign a transfer of the funds to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x8c33d309157553d69413d98ea853424689c0c2b1#code) recovers each signature with ECDSA and requires an owner, with three signatures.
- [A signed call in June 2023](https://etherscan.io/tx/0x9801db4c1bea500941282bd104d204aed0e8797554021bc92cd2817bf8bf5e69) succeeded; five owners it recovered have no code at the block.
