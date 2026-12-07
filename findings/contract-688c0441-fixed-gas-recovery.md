---
id: contract-688c0441-fixed-gas-recovery
format: 2
title: A Teambrella-style wallet's fixed-gas recovery stops payouts after EIP-8151
status: candidate
severity: CRITICAL
justification: The runtime code calls the precompile with a literal 3,000 gas, and the wallet has no proxy or upgrade
  path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x688c0441a4955e193c019d45b280e942610a4671'
  code: decompiled
  code_url: code/0x05552c3852a4b6cca3e1f3113cacd24b5f2bc23844a4d533379f7a26e4ea93ad.sol
  copies: 84
  family: 2804e3b9ef22ec4c7e0fd883066d94c4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Leave this wallet unassigned and give new teams a wallet whose signature check forwards all gas; this code
  has no upgrade path.
evidence_level: bytecode
checks:
- id: gasbytes
  bytecode: '0x688c0441a4955e193c019d45b280e942610a4671'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - action
  - evidence-2
  - what
- id: s-change
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - evidence-2
  - what
- id: s-approve
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: s-disband
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x688c0441a4955e193c019d45b280e942610a4671'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0x688c0441a4955e193c019d45b280e942610a4671'
  slot: '0x2'
  is: '0x00000000000000000000000035ea00b5160de3b54b14a855ed8ced05b94470db'
  says: the wallet's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ncos
  storage: '0x688c0441a4955e193c019d45b280e942610a4671'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the wallet stores no cosigner
  for:
  - action
  - what
- id: nappr
  storage: '0x688c0441a4955e193c019d45b280e942610a4671'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: disband-needs
  call: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: disbandTo(address)
  args:
  - '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  from: '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  reverts: true
  says: the owner's disbandTo reverts while no cosigner has approved
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x688c0441a4955e193c019d45b280e942610a4671'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: opnum
  storage: '0x688c0441a4955e193c019d45b280e942610a4671'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  is: 330
  says: the owner has sent 330 transactions
  for:
  - notes
- id: no-tr2
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  absent: true
  says: this older code has no transfer2
  for:
  - what
- id: no-resc
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: rescue(address)
  absent: true
  says: this code has no rescue
  for:
  - notes
- id: onecall
  bytecode: '0x688c0441a4955e193c019d45b280e942610a4671'
  has: 60208160808360006001610bb8f1
  says: 'the call to the precompile: 32-byte output, 128-byte input, address 1, 3,000 gas'
  for:
  - evidence-1
  - justification
  - what
- id: s-assign
  selector: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: assignOwner(address[],uint256,address)
  says: the code has assignOwner
  for:
  - evidence-3
  - what
  - action
- id: assign-ok
  call: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: assignOwner(address[],uint256,address)()
  args:
  - - '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  - 1
  - '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  from: '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  is: ''
  says: a simulated assignOwner from the owner succeeds
  for:
  - evidence-3
  - what
  - action
- id: assign-x
  call: '0x688c0441a4955e193c019d45b280e942610a4671'
  fn: assignOwner(address[],uint256,address)()
  args:
  - - '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  - 1
  - '0x35ea00b5160de3b54b14a855ed8ced05b94470db'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: anyone else is refused
  for:
  - what
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-ce5b4d48-fixed-gas-recovery
---

## What happens

This unverified Teambrella-style wallet has no cosigners and holds no ETH; its owner can still assign them. From then on it pays out only on cosigner signatures recovered with 3,000 gas, and under EIP-8151 every recovery fails; only a disband approved by direct calls would move ETH out.

## Evidence

- [Bytecode](https://etherscan.io/address/0x688c0441a4955e193c019d45b280e942610a4671#code) calls address 1 at a single site with a literal 3,000 gas (0x0bb8).
- [Bytecode](https://etherscan.io/address/0x688c0441a4955e193c019d45b280e942610a4671#code) has transfer and changeAllCosigners, which take cosigner signatures, beside approveDisband and disbandTo, which take none.
- [Bytecode](https://etherscan.io/address/0x688c0441a4955e193c019d45b280e942610a4671#code) has assignOwner, which the owner can still call while no cosigner is stored.

## Reviewer notes

### Mechanism

The same runtime code as 0xce5b4d4883d3886b38853d4942984a1a6870392b (code hash 0x05552c3852a4b6cca3e1f3113cacd24b5f2bc23844a4d533379f7a26e4ea93ad), whose card (contract-ce5b4d48-fixed-gas-recovery) gives the path through the code: the signed payout and cosigner-change functions recover every signature through one call to the precompile with a literal 3,000 gas, and approveDisband and disbandTo check callers, not signatures. No cosigner is stored: its owner alone can assign them (assignOwner), and nothing can be paid out or disbanded before.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Read at this address: its code (the reviewed card's checks on the code, asked here), its counter, owner 0x35ea…70db, cosigner count and disband approvals (storage slots 0, 2, 3 and 4), that the owner has no code, its ETH and priced tokens, and a simulated assignOwner from the owner and from another address.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the same reasoning on every copy, the facts above read at this address and every check run here. No author or refuter read this address.

### Questions

- Will this wallet ever be assigned to a team? Who is owner 0x35ea00b5160de3b54b14a855ed8ced05b94470db, which keeps it unassigned?

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 84 addresses that run this code.
- 2026-12-07: written by script from the card of 0xce5b4d4883d3886b38853d4942984a1a6870392b.
