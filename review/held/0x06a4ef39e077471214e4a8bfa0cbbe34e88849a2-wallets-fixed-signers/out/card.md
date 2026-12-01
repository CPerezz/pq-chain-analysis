[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallet holding 19 ETH locks once four of its five fixed owners take real code

Contract: unnamed 0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $34,884, whose funds not established (this address)
Activity: 1,378 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x2743f758e8212287c1af08447957bee1d5fcd567005b986a307678c0fb73ef25.sol)

Why this severity: Nothing breaks unless owners move to real code; nobody can replace them, so funds must move first.

What happens: This wallet pays out on ECDSA signatures from two of its five fixed owners, recovered from a relayed spend; owners are set once, at init. An owner with real code stops counting (a delegation still counts); once four of five have real code, only one remains and two signatures are unreachable.

What the team can do: Move the funds to a wallet with changeable signers before a fourth of its five owners moves to real code.

Evidence:
- [A real spend](https://etherscan.io/tx/0x4a4361e437f29415f9f4cacda52dca5452169605da473d2c5f18164fef05096d) on a copy of this wallet's code reverts when its signer has real code, and passes with a delegation.
- [The wallet](https://etherscan.io/address/0x06a4ef39e077471214e4a8bfa0cbbe34e88849a2) holds 19.33 ETH and needs 2 of its 5 owners; all five hold no code.
