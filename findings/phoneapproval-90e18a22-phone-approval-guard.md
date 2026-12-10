---
id: phoneapproval-90e18a22-phone-approval-guard
format: 2
title: 'Safe guard whose phone passkey approval a quantum attacker could forge'
status: confirmed
severity: LOW
justification: 'The passkey is a second factor beside three Safe owner signatures; forging it alone moves nothing.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x90e18a22541d207e0fec402b3636eb531aa201dd"
  name: "PhoneApproval"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x90e18a22541d207e0fec402b3636eb531aa201dd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Replace this guard with one that checks a post-quantum second factor, in a Safe transaction the phone approves.'
evidence_level: onchain
checks:
- id: s-title
  source: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  file: 'src/treasury/PhoneApproval.sol'
  line: 27
  has: 'A phone passkey (Face ID / fingerprint) as a mandatory second factor for ONE Safe 1.4.1.'
  says: 'the contract is a passkey second factor for one Safe'
  for:
  - what
  - evidence-1
- id: s-approve
  source: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  file: 'src/treasury/PhoneApproval.sol'
  lines:
  - 98
  - 100
  has: '_approved[digest] = true;'
  says: 'approve() records a digest as approved after the passkey check'
  for:
  - what
  - evidence-1
- id: s-verify
  source: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  file: 'src/treasury/PhoneApproval.sol'
  lines:
  - 161
  - 162
  has: 'challenge, sig, UP_UV, uint256(_key[2 * keyIndex]), uint256(_key[2 * keyIndex + 1]), PRECOMPILE_ONLY'
  says: 'the approval is a WebAuthn P-256 signature by one of the stored keys'
  for:
  - evidence-1
  - what
- id: s-precompile
  source: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  file: 'src/treasury/PhoneApproval.sol'
  line: 76
  has: 'P256.Verifiers internal constant PRECOMPILE_ONLY = P256.Verifiers.wrap(uint176(0x100) << 160);'
  says: 'verification uses the P-256 precompile at 0x100 only'
  for:
  - notes
- id: s-check
  source: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  file: 'src/treasury/PhoneApproval.sol'
  line: 129
  has: 'if (!_approved[h]) revert NotApproved();'
  says: 'the guard hook refuses a Safe transaction the phone did not approve'
  for:
  - what
  - justification
- id: s-setkey
  source: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  file: 'src/treasury/PhoneApproval.sol'
  line: 138
  has: 'if (msg.sender != safe) revert NotSafe();'
  says: 'only the Safe can change a key'
  for:
  - action
  - justification
- id: s-noadmin
  source: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  file: 'src/treasury/PhoneApproval.sol'
  line: 28
  has: 'No owner, no admin, no upgrade path'
  says: 'the contract has no owner, admin or upgrade'
  for:
  - action
  - notes
- id: safe
  call: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  fn: 'safe()(address)'
  is: '0xac03c870410343c0ba200b9b66a1a428dcf88760'
  says: 'the Safe this contract serves'
  for:
  - evidence-2
  - what
- id: guard
  storage: '0xac03c870410343c0ba200b9b66a1a428dcf88760'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000003489a18dc068c6db51459bd4efd2c34906e7b250'
  says: 'the Safe guard is set to a contract'
  for:
  - evidence-2
- id: guardcode
  bytecode: '0x3489a18dc068c6db51459bd4efd2c34906e7b250'
  has: '90e18a22541d207e0fec402b3636eb531aa201dd'
  says: 'the guard code names this contract'
  for:
  - evidence-2
- id: threshold
  call: '0xac03c870410343c0ba200b9b66a1a428dcf88760'
  fn: 'getThreshold()(uint256)'
  is: '3'
  says: 'the Safe needs three owner signatures'
  for:
  - evidence-2
  - justification
- id: keys
  call: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  fn: 'keys()(bytes32,bytes32,bytes32,bytes32)'
  is:
  - '0xdc71718edb276de71101eeea3a048b8c1321d3002de8fe091598abcabdad2e75'
  - '0x8b92d17035ca47540325481cfcf2d96d4f61eed6ed8ecfddca2a6b309a3376df'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'one P-256 key is set, the second slot is empty'
  for:
  - evidence-3
  - what
- id: approvetx
  tx: '0x03d34e0121143c81f2a3af54a1293fd2e13267d4b31f332b70911c4e8df9e922'
  to: '0x90e18a22541d207e0fec402b3636eb531aa201dd'
  ok: True
  says: 'an approve() call carrying a passkey assertion succeeded'
  for:
  - evidence-3
- id: recovery-enabled
  call: '0xac03c870410343c0ba200b9b66a1a428dcf88760'
  fn: 'isModuleEnabled(address)(bool)'
  args: ['0xf87dfed93ec938fba8ef787747ce2587c2edb88a']
  is: 'true'
  says: 'the recovery module is enabled on the Safe'
  for:
  - notes
- id: recovery-phone
  call: '0xf87dfed93ec938fba8ef787747ce2587c2edb88a'
  data: '0x9284f497'
  is: '0x00000000000000000000000090e18a22541d207e0fec402b3636eb531aa201dd'
  says: 'the recovery module phone() names this contract'
  for:
  - notes
- id: recovery-threshold
  call: '0xf87dfed93ec938fba8ef787747ce2587c2edb88a'
  data: '0x785ffb37'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 'the recovery module THRESHOLD() is 3'
  for:
  - notes
- id: recovery-isapproved
  bytecode: '0xf87dfed93ec938fba8ef787747ce2587c2edb88a'
  has: '6324577e19'
  says: 'the module code builds the isApproved(bytes32) selector (0x48aefc32, pushed halved and shifted left)'
  for:
  - notes
- id: recovery-isowner
  bytecode: '0xf87dfed93ec938fba8ef787747ce2587c2edb88a'
  has: '6317aa5fb7'
  says: 'the module code builds the Safe isOwner(address) selector (0x2f54bf6e, pushed halved and shifted left)'
  for:
  - notes
- id: other-module
  bytecode: '0xc10881ca748f6ebb4c7e2b09857064be5518f80e'
  has: '90e18a22541d207e0fec402b3636eb531aa201dd'
  absent: true
  says: 'the Safe''s other module does not name this contract'
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: approve() records a digest after a P-256 WebAuthn check (PhoneApproval.sol:98-100,161-162), checkTransaction reverts unless approved (:129); Safe guard, threshold 3 and keys read on node"
  claims: "722c4387911acb8a23da4e94a6e7dd67f4e33ee2327357128df6927234da9d42"
related: []
---

## What happens

This contract is a mandatory second factor for one Safe: each Safe transaction must first be approved by a phone passkey (P-256). A quantum attacker who derives the passkey's key can approve any transaction, but still needs three of the Safe's owner signatures to move its funds.

## Evidence

- The [verified code](https://etherscan.io/address/0x90e18a22541d207e0fec402b3636eb531aa201dd#code) marks a Safe transaction approved when a P-256 WebAuthn passkey signs it, and refuses one it did not approve.
- The [Safe](https://etherscan.io/address/0xac03c870410343c0ba200b9b66a1a428dcf88760) it serves has a guard whose code names this contract, and needs three owner signatures.
- One P-256 key is set, and an [approval](https://etherscan.io/tx/0x03d34e0121143c81f2a3af54a1293fd2e13267d4b31f332b70911c4e8df9e922) made with it succeeded.

## Reviewer notes

### Mechanism

approve(digest, keyIndex, sig) checks a WebAuthn assertion over keccak256(APPROVE_TAG, chainid, this, safe, digest) with one of two stored P-256 keys (Safe passkey library, precompile 0x100 only) and records the digest. checkTransaction (the Safe guard hook, forwarded by guard 0x3489a18dc068c6db51459bd4efd2c34906e7b250) recomputes the Safe transaction hash at nonce - 1 and reverts unless it was approved. setKey only from the Safe, with an assertion by the other key; keys are always P-256, none can be removed. The source says a recovery module also reads isApproved: module 0xf87dfed93ec938fba8ef787747ce2587c2edb88a is enabled on the Safe and names phone() and an ECDSA threshold. Moving funds still needs the Safe's 3-of-5 owner signatures (ECDSA keys, a separate exposure).

### Checks

- eth_getCode at block 26,590,000: 2,837 bytes; verified, name PhoneApproval; not a proxy; no owner or admin.
- Safe 0xac03c870410343c0ba200b9b66a1a428dcf88760: SafeProxy to 0x41675c099f32341bf84bfc5382af534df5c7461a, 5 owners, threshold 3, modules 0xc10881ca748f6ebb4c7e2b09857064be5518f80e and the recovery module above.
- Value at block 26,590,000: PhoneApproval $0, the Safe $0.
- Callers: the guard (two staticcalls) and the recovery module (one); two approve() transactions, both successful.
- Recovery module (unverified, read from its bytecode): its signed entry point requires exactly THRESHOLD (3)
  signatures, each checked with the Safe's isOwner, and the phone's isApproved for its digest, before setGuard and
  execTransactionFromModule. So recovery also needs three owner keys beside the passkey; the passkey alone moves
  nothing on either path. The other module's code (0xc10881ca) does not name this contract.

### History

- 2026-12-09: filed for task #465: created at block 26,483,683, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the only question asked which team runs it, which rates nothing, so it is dropped and `project` stays empty; the recovery module was read and also needs three owner signatures beside the passkey; LOW unchanged.
