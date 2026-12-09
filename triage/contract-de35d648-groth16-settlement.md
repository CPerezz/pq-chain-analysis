---
id: contract-de35d648-groth16-settlement
format: 2
title: A USDC launch market runs a quantum-forgeable Groth16 check
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: settle
  tx: '0x037f21cdc68c37037762cd2286271b6d6076320ec8a037c865cd938b8bdf5300'
  to: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  ok: true
  says: 'a call to the market (selector 0x092084aa) succeeded; in it the market called the contract 0x607c2497'
  for:
  - evidence-2
  - what
- id: market
  call: '0x607c2497c25c1bf94bfbd524764281da0ee6cf02'
  fn: 'market()(address)'
  is: '0xDe35d6486A107dcFBBBbb4a9ED29E63a7A0D8611'
  says: 'the contract 0x607c2497 names this market as its market'
  for:
  - what
  - evidence-1
- id: settlesel
  selector: '0x607c2497c25c1bf94bfbd524764281da0ee6cf02'
  fn: settle()
  says: '0x607c2497 has a settle() function'
  for:
  - notes
- id: wrapper
  bytecode: '0x607c2497c25c1bf94bfbd524764281da0ee6cf02'
  has: 6fb49c6529414f9eef983d0e9affa9914cb591a6
  says: '0x607c2497''s code embeds the proof checker 0x6fb49c65 as a constant'
  for:
  - what
  - evidence-1
- id: verifier
  bytecode: '0x6fb49c6529414f9eef983d0e9affa9914cb591a6'
  has: e621afbd4786d5c94d4b02ab3b7fe8b35448d5d4
  says: '0x6fb49c65''s code embeds the Groth16 verifier 0xe621afbd as a constant'
  for:
  - what
  - evidence-1
- id: g16
  selector: '0xe621afbd4786d5c94d4b02ab3b7fe8b35448d5d4'
  fn: verifyProof(uint256[2],uint256[2][2],uint256[2],uint256[1])
  says: '0xe621afbd has a Groth16 verifyProof over one public signal'
  for:
  - what
  - evidence-1
- id: pairing
  bytecode: '0xe621afbd4786d5c94d4b02ab3b7fe8b35448d5d4'
  has: 60086107cf195a01fa
  says: '0xe621afbd makes a staticcall to the BN254 pairing precompile at address 8'
  for:
  - what
  - evidence-1
  - justification
- id: usdc
  call: '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  fn: 'paymentToken()(address)'
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: 'the market''s payment token is USDC'
  for:
  - evidence-3
  - what
- id: nousdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611'
  is: '0'
  says: 'the market holds no USDC at this block'
  for:
  - evidence-3
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This USDC launch market hands a step of its flow to a contract that accepts it only when a Groth16 proof over BN254 verifies. With the setup's secret, which a quantum computer could recover, a forged proof would pass that check. What the proof decides is not yet established.

## Evidence

- [The contract it calls](https://etherscan.io/address/0x607c2497c25c1bf94bfbd524764281da0ee6cf02) names this market and holds, through [a checker](https://etherscan.io/address/0x6fb49c6529414f9eef983d0e9affa9914cb591a6), a [Groth16 verifier](https://etherscan.io/address/0xe621afbd4786d5c94d4b02ab3b7fe8b35448d5d4) that ends in a BN254 pairing.
- [A market call](https://etherscan.io/tx/0x037f21cdc68c37037762cd2286271b6d6076320ec8a037c865cd938b8bdf5300) succeeded and ran that contract.
- [The market](https://etherscan.io/address/0xde35d6486a107dcfbbbbb4a9ed29e63a7a0d8611) pays in USDC and holds none at this block.

## Reviewer notes

### Mechanism

All contracts here are unverified. The market 0xde35d648 (deployer 0x06831d47, 139 transactions) exposes launches, team-member balances, feeBps, protocolFees, paymentToken (USDC) and operator functions. In transaction 0x037f21cd (selector 0x092084aa, from 0x13d1e193) the market called 0x607c2497 (market(), legacy(), settle()), which staticcalled 0x6fb49c65, which staticcalled the Groth16 verifier 0xe621afbd (one public signal, pairing at precompile 8); the same transaction emitted BundleExecuted(valueBalance, amount, recipientMeta) from 0xfc8bf8b6 and 0xd4adb555. The three addresses are constants in the callers' code (not storage), so the verifier cannot be swapped without a new contract. The 0x6fb49c65/0xe621afbd pair was earlier listed as a pool; it is the checker this market uses.

### Checks

- Header facts: this address at block 26,590,000; unverified; not a proxy.
- Value: no USDC was ever transferred to the market (Blockscout token transfers: none); it holds $0.
- Ruled out: a direct caller of the verifier: only 0x6fb49c65 calls it, only for this market's contract.

### Questions

- What the proof proves (a settlement, a bundle's validity, a recipient) and what USDC it releases were not established: the code is unverified. Severity, impact and action are left empty until it is.
- Whether the market's operator can repoint the settlement contract was not established.

### History

- 2026-12-09: created at block 26,475,165 (task #465: deployed after the study's snapshot). Filed as a candidate: a USDC market whose flow passes a BN254 Groth16 check; the consequence is open.
