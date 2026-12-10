---
id: rollyrollup-d31d5478-blob-kzg-opening
format: 2
title: "Rolly rollup's blob check rests on KZG openings a quantum computer forges"
status: confirmed
severity: LOW
justification: "Only the operator reaches the blob check and its batches may skip blobs; the operator can also upgrade."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd31d5478aa8b123c35ad5461402ae38cc5e4f731"
  name: "RollyRollup"
  project: rolly
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd31d5478aa8b123c35ad5461402ae38cc5e4f731#code
  proxy_of: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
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
action: "Post batches without blob proofs, or move to a post-quantum data commitment, before using this rollup."
evidence_level: source
checks:
- id: kzg
  source: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
  file: "src/Rollup.sol"
  line: 720
  has: "(bool ok, bytes memory ret) = BLOB_EVAL_ADDR.staticcall("
  says: "each blob proof is checked by a static call to the evaluation address"
  for: [what, evidence-1]
- id: eval-addr
  source: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
  file: "src/Rollup.sol"
  line: 51
  has: "address constant BLOB_EVAL_ADDR = address(0x0A);"
  says: "that address is the point-evaluation precompile 0x0a"
  for: [what, evidence-1]
- id: into-digest
  source: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
  file: "src/Rollup.sol"
  line: 507
  has: "blobDataHash,"
  says: "the hash of the opened values enters the batch digest"
  for: [what, evidence-1]
- id: only-op
  source: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
  file: "src/Rollup.sol"
  line: 467
  has: ") external onlyOp alive {"
  says: "postBatch is for the operator only"
  for: [evidence-1, justification]
- id: optional
  source: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
  file: "src/Rollup.sol"
  line: 493
  has: "if (data.blobProofs.length > 0) {"
  says: "a batch may carry no blob proofs at all"
  for: [evidence-1, justification, action]
- id: upgrade
  source: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
  file: "src/Rollup.sol"
  lines: [1184, 1185]
  has: "if (msg.sender != operator) revert Unauthorized();"
  says: "only the operator can upgrade"
  for: [justification]
- id: operator
  call: "0xd31d5478aa8b123c35ad5461402ae38cc5e4f731"
  fn: "operator()(address)"
  is: "0xd5c648ba92b758220333f8cb5438f408efa86638"
  says: "the operator"
  for: [evidence-2, notes]
- id: verifier
  call: "0xd31d5478aa8b123c35ad5461402ae38cc5e4f731"
  fn: "batchVerifier()(address)"
  is: "0xd5c648ba92b758220333f8cb5438f408efa86638"
  says: "the batch verifier is the operator's own account"
  for: [evidence-2]
- id: no-batch
  call: "0xd31d5478aa8b123c35ad5461402ae38cc5e4f731"
  fn: "nPosted()(uint64)"
  is: 0
  says: "no batch has been posted"
  for: [what, evidence-2]
- id: team
  source: "0x2e9413d76faef22bb1ba6608d4ab22e5821196ab"
  file: "src/Rollup.sol"
  line: 22
  has: "Rolly casino"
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
  note: "tools/verify_card.py, another model, from --prepare: postBatch (src/Rollup.sol:464-467, onlyOp) opens optional blobs (493) via 0x0A (51, 720) into the digest (507); node: operator and batchVerifier 0xd5c648ba, nPosted 0"
  claims: "2f7b5bc380fd56ebdaa45b0a6c6c9469e5c619645ab61a3199e80f8f98db336d"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: rolly` is now backed by the existing `team` source check (line 22: \"Rolly casino\"), which re-runs ok at the block."
  claims: "5481257edebd3f471bdc54b8731ecbabc87dc19866ba3ecc78b40752764451c7"
related: [rollyrollup-249dedfb-blob-kzg-opening, rollyrollup-075a058b-blob-kzg-opening, rollyrollup-b9f3bfb3-blob-kzg-opening, rollyrollup-d4b9d406-blob-kzg-opening, rollyrollup-505591da-blob-kzg-opening, rollyrollup-8ba0c339-blob-kzg-opening]
---

## What happens

This Rolly rollup lets its operator post batches with EIP-4844 blobs: each blob's KZG opening must pass precompile 0x0a, and its values enter the digest the batch proof covers. With the setup's secret an opening can claim data the blob lacks. This copy was initialized and has posted no batch.

## Evidence

- In the [verified source](https://etherscan.io/address/0x2e9413d76faef22bb1ba6608d4ab22e5821196ab#code), postBatch (operator only) opens each blob with precompile 0x0a and hashes the result into the batch digest; blobs are optional.
- The [rollup](https://etherscan.io/address/0xd31d5478aa8b123c35ad5461402ae38cc5e4f731) names one account as operator and as batch verifier, and has posted no batch.

## Reviewer notes

### Mechanism

Same design as the Rolly proxies on 0x7beba82b, in a newer implementation (0x2e9413d7): postBatch (464-467, onlyOp alive) runs _verifyBlobs when blobProofs is not empty (493), static-calls 0x0a per blob (720) and hashes the openings into the batch digest (507). A forged opening lets the operator publish a blob that does not hold the batch's data, so users could not rebuild balances for exits. Only the operator reaches the check and blobs are optional: LOW. The proxy was initialized at block 24,827,150 with the operator 0xd5c648ba as operator, batch verifier and exit verifier, and has posted nothing; the operator can upgrade (1184-1185). Its own EOA as batchVerifier means any proveBatch would revert as configured (a high-level call expecting a return value, against an address with no code, under Solidity's post-0.8.10 check); the operator can still point batchVerifier elsewhere through its own proposeVerifier/executeVerifier timelock before posting.

### Checks

- eth_getCode at block 26,588,000: 170 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x2e9413d76faef22bb1ba6608d4ab22e5821196ab
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- the verified source of 0x2e9413d76faef22bb1ba6608d4ab22e5821196ab can upgrade: _authorizeUpgrade in RollyRollup does not always revert
- Sourcify/Blockscout for 0xd31d5478aa8b123c35ad5461402ae38cc5e4f731: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x2e9413d76faef22bb1ba6608d4ab22e5821196ab: verified, name RollyRollup
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Operator, verifier and batch count from the proxy at block 26,588,000; source lines from the verified implementation.
- batchVerifier is not a contract (Blockscout: 0xd5c648ba is an EOA); its own call history shows one initializing call at 2026-04-07 and nothing since, over eight months to the block read.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; the batch verifier is the operator's own EOA, so no batch can be proven as configured; its call history shows nothing since the 2026-04-07 initialization, settling the open question as unused rather than confirmed retired; operator, verifier and upgrade path were re-read and match.
