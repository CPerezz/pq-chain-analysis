---
id: badbridge-8603651e-sp1-proof
format: 2
title: BadBridge records Cosmos escrow on SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8603651e21b427759eedd9ada07ccc8bb82fa1e5"
  name: "BadBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8603651e21b427759eedd9ada07ccc8bb82fa1e5#code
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
- id: light-client
  call: '0x8603651e21b427759eedd9ada07ccc8bb82fa1e5'
  fn: lightClient()(address)
  is: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  says: BadBridge uses the SP1ICS07Tendermint light client 0x4bb8a05d
  for: [what, evidence-2]
- id: client-verifier
  call: '0x4bb8a05d5b40df7a3b97770e1943461b681b62e9'
  fn: VERIFIER()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: that light client's verifier is Succinct's SP1 gateway
  for: [what, evidence-2]
- id: verify-146
  source: '0x8603651e21b427759eedd9ada07ccc8bb82fa1e5'
  file: BadBridge.sol
  line: 146
  has: client.VERIFIER().verifyProof(sp1Proof.vKey, sp1Proof.publicValues, sp1Proof.proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x8603651e21b427759eedd9ada07ccc8bb82fa1e5'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: submit-batch
  source: '0x8603651e21b427759eedd9ada07ccc8bb82fa1e5'
  file: BadBridge.sol
  lines: [135, 136]
  has: function submitBatch(uint64 proofHeight, ConsensusState calldata cs, SP1Proof calldata sp1Proof) external {
  says: anyone can submit a batch of escrow entries with a proof
  for: [what, evidence-1]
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
reviews:
- who: "skylenet:T-01a25ad7-cd08-7525-ac55-8cf75701e02b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BadBridge.sol:136-157 records entries after SP1 verification; pinned reads link its client to the unfrozen v6.1.0 Groth16 BN254 route, supporting forged membership proofs under PQ-7."
  claims: "f66b9b23b4d60ede3557358ca3062507a79a9facc70bcde75d08c87f475788fe"
related:
- badbridge-496f8d31-signed-shortcut-lost
---

## What happens

Anyone can submit BadBridge a batch of Cosmos Hub escrow entries with an SP1 membership proof, checked by its IBC light client's verifier, Succinct's SP1 gateway; the v6.1.0 route runs Groth16 on BN254. A quantum computer could forge such a proof and record entries that do not exist.

## Evidence

- [BadBridge](https://etherscan.io/address/0x8603651e21b427759eedd9ada07ccc8bb82fa1e5#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

submitBatch (BadBridge.sol 136-149) checks the light client is not frozen, anchors the consensus state, requires the membership program's key, then calls client.VERIFIER().verifyProof (146) and records the entries. The contract has no owner or upgrade path; nothing priced is held.

### Checks

- eth_getCode at block 26,588,000: 12,493 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x8603651e21b427759eedd9ada07ccc8bb82fa1e5: verified, name BadBridge
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Which light client does it use, and can that client's verifier be changed (the router's authority migrates the client, as in the SP1ICS07Tendermint entry of #364)?
- Do NFTs minted ahead of their owner count as funds taken? That decides the rating (#350).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: its light client has its own entry in #364 (sp1ics07tendermint-4bb8a05d-sp1-proof); name it in related once on main.
