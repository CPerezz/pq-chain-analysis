---
id: sp1journalverifier-b899a719-sp1-proof
format: 2
title: SP1JournalVerifier passes SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb899a7196d65f5f8700e88f6173b76b5663d8e98"
  name: "SP1JournalVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb899a7196d65f5f8700e88f6173b76b5663d8e98#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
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
evidence_level: source
checks:
- id: groth16-verification
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2, notes]
- id: gateway-routing
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: SP1VerifierGateway.sol
  line: 33
  has: ISP1Verifier(route.verifier).verifyProof(programVKey, publicValues, proofBytes);
  says: the gateway enforces the verifier selected by the proof prefix
  for: [what, evidence-2]
- id: verify-44
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: SP1JournalVerifier.sol
  line: 44
  has: gateway.verifyProof(programVKey, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-gateway
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: SP1JournalVerifier.sol
  line: 19
  has: ISP1Verifier public immutable gateway;
  says: the gateway address is fixed at deployment
  for: [what, notes]
- id: gateway
  call: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  fn: gateway()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the adapter calls Succinct's SP1 gateway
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
- id: consumer-named
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: contracts/src/merkle/SP1JournalVerifier.sol
  lines: [8, 11]
  has: 'the consumer (`MerkleSnapshot`, `SignerSyncZkModule`, …) owns the journal'
  says: the adapter's own source names the consumers whose writes it gates
  for:
  - what
  - notes
- id: repoint-timelock
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: contracts/src/merkle/SP1JournalVerifier.sol
  lines: [13, 16]
  has: 're-point the consumer'
  says: a change of guest or verifier needs a new adapter and the consumer's timelocked re-point
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-cd08-7525-ac55-8cf75701e02b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SP1JournalVerifier.sol:19-44 fixes the gateway and program key and binds the journal; the checked unfrozen route reaches SP1VerifierGroth16.sol:80 and Groth16Verifier.sol:557's BN254 pairing."
  claims: "95cbff3d43272e7da9e5e5d788a6b7ca3204ff3338c0b5f1eaa53d654a6f0807"
related: []
---

## What happens

SP1JournalVerifier adapts Succinct's SP1 gateway for a consumer: it binds the proof to the consumer's journal and calls the gateway, whose v6.1.0 route runs Groth16 on BN254. A quantum computer could forge such a proof. The gateway and program key are fixed here.

## Evidence

- [SP1JournalVerifier](https://etherscan.io/address/0xb899a7196d65f5f8700e88f6173b76b5663d8e98#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

Found from the traces that listed it on #350 (blocks 25,940,000 to 26,588,000), calling verifyProof (0x41493c60) on the
SP1 gateway or v6.1.0. verify (SP1JournalVerifier.sol 41-46) binds `keccak256(publicValues)` to the caller's journal
digest and forwards the proof to the immutable gateway (19) with the immutable program key (22); its doc comment names
the consumers that own the journal shape — `MerkleSnapshot`, `SignerSyncZkModule` — and says a change of guest or
verifier needs a new adapter and the consumer's `zkVerifier` re-pointed through a constitutional timelock (13-16).

### Checks

- eth_getCode at block 26,588,000: 809 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xb899a7196d65f5f8700e88f6173b76b5663d8e98: verified, name SP1JournalVerifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- What does a forged proof release? The adapter itself holds nothing; its own source names the consumers
  (`MerkleSnapshot`, `SignerSyncZkModule`) but not what they pay out, so neither the chain nor the verified source
  answers it, and the entry stays a candidate until a consumer's write path is read.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read again for #850: its own source answers the other two questions — the consumers it serves are
  `MerkleSnapshot` and `SignerSyncZkModule`, and a change needs a new adapter plus the consumer's timelocked
  `zkVerifier` re-point; the gateway and program key are immutables here. What a forged journal releases stays open,
  so no rating and a candidate.
