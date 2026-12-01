[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Operator submissions stop once that operator's account takes real code

Contract: unnamed 0xbdf5e32c9b525e7dceaada11da50037274125f16
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 190 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x56a3b867c532ff473e95fa1fec0e7a943bdd9a72cb9e411d4326394533a0a7a4.sol)

Why this severity: Each operator submits its own ECDSA-signed record; the committee follow-up call is unconfigured and currently a no-op.

What happens: A committee function lets each operator submit its own ECDSA-signed record through a delegate contract, checked against the operator list. An operator moving to real code stops submitting; a 7702 delegation still recovers. The committee follow-up call is unconfigured, a no-op today.

What the team can do: (left empty)

Evidence:
- [Bytecode](https://etherscan.io/address/0xbdf5e32c9b525e7dceaada11da50037274125f16#code): committeeThreshold and withdrawalQuorum both read 2, and operators(2) reverts: exactly two operators.
- [Bytecode](https://etherscan.io/address/0xa2a849c2f220ee41b725d8077286b807a8e74c8a#code): the delegate recovers one ECDSA signature per call, checks isOperator, and records it; no ERC-1271 call appears there.
- [Bytecode](https://etherscan.io/address/0xfdfc25e2986d7f246fddfdd641b51238c44c4658#code): a separate function already asks a signer with code through ERC-1271.
