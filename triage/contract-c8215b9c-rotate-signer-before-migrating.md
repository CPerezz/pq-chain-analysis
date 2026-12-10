---
id: contract-c8215b9c-rotate-signer-before-migrating
format: 2
title: "The executor's signed batches stop when its signer's account takes real code"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the signer's account takes real code; a fixed manager can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc8215b9cd704e679f299be354749c7420c8851d4#code
  proxy_of:
  copies: 1
  family: "0x2ac9aeab701bde7d605d891d6b00b13984f0bb5d0c42a84d0265a067fb53e2a3"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The manager sets another signer before the signer's account replaces its 7702 delegation with code."
evidence_level: "bytecode"
checks:
- id: compare
  bytecode: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  has: "6001600160a01b03909116146110ed56"
  says: the recovered signer must equal the address stored in slot 1, which signer() reads
  for: [what, evidence-1]
- id: manager-gate
  bytecode: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  has: "00000000000000000000000026c82fefc09f391a52a5e493581b0e9644b8fbd0"
  says: setSigner requires msg.sender to equal this fixed manager address
  for: [justification, action]
- id: signer
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  fn: signer()(address)
  is: "0x000000000000000000000000b222da0f9c22ad2addcb0b0d6b150f398e44157a"
  says: the stored signer at the block
  for: [what]
- id: set-signer-revert
  call: "0xc8215b9cd704e679f299be354749c7420c8851d4"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: setSigner from an unrelated account reverts
  for: [justification]
- id: signer-delegated
  code: "0xb222da0f9c22ad2addcb0b0d6b150f398e44157a"
  is: delegation
  target: "0xaec9d6a9fb5446627debfcbbcda8bbc851541ef7"
  says: the signer is an EIP-7702 delegation today, which still recovers under EIP-8151
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified executor contract runs batches (execute, executeEth) and permit-based inputs, each authorized by an ECDSA signature that must recover to the signer it stores. The signer is an EIP-7702-delegated account at the block, which still recovers under EIP-8151; if that account replaces its delegation with real code, the signed paths stop until the fixed manager address sets another signer.

## Evidence

- [The contract](https://etherscan.io/address/0xc8215b9cd704e679f299be354749c7420c8851d4#code) recovers signatures and requires them to equal the signer stored at slot 1; setSigner requires the fixed manager 0x26c82fef…, and signer() reads a 7702-delegated account.

## Reviewer notes

### Mechanism

The runtime (8,697 bytes, unverified) holds six ecrecover sites, each followed by the same check: the recovered address, masked, must equal the address at storage slot 1 (the byte pattern 6001 54 … 9091 16 14, then EQ and JUMPI to the revert). The dispatcher names execute((address,bytes)[],uint256,bytes32,uint256,bytes32), executeEth, inputPermit2 and inputPermit, the batch and permit paths a relayer or the signer drives. setSigner(address) (0x6c19e783) loads the new signer, requires msg.sender to equal the constant 0x26c82fef…, and writes slot 1; an unrelated caller reverts. signer() reads slot 1: 0xb222da0f…, whose code is the EIP-7702 designator 0xef0100 + 0xaec9d6a9…, so under EIP-8151 it still recovers; real code in its place stops every signed path until the manager rotates it.

### Checks

- Header facts at block 26,590,000; row 321 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x2ac9aeab`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #535).
