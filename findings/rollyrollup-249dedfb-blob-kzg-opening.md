---
id: rollyrollup-249dedfb-blob-kzg-opening
format: 2
title: "Rolly rollup's blob check rests on KZG openings a quantum computer forges"
status: confirmed
severity: LOW
justification: "Only the operator reaches the blob check, its batches may skip blobs, and force-exit mode has closed posting."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x249dedfbf5a4a296e0ee834f303e817ed3c12378"
  name: "RollyRollup"
  project: rolly
  label:
  code: verified
  code_url: https://etherscan.io/address/0x249dedfbf5a4a296e0ee834f303e817ed3c12378#code
  proxy_of: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Post batches without blob proofs, or move to a post-quantum data commitment, before any upgrade reopens posting."
evidence_level: source
checks:
- id: kzg
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 676
  has: "(bool ok, bytes memory ret) = BLOB_EVAL_ADDR.staticcall("
  says: "each blob proof is checked by a static call to the evaluation address"
  for: [what, evidence-1]
- id: eval-addr
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 50
  has: "address constant BLOB_EVAL_ADDR = address(0x0A);"
  says: "that address is the point-evaluation precompile 0x0a"
  for: [what, evidence-1]
- id: into-digest
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 445
  has: "blobDataHash,"
  says: "the hash of the opened values enters the batch digest"
  for: [what, evidence-1]
- id: digest-proof
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 509
  has: "pi[0] = uint256(batch.zkDigest) % BN254_MOD;"
  says: "the batch proof's public input is that digest"
  for: [what]
- id: only-op
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 404
  has: ") external onlyOp alive {"
  says: "postBatch is for the operator only, and only while the rollup is alive"
  for: [evidence-1, justification]
- id: optional
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 431
  has: "if (data.blobProofs.length > 0) {"
  says: "a batch may carry no blob proofs at all"
  for: [evidence-1, justification, action]
- id: alive
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  lines: [278, 281]
  has: "if (forceExitMode) revert InForceExit();"
  says: "force-exit mode makes postBatch revert"
  for: [what, evidence-2, justification]
- id: force-exit
  call: "0x249dedfbf5a4a296e0ee834f303e817ed3c12378"
  fn: "forceExitMode()(bool)"
  is: true
  says: "this rollup is in force-exit mode"
  for: [what, evidence-2, justification]
- id: one-way
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 723
  has: "forceExitMode = true;"
  says: "the code only ever sets force-exit mode, never clears it"
  for: [evidence-2, notes]
- id: upgrade
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  lines: [1051, 1052]
  has: "if (msg.sender != operator) revert Unauthorized();"
  says: "only the operator can upgrade, after a proposed timelock"
  for: [evidence-2, action]
- id: timelock
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 68
  has: "uint256 constant TIMELOCK_DELAY = 5 minutes;"
  says: "the timelock is five minutes"
  for: [notes]
- id: operator
  call: "0x249dedfbf5a4a296e0ee834f303e817ed3c12378"
  fn: "operator()(address)"
  is: "0xb2a7db92df86e7e37e4bb3e60c768d564ac73d97"
  says: "the operator, set when the proxy was initialized"
  for: [notes]
- id: team
  source: "0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42"
  file: "src/Rollup.sol"
  line: 22
  has: "/// @notice ZK rollup settlement for Rolly casino. UUPS upgradeable."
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
  note: "tools/verify_card.py, another model, from --prepare: postBatch opens blobs via 0x0a into the proved digest (Rollup.sol 431-445, 676); forceExitMode() is true at 249dedfb and alive (278-281) blocks posting"
  claims: "4776e67cb76867c63905fcf9a13bb0ba45b671e0d8c4ea8fe788e45e4cf71157"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: rolly` is now backed by the existing `team` source check (line 22: \"/// @notice ZK rollup settlement for Rolly casino. UUPS upgradeable.\"), which re-runs ok at the block."
  claims: "f60e29333664a986edfeb1ac4af9a93bef6bd01675a43b45505a981961280cb4"
related: [rollyrollup-075a058b-blob-kzg-opening, rollyrollup-d31d5478-blob-kzg-opening, rollyrollup-b9f3bfb3-blob-kzg-opening, rollyrollup-d4b9d406-blob-kzg-opening, rollyrollup-505591da-blob-kzg-opening, rollyrollup-8ba0c339-blob-kzg-opening]
---

## What happens

This Rolly rollup lets its operator post batches with EIP-4844 blobs: each blob's KZG opening must pass precompile 0x0a, and its values enter the digest the batch proof covers. With the setup's secret an opening can claim data the blob lacks. The rollup is in force-exit mode, which closes posting.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42#code), postBatch (operator only) opens each blob with precompile 0x0a and hashes the result into the batch digest; blobs are optional.
- The [rollup](https://etherscan.io/address/0x249dedfbf5a4a296e0ee834f303e817ed3c12378) is in force-exit mode, which blocks postBatch; only an upgrade by the operator, after a timelock, could reopen it.

## Reviewer notes

### Mechanism

postBatch (Rollup.sol 401-404, onlyOp alive) runs _verifyBlobs when blobProofs is not empty (431-432): for each 160-byte proof it reads BLOBHASH(i), static-calls 0x0a with the versioned hash and proof (676) and requires the BLS modulus back; the (hash, z, y) triples are hashed into blobDataHash, which enters the digest (445) that proveBatch's BN254 proof takes as its one public input (509). A forged opening lets the operator post a batch whose published blob does not hold the data the proof covers, so users could not rebuild balances for exitWithProof. Only the operator reaches the check, and it may post without blobs: LOW. This proxy entered force-exit mode, which never clears in code (723), and alive (278-281) then blocks postBatch; only an upgrade by the operator (1051-1052, 5-minute timelock) could change that. The batch and exit proof verifiers are BN254 SNARKs, not covered by this card. Before force-exit, the operator posted three batches and revoked two of its own (onlyOp revokeBatches), keeping the third; nPosted stands at 1.

### Checks

- eth_getCode at block 26,588,000: 170 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- the verified source of 0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42 can upgrade: _authorizeUpgrade in RollyRollup does not always revert
- Sourcify/Blockscout for 0x249dedfbf5a4a296e0ee834f303e817ed3c12378: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x7beba82b3dbacd4f7f437230a7639e92d9ea0d42: verified, name RollyRollup
- value at block 26,588,000: 0.00 ETH + 1 priced token = $0
- Force-exit, operator and implementation from the proxy at block 26,588,000; source lines from the verified implementation.
- Three postBatch and two revokeBatches calls (the address's own call history) precede force-exit; the one posted batch's transaction (0x8ab69948…617aac21fa7) is a type-3 blob transaction naming one blob.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; the kept batch's transaction names a blob, settling the open question; force-exit, operator and the posted/revoked batch history were re-read and match.
