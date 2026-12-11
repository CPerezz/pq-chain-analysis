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
- id: selector
  bytecode: "0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894"
  has: "2eb38ae0"
  says: the code dispatches its retired getter beside the deposit registry state
  for: [what, evidence-1]
- id: clone-shape
  bytecode: "0x32314cb5d9d2facd281722d1b357cfa85ac090f6"
  has: "363d3d373d3d3d363d733b76db8a7c0e4f9f0e0fdea5d62ba221ca7168945af43d82803e903d91602b57fd5bf3"
  says: the address is an EIP-1167 clone that delegatecalls 0x3b76db8a, with the module's immutable arguments packed after the proxy stub
  for: [proxy_of, upgradeable]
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

- The [bytecode](https://etherscan.io/address/0x3b76db8a7c0e4f9f0e0fdea5d62ba221ca716894#code) carries the ecrecover precompile call.

## Reviewer notes

### Mechanism

An EIP-1167 clone of 0x3b76db8a with 0x02b51336 appended (the header's admin), so proxy_of names 0x3b76db8a and nothing can upgrade it. Its entry 0xea307ff2 has no caller check: it recovers a signature (staticcall to the ecrecover precompile at pc 0x1fe4) and asks the registry 0xbd933922 isAttestor(recovered) (pc 0x1982), then sets a flag in slot 0. The registry's attestor setters are owner-only. The deposit-marking path the title names was not reached in the run.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order. It held 0 ETH at the block; the explorer lists no token on it, and no token balance was read. Its code is not verified, so its fund-moving exits were not read.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the clone shape, the attestor state and the ERC-1271 delegation at the block; the compare target is the attestor set, and the path is live as far as its read guards go. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): runtime read from the node at the block and matched; compare target and guard traced in the disassembly; question narrowed.
- 2026-12-11: rebased on #1563's reading; this reading takes the clone shape (proxy_of); the attestor reads are not used, since 0xbd933922 is the registry.

### Questions

- Which entry marks a deposit processed, and does it rest on isAttestor alone (any one attestor) or on a threshold? 0xea307ff2 sets slot 0's flag; whether that is the retired flag is not decoded.
