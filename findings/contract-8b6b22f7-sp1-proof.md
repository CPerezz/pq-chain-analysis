---
id: contract-8b6b22f7-sp1-proof
format: 2
title: A proof register records SP1 proofs that a BN254 attacker could forge
status: confirmed
severity: LOW
justification: "It only records proof results; it moves no funds and only its deployer's own account has ever called it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a replacement on a post-quantum proof system before any contract relies on these records."
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: v6-in-code
  bytecode: '0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5'
  has: b69f2584cbcff99a58c4e7002e8b89af54a6f4e2
  says: the code holds the address of SP1's v6.1.0 Groth16 verifier
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: no-proxy-admin
  storage: '0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: no-proxy-beacon
  storage: '0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-owner-getter
  selector: '0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5'
  fn: 'owner()'
  absent: true
  says: the code has no owner getter
  for: [notes, action]
- id: no-upgrade-and-call
  selector: '0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
  for: [notes, action]
- id: proof-call
  tx: '0x8cd1f1fcf63e85ac808edb3dd8e0d8039b865619d4a9c6d51f4adc0fd2820277'
  to: '0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5'
  ok: true
  says: a proof call at block 26,006,859 succeeded; in it the contract called the v6.1.0 verifier and nothing else
  for: [what, evidence-1, notes]
- id: caller-is-account
  code: '0x11bd4139baafcd9f19da44d924b499afd29032eb'
  is: empty
  says: the address that deployed it and sent every call to it is a plain account, not a contract that reads it
  for: [justification, evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code holds verifier 0xb69f2584 as constant, one STATICCALL; deployer 0x11bd (nonce 17) is immutable setup gate; record counter slot 3 = 12, all 12 record logs carry 0x11bd as caller"
  claims: "b10a9417daf7bfdaace4a8bf75f49ccddb556586aa6542b9c5b973126405da81"
related: []
---

## What happens

This contract checks SP1 proofs directly against SP1's v6.1.0 Groth16 verifier on BN254 and records what they attest.
It makes no payment, and the only calls it has had came from the account that deployed it, so a forged proof writes a
false record that nothing on chain reads.

## Evidence

- [Contract 0x8b6b22f7](https://etherscan.io/address/0x8b6b22f759b0df7605f906252a3c1dcbcc647fc5#code) calls SP1's verifyProof when a proof is submitted; its source is not verified.
- Its verifier, SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code), is a constant in its code and checks over BN254.
- Every call to it came from [account 0x11bd4139](https://etherscan.io/address/0x11bd4139baafcd9f19da44d924b499afd29032eb), which deployed it.

## Reviewer notes

### Mechanism

Unverified bytecode of 2,451 bytes. Two setup entries (0xb81d8023, 0xbe7fbbdc, each two bytes32) prepare a statement;
0x3aef1477 passes (publicValues, proof) to the v6.1.0 verifier, whose address is a constant in the code, then stores the
result. The only external call in the code is that STATICCALL: no CALL, DELEGATECALL or CREATE runs, so a false proof
can write a record and nothing else. There is no owner, admin or upgrade path, and the route freeze on Succinct's
gateway does not reach it, so only a new deployment changes the verifier. Nothing can be taken through it today: LOW.

### Checks

- Block 26,588,000: 2,451 bytes, $0; EIP-1967 admin and beacon slots empty; no owner or upgrade selector.
- Disassembly: one STATICCALL and no CALL, DELEGATECALL, CALLCODE or CREATE opcode.
- XATU traces, block 26,006,818 (deployment) to 26,595,000: 26 calls into it, all from 0x11bd4139 (12 proof calls
  between blocks 26,006,859 and 26,017,901); it called only the v6.1.0 verifier; no contract called or read it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read again for #850: the verifier is a constant and there is no owner, admin or upgrade path; the release
  question stayed open.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: it makes no external call but the proof check, and only its
  deployer's account has called it; rated LOW and confirmed.
