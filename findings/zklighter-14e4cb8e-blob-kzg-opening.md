---
id: zklighter-14e4cb8e-blob-kzg-opening
format: 2
title: "Early Lighter rollup deployment commits batches only through KZG blob openings"
status: confirmed
severity: MEDIUM
justification: "Through this blob check exits can be frozen, not funds taken; only an upgrade by its gatekeeper changes it."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x14e4cb8e3b084b0a96a0bc50318db85b86554936"
  name: "ZkLighter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14e4cb8e3b084b0a96a0bc50318db85b86554936#code
  proxy_of: "0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5e05eb4c79089fdfa554aaaeb8dd502973794146"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Retire this unused deployment, or upgrade it off the blob path before it holds funds."
evidence_level: source
checks:
- id: validator
  source: "0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe"
  file: "contracts/ZkLighter.sol"
  line: 145
  has: "governance.isActiveValidator(msg.sender);"
  says: "only an active validator may commit a batch"
  for: [what, justification]
- id: blob-only
  source: "0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe"
  file: "contracts/ZkLighter.sol"
  line: 149
  has: "if (pubDataMode != uint8(PubDataMode.Blob)) {"
  says: "commitBatch accepts blob data only"
  for: [what, evidence-1]
- id: process
  source: "0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe"
  file: "contracts/ZkLighter.sol"
  line: 171
  has: "bytes32 blobCommitment = _processBlob(_newBatchData.pubdataCommitments[1:]);"
  says: "each commit opens its blob"
  for: [what, evidence-1]
- id: kzg
  source: "0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe"
  file: "contracts/ZkLighter.sol"
  line: 463
  has: "(bool success, bytes memory data) = POINT_EVALUATION_PRECOMPILE_ADDRESS.staticcall(precompileInput);"
  says: "with the point-evaluation precompile"
  for: [what, evidence-1]
- id: target
  call: "0x14e4cb8e3b084b0a96a0bc50318db85b86554936"
  fn: "getTarget()(address)"
  is: "0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe"
  says: "the proxy runs this implementation"
  for: [evidence-2]
- id: upgrade
  source: "0x14e4cb8e3b084b0a96a0bc50318db85b86554936"
  file: "contracts/proxy/Proxy.sol"
  lines: [56, 57]
  has: "requireMaster(msg.sender);"
  says: "only the master can upgrade the proxy"
  for: [evidence-2, justification, action]
- id: master
  call: "0x14e4cb8e3b084b0a96a0bc50318db85b86554936"
  fn: "getMaster()(address)"
  is: "0x5e05eb4c79089fdfa554aaaeb8dd502973794146"
  says: "the proxy's master"
  for: [evidence-2, justification]
- id: gatekeeper
  source: "0x5e05eb4c79089fdfa554aaaeb8dd502973794146"
  file: "contracts/proxy/UpgradeGatekeeper.sol"
  lines: [60, 61]
  has: "function startUpgrade(address[] calldata newTargets) external { requireMaster(msg.sender);"
  says: "the master is an upgrade gatekeeper, whose own master starts upgrades"
  for: [evidence-2, justification, notes]
- id: no-batch
  call: "0x14e4cb8e3b084b0a96a0bc50318db85b86554936"
  fn: "committedBatchesCount()(uint64)"
  is: 0
  says: "no batch has ever been committed"
  for: [what]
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
  note: "tools/verify_card.py, another model, from --prepare: commitBatch (ZkLighter.sol:142-171) needs an active validator, blob mode only, opens the blob via 0x0a (463); proxy target, gatekeeper master and 0 batches read on node"
  claims: "396df07dd04af1e1d1d891e9625a5e26bc7612691c27a687526af63c480abb98"
related: [contract-3b4d794a-blob-kzg-opening]
---

## What happens

This Lighter rollup deployment accepts batches only with a blob whose KZG opening passes precompile 0x0a. With the setup's secret and a validator key, an attacker can commit a batch whose blob lacks users' data, so they cannot rebuild balances to exit. It was set up and never used.

## Evidence

- In the [verified implementation](https://etherscan.io/address/0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe#code), commitBatch rejects anything but blob data and opens the blob with the point-evaluation precompile.
- The [proxy](https://etherscan.io/address/0x14e4cb8e3b084b0a96a0bc50318db85b86554936#code) runs that implementation; only its master, an upgrade gatekeeper, can replace it.

## Reviewer notes

### Mechanism

The same design as Lighter's main rollup 0x3b4d794a (carded): commitBatch (142-) requires an active validator (145), blob mode (149) and opens the blob (171, _processBlob 479-, precompile 0x0a at 463). A KZG trapdoor lets a validator commit, prove and execute a batch whose blob does not hold its data; users then cannot rebuild balances for desert-mode exits. The proxy was created and initialized at block 21,641,877, its master moved in the same transaction to the gatekeeper 0x5e05eb4c, and treasury and insurance-fund settings followed at 21,641,881-882; nothing since. Rated as the main rollup: MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,367 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe
- EIP-1967 admin slot at block 26,588,000: 0x5e05eb4c79089fdfa554aaaeb8dd502973794146
- Sourcify/Blockscout for 0x14e4cb8e3b084b0a96a0bc50318db85b86554936: verified, name Proxy
- Sourcify/Blockscout for 0xe2fcb8eb7f1192495a8b5487a4d4b74bfd78bafe: verified, name ZkLighter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Target and master at block 26,588,000; source lines from the verified proxy and implementation; deployment calls from XATU traces.
- The gatekeeper 0x5e05eb4c has had no transaction at all (Blockscout); its own master, an EOA (0x04AfB7Bf…4Eed3), has never called it either.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; the gatekeeper has never been called and its own master is an EOA, settling who could act; whether the team itself still calls this deployment retired is not a chain fact, but nothing on either contract has moved since initialization, consistent with the existing judgment. Target, master and MEDIUM rating re-read and match.
