---
id: rollyrollup-d4b9d406-blob-kzg-opening
format: 2
title: "Rolly rollup's blob check rests on KZG openings a quantum computer forges"
status: confirmed
severity: LOW
justification: "Only the operator reaches the blob check and its batches may skip blobs; nothing can be taken through it."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  name: "RollyRollup"
  project: rolly
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Post batches without blob proofs; the blob check is fixed in this contract's code."
evidence_level: source
checks:
- id: kzg
  source: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  file: "Rollup.sol"
  line: 715
  has: "(bool ok, bytes memory ret) = BLOB_EVAL_ADDR.staticcall("
  says: "each blob proof is checked by a static call to the evaluation address"
  for: [what, evidence-1]
- id: eval-addr
  source: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  file: "Rollup.sol"
  line: 64
  has: "address constant BLOB_EVAL_ADDR = address(0x0A);"
  says: "that address is the point-evaluation precompile 0x0a"
  for: [what, evidence-1]
- id: into-digest
  source: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  file: "Rollup.sol"
  line: 496
  has: "blobDataHash"
  says: "the hash of the opened values enters the batch digest"
  for: [what, evidence-1]
- id: only-op
  source: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  file: "Rollup.sol"
  line: 453
  has: ") external onlyOp alive {"
  says: "postBatch is for the operator only"
  for: [evidence-1, justification]
- id: optional
  source: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  file: "Rollup.sol"
  lines: [481, 482]
  has: "if (data.blobProofs.length > 0) { blobDataHash = _verifyBlobs(data.blobProofs);"
  says: "a batch may carry no blob proofs at all"
  for: [evidence-1, justification, action]
- id: no-proxy
  storage: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [what, action]
- id: operator
  call: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  fn: "operator()(address)"
  is: "0xd5c648ba92b758220333f8cb5438f408efa86638"
  says: "the operator, set in the constructor"
  for: [notes]
- id: swap
  source: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  file: "Rollup.sol"
  line: 888
  has: "function swapVerifier(address v) external onlyOp {"
  says: "the operator can replace the batch proof verifier, but not the blob check"
  for: [notes]
- id: posted
  call: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  fn: "nPosted()(uint64)"
  is: 2
  says: "the number of batches posted"
  for: [notes]
- id: team
  source: "0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd"
  file: "Rollup.sol"
  line: 23
  has: "Rolly on-chain casino"
  says: "the source names the Rolly casino"
  for: [notes, project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: postBatch (onlyOp, Rollup.sol:453) runs _verifyBlobs only with proofs (481-482), staticcalls 0x0a (64, 715) and hashes results into the digest (496); no proxy, check fixed"
  claims: "b39b38ac537430851f1235682328e692be8d45f6850019cc358d8207c9e76354"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: rolly` is now backed by the existing `team` source check (line 23: \"Rolly on-chain casino\"), which re-runs ok at the block."
  claims: "b0be6101cad67e0e2195b059bccdc96e02821de27f43cd5cdad802d30d2693e6"
related: [rollyrollup-249dedfb-blob-kzg-opening, rollyrollup-075a058b-blob-kzg-opening, rollyrollup-d31d5478-blob-kzg-opening, rollyrollup-b9f3bfb3-blob-kzg-opening, rollyrollup-505591da-blob-kzg-opening, rollyrollup-8ba0c339-blob-kzg-opening]
---

## What happens

This Rolly rollup lets its operator post batches with EIP-4844 blobs: each blob's KZG opening must pass precompile 0x0a, and its values enter the digest the batch proof covers. With the setup's secret an opening can claim data the blob lacks, and the check is fixed in the code.

## Evidence

- In the [verified source](https://etherscan.io/address/0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd#code), postBatch (operator only) opens each blob with precompile 0x0a and hashes the result into the batch digest; blobs are optional.

## Reviewer notes

### Mechanism

A non-upgradeable copy of the Rolly rollup. postBatch (450-453, onlyOp alive) runs _verifyBlobs only when blobProofs is not empty (481-482); each proof is checked by a static call to 0x0a (715) and the openings are hashed into the digest (496) the BN254 batch proof covers. A forged opening lets the operator publish a blob that does not hold the batch's data, so users could not rebuild balances for exits. Only the operator 0xd5c648ba reaches the check and may post without blobs: LOW. It can swap the batch verifier (888) but not the blob check. It has posted 2 batches.

### Checks

- eth_getCode at block 26,588,000: 18,327 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd4b9d40689057821c5e7cc9ecbe4390b47f3f9cd: verified, name RollyRollup
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Operator and batch count at block 26,588,000; source lines from this contract's verified source.
- Its own call history (Blockscout): created and posted twice within an hour on 2026-02-24, nothing since, over nine months to the block read.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; its call history shows two posts within an hour of creation and nothing in the nine months since, settling the open question as dormant since shortly after deployment; operator, batch count and non-proxy status were re-read and match.
