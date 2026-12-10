---
id: contract-5a68dd2a-fixed-signer
format: 2
title: Signed quotes to this vault stop if the quote signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the signer is fixed in the code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  name:
  project:
  label:
  code: decompiled
  code_url: code/e50db8d3b03cdaedbd18c1a864510e5f66d36218641c262ff7a960c615ef7eaf.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdaf6cf89a02ee0d13549a6f9ab6be306d30c46bb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the quote signer's account takes real code, deploy a vault that names a fresh signer.
evidence_level: bytecode
checks:
- id: quote-signer-fixed
  bytecode: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  has: 7f0000000000000000000000005da75c2216c958986a618be00577975121d12c27
  says: the quoteSigner 0x5da75c22 is written into the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: recover
  bytecode: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  has: 6040830152606082015282805260015afa15
  says: the code calls the ecrecover precompile on the quote path
  for: [what, evidence-1]
- id: owner-stored
  call: "0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e"
  fn: owner()(address)
  is: "0xdaf6cf89a02ee0d13549a6f9ab6be306d30c46bb"
  says: the vault's owner, which can pause and transfer ownership but not change the quote signer
  for: [evidence-2]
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

This unverified vault accepts a signed quote (0xe79c4321): the code rebuilds an EIP-712 digest, recovers
ECDSA, and compares the recovered address with `quoteSigner`, a constant in the code. If that account takes real
code, quotes stop; the owner can pause but no function changes the constant.

## Evidence

- [The decompiled code](code/e50db8d3b03cdaedbd18c1a864510e5f66d36218641c262ff7a960c615ef7eaf.sol) carries the quoteSigner constant and, in the quote's
  disassembly, compares the recovered address with it (PUSH32 after the mask, at 0x0411).
- [The contract](https://etherscan.io/address/0x5a68dd2ab2fb020ae6a4d9f1658b6a6c85c3f38e#code) is unverified and quotes only for the target named
  by a codehash guard (0xaaa1f5fc for this copy).

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows the quote function checking a reentrancy flag, a
DISABLED pause, an expiry, an epoch nonce and the target's codehash, then rebuilding the EIP-712 digest with the
vault's own address and chainid 1 and recovering. The disassembly compares the recovered address with the constant
quoteSigner 0x5da75c22 (PUSH32 at 0x0411, SUB to the revert at 0x0bd7). The owner (two-step ownable) can pause;
nothing writes the constant. Row 233 runs other code with the same quoteSigner and the same comparison shape; its
target is the DAO constant 0xaaa1f5fc.

### Checks

- Header facts at block 26,590,000; row 233 of the post-snapshot rows (#465, task #534), family
  `e50db8d3b0`.
- The quote signer 0x5da75c22 is an account the tools did not name; its code state is not checked here (the break
  is its account taking real code, whatever it holds today).
- Row 233 runs other code with the same quoteSigner and owner; both rows never received a call.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's open question (which constant the signer
  must equal) answered from the disassembly: quoteSigner.
