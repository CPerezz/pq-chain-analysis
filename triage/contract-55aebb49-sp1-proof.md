---
id: contract-55aebb49-sp1-proof
format: 2
title: An unverified contract trusts SP1 proofs a quantum computer could forge
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x55aebb496f306b650048151fe9019d81819c6f47"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x55aebb496f306b650048151fe9019d81819c6f47#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd0d72e3b30e3527490d5526456d58d1ea32905e0"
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
- id: selector
  bytecode: '0x55aebb496f306b650048151fe9019d81819c6f47'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: owner
  call: "0x55aebb496f306b650048151fe9019d81819c6f47"
  fn: "owner()(address)"
  is: "0xd0d72e3b30e3527490d5526456d58d1ea32905e0"
  says: the owner is 0xd0d7…05e0
  for: [notes]
- id: router
  call: "0x55aebb496f306b650048151fe9019d81819c6f47"
  fn: "ROUTER()(address)"
  is: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  says: its router is 0x3af1…f1a7
  for: [what, evidence-2]
- id: proven
  call: "0x55aebb496f306b650048151fe9019d81819c6f47"
  fn: "proven(uint32)(address)"
  args: [1]
  is: "0xd2c392084761cb6e44c544b6f39dcc001fde9775"
  says: batch 1 is proven and held by 0xd2c3…9775
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified contract is the ERC-721 claim side of one router's batches: submitBatch(uint64,…) carries an SP1
proof and claim(uint32) mints to a prover. Neither the gateway nor the v6.1.0 verifier is in its code, so what checks
a batch is unestablished. A quantum computer could forge that proof.

## Evidence

- [Contract 0x55aebb49](https://etherscan.io/address/0x55aebb496f306b650048151fe9019d81819c6f47#code) holds the verifyProof selector and names a router, but neither verifier address; its source is not verified.
- [Batch 1 is proven](https://eth.blockscout.com/address/0x55aebb496f306b650048151fe9019d81819c6f47) and held by 0xd2c3…9775, so claims have been minted.

## Reviewer notes

### Mechanism

Unverified bytecode of 8,570 bytes. Its selectors show a votable ERC-721 (delegate, getVotes, royaltyInfo) with
submitBatch(uint64,(uint128,bytes32,bytes32),(bytes32,bytes,bytes)), claim(uint32), claimMany(uint32[]), proven(uint32),
an ESCROW bytes32, a ROUTER and a client id (cosmoshub-0). The third tuple element of submitBatch is SP1's
(programVKey, publicValues, proof), so the batch proof is checked with verifyProof; the 0x41493c60 selector is in the
code, but neither Succinct's gateway nor the v6.1.0 verifier address is, so the address it calls is not identifiable
from the code. It has one CALL opcode, which the claim path needs for the NFT transfer. It holds no ETH.

### Checks

- Block 26,588,000: 8,570 bytes; the verifyProof selector is in the code, the gateway and v6.1.0 addresses are not.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector, so not a proxy.
- owner() is 0xd0d7…05e0, pendingOwner() is set (two-step ownership); no setter for a verifier appears in its selectors.
- Not verified on Sourcify or Blockscout; value at the block: 0.00 ETH + 0 priced tokens = $0.
- 3 transactions to it, the last at block 26,157,144; proven(1) answers 0xd2c3…9775.

### Questions

- Who may call submitBatch, and what verifier does it call? Its owner can set a royalty and a contract URI but no verifier setter appears in its selectors, and the verifier address is neither the gateway nor v6.1.0, so whether anyone can submit a batch with a forged proof decides the rating.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read by CPerezz:01a1f881 for #668 with heimdall 0.9.2.
- 2026-12-09: fifth reading for #850: the router, the client and one proven batch are established, but its verifier
  address and who may submit a batch are not, so it stays a candidate.
