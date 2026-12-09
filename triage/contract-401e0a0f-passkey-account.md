---
id: contract-401e0a0f-passkey-account
format: 2
title: 'Smart account with one fixed passkey key a quantum attacker could forge'
status: candidate
severity: MEDIUM
justification: 'One P-256 key, fixed in the code, signs every call; its holder can only move the funds to a new account.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x401e0a0f673488a0ce08d73fa7b43200d33a8e03"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x51925bd88290d73d27b0e42c8e706fd97e68322ca99911b2bb53382e7332b373.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move everything the account holds to an account with a post-quantum signer, and stop using this one.'
evidence_level: bytecode
checks:
- id: qx
  call: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  fn: 'qx()(bytes32)'
  is: '0x005a23920504b300ea2f70ee1c6340df973f62f08752b48ae36197d45715ae3b'
  says: 'the x coordinate of the account key'
  for:
  - evidence-1
  - what
- id: qy
  call: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  fn: 'qy()(bytes32)'
  is: '0x1b75b939b334508744277577e01f8f21a74ff62f8cf3d60a14450f1cd94eaa91'
  says: 'the y coordinate of the account key'
  for:
  - evidence-1
  - what
- id: qconst
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '7f005a23920504b300ea2f70ee1c6340df973f62f08752b48ae36197d45715ae3b'
  says: 'the key is a constant pushed by the code, not storage: nothing can change it'
  for:
  - evidence-1
  - justification
  - upgradeable
- id: order
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: 'ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551'
  says: 'the code carries the P-256 group order'
  for:
  - evidence-2
  - what
- id: precompile
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '6101005afa'
  says: 'the code staticcalls the P-256 precompile at 0x100'
  for:
  - evidence-2
  - what
- id: callout
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '8185875af1'
  says: 'the code has one external call that forwards a value, the step that runs a signed call'
  for:
  - what
  - notes
- id: exec
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '634bb4ff24'
  says: 'the execute entry point the one transaction used'
  for:
  - evidence-3
  - notes
- id: nonce
  call: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  fn: 'nonce()(uint256)'
  is: '1'
  says: 'one signed operation has run'
  for:
  - evidence-3
- id: run
  tx: '0xdcb31781f2a693d6743cb5b113a3526f2f40d5ad7b6459aff6044a2f96a8b009'
  to: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  ok: True
  says: 'an operation carrying a P-256 signature succeeded'
  for:
  - evidence-3
  - what
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs any call signed by one P-256 key, written into its code. A quantum attacker who derives that key from its public coordinates can sign calls that move whatever the account holds. The key cannot be changed.

## Evidence

- The [account](https://etherscan.io/address/0x401e0a0f673488a0ce08d73fa7b43200d33a8e03#code) carries one P-256 public key as constants in its code.
- [Its code](https://etherscan.io/address/0x401e0a0f673488a0ce08d73fa7b43200d33a8e03#code) checks signatures with the P-256 precompile at 0x100 and the P-256 group order.
- An [operation it ran](https://etherscan.io/tx/0xdcb31781f2a693d6743cb5b113a3526f2f40d5ad7b6459aff6044a2f96a8b009) carried a P-256 signature and succeeded.

## Reviewer notes

### Mechanism

Unverified, 5,364 bytes, deployed through the CREATE2 deployer 0x4e59b44847b379578588920ca78fbf26c0b4956c by 0x6aab45835a210b572047eaa73472da09cf17c82d. Selector 0x4bb4ff24 takes a list of calls, a nonce and a deadline with a signature: it requires block.timestamp <= deadline and nonce == the stored nonce, hashes with SHA-256, rejects s above the order, staticcalls 0x100 with the constant key (qx, qy), then makes the calls. No owner, no admin, no key change, no upgrade path in the selectors (qx, qy, nonce, EXECUTE_TYPEHASH, 0x1f3219a0 a digest view, 0x4bb4ff24).

### Checks

- eth_getCode at block 26,590,000: 5,364 bytes, one CALL opcode; heimdall 0.9.2 decompile linked.
- Its only transaction (block 26,486,628, from the deployer) ran one call back to the deployer with no value.
- Value at block 26,590,000: $0.

### History

- 2026-12-09: filed for task #465: created at block 26,486,615, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.

### Questions

- Does selector 0x4bb4ff24 forward the value of each call it makes (the decompile does not show the call loop)?
- Who runs this account: no verified source or team statement names it.
