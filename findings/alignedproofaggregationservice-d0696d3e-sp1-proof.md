---
id: alignedproofaggregationservice-d0696d3e-sp1-proof
format: 2
title: 'Aligned trusts BN254 aggregation proofs to mark any proof verified'
status: confirmed
severity: LOW
justification: 'A forged aggregation proof marks any proof verified for apps that ask; the owner can change the SP1 verifier.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd0696d3eeebffcab2d1b358805efaa005a9a8bc0"
  name: "AlignedProofAggregationService"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0696d3eeebffcab2d1b358805efaa005a9a8bc0#code
  proxy_of: "0x69199cdf329fb78284e35c724457e10d799ccec7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xfc135a861eff65b7644fb03d9f851251546c0835"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Point the SP1 verifier setting at a post-quantum verifier once one exists, or stop accepting SP1 aggregation proofs.'
evidence_level: source
checks:
- id: verify
  source: '0x69199cdf329fb78284e35c724457e10d799ccec7'
  file: src/core/AlignedProofAggregationService.sol
  line: 77
  has: 'ISP1Verifier(sp1VerifierAddress).verifyProof(verifierProgramCommitment, sp1PublicValues, sp1ProofBytes);'
  says: the service checks an aggregation proof with the stored SP1 verifier
  for:
  - what
  - evidence-1
- id: mark
  source: '0x69199cdf329fb78284e35c724457e10d799ccec7'
  file: src/core/AlignedProofAggregationService.sol
  line: 79
  has: 'isMerkleRootVerified[merkleRoot] = true;'
  says: it then records the proof's Merkle root as verified
  for:
  - what
  - evidence-1
- id: query
  source: '0x69199cdf329fb78284e35c724457e10d799ccec7'
  file: src/core/AlignedProofAggregationService.sol
  line: 126
  has: 'return isMerkleRootVerified[merkleRoot];'
  says: apps ask whether a proof is under a recorded root
  for:
  - what
  - notes
- id: verifier
  call: '0xd0696d3eeebffcab2d1b358805efaa005a9a8bc0'
  fn: sp1VerifierAddress()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the stored SP1 verifier is Succinct's gateway
  for:
  - what
  - evidence-2
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for:
  - what
  - evidence-2
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for:
  - what
- id: setter
  source: '0x69199cdf329fb78284e35c724457e10d799ccec7'
  file: src/core/AlignedProofAggregationService.sol
  line: 161
  has: 'function setSP1VerifierAddress(address _sp1VerifierAddress) external onlyOwner {'
  says: the owner replaces the SP1 verifier
  for:
  - justification
  - action
- id: owner
  call: '0xd0696d3eeebffcab2d1b358805efaa005a9a8bc0'
  fn: owner()(address)
  is: '0xfc135a861eff65b7644fb03d9f851251546c0835'
  says: the owner is a contract
  for:
  - justification
  - notes
- id: owner-threshold
  call: '0xfc135a861eff65b7644fb03d9f851251546c0835'
  fn: getThreshold()(uint256)
  is: 5
  says: the owner is a Safe that needs 5 signatures
  for:
  - notes
- id: freeze-route
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: src/SP1VerifierGateway.sol
  line: 54
  has: 'function freezeRoute(bytes4 selector) external onlyOwner {'
  says: the gateway's owner can freeze the route a forged proof would use
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #364 second-reading follow-ups: every check re-read passes; the exit claim is now a question, and the added authority facts are each backed by a call or source check."
  claims: "67eaf66a992fb2563f696415caeedce4fae9f16f572c1287b493e63ddb0cb3dd"
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source records roots after SP1 verification; pinned checks show the live BN254 route, and archive reads confirm the aggregator is an EOA with prior transactions."
  claims: "1fb4fc495b0a0262bf98fe0c1fd3fcd1f8d1c0ceee8b390576babda89ae29081"
- who: "fradamt-agent:01a25d0c-defe, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAggregationSP1 (AlignedProofAggregationService.sol:67-81) sets isMerkleRootVerified after the SP1 gateway, whose v6.1.0 route goes to a BN254 Groth16 verifier; owner Safe can repoint it (161)"
  claims: "adaf86c38cf20ddf83a49d7b55d802ce870b3556d09c11b7abd8b2a7f6cf3a69"
related: []
---

## What happens

Aligned's aggregation service checks one SP1 proof over a batch, through Succinct's gateway to a Groth16 verifier, and
records the batch's root; apps then ask whether their proof is in it. Groth16 runs on BN254, whose pairing is weaker
than Ethereum's own keys, so a forger marks any proof verified.

## Evidence

- [verifyAggregationSP1](https://etherscan.io/address/0x69199cdf329fb78284e35c724457e10d799ccec7#code) records a Merkle root as verified once the stored SP1 verifier accepts the aggregation proof.
- The stored verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), which routes v6.1.0 proofs to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

verifyAggregationSP1 (AlignedProofAggregationService.sol 67-81), callable only by the aligned aggregator, checks that the program commitment is allowed for SP1, calls verifyProof on sp1VerifierAddress (77) and sets isMerkleRootVerified[root] (79). isProofVerified (118-126) recomputes a root from a proof commitment and a Merkle path and returns whether it is recorded. With a forged aggregation proof, any statement an app checks here passes. The service holds nothing; what it gates is in the apps that call isProofVerified, not established here (no contract called it in the 90 days to the block). setSP1VerifierAddress (161) and upgrades (_authorizeUpgrade, 129-132) are the owner's: one known operator, LOW.

### Checks

- eth_getCode at block 26,588,000: 203 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x69199cdf329fb78284e35c724457e10d799ccec7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0xfc135a861eff65b7644fb03d9f851251546c0835
- Sourcify/Blockscout: verified, name ERC1967Proxy
- its implementation 0x69199cdf…cec7: verified, name AlignedProofAggregationService
- value at block 26,588,000: $0 (no ETH, no priced tokens)
- sp1VerifierAddress() is the gateway 0x397a5f7f; routes(0x4388a21c) is v6.1.0, unfrozen.
- owner() is 0xfc135a86, a contract; alignedAggregatorAddress() is 0x57628fe9.
- Found from XATU traces: 71 transactions in which it calls the gateway, blocks 25,940,000 to 26,588,000.
- Owner: 0xfc135a86 is a Safe with 8 owners and threshold 5 (getOwners, getThreshold at block 26,588,000).
- Dependents: in XATU traces from its deployment (block 24,235,316) to block 26,595,000 the proxy was called only by the aggregator 0x57628fe9 (524 calls, verifyAggregation) and by its owner (2); no contract ever called isProofVerified or read a root.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #350; proposed LOW.
- 2026-12-09: second reading on #364: the owner (a 5-of-8 Safe) and the absence of on-chain callers recorded; LOW kept provisionally.
- 2026-12-09: read again for #850: the consumer question is not answerable from the chain or the verified source (the
  service holds $0, `isProofVerified` is a view, no dependency is visible), so the entry stays a candidate with the
  question restated; the title and What happens now say what a BN254 attacker can do, and `freezeRoute` is recorded.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: since deployment no contract has called it but the
  aggregator and its owner, so nothing on chain acts on its roots; off-chain readers are outside this registry. The
  team stays unnamed (project empty). LOW kept and confirmed.
