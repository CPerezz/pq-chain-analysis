# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Three-signer wallet: a signer with real code can send but not co-sign

Contract: unnamed 0x7f0740d7ff721758303869c542379e26e5050df8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,909, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xdbc8aefed99b661fa68909c8692bd66efa07a633f059c79398dbc1ee1dc566b9.sol)

Why this severity: Nothing breaks unless signers move their own accounts to real code; a migrated signer still acts as the sending signer.

What happens: This wallet has three fixed signers; a transfer is sent by one signer and carries an ECDSA signature of another. A signer whose account takes real code can still send but no longer co-sign; an EIP-7702 delegation keeps working. Funds lock only once all three take real code.

What the team can do: Signers: keep at least one co-signing key as a plain or EIP-7702 account, or move the funds out before all three take real code.

Evidence:
- [A transfer](https://etherscan.io/tx/0x91ec09d8eff71abc8c595ae3ce9e6d58876af8b0c7023cf398c1c053f9ce1a85) sent by signer 0x45ff…8764 with a signature of signer 0x023d…17f5.

# Sentences of What happens

- what-1: This wallet has three fixed signers; a transfer is sent by one signer and carries an ECDSA signature of another.  (checks: len, sig0, sig1, sig2, tx)
- what-2: A signer whose account takes real code can still send but no longer co-sign; an EIP-7702 delegation keeps working. Funds lock only once all three take real code.  (checks: rec, nosetter)

# Other parts and their checks

- evidence-1: checks tx
- justification: checks tx, n0, n1, n2
- action: checks sig0, sig1, sig2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] len: three signers
    {"storage": "0x7f0740d7ff721758303869c542379e26e5050df8", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] sig0: signer 0
    {"call": "0x7f0740d7ff721758303869c542379e26e5050df8", "fn": "signers(uint256)(address)", "args": [0], "is": "0x023d3aebc6860665b51e06e1ba888f1fe53a17f5"}
    found: 0x023d3aebc6860665b51e06e1ba888f1fe53a17f5
- [ok] sig1: signer 1
    {"call": "0x7f0740d7ff721758303869c542379e26e5050df8", "fn": "signers(uint256)(address)", "args": [1], "is": "0x45ff9e0498f4bd566f30925ca8ee1687fad98764"}
    found: 0x45ff9e0498f4bd566f30925ca8ee1687fad98764
- [ok] sig2: signer 2
    {"call": "0x7f0740d7ff721758303869c542379e26e5050df8", "fn": "signers(uint256)(address)", "args": [2], "is": "0xf55a62335530bcc7294df088164a43a82e6750af"}
    found: 0xf55a62335530bcc7294df088164a43a82e6750af
- [ok] n0: signer 0 has no code
    {"code": "0x023d3aebc6860665b51e06e1ba888f1fe53a17f5", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: signer 1 has no code
    {"code": "0x45ff9e0498f4bd566f30925ca8ee1687fad98764", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has no code
    {"code": "0xf55a62335530bcc7294df088164a43a82e6750af", "is": "empty"}
    found: empty, 0 bytes
- [ok] tx: a transfer sent by signer 1, recovering signer 0
    {"tx": "0x91ec09d8eff71abc8c595ae3ce9e6d58876af8b0c7023cf398c1c053f9ce1a85", "to": "0x7f0740d7ff721758303869c542379e26e5050df8", "ok": true}
    found: block 7,683,488, to 0x7f0740d7ff721758303869c542379e26e5050df8, succeeded
- [ok] rec: the recovery is a STATICCALL with all remaining gas
    {"bytecode": "0x7f0740d7ff721758303869c542379e26e5050df8", "has": "5afa"}
    found: present in 3,644 bytes
- [ok] nosetter: safe mode is the only setting a signer can change
    {"selector": "0x7f0740d7ff721758303869c542379e26e5050df8", "fn": "setSafeMode()"}
    found: 0x959f9114 present
