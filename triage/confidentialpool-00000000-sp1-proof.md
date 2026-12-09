---
id: confidentialpool-00000000-sp1-proof
format: 2
title: 'This confidential pool pays withdrawals on quantum-forgeable SP1 proofs'
status: candidate
severity: HIGH
justification: 'A forged proof withdraws the pool''s escrow; its verifier is immutable, so only every holder exiting protects it.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x000000000ed1eabd231be41d93b719056f7febfc"
  name: "ConfidentialPool"
  project: tacit
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000000000ed1eabd231be41d93b719056f7febfc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 193566
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Deploy a successor generation whose proofs a post-quantum verifier checks, and ask holders to exit this pool to it.'
evidence_level: source
checks:
- id: verify
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 1769
  has: 'SP1_VERIFIER.verifyProof(PROGRAM_VKEY, publicValues, proofBytes);'
  says: settle checks its batch with the SP1 verifier before applying it
  for:
  - what
  - evidence-1
  - justification
- id: payout
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 2177
  has: '_payoutCk(w.assetId, w.recipient, w.value);'
  says: settle pays each withdrawal the proven public values name
  for:
  - what
  - evidence-1
- id: immutable-verifier
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 154
  has: 'ISP1Verifier internal immutable SP1_VERIFIER;'
  says: the verifier's address is fixed at deployment
  for:
  - justification
  - notes
- id: embeds-v6
  bytecode: '0x000000000ed1eabd231be41d93b719056f7febfc'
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
  selector: '0x000000000ed1eabd231be41d93b719056f7febfc'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-to-and-call
  selector: '0x000000000ed1eabd231be41d93b719056f7febfc'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgradeToAndCall function
  for:
  - upgradeable
- id: immutable-pool
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 872
  has: 'total loss of soundness on an immutable pool'
  says: the source calls the pool immutable
  for:
  - upgradeable
  - notes
- id: steward-limits
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 1104
  has: 'What the steward can and cannot do: it chooses the successor''s code, nothing else.'
  says: the lineage steward can only name a successor, not change this pool
  for:
  - justification
  - action
  - notes
- id: exits-open
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 1089
  has: 'while every exit'
  says: a retired generation keeps its exits open
  for:
  - justification
  - notes
- id: no-successor
  call: '0x000000000ed1eabd231be41d93b719056f7febfc'
  fn: successor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool has no successor yet
  for:
  - action
  - notes
- id: team
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 12
  has: 'Tacit-recorded asset'
  says: the source names the Tacit system
  for:
  - notes
- id: own-proof
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 308
  has: 'That proof is the depositor''s OWN wrap/shield op'
  says: a holder's exit proof is its own operation, made from its own note material
  for:
  - justification
  - notes
- id: settle-open
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  lines: [1757, 1760]
  has: 'nonReentrant'
  says: settle takes only a reentrancy guard, no caller role
  for:
  - justification
  - notes
- id: strand-cases
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 310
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
  claims: "c2a4ba93a8043f75100ed35b721442130e1764708e4041bafe4afb1661cddb22"
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable SP1 verification gates withdrawals; the reserve floor counts spends, not payout value, and retirement leaves withdrawals open. The verifier returns v6.1.0 at block 26588000."
  claims: "b06d13d0d0845cf2c7babcff900e68e08bb370f22beb71666396f6ef335f3fe4"
related:
- confidentialpool-00000000-sp1-proof-older-pool
---

## What happens

This pool holds deposits of ETH and tokens as private notes and pays withdrawals when a batch proof passes SP1's Groth16 verifier, whose address is fixed in its code. Groth16 runs on BN254, so a quantum computer can forge a batch that withdraws the whole escrow.

## Evidence

- [settle](https://etherscan.io/address/0x000000000ed1eabd231be41d93b719056f7febfc#code) checks the batch with the immutable SP1 verifier, then pays every withdrawal it names.
- The pool calls the [SP1 v6.1.0 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) directly, not through Succinct's gateway; its code embeds BN254's field modulus.

## Reviewer notes

### Mechanism

settle (ConfidentialPool.sol line 1757) runs _settle, which calls SP1_VERIFIER.verifyProof(PROGRAM_VKEY, publicValues, proofBytes) (line 1769), decodes the public values, and pays each withdrawal through _payoutCk (line 2177) and the fees to the caller (line 2181). SP1_VERIFIER and PROGRAM_VKEY are immutables (lines 154-155); the runtime code holds 0xb69f2584, the v6.1.0 Groth16 verifier, so Succinct's gateway owner cannot freeze its route for this pool. A reserve floor (line 2173) bounds total spends to leaves ever created, not the value a forged withdrawal names. The only privileged role is the lineage steward, which can deploy one successor generation (createNextGen, line 1129) and retire this one; it cannot touch escrow, and exits stay open after retirement (lines 1089, 1104-1106). So a successor with a post-quantum verifier protects only holders who exit to it: rated HIGH (pooled funds whose fix needs many independent parties). Anyone may submit an exit (settle has no caller role (1757-1760)), and the source describes the consuming proof as the holder's own operation (308-310). It does not show that every holder can produce that SP1 proof and keeps the witness data for every exit class; line 310 itself names a lost witness and an unavailable prover as cases that strand a deposit. HIGH is provisional: if holders cannot all move, CRITICAL applies.

### Checks

- eth_getCode at block 26,588,000: 24,290 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x000000000ed1eabd231be41d93b719056f7febfc: verified, name ConfidentialPool
- value at block 26,588,000: 134.73 ETH + 8 priced tokens = $193,566
- Verifier: the runtime code embeds 0xb69f2584 (v6.1.0), which embeds BN254's modulus.
- Upgradeability: no upgradeTo or upgradeToAndCall selector; the source calls the pool immutable (line 872). The DELEGATECALL the scaffold saw goes to ReflectionLib.
- successor() is zero at block 26,588,000.
- Found from XATU traces: 28,031 transactions in which it calls 0xb69f2584, blocks 25,940,000 to 26,588,000.
- Exit: settle carries only nonReentrant; line 308 says the consuming proof is the depositor's own op.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #350; proposed HIGH.
- 2026-12-09: established that a holder can exit with a proof it makes itself (lead's question on #364); HIGH stands.
- 2026-12-09: second reading on #364: the exit claim made a question; HIGH kept provisionally.

### Questions

- Who is the lineage steward? LINEAGE_STEWARD is an internal immutable; zero would mean the pool can never retire.
- Can every holder prove its own exit, with its witness data, for every exit class? If not, CRITICAL.
