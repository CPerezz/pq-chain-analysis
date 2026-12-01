[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Three-of-five fixed-owner wallet stops once three owners move to real code

Contract: unnamed 0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 11 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xda13e2e708fb52337d17c53075a52219a69e2c5a4e81d1152391d79ee8b00005.sol)

Why this severity: Breaks only when owners move their own accounts to real code; until three of the five have, the owners can still act.

What happens: This wallet acts only on ECDSA signatures from three of its five stored owners, which no function can change. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once three owners take real code, the wallet can no longer act.

What the team can do: Before a third of the five owners moves its account to real code, move whatever this wallet controls to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40#code) loops over three signatures, recovers each with ecrecover and has no ERC-1271 path.
- [A real execute](https://etherscan.io/tx/0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e) passes under EIP-8151 but reverts once one of its signers has real code.
