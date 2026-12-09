---
id: kalqixsp1verifier-12506fde-sp1-proof
format: 2
title: KalqiXSP1Verifier passes SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95"
  name: "KalqiXSP1Verifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 23147
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
checks:
- id: kalqix-uses
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: verifier()(address)
  is: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  says: KalqiX uses this wrapper as its verifier
  for: [what, notes]
- id: verify-114
  source: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  file: SP1Verifier.sol
  line: 114
  has: ISP1Verifier(sp1Verifier).verifyProof(vk, abi.encode(publicValues), proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: wrapper-gateway
  call: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  fn: sp1Verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the wrapper calls Succinct's SP1 gateway
  for: [what, evidence-2]
- id: change-sp1
  source: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  file: SP1Verifier.sol
  line: 76
  has: function changeSP1Verifier(ISP1Verifier _sp1Verifier) external onlyRole(_MANAGER_ROLE) {
  says: the manager can change the SP1 verifier
  for: [what, notes]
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
- id: kalqix-bridge
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: bridge()(address)
  is: '0x3adfbdceec009cd6a99b6c8f9d80522598c7c8ac'
  says: KalqiX, the only known consumer of this wrapper, uses this bridge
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
  note: "tools/verify_card.py, another model, from --prepare: kalqix-uses: KalqiX.verifier() is this wrapper; bridge 0x3adfbdce holds 23,146.93 USD at the block by the repo valuer, rounding to 23,147"
  claims: "7c2fba650b261de0b6a906eeb8956ae75ceba92c6d887a1e7b54e8682192ee5c"
related:
- kalqix-ff53125b-sp1-proof
---

## What happens

KalqiXSP1Verifier is the wrapper KalqiX uses to check SP1 proofs: it calls Succinct's SP1 gateway, whose v6.1.0 route goes to a Groth16 verifier on BN254. A quantum computer could forge such a proof. It holds nothing; its manager can change the SP1 verifier.

## Evidence

- [KalqiXSP1Verifier](https://etherscan.io/address/0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

verify (SP1Verifier.sol 114) calls sp1Verifier.verifyProof; sp1Verifier() is the gateway; changeSP1Verifier (76) is the manager's. XATU traces: 3,376 calls to the gateway, blocks 25,940,000 to 26,588,000. KalqiX core 0xff53125b uses it.

### Checks

- eth_getCode at block 26,588,000: 2,738 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95: verified, name KalqiXSP1Verifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Escrow: this wrapper's only known consumer is KalqiX (kalqix-uses check elsewhere on this card), whose card (kalqix-ff53125b) checks the forged-root path into its bridge's 23,147 USD (kalqix-bridge here); same value, not additive.

### Questions

- Its consumer is KalqiX (0xff53125b), filed separately; does anything else rely on it?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: valued at KalqiX's bridge escrow (was 0, held), as its own card values it; not additive.
