---
id: chainjump-73f27b7e-sp1-proof
format: 2
title: 'ETH-to-XMR swaps pay solvers on quantum-forgeable SP1 payment proofs'
status: candidate
severity: LOW
justification: 'A forged payment proof pays a solver a swap''s ETH; the SP1 gateway''s owner can freeze the route it uses.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x73f27b7eec07f16ffd2919509093f57a0178d6fa"
  name: "Chainjump"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x73f27b7eec07f16ffd2919509093f57a0178d6fa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Deploy a successor that checks payment proofs with a post-quantum verifier; until then, users can wait for expiry.'
evidence_level: source
checks:
- id: verify
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 229
  has: 'try ISP1Verifier(SP1_VERIFIER).verifyProof(PROGRAM_VKEY, publicValues, proof) { }'
  says: settle checks the solver's payment proof with the SP1 verifier
  for:
  - what
  - evidence-1
- id: payout
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 240
  has: '_sendEthExact(winner, payout);'
  says: settle then pays the winning solver the swap's ETH and bond
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 39
  has: 'address public immutable SP1_VERIFIER;'
  says: the verifier's address is fixed at deployment
  for:
  - action
  - notes
- id: verifier
  call: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  fn: SP1_VERIFIER()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the verifier is Succinct's SP1 gateway
  for:
  - what
  - evidence-2
- id: selector
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 18
  has: 'bytes4 public constant SP1_VERIFIER_SELECTOR = 0x4388a21c;'
  says: settle accepts only proofs for the v6.1.0 route
  for:
  - justification
  - notes
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for:
  - what
  - evidence-2
  - justification
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for:
  - what
- id: expire
  source: '0x73f27b7eec07f16ffd2919509093f57a0178d6fa'
  file: Chainjump.sol
  line: 258
  has: '_sendEthExact(user, principal);'
  says: an unsettled swap returns its ETH to the user at expiry
  for:
  - justification
  - action
- id: no-escrow-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x73f27b7eec07f16ffd2919509093f57a0178d6fa']
  is: '0'
  says: ETH held by the contract at this block, in wei
  for: [notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payout: settle pays the swap's escrowed ETH after the proof check (Chainjump.sol 229, 240); no-escrow-now: 0 ETH at the block, so escrow 0 USD"
  claims: "3f927aaf5e71651129ece84dfe31a2e752ae70ed67eca61c585c38dc0de09cc5"
related: []
---

## What happens

Users lock ETH here for a swap to Monero; the winning solver gets it once an SP1 proof shows it paid the XMR, checked through Succinct's gateway by a Groth16 verifier. Groth16 runs on BN254, so a quantum computer can forge the payment proof and take each swap's ETH.

## Evidence

- [settle](https://etherscan.io/address/0x73f27b7eec07f16ffd2919509093f57a0178d6fa#code) pays the winning solver the swap's ETH once the SP1 verifier accepts its payment proof.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route, the only one settle accepts, goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

createIntent escrows the user's ETH; solvers bid with a bond; settle (Chainjump.sol 203-241) checks the swap is awarded and in its window, builds the public values from the swap and the claimed Monero output, requires the proof's first four bytes to be the v6.1.0 selector (18, 224-226), calls the gateway (229) and pays the winner principal plus bond (240). With a forged proof, an attacker that wins an auction takes the ETH without paying XMR. SP1_VERIFIER and PROGRAM_VKEY are immutable (39-40), and the source says a new proof system needs a new deployment (16-17). The gateway's owner can freeze route 0x4388a21c; settle then always reverts and each swap returns to its user at expiry (244-259). One known operator: LOW.

### Checks

- eth_getCode at block 26,588,000: 6,259 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x73f27b7eec07f16ffd2919509093f57a0178d6fa: verified, name Chainjump
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- SP1_VERIFIER() is the gateway 0x397a5f7f; routes(0x4388a21c) is v6.1.0, unfrozen.
- Found from XATU traces: 13 transactions in which it calls the gateway, blocks 25,940,000 to 26,588,000.
- Escrow: createIntent escrows each swap's ETH and settle (203-241) pays it out on a proof the stored verifier accepts (no-escrow-now); the contract holds no ETH at this block, so usd stays 0 (it varies with open intents).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #350; proposed LOW.
- 2026-12-09: basis set to escrow (was held); the contract holds no ETH at this block, so usd stays 0.

### Questions

- Which team runs it? Not established from source.
