---
id: contract-a70b9080-signed-order-entry
format: 2
title: Margin loops are entered only by signature
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct paths stay.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa70b90806683585ea4dd899ab18dec945e1dd069"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14#code
  proxy_of: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
  copies: 1
  family: "0x11de6fd01784c270786b2765c95f3c942097e8a8e1864d9b78118dda4d2e90ea"
  upgradeable: "no"
  admin: "0x5a4888e0c1a91a55d83de24cabe2d4c96d1bfc19"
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
  bytecode: "0xa70b90806683585ea4dd899ab18dec945e1dd069"
  has: "363d3d373d3d3d363d73a1ea3372e181aa2d039a63c6b3a6bbd857538d145af43d82803e903d91602b57fd5bf3"
  says: the address is an EIP-1167 clone that delegatecalls 0xa1ea3372, with the module's immutable arguments packed after the proxy stub
  for: [proxy_of, upgradeable, evidence-1]
- id: eip712
  bytecode: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-2]
- id: erc1271
  bytecode: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
  has: "937f1626ba7e"
  says: the code carries the ERC-1271 branch, so a signer whose account holds code is verified through its own isValidSignature
  for: [what, evidence-2, justification]
- id: dispatch
  bytecode: "0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14"
  has: "80631626ba7e"
  says: the code dispatches its own isValidSignature selector beside the signed-intent state
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-21
reviews: []
related: []
---

## What happens

This margin module (a loan token with a collateral vault and a relayer) validates signed intents against the intent signer named in the call, with an ERC-1271 branch that keeps accounts holding code passing; a migrated account loses only the plain-key path. Nothing it holds is affected.

## Evidence

- The [clone runtime](https://etherscan.io/address/0xa70b90806683585ea4dd899ab18dec945e1dd069#code) delegatecalls 0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14 with the module's immutable arguments packed after the proxy stub.
- The [implementation bytecode](https://etherscan.io/address/0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14#code) recovers over intents bound to the module as the EIP-712 verifying contract and carries the ERC-1271 branch.

## Reviewer notes

### Mechanism

An EIP-1167 clone with immutable arguments: the proxy stub delegatecalls implementation 0xa1ea3372e181aa2d039a63c6b3a6bbd857538d14 and appends the module's constructor constants after the stub, so there is no proxy slot and no upgrade path. The implementation validates signed intents bound to the module as the EIP-712 verifying contract (domain over its own address and the chain id), recovers with the ecrecover precompile, and compares the recovered address with the intent signer named in the call. When that named signer holds code, the ERC-1271 branch consults its isValidSignature instead, so an account whose owner takes real code keeps passing if its new code answers the ERC-1271 selector; only the plain-key path narrows. A transient-storage guard beside the compare whitelists two hard-coded executor addresses (0x73a15feD…, 0x35d8949…), not the signature compare itself. Path state at the block: live as far as its read guards go — the intent signer is named in each call, and no flag, cap or window guard was read on the enter path.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The clone shape above (proxy_of read from the runtime's delegatecall target).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the clone shape, the EIP-712 domain and the ERC-1271 branch at the block; the compare target is the intent signer named in the call, and code accounts survive through the ERC-1271 branch. parithosh:01a25b36-9d47 (Zhipu (GLM)).
