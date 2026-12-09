---
id: confidentialpool-00000000-sp1-proof
format: 2
title: 'This pool pays withdrawals on SP1 proofs classical computing can forge'
status: confirmed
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
- id: no-owner
  selector: '0x000000000ed1eabd231be41d93b719056f7febfc'
  fn: owner()
  absent: true
  says: the pool has no owner function
  for:
  - justification
  - action
- id: no-admin
  selector: '0x000000000ed1eabd231be41d93b719056f7febfc'
  fn: admin()
  absent: true
  says: the pool has no admin function
  for:
  - justification
  - action
- id: no-transfer-owner
  selector: '0x000000000ed1eabd231be41d93b719056f7febfc'
  fn: transferOwnership(address)
  absent: true
  says: the pool has no ownership function to hand control to another party
  for:
  - justification
  - action
- id: no-proxy
  storage: '0x000000000ed1eabd231be41d93b719056f7febfc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
  - notes
- id: no-proxy-admin
  storage: '0x000000000ed1eabd231be41d93b719056f7febfc'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
  - notes
- id: no-beacon
  storage: '0x000000000ed1eabd231be41d93b719056f7febfc'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - upgradeable
  - notes
- id: no-eip1822
  storage: '0x000000000ed1eabd231be41d93b719056f7febfc'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for:
  - upgradeable
  - notes
- id: no-zos
  storage: '0x000000000ed1eabd231be41d93b719056f7febfc'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for:
  - upgradeable
  - notes
- id: no-zos-admin
  storage: '0x000000000ed1eabd231be41d93b719056f7febfc'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: 0
  says: the ZeppelinOS admin slot is empty
  for:
  - upgradeable
  - notes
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
  - project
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
- id: steward
  bytecode: '0x000000000ed1eabd231be41d93b719056f7febfc'
  has: '006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  says: the runtime embeds the lineage steward the constructor was given
  for:
  - notes
  - action
- id: steward-immutable
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 185
  has: 'address internal immutable LINEAGE_STEWARD;'
  says: the steward is an internal immutable, so it cannot be changed later
  for:
  - notes
- id: steward-set
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 944
  has: 'LINEAGE_STEWARD = lineageSteward_;'
  says: the steward comes only from the constructor argument
  for:
  - notes
- id: steward-only
  source: '0x000000000ed1eabd231be41d93b719056f7febfc'
  file: src/ConfidentialPool.sol
  line: 1130
  has: 'if (msg.sender != LINEAGE_STEWARD) revert NotAuthorized();'
  says: only the steward may deploy the successor, and it can do so once
  for:
  - action
  - notes
- id: steward-code
  code: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  is: contract
  bytes: 45
  says: the steward is a deployed 45-byte Safe proxy, not the zero address
  for:
  - notes
- id: steward-nonce
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: 'nonce()(uint256)'
  is: 106
  says: the steward Safe has executed 106 transactions, so it is an active multisig
  for:
  - notes
- id: steward-owners
  call: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  fn: 'getOwners()(address[])'
  is:
  - '0x5e58ba0e06ed0f5558f83be732a4b899a674053e'
  - '0x0578944c0cf5f70f360b8b6c5527669f7b804547'
  - '0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20'
  - '0x999657a41753b8e69c66e7b1a8e37d513cb44e1c'
  - '0xcb0592589602b841be035e1e64c2a5b1ef006aa2'
  says: the steward is a five-owner Safe, so the retirement path has named signers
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
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SP1_VERIFIER.verifyProof at :1769 gates withdrawals paid at :2177; the verifier is immutable and there is no owner, admin or upgrade; the steward Safe 0x006cd14f may retire it but cannot touch escrow."
  claims: "4e6fc8d6d8fec4e94bb3c088cd07e1863d5b96784f80ebf583f6cacf9eeafc88"
related:
- confidentialpool-00000000-sp1-proof-older-pool
---

## What happens

This pool holds deposits of ETH and tokens as private notes and pays withdrawals when a batch proof passes SP1's Groth16 verifier, whose address is fixed in its code. Groth16 runs on BN254, so an attacker with that classical computing can forge a batch that withdraws the whole escrow.

## Evidence

- [settle](https://etherscan.io/address/0x000000000ed1eabd231be41d93b719056f7febfc#code) checks the batch with the immutable SP1 verifier, then pays every withdrawal it names.
- The pool calls the [SP1 v6.1.0 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) directly, not through Succinct's gateway; its code embeds BN254's field modulus.

## Reviewer notes

### Mechanism

settle (ConfidentialPool.sol 1757) runs _settle, which calls SP1_VERIFIER.verifyProof(PROGRAM_VKEY, publicValues, proofBytes) (1769), decodes the public values and pays each withdrawal through _payoutCk (2177). SP1_VERIFIER and PROGRAM_VKEY are immutables (154-155) and the runtime holds 0xb69f2584, the v6.1.0 Groth16 verifier, so the gateway owner cannot freeze its route here; a reserve floor (2173) bounds the number of spends, not the value a forged withdrawal names. The only privileged role is the lineage steward, which may deploy one successor (1129) and retire this generation; it cannot touch escrow, and exits stay open after retirement (1089, 1104-1106). The steward is the five-owner Safe 0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2, an immutable (185, 944), so the retirement path is reachable. A successor with a post-quantum verifier protects only holders who exit to it: rated HIGH (pooled funds whose fix needs many independent parties).

### Checks

- code at block 26,588,000: 24,290 bytes, verified (src/ConfidentialPool.sol).
- all six proxy slots (EIP-1967 implementation and admin, beacon, EIP-1822, both ZeppelinOS) are empty; no upgrade, owner, admin or transferOwnership selector; the source calls the pool immutable (872).
- value at block 26,588,000: 134.73 ETH + 8 priced tokens = $193,566.
- successor() is zero; LINEAGE_STEWARD is the 45-byte Safe 0x006cd14f with five owners and nonce 106, set once in the constructor.
- Exit: settle carries only nonReentrant (1757-1760), 308 says the consuming proof is the depositor's own op, and 310 names a lost witness and an unavailable prover as the only strand cases, called operational not contract-forced. A holder that keeps its note material and the prover can exit through a call anyone may submit; nothing in the contract can freeze an exit, retirement included (1089).
- 28,031 XATU-traced calls to 0xb69f2584, blocks 25,940,000 to 26,588,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #350; proposed HIGH.
- 2026-12-09: established that a holder can exit with a proof it makes itself (lead's question on #364); HIGH stands.
- 2026-12-09: second reading on #364: the exit claim made a question; HIGH kept provisionally.
- 2026-12-09: both questions answered at block 26,588,000. The steward is the five-owner Safe 0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2 (45-byte proxy, nonce 106), embedded as an immutable, so the pool can retire. Every holder can exit: the exit is the note's own spend, settle has no caller role or owner gate, retirement keeps exits open, and the only strand cases the source names are lost witness / unavailable prover, which are operational and not contract-forced; CRITICAL would need a class of holder the contract itself blocks, and there is none. Wording moved to classical computing; proxy, selector and steward checks added; confirmed HIGH.
