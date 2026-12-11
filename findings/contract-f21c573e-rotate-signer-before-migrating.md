---
id: contract-f21c573e-rotate-signer-before-migrating
format: 2
title: Round payouts rest on a stored signer key migration stops
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting, and the payouts it signs stop.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code
  proxy_of: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  copies: 1
  family: "0x1ebe6908b88efec1b068f9ddec8ff1c036da8c709d1d30467d67277a5696ee6e"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: slot
  storage: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000009109670719d25b10da5fc42e4e31be0889aee8f5"
  says: the EIP-1967 implementation slot names 0x91096707, so the address is an upgradeable proxy
  for: [proxy_of, upgradeable]
- id: manager
  storage: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  says: proxy storage slot 0 names the manager contract the signer read goes through
  for: [what, evidence-1]
- id: signer
  call: "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  fn: signer()(address)
  is: "0xe42267694902f74be18559105f3d7b682257d4a7"
  says: the manager holds one signer key the payout order signature must recover to
  for: [what, evidence-1, justification]
- id: managerowner
  call: "0xccb93644d2a05d271d5b7e004f66d1a88fddbbea"
  fn: owner()(address)
  is: "0x12a0d544f02e03fd378c95c3eb353463e6bc888b"
  says: the manager's owner() getter reads an address at the block
  for: [notes]
- id: paused
  call: "0xf21c573e7d20943f6ecc7696c917b6b9ea909f83"
  fn: payoutsPaused()(bool)
  is: false
  says: the payout pause flag is clear at the block, so no read guard holds the signed path back
  for: [what, evidence-1]
- id: signerread
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "5f546040805163238ac933"
  says: the implementation reads proxy slot 0 and calls the manager with the signer() selector inside its verification
  for: [what, evidence-2]
- id: ecdsa
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the code carries the OZ ECDSA recover routine with the secp256k1 group-order constant, so the recovery is a raw ecrecover precompile call
  for: [what, evidence-2]
- id: no1271
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "1626ba7e"
  absent: true
  says: the code carries no ERC-1271 isValidSignature branch, so a signer account that takes real code cannot pass the check at all
  for: [what, justification]
- id: selector
  bytecode: "0x9109670719d25b10da5fc42e4e31be0889aee8f5"
  has: "301cf6e7"
  says: the code dispatches its payoutsPaused getter beside the signed order state
  for: [what, evidence-1]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot 0 names the manager whose signer() holds one key and payoutsPaused reads false at the block; raw ecrecover and no ERC-1271 branch in the bytecode"
  claims: "e6c15c595d7d247d827ac2889c638f3de9ca4aabec7cf4f36290bcbbf59e1c05"
related: []
---

## What happens

This payout module consumes signed orders per round (orderUsed, rounds, redeemed, payoutsPaused); its one stored signer key, read from the manager, stops passing once the key's account takes code.

## Evidence

- Proxy storage slot 0 names [the manager](https://etherscan.io/address/0xccb93644d2a05d271d5b7e004f66d1a88fddbbea#code), whose signer() reads one key at the block, with payoutsPaused() false.
- The [implementation bytecode](https://etherscan.io/address/0x9109670719d25b10da5fc42e4e31be0889aee8f5#code) reads slot 0 and calls the manager's signer() selector inside its verification.

## Reviewer notes

### Mechanism

An EIP-1967 proxy (implementation slot names 0x9109670719d25b10da5fc42e4e31be0889aee8f5). The verification path reads proxy storage slot 0, which names the manager contract 0xccb93644d2a05d271d5b7e004f66d1a88fddbbea, and calls its signer() selector to fetch the expected key, so the recovered address must equal 0xE42267694902f74bE18559105f3d7B682257d4A7 at the block. The recovery is a raw ecrecover precompile call (OZ ECDSA routine, group-order constant present), and no ERC-1271 branch exists, so a signer account that takes real code cannot pass and the payouts it signs stop. The manager's owner() reads 0x12A0d544F02E03fd378c95c3EB353463E6Bc888B at the block; whether a function on the manager can replace the key is not established in the bytecode read. Path state at the block: live as far as its read guards go — payoutsPaused() reads false and the manager's signer key is enrolled.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- State read at the block: the EIP-1967 slot names the implementation, proxy slot 0 names the manager, the manager's signer() and owner() read the keys above, and payoutsPaused() reads false.
- Bytecode: the slot-0 read feeding the manager's signer() call, the OZ ECDSA group-order constant, the payoutsPaused getter dispatch, and the absence of any ERC-1271 selector.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the manager indirection, the manager's signer and owner, the pause flag and the implementation's verification at the block; the compare target is the manager's stored key, and the signed payout path is live as far as its read guards go. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: confirmed at the stamp; dropped the replace-by-owner wording no check backs, and emptied the action. parithosh:01a25b36-9d47 (Zhipu (GLM)).
