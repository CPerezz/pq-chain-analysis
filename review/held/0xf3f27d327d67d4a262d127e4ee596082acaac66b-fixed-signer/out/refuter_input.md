# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
WithdrawContract signer must withdraw before its account takes real code

Contract: unnamed 0xf3f27d327d67d4a262d127e4ee596082acaac66b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $298, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x21581883169455ea7f70edbc369b3a3ae5d34aff0e06d24b55eb5ebd7a63b77f.sol)

Why this severity: Breaks only if the signer key's account takes real code before the tokens are withdrawn.

What happens: This unverified contract holds 297.9 USDT and checks ECDSA signatures against one signer address kept in storage slot 0. If that signer's account takes real code, its signatures stop recovering; an EIP-7702 delegation keeps working.

What the team can do: Sign out the remaining USDT withdrawals before moving the signer account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0xf3f27d327d67d4a262d127e4ee596082acaac66b#code): signer() returns slot 0, an account with no code at the block.

# Sentences of What happens

- what-1: This unverified contract holds 297.9 USDT and checks ECDSA signatures against one signer address kept in storage slot 0.  (checks: usdt, signer, slot0, ecr)
- what-2: If that signer's account takes real code, its signatures stop recovering; an EIP-7702 delegation keeps working.  (checks: ecr, sigcode)

# Other parts and their checks

- evidence-1: checks signer, slot0, sigcode
- justification: checks signer, sigcode
- action: checks signer, usdt
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] signer: the trusted signer
    {"call": "0xf3f27d327d67d4a262d127e4ee596082acaac66b", "fn": "signer()(address)", "is": "0x8b85a3af99fe99757bfcf568cbbe1f444767426c"}
    found: 0x8b85a3af99fe99757bfcf568cbbe1f444767426c
- [ok] slot0: the signer sits in slot 0
    {"storage": "0xf3f27d327d67d4a262d127e4ee596082acaac66b", "slot": "0x0", "is": "0x0000000000000000000000008b85a3af99fe99757bfcf568cbbe1f444767426c"}
    found: 0x0000000000000000000000008b85a3af99fe99757bfcf568cbbe1f444767426c
- [ok] ecr: the signature check function is in the runtime
    {"bytecode": "0xf3f27d327d67d4a262d127e4ee596082acaac66b", "has": "63258ae582"}
    found: present in 7,659 bytes
- [ok] sigcode: the signer has no code at the block
    {"code": "0x8b85a3af99fe99757bfcf568cbbe1f444767426c", "is": "empty"}
    found: empty, 0 bytes
- [ok] usdt: the contract holds 297.889272 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xf3f27d327d67d4a262d127e4ee596082acaac66b"], "is": "297889272"}
    found: 297889272
