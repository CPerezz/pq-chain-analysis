# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Old BitGo-style wallet locks its ETH only if all three signers move to real code

Contract: unnamed 0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $18, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xf8fb6f18bdfca09a706f65b17f190a14005e44befc57ec254ffb2c5c0c0fccde.sol)

Why this severity: A signer with real code still calls the spend itself; funds lock only once all three signers have real code.

What happens: This wallet holds 0.01 ETH and pays out when one of three fixed signers calls and a different signer's ECDSA signature approves. A signer with real code can still be the caller, so funds lock only once all three signers take real code. An EIP-7702 delegation still works.

What the team can do: Before all three signers take real code, have one signer send the ETH, with another's signature, to a wallet with changeable signers.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

# Sentences of What happens

- what-1: This wallet holds 0.01 ETH and pays out when one of three fixed signers calls and a different signer's ECDSA signature approves.  (checks: eth, s0, s1, s2, s3, onlysigner, ecrec, notself)
- what-2: A signer with real code can still be the caller, so funds lock only once all three signers take real code. An EIP-7702 delegation still works.  (checks: onlysigner, ecrec, no1271a, no1271b, c0, c1, c2)

# Other parts and their checks

- evidence-1: checks onlysigner, ecrec, notself, onlysigner2
- justification: checks onlysigner, ecrec, notself, s0, s1, s2
- action: checks onlysigner, notself, s0, s1, s2, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] onlysigner: the spend reverts unless the caller is a signer
    {"bytecode": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "has": "076e33610a5d565b151561077957600080fd5b"}
    found: present in 4,322 bytes
- [ok] ecrec: the second signature is recovered by a precompile call with all remaining gas
    {"bytecode": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "has": "206040516020810390808403906000865af11515"}
    found: present in 4,322 bytes
- [ok] notself: a recovered signer equal to the caller is rejected
    {"bytecode": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "has": "3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610f0c57600080fd"}
    found: present in 4,322 bytes
- [ok] s0: signer 1
    {"call": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "fn": "signers(uint256)(address)", "args": [0], "is": "0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15"}
    found: 0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15
- [ok] s1: signer 2
    {"call": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "fn": "signers(uint256)(address)", "args": [1], "is": "0x5effc6eb47d9848a56a6eb4ff5c7edfe30488f22"}
    found: 0x5effc6eb47d9848a56a6eb4ff5c7edfe30488f22
- [ok] s2: signer 3
    {"call": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "fn": "signers(uint256)(address)", "args": [2], "is": "0xc3944407e287cf1a5bb5c67116606da9a019a5be"}
    found: 0xc3944407e287cf1a5bb5c67116606da9a019a5be
- [ok] s3: the signers array has three entries
    {"storage": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "slot": 0, "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] c0: signer 1 has no code
    {"code": "0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 2 has no code
    {"code": "0x5effc6eb47d9848a56a6eb4ff5c7edfe30488f22", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 3 has no code
    {"code": "0xc3944407e287cf1a5bb5c67116606da9a019a5be", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the wallet holds 0.01 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe"], "is": "10000000000000000"}
    found: 10000000000000000
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"bytecode": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "has": "1626ba7e", "absent": true}
    found: absent in 4,322 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "has": "20c13b0b", "absent": true}
    found: absent in 4,322 bytes
- [ok] onlysigner2: the token spend also reverts unless the caller is a signer
    {"bytecode": "0x7d101587fb69750db9c3d1e9aa84918aa0ada8fe", "has": "049b33610a5d565b15156104a657600080fd5b"}
    found: present in 4,322 bytes
