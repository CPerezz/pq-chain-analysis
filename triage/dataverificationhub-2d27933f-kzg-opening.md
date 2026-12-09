---
id: dataverificationhub-2d27933f-kzg-opening
format: 2
title: Peg-in data hub checks blob openings with KZG a quantum computer could fake
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  name: "DataVerificationHub"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2d27933f65f039c6b5763150f4cd24842bcd9b68#code
  proxy_of: "0x328c96c1399bdfd6e22691de6eb67457ce1c5865"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xef9528922b56b405777656fd17d225ae06391422"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action:
evidence_level: source
checks:
- id: kzg
  source: "0x328c96c1399bdfd6e22691de6eb67457ce1c5865"
  file: DataVerificationHub.sol
  line: 214
  has: "(bool success, bytes memory result) = address(0x0A).staticcall(kzgData);"
  says: blob data is checked with the KZG point-evaluation precompile
  for: [what, evidence-1]
- id: verify-chunk
  source: "0x328c96c1399bdfd6e22691de6eb67457ce1c5865"
  file: DataVerificationHub.sol
  line: 71
  has: "function verifyChunkData(ChunkVerificationParams calldata params) external nonReentrant onlyRole(BUSINESS_ROLE) {"
  says: chunk verification is open only to the business role
  for: [what, evidence-1, notes]
- id: complete
  source: "0x328c96c1399bdfd6e22691de6eb67457ce1c5865"
  file: DataVerificationHub.sol
  line: 172
  has: "function isPeginDataComplete(uint256 peginId) external view returns (bool) {"
  says: other contracts ask whether a peg-in has complete data
  for: [what]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This hub records that a Bitcoin peg-in's data was published in blobs, checking each chunk with a KZG
point-evaluation opening. With the KZG setup's trapdoor a quantum computer opens a blob to values it does not
hold, so a peg-in can be marked complete without its data.

## Evidence

- In the [verified source](https://etherscan.io/address/0x328c96c1399bdfd6e22691de6eb67457ce1c5865#code), verifyChunkData (business role only) checks chunks with the point-evaluation precompile, and isPeginDataComplete answers other contracts.

## Reviewer notes

### Mechanism

verifyChunkData and postClaimProofAndPostChunkBlobHash (BUSINESS_ROLE) store blob hashes and check openings with
_verifyKZG (precompile 0x0a); winternitzSigChallenger checks hash-based signatures. It holds nothing. Only the
business role submits, so a forger also needs that role. 4 calls from block 23,189,240 to 23,601,876.

### Checks

- Block 26,588,000: the scaffold's header facts; the source lines above.
- In #310 this hub was read and not filed; it is filed now since holdings and activity do not decide filing.

### Questions

- Which bridge reads isPeginDataComplete, and what does it release on it? Severity and impact wait on that.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
