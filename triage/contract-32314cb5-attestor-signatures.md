---
id: contract-32314cb5-attestor-signatures
format: 2
title: Deposit attestations rest on a set of stored attestor keys
status: candidate
severity: LOW
justification: Forging the attestor keys fakes a processed deposit; the owner re-keys by a call.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894#code
  proxy_of: "0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894"
  copies: 1
  family: "0x03c98b0943b6dd18c9470b6bbbce31f1fc90a252375e39259b3f19ee49d329f3"
  upgradeable: "no"
  admin: "0x02b5133649219ca056f7283f91189e2a92d67950"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use the direct path once the signer's account takes code.
evidence_level: bytecode
checks:
- id: clone-shape
  bytecode: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  has: "363d3d373d3d3d363d733b76db8a7c0e4f9f0e0fdea5d62ba221ca7168945af43d82803e903d91602b57fd5bf3"
  says: the address is an EIP-1167 clone that delegatecalls 0x3b76db8a, with the module's immutable arguments packed after the proxy stub
  for: [proxy_of, upgradeable, evidence-1]
- id: selector
  bytecode: "0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894"
  has: "2eb38ae0"
  says: the code dispatches its retired getter beside the deposit registry state
  for: [what, evidence-1]
- id: attestor
  call: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  data: "0x7b103999"
  is: "0x000000000000000000000000bd9339224dff7c88e8ebefabe97bd86d63c746c9"
  says: the attestor read returns an enrolled attestor key at the block
  for: [what, evidence-2, justification]
- id: count
  call: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  data: "0x0f39d860"
  is: "0x0000000000000000000000000000000000000000000000000000000000000004"
  says: the attestor-set count read returns four
  for: [what, evidence-2]
- id: root
  call: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  data: "0xf698da25"
  is: "0x98ac92df5274396c298ca295945a12c8f8fe963fec339a738bc30252b7c82d50"
  says: the stored attestation root read returns a 32-byte commitment
  for: [what, evidence-2]
- id: processed
  call: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  data: "0xd5d0d21c0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the deposit at index 0 reads unprocessed at the block
  for: [what]
- id: nonce
  call: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  data: "0x5d00bb120000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the nonce at index 0 reads unused at the block
  for: [what]
- id: erc1271
  bytecode: "0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894"
  has: "80631626ba7e"
  says: the verifier dispatches the ERC-1271 selector and delegates the magic check to the attestor accounts' own isValidSignature
  for: [what, evidence-2, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-5
reviews: []
related: []
---

## What happens

This deposit registry marks withdrawals as processed on attestor signatures beside an owner signature; forging the attestor keys fakes a deposit.

## Evidence

- The [clone runtime](https://etherscan.io/address/0x32314cb5d9d2facd281722d1b357cfa85ac090f6#code) delegatecalls 0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894 with the module's immutable arguments packed after the proxy stub.
- The [implementation bytecode](https://etherscan.io/address/0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894#code) dispatches the ERC-1271 selector and delegates the magic check to the attestor accounts' own isValidSignature.

## Reviewer notes

### Mechanism

An EIP-1167 clone with immutable arguments: the proxy stub delegatecalls implementation 0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894 (its secp256k1 group-order constant present) and appends the module's constructor constants after the stub, so there is no proxy slot and no upgrade path. The registry's ABI resolves MAX_ATTESTORS, isDepositProcessed, isNonceUsed, a domain separator, an owner and a retired flag. State at the block: the attestor read returns an enrolled key (0xbd933922…), the attestor-set count reads four, the attestation root holds a 32-byte commitment, and deposit 0 is unprocessed with its nonce unused. The verifier dispatches the ERC-1271 selector and delegates the magic check to the attestor accounts' own isValidSignature, so the compare target is the attestor set, and attestor accounts that hold code keep passing through their own contracts. The narrowed open question is the attestor set the verify loop iterates (which four keys, and where the set is stored). Path state at the block: live as far as its read guards go — an attestor key is enrolled, the set count reads four, and no flag or window guard was read on the path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The clone shape above (proxy_of read from the runtime's delegatecall target), and the five state reads at the block through the clone.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the clone shape, the attestor state and the ERC-1271 delegation at the block; the compare target is the attestor set, and the path is live as far as its read guards go. parithosh:01a25b36-9d47 (Zhipu (GLM)).
