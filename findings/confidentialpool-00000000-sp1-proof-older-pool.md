---
id: confidentialpool-00000000-sp1-proof-older-pool
format: 2
title: 'This earlier pool pays withdrawals on SP1 proofs classical computing can forge'
status: confirmed
severity: HIGH
justification: 'A forged proof withdraws the pool''s escrow; its verifier is immutable, so only every holder exiting protects it.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0000000098a73197b3255ad9db1ed8544410f5ba"
  name: "ConfidentialPool"
  project: tacit
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0000000098a73197b3255ad9db1ed8544410f5ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Ask holders to exit this pool to one whose proofs a post-quantum verifier checks.'
evidence_level: source
checks:
- id: verify
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  line: 1760
  has: 'SP1_VERIFIER.verifyProof(PROGRAM_VKEY, publicValues, proofBytes);'
  says: settle checks its batch with the SP1 verifier before applying it
  for:
  - what
  - evidence-1
  - justification
- id: payout
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  line: 2169
  has: '_payoutCk(w.assetId, w.recipient, w.value);'
  says: settle pays each withdrawal the proven public values name
  for:
  - what
  - evidence-1
- id: immutable-verifier
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  line: 159
  has: 'ISP1Verifier internal immutable SP1_VERIFIER;'
  says: the verifier's address is fixed at deployment
  for:
  - justification
  - notes
- id: no-owner
  selector: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  fn: owner()
  absent: true
  says: the pool has no owner function
  for:
  - justification
  - action
- id: no-admin
  selector: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  fn: admin()
  absent: true
  says: the pool has no admin function
  for:
  - justification
  - action
- id: no-transfer-owner
  selector: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  fn: transferOwnership(address)
  absent: true
  says: the pool has no ownership function to hand control to another party
  for:
  - justification
  - action
- id: no-successor-fn
  selector: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  fn: successor()
  absent: true
  says: this version has no successor function and no steward, so it can never retire
  for:
  - action
  - notes
- id: no-proxy
  storage: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: no-proxy-admin
  storage: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
  - notes
- id: no-beacon
  storage: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - upgradeable
  - notes
- id: no-eip1822
  storage: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for:
  - upgradeable
  - notes
- id: no-zos
  storage: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for:
  - upgradeable
  - notes
- id: no-zos-admin
  storage: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: 0
  says: the ZeppelinOS admin slot is empty
  for:
  - upgradeable
  - notes
- id: embeds-v6
  bytecode: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  has: 'b69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  says: the runtime code holds the SP1 v6.1.0 verifier's address
  for:
  - what
  - evidence-2
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: the verifier's code embeds BN254's base field modulus
  for:
  - what
  - evidence-2
- id: no-upgrade-to
  selector: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-to-and-call
  selector: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgradeToAndCall function
  for:
  - upgradeable
- id: immutable-pool
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  line: 853
  has: 'total loss of soundness on an immutable pool'
  says: the source calls the pool immutable
  for:
  - upgradeable
  - notes
- id: team
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  line: 12
  has: 'Tacit-recorded asset'
  says: the source names the Tacit system
  for:
  - notes
  - project
- id: own-proof
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  line: 315
  has: 'That proof is the depositor''s OWN wrap/shield op'
  says: a holder's exit proof is its own operation, made from its own note material
  for:
  - justification
  - notes
- id: settle-open
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  lines: [1748, 1751]
  has: 'nonReentrant'
  says: settle takes only a reentrancy guard, no caller role
  for:
  - justification
  - notes
- id: strand-cases
  source: '0x0000000098a73197b3255ad9db1ed8544410f5ba'
  file: src/ConfidentialPool.sol
  line: 317
  has: 'operational (lost witness / prover unavailable / a guest format change), not a contract-forced loss.'
  says: the source names a lost witness and an unavailable prover as cases that strand a deposit
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #364 second-reading follow-ups: every check re-read passes; the exit claim is now a question, and the added authority facts are each backed by a call or source check."
  claims: "3f39a40e5304d7ecdc7c1f7fe16573604698b2881f32e4bcade574ad219de1ef"
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ConfidentialPool.sol:1760 verifies through its immutable SP1 verifier before withdrawals at 2169; pinned verifier reads confirm v6.1.0 and BN254 pairing calls, with no duplicate listed."
  claims: "911acafde8029a4333b565710af01601daf2d943f6a79aa5813462a4b141bfb1"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle verifies with the immutable SP1 verifier at :1760 and pays at :2169; there is no owner, admin, upgrade or successor, and the exit is the holder's own proof (:315) with the only strand cases operational (:317)."
  claims: "1be4c76f64e1a7d06cde7e8e7f03336d5613cd740166de7a4bf9d601514cd6b9"
related:
- confidentialpool-00000000-sp1-proof
---

## What happens

This earlier version holds deposits as private notes and pays withdrawals when a batch proof passes SP1's Groth16 verifier, whose address is fixed in its code. Groth16 runs on BN254, so an attacker with that classical computing can forge a batch that withdraws what it holds.

## Evidence

- [settle](https://etherscan.io/address/0x0000000098a73197b3255ad9db1ed8544410f5ba#code) checks the batch with the immutable SP1 verifier, then pays every withdrawal it names.
- The pool calls the [SP1 v6.1.0 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) directly, not through Succinct's gateway; its code embeds BN254's field modulus.

## Reviewer notes

### Mechanism

settle (ConfidentialPool.sol 1748) runs _settle, which calls SP1_VERIFIER.verifyProof(PROGRAM_VKEY, publicValues, proofBytes) (1760) and pays each withdrawal through _payoutCk (2169). SP1_VERIFIER is an immutable (159) and the runtime code holds 0xb69f2584, the v6.1.0 Groth16 verifier, so the gateway owner cannot freeze its route for this pool. This version has no successor function and no steward: nothing can change it and it can never retire, so only holders exiting protect what it holds. Rated HIGH as the later pool 0x000000000ed1eabd is (pooled funds whose fix needs many independent parties). Every holder can exit: settle has no caller role (1748-1751), the consuming proof is the holder's own spend (315), and the only strand cases the source names (317) are a lost witness or an unavailable prover, which it calls operational and not contract-forced. CRITICAL would need a class of holder the contract itself blocks, and there is none.

### Checks

- code at block 26,588,000: 24,236 bytes, verified (src/ConfidentialPool.sol).
- all six proxy slots (EIP-1967 implementation and admin, beacon, EIP-1822, both ZeppelinOS) are empty; no upgrade, owner, admin or transferOwnership selector; the source calls the pool immutable (853).
- value at block 26,588,000: 0.01 ETH + 0 priced tokens = $8.
- successor() is absent (selector absent): this version has no successor function and cannot retire.
- Exit: settle carries only nonReentrant (1748-1751), 315 says the consuming proof is the depositor's own op, and 317 names the only strand cases.
- 136 XATU-traced calls to 0xb69f2584, blocks 25,940,000 to 26,588,000, the last at block 25,982,599.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #350; proposed HIGH.
- 2026-12-09: established that a holder can exit with a proof it makes itself (lead's question on #364); HIGH stands.
- 2026-12-09: second reading on #364: the exit claim made a question; HIGH kept provisionally.
- 2026-12-09: exit question answered at block 26,588,000. Every holder can exit: the exit is the note's own spend (315), settle has no caller role or owner gate (1748-1751), and the only strand cases (317) are lost witness / unavailable prover, operational and not contract-forced; CRITICAL would need a class of holder the contract blocks, and there is none. This version has no successor with any caller, so it cannot retire and the fix is every holder exiting to another deployment. Wording moved to classical computing; proxy and selector checks added; confirmed HIGH.
