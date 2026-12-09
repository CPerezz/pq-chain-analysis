---
id: tokenmining-32150be1-sp1-proof
format: 2
title: TokenMining accepts mining roots on SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x32150be123fc2942cbc684aba760a25f5c860801"
  name: "TokenMining"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32150be123fc2942cbc684aba760a25f5c860801#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdc5d0503b5dc246cdd8d50e7418f44b1f5dd00a5"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
checks:
- id: verify-1075
  source: '0x32150be123fc2942cbc684aba760a25f5c860801'
  file: TokenMining.sol
  line: 1075
  has: IZkVerifier(v).verifyProof(k, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x32150be123fc2942cbc684aba760a25f5c860801'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: verifier
  call: '0x32150be123fc2942cbc684aba760a25f5c860801'
  fn: verifier()(address)
  is: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  says: the stored verifier is SP1's v6.1.0 Groth16 verifier
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: reward-token
  call: '0x32150be123fc2942cbc684aba760a25f5c860801'
  fn: token()(address)
  is: '0xd72839dedb99e127f0bcad5ffb15578da2e71bd8'
  says: the contract pays its mining reward in this token
  for: [notes]
- id: reward-balance
  call: '0xd72839dedb99e127f0bcad5ffb15578da2e71bd8'
  fn: balanceOf(address)(uint256)
  args: ['0x32150be123fc2942cbc684aba760a25f5c860801']
  is: '20884615384615385000000004'
  says: COINU held by the contract, in raw token units; not in tools/tokens.json, so it prices as $0
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reward-token/reward-balance: rewards are paid by token.transfer from the contract's own balance (TokenMining.sol); its COINU/BTCu is unpriced, so escrow 0 USD"
  claims: "9bd0f6b4a8fcccb5e75ecdbf3fbbd28ddd6787a25b678950a49f18ce9133b496"
related: []
---

## What happens

This TokenMining copy checks an SP1 proof for each submitted mining block with the verifier it stores, SP1's v6.1.0 Groth16 verifier on BN254. A quantum computer could forge such a proof. The verifier changes only through a delayed epoch switch.

## Evidence

- [TokenMining](https://etherscan.io/address/0x32150be123fc2942cbc684aba760a25f5c860801#code) calls SP1's verifyProof (verified source).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 23,678 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,588,000: 0xdc5d0503b5dc246cdd8d50e7418f44b1f5dd00a5
- Sourcify/Blockscout for 0x32150be123fc2942cbc684aba760a25f5c860801: verified, name TokenMining
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Escrow: the contract pays its mining reward out of its own COINU balance (reward-token, reward-balance); COINU is unpriced in tools/tokens.json, so usd stays 0.

### Questions

- What does an accepted block mint or release, and to whom?
- Can a forged proof act without the admin that submits roots? That decides the rating.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: basis set to escrow (was held): the contract's ~20.88M COINU is unpriced by tools/tokens.json, so usd stays 0.
