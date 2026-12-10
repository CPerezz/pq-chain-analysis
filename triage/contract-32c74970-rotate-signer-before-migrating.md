---
id: contract-32c74970-rotate-signer-before-migrating
format: 2
title: The operator's signed call stops if the order signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x32c749701036abcb466d10d242325195c805231f"
  name:
  project:
  label:
  code: decompiled
  code_url: code/1c855e10403552e5da6fd8fa9611c9e6b86462b645c015f38f108afe05a05768.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb056afd071cdc896e38faa317f7fb96fa32f7a2b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the owner set a fresh order signer before its account takes real code.
evidence_level: bytecode
checks:
- id: ordersigner-stored
  call: "0x32c749701036abcb466d10d242325195c805231f"
  fn: orderSigner()(address)
  is: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  says: the stored key the signed call must be signed by (slot 1, read by the getter at the block)
  for: [what, evidence-2]
- id: setter-gate
  call: "0x32c749701036abcb466d10d242325195c805231f"
  fn: setOrderSigner(address)
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x30cd7471"
  says: the owner can replace the order signer with setOrderSigner, and only the owner may call it
  for: [what, justification]
- id: operator-constant
  bytecode: "0x32c749701036abcb466d10d242325195c805231f"
  has: 7f000000000000000000000000a18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa
  says: the operator 0xa18fd8b6 is written into the runtime code, the caller the signed call answers to
  for: [what, evidence-1]
- id: signed-refused
  call: "0x32c749701036abcb466d10d242325195c805231f"
  data: "0x1f6a1eb9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: the signed call is refused for a sender that is not the operator
  for: [what]
- id: recover
  bytecode: "0x32c749701036abcb466d10d242325195c805231f"
  has: 6040830152606082015282805260015afa15
  says: the code calls the ecrecover precompile on the operator's path
  for: [what, evidence-1]
- id: signer-account
  code: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  is: empty
  says: the order signer account has no code today
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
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

This unverified order book takes one signed call, open only to its fixed operator, that recovers ECDSA and
compares the recovered address with the stored `orderSigner`, which the owner replaces with setOrderSigner. If
that account takes real code, the call stops until the owner rotates the key.

## Evidence

- [The decompiled code](code/1c855e10403552e5da6fd8fa9611c9e6b86462b645c015f38f108afe05a05768.sol) recovers the signer in the operator's call and compares it with
  storage slot 1 (disassembly 0x03c4), which the on-chain read names as `orderSigner`.
- [setOrderSigner](https://etherscan.io/address/0x32c749701036abcb466d10d242325195c805231f#readContract) writes that key and answers only to the
  owner (NotOwner otherwise).

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows the operator's call (0x1f6a1eb9) gated on
`msg.sender == operator` (0xa18fd8b6, a constant; the probe from another sender reverts NotOperator 0x7c214f04),
then parsing a signature, recovering with the ecrecover precompile (helper at 0x0966), and comparing the recovered
address with storage slot 1 (SLOAD at 0x03c4, masked, SUB to the revert path 0x07a3). The on-chain reads at the
block name slot 1 as orderSigner 0xf0b10698 (slot 0 is owner 0xb056afd0, read by the getters). setOrderSigner is
owner-gated (NotOwner 0x30cd7471). This copy shares its owner and order signer with row 282's contract and runs
the same code with another constant.

### Checks

- Header facts at block 26,590,000; row 300 of the post-snapshot rows (#465, task #534), family `0x1c855e10`.
- Both the order signer 0xf0b10698 and the owner 0xb056afd0 are accounts without code at the block (the owner has
  sent transactions, so it is presumed live).
- The comparison sits between the recovery helper and the revert path in the disassembly; the handoff's open
  question (whether the comparison is orderSigner) is answered by the slot-1 read.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's open comparison answered from the
  disassembly and the on-chain slot read.
