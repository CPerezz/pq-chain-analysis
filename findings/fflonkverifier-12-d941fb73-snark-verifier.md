---
id: fflonkverifier-12-d941fb73-snark-verifier
format: 2
title: CDK validium verifier accepts fflonk proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: 'Proof soundness rests on BN254 pairings; the chain''s timelock can repoint the rollup to a hash-based
  verifier: MEDIUM.'
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd941fb73ac5bab219915c170f9355ac2f6ac7947'
  name: FflonkVerifier_12
  code: verified
  code_url: https://etherscan.io/address/0xd941fb73ac5bab219915c170f9355ac2f6ac7947#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Add a rollup type with a hash-based verifier and move rollup 1 to it, or retire the chain.
evidence_level: source
checks:
- id: c1
  source: '0xd941fb73ac5bab219915c170f9355ac2f6ac7947'
  file: contracts/verifiers/FflonkVerifier_12.sol
  line: 186
  has: function verifyProof(
  says: verifyProof is the public proof-verification entry point.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xd941fb73ac5bab219915c170f9355ac2f6ac7947'
  file: contracts/verifiers/FflonkVerifier_12.sol
  line: 1918
  has: let success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)
  says: g1_acc adds BN254 points with precompile 6.
  for:
  - evidence-3
  - what
- id: c3
  source: '0xd941fb73ac5bab219915c170f9355ac2f6ac7947'
  file: contracts/verifiers/FflonkVerifier_12.sol
  line: 1934
  has: success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)
  says: g1_mulAcc multiplies a BN254 point with precompile 7.
  for:
  - evidence-2
  - justification
  - what
- id: c4
  source: '0xd941fb73ac5bab219915c170f9355ac2f6ac7947'
  file: contracts/verifiers/FflonkVerifier_12.sol
  line: 1944
  has: success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)
  says: g1_mulAcc adds BN254 points with precompile 6.
  for:
  - evidence-2
  - what
- id: rollup-1-link
  call: '0x879f5504acdaa8529618be136b3672be583ebb93'
  fn: rollupIDToRollupData(uint32)(address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint64,uint64,uint8)
  args:
  - 1
  is:
  - '0x91d3af7abc4495542673d6ba8a5af0b5367f0343'
  - 762419583
  - '0xd941fb73ac5bab219915c170f9355ac2f6ac7947'
  - 12
  - '0xbe751d36aace39eefadf2368747a201401e8386f8b5d936b3d806754a97e6c42'
  - 1278
  - 1278
  - 0
  - 0
  - 0
  - 1
  - 0
  says: this chain's own RollupManager (not Polygon's shared one) names this address rollup 1's verifier, with
    1,278 batches verified.
  for:
  - evidence-2
  - justification
  - what
- id: validium-bridge
  call: '0x879f5504acdaa8529618be136b3672be583ebb93'
  fn: bridgeAddress()(address)
  is: '0x0a3014e1d323517e3895f4db75757f2c7781d0e6'
  says: this RollupManager's own bridge, separate from Polygon's shared AgglayerBridge.
  for:
  - evidence-3
  - what
- id: escrow-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a3014e1d323517e3895f4db75757f2c7781d0e6'
  is: '0'
  says: this validium's own bridge holds no ETH at the block.
  for:
  - evidence-3
  - notes
- id: escrow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a3014e1d323517e3895f4db75757f2c7781d0e6'
  is: '0'
  says: no USDT held either.
  for:
  - notes
- id: escrow-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a3014e1d323517e3895f4db75757f2c7781d0e6'
  is: '0'
  says: no USDC held either.
  for:
  - notes
- id: escrow-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a3014e1d323517e3895f4db75757f2c7781d0e6'
  is: '0'
  says: no WETH held either.
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review14 (deployer history, RollupManager and bridge reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own RollupManager 0x879f5504 rollup 1 names it and bridgeAddress() is 0x0a3014e1; repo valuer over every priced token finds 0 USD, so 0 escrow holds"
  claims: "4b795d411ac0444de506fac2ec94175e1c46f8a7c4dd21966f40a3f669163021"
related: []
---

## What happens

This contract verifies fflonk proofs for a standalone Polygon CDK validium's rollup state. It accepts a proof when BN254 curve operations and a final pairing check succeed, so an attacker who recovers the setup trapdoor forges proofs for false state.

## Evidence

- [verifyProof](https://etherscan.io/address/0xd941fb73ac5bab219915c170f9355ac2f6ac7947#code) takes a 24-word proof and one public input.
- [g1_mulAcc](https://etherscan.io/address/0xd941fb73ac5bab219915c170f9355ac2f6ac7947#code) uses the BN254 scalar-multiply and add precompiles.
- [g1_acc](https://etherscan.io/address/0xd941fb73ac5bab219915c170f9355ac2f6ac7947#code) adds BN254 points through precompile 6.

## Reviewer notes

### Mechanism

FflonkVerifier_12.verifyProof (line 186) runs snarkjs fflonk verification in assembly: g1_acc (line 1918), g1_mulAcc (lines 1934, 1944) and g1_mulAccC (lines 1960, 1970) call precompiles 7 and 6. computeFEJ then builds [F], [E] and [J]. checkPairing returns the result of a BN254 ecpairing against the fflonk SRS, and verifyProof returns that result (lines 2149-2155). Per kev, the chain's RollupManager calls verifyProof when it verifies batches; the verified state sets the local exit root that the chain's bridge honours for claims. Knowing the SRS trapdoor lets an attacker forge an accepting proof.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Escrow: rollup 1 (chain 762419583) on this chain's own RollupManager (0x879f…bb93, not Polygon's shared
  AgglayerManager) names this verifier, with 1,278 batches sequenced and verified, so the chain is live. Its
  own bridge (0x0a30…d0e6, from bridgeAddress()) is the right escrow by the same reasoning as the shared Agglayer
  verifiers, but it holds no ETH and none of the sampled tokens.json tokens (USDT, USDC, WETH) at the block:
  usd stays 0, basis changes to escrow since that is the right accounting even when the current balance is nil.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: re-read as escrow: this is the verifier for a live (1,278 batches verified) standalone CDK chain;
  its own bridge is the right escrow, but that bridge currently holds nothing, so usd stays 0 with basis now
  escrow instead of held.
