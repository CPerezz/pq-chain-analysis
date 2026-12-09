---
id: kalqix-ff53125b-sp1-proof
format: 2
title: KalqiX accepts blocks on SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: quantum-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  name: "KalqiX"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xff53125b3ca2bb2879c26248d28c8ea8c05b0345#code
  proxy_of: "0xf10744b51bcbf948aaba852f6bf7a86cb09ceaba"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1f9e817d7f26d5fbeb5543694c4186e9ff5380ca"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
checks:
- id: kalqix-verify
  source: '0xf10744b51bcbf948aaba852f6bf7a86cb09ceaba'
  file: KalqiX.sol
  line: 185
  has: IKalqiXVerifier(s.verifier).verify(
  says: KalqiX checks each update's proof with its stored verifier
  for: [what, evidence-1]
- id: kalqix-verifier
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: verifier()(address)
  is: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  says: KalqiX's verifier is the KalqiXSP1Verifier wrapper
  for: [what, evidence-1]
- id: change-verifier
  source: '0xf10744b51bcbf948aaba852f6bf7a86cb09ceaba'
  file: KalqiX.sol
  lines: [388, 390]
  has: ) external onlyRole(_EMERGENCY_COUNCIL_ADMIN) {
  says: the emergency council can change the verifier
  for: [what, evidence-1, notes]
- id: wrapper-gateway
  call: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  fn: sp1Verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the wrapper calls Succinct's SP1 gateway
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
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related:
- kalqixsp1verifier-12506fde-sp1-proof
---

## What happens

KalqiX accepts state updates with an SP1 proof checked by its KalqiXSP1Verifier wrapper, which calls Succinct's SP1 gateway; v6.1.0 proofs go to a Groth16 verifier on BN254. A quantum computer could forge such a proof. Its emergency council can change the verifier.

## Evidence

- [KalqiX](https://etherscan.io/address/0xff53125b3ca2bb2879c26248d28c8ea8c05b0345#code) checks proofs with the verifier it stores, KalqiXSP1Verifier; its emergency council can change it with changeVerifier.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

KalqiX (implementation 0xf10744b5, behind a transparent proxy) stores its verifier (KalqiX.sol 87, 398); verifier() is the wrapper 0x12506fde, whose sp1Verifier() is the gateway. Per #350, blocks come only from a trusted batcher. changeVerifier (388-390) is the emergency council's.

### Checks

- eth_getCode at block 26,588,000: 1,216 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xf10744b51bcbf948aaba852f6bf7a86cb09ceaba
- EIP-1967 admin slot at block 26,588,000: 0x1f9e817d7f26d5fbeb5543694c4186e9ff5380ca
- Sourcify/Blockscout for 0xff53125b3ca2bb2879c26248d28c8ea8c05b0345: verified, name TransparentUpgradeableProxy_
- Sourcify/Blockscout for 0xf10744b51bcbf948aaba852f6bf7a86cb09ceaba: verified, name KalqiX
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What do KalqiX's state updates release (its bridge's holdings were not read)?
- Does only the trusted batcher submit proofs, so that a forged proof also needs the batcher? With the council able to change the verifier, #350 put it at LOW at most.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
