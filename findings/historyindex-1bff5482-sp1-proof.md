---
id: historyindex-1bff5482-sp1-proof
format: 2
title: HistoryIndex records roots on SP1 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "A forged proof writes a false history root that nothing reads; Succinct, the gateway owner, can freeze the route."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1bff54823425a8fdbcb88890caf6f061d65b64b8"
  name: "HistoryIndex"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1bff54823425a8fdbcb88890caf6f061d65b64b8#code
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
impact: liveness
action: "Ask Succinct to freeze route 0x4388a21c; a new deployment is what a post-quantum proof system needs here."
evidence_level: source
checks:
- id: verify-268
  source: '0x1bff54823425a8fdbcb88890caf6f061d65b64b8'
  file: HistoryIndex.sol
  line: 268
  has: sp1Verifier.verifyProof(mergeProgramVKey, publicValues, proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: verify-350
  source: '0x1bff54823425a8fdbcb88890caf6f061d65b64b8'
  file: HistoryIndex.sol
  line: 350
  has: sp1Verifier.verifyProof(aggregateProgramVKey, publicValues, proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x1bff54823425a8fdbcb88890caf6f061d65b64b8'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x1bff54823425a8fdbcb88890caf6f061d65b64b8'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-sp1
  source: '0x1bff54823425a8fdbcb88890caf6f061d65b64b8'
  file: HistoryIndex.sol
  line: 86
  has: ISP1Verifier public immutable sp1Verifier;
  says: the SP1 verifier is fixed at deployment
  for: [what, notes]
- id: gateway
  call: '0x1bff54823425a8fdbcb88890caf6f061d65b64b8'
  fn: sp1Verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the verifier is Succinct's SP1 gateway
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
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this contract's proofs take
  for: [justification, action, evidence-3]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, action, evidence-3]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified source and gateway checks hold: both submit functions are open, nothing reads the roots, and Succinct alone can freeze the v6.1.0 route."
  claims: "be5e5374d3dcf21c26d309b8d92b4216d4065f15cc6b063fe479e3019f4ad323"
related: []
---

## What happens

HistoryIndex records merged and aggregated history roots when SP1 proofs pass the fixed verifier it holds, Succinct's
gateway, whose v6.1.0 route is Groth16 over BN254. A quantum computer could forge a proof and record a false root;
nothing on chain reads them; Succinct can freeze the route it uses.

## Evidence

- [HistoryIndex](https://etherscan.io/address/0x1bff54823425a8fdbcb88890caf6f061d65b64b8#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

submitMerge and submitAggregate are open to anyone: a root is recorded first-write-wins once the fixed SP1 verifier
accepts the proof. The verifier is immutable in the contract, but the gateway it names routes v6.1.0 to the Groth16
verifier and its owner alone sets routes (addRoute and freezeRoute, both onlyOwner), so freezing 0x4388a21c stops the
proof path without this contract. Nothing on chain reads the roots: it has had one submitMerge since it was deployed at
block 26,528,288 and no other caller.

### Checks

- Block 26,588,000: 6,039 bytes; verified source names HistoryIndex; slots 5 and 8 of the header facts as scaffolded.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() and admin() at the block: no answer; no owner, upgrade or pause function.
- Value at the block: 0.00 ETH + 0 priced tokens = $0.
- 2 transactions to it (the deployment and one submitMerge at block 26,528,290); no reader is established, but that
  decides neither whether the card exists nor its rating.
- The fix does not need this contract: the gateway's owner can freeze route 0x4388a21c.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668: no owner, upgrade or pause; both submit functions open, first-write-wins.
- 2026-12-09: fifth reading for #850: nothing reads the roots, the gateway's owner can freeze the route, and the question
  is now a scope note rather than a blocker; confirmed LOW.
