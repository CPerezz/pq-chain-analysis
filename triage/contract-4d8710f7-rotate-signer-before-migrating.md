---
id: contract-4d8710f7-rotate-signer-before-migrating
format: 2
title: Vault's two-of-three signer set stops working if two signers take code
status: candidate
severity: INFORMATIONAL
justification: Signed operations need two of three stored signers, and only a call those signers sign can re-key the set.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4d8710f70a25f4d605349c2ad64f2561759adffe#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the signer set by a quorum-signed call before two signers' accounts take code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, with a second precompile call site beside it
  for: [what, evidence-1]
- id: signer-list
  call: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  data: "0xd24df893"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002d9adbe827b8501dfb71e1b740f443cf38337b830000000000000000000000005b1ea69c8d8e909d6bed3e2363cae89614c1f78f0000000000000000000000008972724215d38e6b8bd3b82b4737221f9945af34"
  says: the stored signer list holds three addresses at the block
  for: [what, evidence-2]
- id: threshold
  call: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  fn: threshold()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: two of the three signers must approve each vault operation
  for: [what, justification]
- id: signers-plain
  code: "0x2d9adbe827b8501dfb71e1b740f443cf38337b83"
  is: empty
  says: the first signer's account is a plain key today, as are the other two
  for: [justification]
- id: epoch
  call: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  fn: epoch()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the spending epoch has not started at the block
  for: [what]
- id: rekey
  bytecode: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  has: 63cab80044
  says: the code dispatches 0xcab80044(address[],uint8,uint256,uint256[]), the quorum-signed call and the only writer of the signer list
  for: [justification, action]
- id: guardian
  call: "0x4d8710f70a25f4d605349c2ad64f2561759adffe"
  fn: guardian()(address)
  is: "0xc4e5bb484f97a99169732931fcc0b5ab503a798d"
  says: the guardian at the block; no function other than the quorum-signed one writes the signer list
  for: [admin, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L434
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified vault holds deposits and runs operations that need signatures from two of its three stored signers, plain keys at the block, recovered with ecrecover. If two signers' accounts take real code, signed operations stop, and so does the quorum-signed call that re-keys the set.

## Evidence

- The [code](https://etherscan.io/address/0x4d8710f70a25f4d605349c2ad64f2561759adffe#code) carries `signerList()`, `threshold()`, `deposit(bytes32,address,uint256)`, `sweep(bytes32,address)`, per-address limits and an ecrecover callsite.
- `signerList()` reads three plain-key addresses and `threshold()` reads 2 at block 26,590,000 ([the account](https://etherscan.io/address/0x4d8710f70a25f4d605349c2ad64f2561759adffe)).

## Reviewer notes

### Mechanism

Read from bytecode: six external functions reach the ecrecover call, 0x07a1d61d, 0x8ae9b676, 0xaa1f8530, 0xe6bf0bf9, 0xcab80044 and the view 0xf8b027cc. All take the signatures as a word array and read the signer list (slot 1) and the threshold (slot 0, byte 1). Only 0xcab80044(address[],uint8,uint256,uint256[]) writes the signer list and threshold, so re-keying needs the current quorum. guardian() has no storage slot (an immutable) and reads a plain key. setLimits, proposeLimits and the unnamed limit functions write only limit maps, and setPaused only the pause flag. The code makes no ERC-1271 call. 0x561426b8 runs a separate code with the same configuration: the same three signers and guardian.

### Checks

- eth_getCode at block 26,590,000; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source
- guardian() reads 0xc4e5bb48…798d, a plain key; paused() reads false; deposited() and extensions() read 0
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: second reading on #1553: corrected, the guardian does not re-key the set (only the quorum-signed 0xcab80044 does); approve, move and invoke dropped, absent by name; question narrowed.

### Questions

- Which signed functions move deposits out? Can sweep(bytes32,address), the guardian or setPaused move deposits without the signers? If one can, nothing locks when the quorum is lost. Who may call setPaused and sweep?
- Is the path live: what do epoch() (0 at the block) and startEpoch() gate, and who may start the epoch?
