# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
2-of-3 wallet with fixed signers locks once all three move to real code

Contract: unnamed 0xe4d6dc6f51a952216be259c8fbe3221f677be25e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe4e31fcdb3fbaa0368af8fcc8c90fe1aec97d45c82896e9103a942ab2eb203a8.sol)

Why this severity: A signer with real code can still call; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but is no longer recovered as the second signer; a delegation keeps working. Once all three have real code, its ETH locks.

What the team can do: Have two signers send the ETH to a wallet whose signers can change before the third signer's account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xe4d6dc6f51a952216be259c8fbe3221f677be25e#code) checks the caller is a signer and recovers a second, different signer with ecrecover.
- [A signed spend](https://etherscan.io/tx/0x657b1815a3a5bf49076461cd32d9bbfcdd5d3795e20847d6d24b9c47822f619e) on this wallet succeeded.

# Sentences of What happens

- what-1: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves.  (checks: callergate, ecrec, otherchk, len, s0, s1, s2)
- what-2: A signer with real code can still call, but is no longer recovered as the second signer; a delegation keeps working. Once all three have real code, its ETH locks.  (checks: callergate, ecrec, no1271a, no1271b, eth)

# Other parts and their checks

- evidence-1: checks callergate, ecrec, otherchk
- evidence-2: checks spend
- justification: checks callergate, ecrec, otherchk, len, s0, s1, s2
- action: checks len, s0, s1, s2, c0, c1, c2, safemode
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] callergate: the spend routine reverts unless the caller is a signer
    {"bytecode": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "has": "600080610860336105fe565b151561086b57600080fd5b"}
    found: present in 4,874 bytes
- [ok] ecrec: the signature is recovered by the precompile with all remaining gas
    {"bytecode": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "has": "60206040516020810390808403906000865af115"}
    found: present in 4,874 bytes
- [ok] otherchk: the recovered address must be a signer and differ from the caller
    {"bytecode": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "has": "83816105fe565b151561078e57600080fd5b600160a060020a0381163314156107a457600080fd5b"}
    found: present in 4,874 bytes
- [ok] len: the signers array holds three entries
    {"storage": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] s0: signer 1
    {"call": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "fn": "signers(uint256)(address)", "args": ["0"], "is": "0xfa5d9530eb6e66f2ccd5299f63d969e8a4d7c4e2"}
    found: 0xfa5d9530eb6e66f2ccd5299f63d969e8a4d7c4e2
- [ok] s1: signer 2
    {"call": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "fn": "signers(uint256)(address)", "args": ["1"], "is": "0x85b8fafb4eac872e9db43efca5edc74edf3ee9e0"}
    found: 0x85b8fafb4eac872e9db43efca5edc74edf3ee9e0
- [ok] s2: signer 3
    {"call": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "fn": "signers(uint256)(address)", "args": ["2"], "is": "0x9a797078e4de834c06a34ca9d7304fa7d1d15330"}
    found: 0x9a797078e4de834c06a34ca9d7304fa7d1d15330
- [ok] c0: signer 1 has no code
    {"code": "0xfa5d9530eb6e66f2ccd5299f63d969e8a4d7c4e2", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 2 has no code
    {"code": "0x85b8fafb4eac872e9db43efca5edc74edf3ee9e0", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 3 has no code
    {"code": "0x9a797078e4de834c06a34ca9d7304fa7d1d15330", "is": "empty"}
    found: empty, 0 bytes
- [ok] safemode: safe mode is off
    {"call": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] eth: the wallet holds about 0.0026 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe4d6dc6f51a952216be259c8fbe3221f677be25e"], "is": "2640642497900000"}
    found: 2640642497900000
- [ok] no1271a: no ERC-1271 path
    {"bytecode": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "has": "1626ba7e", "absent": true}
    found: absent in 4,874 bytes
- [ok] no1271b: no legacy ERC-1271 path
    {"bytecode": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "has": "20c13b0b", "absent": true}
    found: absent in 4,874 bytes
- [ok] spend: a signed spend on this wallet succeeded
    {"tx": "0x657b1815a3a5bf49076461cd32d9bbfcdd5d3795e20847d6d24b9c47822f619e", "to": "0xe4d6dc6f51a952216be259c8fbe3221f677be25e", "ok": true}
    found: block 7,585,430, to 0xe4d6dc6f51a952216be259c8fbe3221f677be25e, succeeded
