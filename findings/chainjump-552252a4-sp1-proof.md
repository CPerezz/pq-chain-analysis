---
id: chainjump-552252a4-sp1-proof
format: 2
title: 'Chainjump: trusts SP1 proofs a quantum computer could forge'
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x552252a43f38fa6929cd299ec88ab12778ae1b57"
  name: "Chainjump"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x552252a43f38fa6929cd299ec88ab12778ae1b57#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0x552252a43f38fa6929cd299ec88ab12778ae1b57'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x552252a43f38fa6929cd299ec88ab12778ae1b57'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: no-escrow-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x552252a43f38fa6929cd299ec88ab12778ae1b57']
  is: '0'
  says: ETH held by the contract at this block, in wei
  for: [notes]
- id: same-code
  code: '0x552252a43f38fa6929cd299ec88ab12778ae1b57'
  is: contract
  bytes: 6259
  says: same code length as the Chainjump ETH/XMR swap (73f27b7e), with createIntent, placeBid, settle and expire activity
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
  note: "tools/verify_card.py, another model, from --prepare: no-escrow-now: 0 ETH at the block; its runtime code hash equals 73f27b7e's (read on the node), so the same settle payout applies; escrow 0 USD"
  claims: "e8f3039764ca3675257acbecc34c4f913474d21ca30b704c05e4dc253c0bc979"
- who: "skylenet:T-01a25ad7-cd08-7525-ac55-8cf75701e02b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Chainjump.sol:226-240 gates ETH payout on the fixed SP1 proof route; the pinned route and BN254 checks support the claimed forgeable Groth16 dependency."
  claims: "2299754e070134c77ed533292840b8bcd711287aaeb9517bbc010532830760ca"
related: []
---

## What happens

Chainjump checks SP1 proofs through Succinct's SP1 gateway, whose v6.1.0 route runs Groth16 on BN254. A quantum computer could forge such a proof. What it releases or records on a forged proof, and who can repoint its verifier, are not established.

## Evidence

- [Chainjump](https://etherscan.io/address/0x552252a43f38fa6929cd299ec88ab12778ae1b57#code) calls SP1's verifyProof (seen in its bytecode).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 6,259 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x552252a43f38fa6929cd299ec88ab12778ae1b57: verified, name Chainjump
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Escrow: this is another Chainjump deployment (same code as 73f27b7e-sp1-proof, same selectors and activity pattern); settle pays each swap's locked ETH on a proof the stored verifier accepts. The contract holds no ETH at this block (no-escrow-now), so usd stays 0 (it varies with open intents).

### Questions

- What does the contract release, mint or record when a proof passes?
- Who can change the verifier it calls (immutable, an owner, a timelock)? That decides the rating.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: basis set to escrow (was held); the contract holds no ETH at this block, so usd stays 0.
