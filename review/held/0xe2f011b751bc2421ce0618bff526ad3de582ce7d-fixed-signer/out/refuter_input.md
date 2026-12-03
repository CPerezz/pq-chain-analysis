# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bot's signed call path stops once its fixed key takes real code

Contract: unnamed 0xe2f011b751bc2421ce0618bff526ad3de582ce7d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xe598baf8a1a109145f284f80a971278d01eae8965ff48885901a117dd834f05e.sol)

Why this severity: Breaks only if the key's own account moves to real code; the key is a constant in the code with no setter.

What happens: When account 0x0febccc5 calls it, the contract recovers an ECDSA signature and requires the fixed key 0x14400c74 before making its calls. The key is a plain account today; once it takes real code, that path stops for good. It was last used in 2025 and holds dust.

What the team can do: Deploy a new contract with a new key before account 0x14400c74 takes real code; an EIP-7702 delegation keeps working.

Evidence:
- The [runtime code](https://etherscan.io/address/0xe2f011b751bc2421ce0618bff526ad3de582ce7d#code) checks the caller 0x0febccc5, then recovers and compares with the constant key 0x14400c74.

# Sentences of What happens

- what-1: When account 0x0febccc5 calls it, the contract recovers an ECDSA signature and requires the fixed key 0x14400c74 before making its calls.  (checks: caller-const, key-const)
- what-2: The key is a plain account today; once it takes real code, that path stops for good. It was last used in 2025 and holds dust.  (checks: key-eoa, eth)

# Other parts and their checks

- evidence-1: checks caller-const, key-const
- justification: checks key-const, key-eoa
- action: checks key-const, key-eoa
- whose (operator): checks eth, caller-const
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] caller-const: the signed branch requires the caller 0x0febccc5
    {"bytecode": "0xe2f011b751bc2421ce0618bff526ad3de582ce7d", "has": "730febccc5473b307f159b8901a3d633629fe54b9d33146100a0575f80fd"}
    found: present in 23,934 bytes
- [ok] key-const: the code holds the key 0x14400c74 as a constant
    {"bytecode": "0xe2f011b751bc2421ce0618bff526ad3de582ce7d", "has": "7314400c746c6137268317f8017bf7560756e9c961"}
    found: present in 23,934 bytes
- [ok] key-eoa: the key's account has no code
    {"code": "0x14400c746c6137268317f8017bf7560756e9c961", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the contract holds about 0.000034 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe2f011b751bc2421ce0618bff526ad3de582ce7d"], "is": "34220770661255"}
    found: 34220770661255
