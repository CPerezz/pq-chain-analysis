---
id: dataverificationhub-2d27933f-kzg-opening
format: 2
title: Peg-in data hub accepts KZG blob openings classical computing can fake
status: confirmed
severity: MEDIUM
justification: "A forged KZG opening marks a peg-in complete with no data behind it; the proxy admin can upgrade the check."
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
impact: funds-loss
action: "Upgrade the hub to settle peg-in data without a KZG opening, or make completion depend on the data itself."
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
  for: [what, evidence-2]
- id: post-claim
  source: "0x328c96c1399bdfd6e22691de6eb67457ce1c5865"
  file: src/operator/DataVerificationHub.sol
  line: 132
  has: "if (operatorManager.getOperatorStatus(params.operator) != IOperatorManager.OperatorStatus.Active) {"
  says: the claim proof and blob hashes are posted only for an active operator, by the business role
  for: [what, notes]
- id: complete-body
  source: "0x328c96c1399bdfd6e22691de6eb67457ce1c5865"
  file: src/operator/DataVerificationHub.sol
  line: 174
  has: "return data.allChunkDataStored && data.chunkDataStored && data.claimProofStored;"
  says: a peg-in counts as complete on the stored flags alone
  for: [what, evidence-2, justification]
- id: impl
  storage: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x328c96c1399bdfd6e22691de6eb67457ce1c5865"
  says: the proxy runs the verified implementation above
  for: [proxy_of, notes]
- id: admin
  storage: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0xef9528922b56b405777656fd17d225ae06391422"
  says: the proxy admin, which can upgrade the implementation
  for: [justification, action, notes]
- id: no-beacon
  storage: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: operator-manager
  call: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  fn: "operatorManager()(address)"
  is: "0x0ce121f83613f0eaf131ee48204b7101e8f61c7d"
  says: the operator registry the hub reads active operators from
  for: [notes]
- id: last-tx
  tx: "0x63374cd919ce58bb23fc152370ecf5710677ec421d28c76c5d58d6e670877723"
  to: "0x2d27933f65f039c6b5763150f4cd24842bcd9b68"
  ok: true
  says: the last transaction to the hub was a verifyChunkData in block 23,190,091 (2025-08-21)
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyChunkData marks a peg-in's chunks stored only after the point-evaluation precompile 0x0A accepts the opening, and isPeginDataComplete answers from those flags; the admin can upgrade the hub."
  claims: "851631cf022e8a8a683f8e71d2b9f2ad3dbc706b454d9b2bab279efff489dd70"
related: []
---

## What happens

This hub records that a Bitcoin peg-in's data was published in blobs, checking each chunk's opening with the KZG
point-evaluation precompile. The ceremony's trapdoor lets classical computing open a blob to values it does not hold,
so a peg-in can be complete with no data. The admin can upgrade it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x328c96c1399bdfd6e22691de6eb67457ce1c5865#code), verifyChunkData checks its 192-byte blob opening with the point-evaluation precompile 0x0A and then sets chunkDataStored.
- [isPeginDataComplete](https://etherscan.io/address/0x2d27933f65f039c6b5763150f4cd24842bcd9b68#readContract) answers from the stored flags alone; no deployed contract of the peg-in family around it names the flag.

## Reviewer notes

### Mechanism

verifyChunkData (DataVerificationHub.sol 71-115, BUSINESS_ROLE only) takes a 192-byte payload of versioned hash, z, y,
commitment and proof; requires the target chunk hash to equal the hash of the submitted chunk data; requires the
versioned hash to be one of the peg-in's stored blob hashes; checks the opening with _verifyKZG, a staticcall to
precompile 0x0A that only checks that it returned 64 bytes; then checks the Winternitz keys against the operator's
public-key root. postClaimProofAndPostChunkBlobHash (121-160) stores the claim proof and blob hashes for an active
operator whose ECDSA signature over the payload recovers to it. isPeginDataComplete (172-176) is the conjunction of
the stored flags: a caller that trusts it accepts a peg-in whose data was never published. The hub holds nothing, and
only the business role (a key) can submit, so a forger also needs that role. Rated MEDIUM: the proxy's admin can
upgrade the hub to a settlement path that does not rest on a KZG opening (PQ-8's HIGH is for a KZG dependency no
upgrade can replace).

### Checks

- eth_getCode at block 26,588,000: 1,589 bytes (proxy)
- EIP-1967 implementation slot 0x328c96c1, admin slot 0xef952892 (a 1,761-byte contract, unverified) at block
  26,588,000; beacon, EIP-1822 and both ZeppelinOS slots empty
- Sourcify/Blockscout for 0x2d27933f: verified, name TransparentUpgradeableProxy; for 0x328c96c1: verified, name
  DataVerificationHub (12 source files, operator registry included)
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0x328c96c1; operatorManager() at block 26,588,000 gives the
  verified OperatorManager proxy 0x0ce121f8
- Four transactions in all, per Blockscout: creation, initialize, setOperatorManager and one verifyChunkData, all in
  block 23,189,239 to 23,190,091 (2025-08-21)
- Readers at block 26,588,000: none found. The verified sources of the peg-in contracts deployed by the same deployer —
  BitVMBridgeV4 0xeaec9920 and 0x19438c6b, BtcPeg 0x5dca1687 and 0x63ec0656, BtcTxVerifier 0x1e64f764, BtcMirror
  0xa18e79f7 — name neither this hub nor the flag, and the hub holds nothing; whoever reads it gets an attestation, not
  funds.
- The source names no team; the operator registry it points at (OperatorManager) is a peg-in component left unnamed.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: answered the open question for #918: the flag is read by no deployed contract of the peg-in family whose
  verified source is checked (six siblings grep-clean); the hub holds nothing and only the business role writes; rated
  MEDIUM (one admin upgrade replaces the KZG check), on the #870 and #887 precedents.
