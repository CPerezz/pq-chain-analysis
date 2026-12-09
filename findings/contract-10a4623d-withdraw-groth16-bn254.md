---
id: contract-10a4623d-withdraw-groth16-bn254
format: 2
title: Tornado-style USDT pool pays out on proofs a quantum attacker could forge
status: confirmed
severity: CRITICAL
justification: A forged BN254 Groth16 proof would release the pool's deposits; its verifier is fixed and it has no admin.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x5d6d828982f96159113e6eebc43dc3099f340210a698825e741b017958a4400d.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 100
  whose: users
  basis: held
activity:
  txs_90d:
  last: 2025-09-24
impact: funds-loss
action: Withdraw the deposit; nobody can change this pool's verifier.
evidence_level: bytecode
checks:
- id: withdraw-fn
  selector: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  fn: withdraw(bytes,bytes32,bytes32,address,address,uint256,uint256)
  says: the pool has Tornado Cash's withdraw function (proof, root, nullifier hash, recipient, relayer, fee, refund)
  for: [what, evidence-1]
- id: calls-verifier
  bytecode: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  has: "d20092c90ff2b71d80357f34cab9202788c49b3e"
  says: the verifier's address is written into the pool's code
  for: [what, evidence-1, justification]
- id: verifyproof-call
  bytecode: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  has: "695ef6f9"
  says: the pool's code calls verifyProof(bytes,uint256[6])
  for: [what, evidence-1]
- id: nullifier-guard
  bytecode: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  has: "546865206e6f746520686173206265656e20616c7265616479207370656e74"
  says: the code carries the revert text "The note has been already spent", as in Tornado's withdraw
  for: [notes]
- id: bn254-pairing
  source: "0xd20092c90ff2b71d80357f34cab9202788c49b3e"
  file: RobinhoodVerifier.sol
  line: 143
  has: success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)
  says: the verifier decides with the BN254 pairing precompile
  for: [what, evidence-2]
- id: fixed-key
  source: "0xd20092c90ff2b71d80357f34cab9202788c49b3e"
  file: RobinhoodVerifier.sol
  line: 173
  has: function verifyingKey() internal pure returns (VerifyingKey memory vk) {
  says: the verifying key is written into the verifier's code
  for: [evidence-2, justification]
- id: no-owner
  selector: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  fn: owner()
  absent: true
  says: the pool has no owner function
  for: [justification, action]
- id: no-upgrade
  selector: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  fn: upgradeTo(address)
  absent: true
  says: the pool has no upgrade function
  for: [justification, action]
- id: token
  call: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  fn: token()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the pool's token is USDT
  for: [what, notes]
- id: denomination
  call: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  fn: denomination()(uint256)
  is: 100000000
  says: each note is 100 USDT
  for: [notes]
- id: usdt-held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"]
  is: 100000000
  says: the pool holds 100 USDT, one note
  for: [notes]
- id: one-deposit
  logs: "0x10a4623d679dc62c4ec9df3cb9d446b3ba58a23b"
  topic: "0xa945e51eec50ab98c161376f0db4cf2aeba3ec92755fe2fcd388bdbbb80ff196"
  from: 23414721
  to: 23414721
  count: 1
  says: the deposit was made in block 23,414,721
  for: [notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled withdraw checks nullifier and root, calls immutable verifier 0xd200 (BN254 precompile 8, fixed key) then pays; no DELEGATECALL/SELFDESTRUCT/owner/upgrade in bytecode"
  claims: "9bdc01bddedd8e78eea3218c9d93b0d833ce5c1da7b1656b7665fc2b7bfe9506"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled withdraw checks nullifier and root, calls immutable verifier 0xd200 (BN254 precompile 8, fixed key) then pays; no DELEGATECALL/SELFDESTRUCT/owner/upgrade in bytecode"
  claims: "12e0465b499f7d51fda70196bd45edda64c2b07fdbd610bd5aceb884be5b8b26"
related: []
---

## What happens

This unverified copy of Tornado Cash's pool for 100-USDT notes pays a withdrawal when a Groth16 proof over the BN254 curve passes. A quantum attacker who recovers the setup trapdoor from the verifying key can prove a withdrawal of any unspent note. Nobody can change its verifier.

## Evidence

- The [pool's decompiled code](code/0x5d6d828982f96159113e6eebc43dc3099f340210a698825e741b017958a4400d.sol) has Tornado's withdraw function and calls the verifier at a fixed address.
- The [verifier](https://etherscan.io/address/0xd20092c90ff2b71d80357f34cab9202788c49b3e#code) has a fixed key and decides with the BN254 pairing precompile.

## Reviewer notes

### Mechanism

The runtime code (7,533 bytes, unverified) exposes Tornado's interface: `deposit(bytes32)`, `withdraw(bytes,bytes32,bytes32,address,address,uint256,uint256)` (selector 0x21a0adb6), `commitments`, `nullifierHashes`, `isKnownRoot`, `denomination`, `token`. A heimdall decompilation shows `withdraw` checking the fee, the nullifier and the root, and the code holds the verifier 0xd200…3e as an immutable and the `verifyProof(bytes,uint256[6])` selector; the MiMC hasher is 0x0b6a…7d03. The verifier is a snarkjs Groth16 contract with a hard-coded key (line 173) and the pairing precompile 8 (line 143). With the trapdoor, a proof for any root and fresh nullifier hash verifies, and the pool pays 100 USDT for it.

### Checks

- Block 26,588,000: no proxy slots, no DELEGATECALL, no owner or upgrade function; holds 100 USDT (one note, deposited in block 23,414,721).
- Activity: five withdraw attempts on 2025-09-23 and 2025-09-24 reverted with "Cannot find your merkle root" (read with eth_call at their parent blocks); nothing since.
- The verifier is one of eleven RobinhoodVerifier copies by the same deployer (0xD774…e767); this pool is the only consumer found.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000; filed as a candidate, CRITICAL (exposure rubric: immutable verification, users' pooled funds).
- 2026-12-09: the heimdall decompilation used to judge it added under code/ (second reading, #338); confirmed for #457.
