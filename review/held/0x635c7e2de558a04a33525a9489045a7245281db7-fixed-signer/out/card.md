[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Custody vault's three fixed signers: two losing real-code accounts locks unlocks

Contract: unnamed 0x635c7e2de558a04a33525a9489045a7245281db7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,609, whose funds not established (this address)
Activity: 1,233 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x1c3e9d6e5a7b00ae0729530d0198a5afb379ba7d871743db6015e49e76838a2c.sol)

Why this severity: Two of three fixed signers taking real code stops every unlock; a third key keeps working.

What happens: This vault completes an unlock request only with two different signatures from its three signer keys, which no function replaces. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two of three move, no unlock completes.

What the team can do: Keep two of the three signer keys without real code, or deploy a new vault and move custody before a second key migrates.

Evidence:
- [An unlock](https://etherscan.io/tx/0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a) passes under EIP-8151 and reverts when one of its signers has real code.
- [Bytecode](https://etherscan.io/address/0x635c7e2de558a04a33525a9489045a7245281db7#code): completion reverts with 'invalid sig1', 'invalid sig2' or 'duplicate sig'.
