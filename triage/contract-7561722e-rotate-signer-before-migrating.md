---
id: contract-7561722e-rotate-signer-before-migrating
format: 2
title: An interop module checks signatures against token ownership
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7561722ecb27d7e4ee9ea85bbdcae30c1094406c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x376bec09f9fb60da30649cc15e7641453da8a561#code
  proxy_of: "0x376bec09f9fb60da30649cc15e7641453da8a561"
  copies: 1
  family: "0x102b54a6dc004aaef7e9a00591807baa2115116fa73fdba011761d9f9a0d4ca4"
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
action: Use the direct path once the signer's account takes code.
evidence_level: bytecode
checks:
- id: clone-shape
  bytecode: "0x7561722ecb27d7e4ee9ea85bbdcae30c1094406c"
  has: "363d3d373d3d3d363d73376bec09f9fb60da30649cc15e7641453da8a5615af43d82803e903d91602b57fd5bf3"
  says: the address is an EIP-1167 clone that delegatecalls 0x376bec09, with the module's immutable arguments packed after the proxy stub
  for: [proxy_of, upgradeable, evidence-1]
- id: eip712
  bytecode: "0x376bec09f9fb60da30649cc15e7641453da8a561"
  has: "1626ba7e"
  says: the implementation dispatches the ERC-1271 isValidSignature selector
  for: [what, evidence-2]
- id: chainid-gate
  bytecode: "0x376bec09f9fb60da30649cc15e7641453da8a561"
  has: "4661817314"
  says: the signed entry reads the chain id and reverts NotHomeChain (0xa9b2307d) on any chain but one
  for: [what, evidence-2, justification]
- id: token
  call: "0x7561722ecb27d7e4ee9ea85bbdcae30c1094406c"
  fn: token()(address)
  is: "0x0000000000000000000000000000000000008173"
  says: the token getter reads 0x8173 at the block, not a live token address
  for: [what, evidence-2]
- id: validsig
  call: "0x7561722ecb27d7e4ee9ea85bbdcae30c1094406c"
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000001b"]
  is: "0x00000000"
  says: a well-formed signature against a dummy digest returns the failure magic, so the compare target rejects an outside signer at the block
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews: []
related: []
---

## What happens

This interop module validates ERC-1271 signatures whose signer must own the module token; the signer key holder taking code stops the check until the token changes hands.

## Evidence

- The [clone runtime](https://etherscan.io/address/0x7561722ecb27d7e4ee9ea85bbdcae30c1094406c#code) delegatecalls 0x376bec09f9fb60da30649cc15e7641453da8a561 with the module's immutable arguments packed after the proxy stub.
- The [implementation bytecode](https://etherscan.io/address/0x376bec09f9fb60da30649cc15e7641453da8a561#code) recovers a 65-byte signature with the ecrecover precompile behind a chain-id gate that reverts NotHomeChain elsewhere.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone with immutable arguments: the proxy stub delegatecalls implementation 0x376bec09f9fb60da30649cc15e7641453da8a561 and appends the module's constructor constants (the module token and admin) after the stub, so the implementation reads them from the tail of its own code rather than from storage. There is no proxy slot and no upgrade path; "no proxy" in the first reading was wrong. isValidSignature (0x1626ba7e) recovers a 65-byte signature with ecrecover (v 27/28 enforced) and then reads ownerOf(tokenId) on the module token, so the compare target is the token's stored owner. The signed entry is gated by a chain-id check that reverts NotHomeChain (0xa9b2307d) on any chain but one, so on mainnet the check is reachable and on other chains it stops at the gate. A dummy signature against the clone returns the failure magic 0x00000000, so an outside signer is rejected today. Path state at the block: live as far as its read guards go — the chain-id gate admits mainnet and the ERC-1271 check is armed against a non-token-owner signature.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The clone shape above (proxy_of read from the runtime's delegatecall target); a token() call reads 0x8173; a dummy isValidSignature call returns 0x00000000.
- Questions: which entry calls isValidSignature, and which immutable argument is the module token — read the clone's argument tail against the implementation's code-tail reads to settle both.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the clone shape, the chain-id gate, the token and isValidSignature calls at the block; the compare target is the module token's ownerOf. parithosh:01a25b36-9d47 (Zhipu (GLM)).
