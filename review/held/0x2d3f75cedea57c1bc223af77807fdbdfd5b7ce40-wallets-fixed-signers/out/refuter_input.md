# The card, as a reader sees it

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

# Sentences of What happens

- what-1: This wallet acts only on ECDSA signatures from three of its five stored owners, which no function can change.  (checks: thr, cnt, loop, rec, caller, sstore)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once three owners take real code, the wallet can no longer act.  (checks: rec, no1271a, no1271b, replay-code, replay-deleg, thr)

# Other parts and their checks

- evidence-1: checks loop, rec, thr, no1271a
- evidence-2: checks replay-ok, replay-code
- justification: checks thr, cnt, loop, rec, o0, o1, o2, o3, o4
- action: checks thr, cnt, sstore
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] thr: three signatures are required
    {"storage": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "slot": "0x1", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] cnt: the owner array holds five owners
    {"storage": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000005"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000005
- [ok] loop: execute loops over as many signatures as the threshold in slot 1
    {"bytecode": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "has": "5b60015481101561053b57"}
    found: present in 4,368 bytes
- [ok] rec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "has": "5afa15801561045857"}
    found: present in 4,368 bytes
- [ok] caller: the caller is compared only with the executor field before the signature loop
    {"bytecode": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "has": "5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806102ed5750"}
    found: present in 4,368 bytes
- [ok] sstore: the runtime's only storage write is the nonce in slot 0
    {"bytecode": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "has": "61103f565b5f819055505f80"}
    found: present in 4,368 bytes
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "has": "1626ba7e", "absent": true}
    found: absent in 4,368 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "has": "20c13b0b", "absent": true}
    found: absent in 4,368 bytes
- [ok] o0: owner 1
    {"storage": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b", "is": "0x0000000000000000000000003c7812f87709f2aed7b9a09332a3ac1b4b81e00c"}
    found: 0x0000000000000000000000003c7812f87709f2aed7b9a09332a3ac1b4b81e00c
- [ok] o1: owner 2
    {"storage": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c", "is": "0x0000000000000000000000004cea53726b72e55236ae57e40a7edd697c1746e5"}
    found: 0x0000000000000000000000004cea53726b72e55236ae57e40a7edd697c1746e5
- [ok] o2: owner 3
    {"storage": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85d", "is": "0x0000000000000000000000006d597cdbfce6ab1b4344ceddc67e220f821045a7"}
    found: 0x0000000000000000000000006d597cdbfce6ab1b4344ceddc67e220f821045a7
- [ok] o3: owner 4
    {"storage": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85e", "is": "0x0000000000000000000000006e8891a315d1dbdb76828d0e2230b8108a53fa4d"}
    found: 0x0000000000000000000000006e8891a315d1dbdb76828d0e2230b8108a53fa4d
- [ok] o4: owner 5
    {"storage": "0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40", "slot": "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85f", "is": "0x00000000000000000000000096caa90104af85dd5b9cb6b6d28d68cd6d53a2fb"}
    found: 0x00000000000000000000000096caa90104af85dd5b9cb6b6d28d68cd6d53a2fb
- [ok] c0: owner 1 has no code
    {"code": "0x3c7812f87709f2aed7b9a09332a3ac1b4b81e00c", "is": "empty"}
    found: empty, 0 bytes
- [ok] c4: owner 5 has no code
    {"code": "0x96caa90104af85dd5b9cb6b6d28d68cd6d53a2fb", "is": "empty"}
    found: empty, 0 bytes
- [ok] replay-ok: the execute passes under EIP-8151 when nobody migrates
    {"replay": "0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: it reverts once a signer has real code
    {"replay": "0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: it still passes when that signer only has an EIP-7702 delegation
    {"replay": "0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
