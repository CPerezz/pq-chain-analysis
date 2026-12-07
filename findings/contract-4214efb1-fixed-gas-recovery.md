---
id: contract-4214efb1-fixed-gas-recovery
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
  address: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  code: decompiled
  code_url: code/0x19dab6434822bfed23b96dc5a73150135f38d2c1fda28a98365f90f1da0f0203.sol
  copies: 180
  family: 8f8e691102c82d666b6650c33f4e0693
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out with transfer before EIP-8151; afterwards only a disband (three cosigners approve, the owner calls
  disbandTo) moves the ETH.
evidence_level: bytecode
checks:
- id: gasbytes
  bytecode: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - action
  - evidence-2
  - what
- id: s-change
  selector: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - evidence-2
  - what
- id: s-approve
  selector: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: s-disband
  selector: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  slot: '0x2'
  is: '0x0000000000000000000000005c8577983075cc11c8cf9f39c18b9f36b5be18f7'
  says: the wallet's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x5c8577983075cc11c8cf9f39c18b9f36b5be18f7'
  is: delegation
  says: 'the owner is an account with an EIP-7702 delegation: it still sends transactions'
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x5c8577983075cc11c8cf9f39c18b9f36b5be18f7'
  is: 8
  says: the owner has sent 8 transactions
  for:
  - notes
- id: ncos
  storage: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: cos0
  code: '0x764828809dffb7979eb700eede4fbd59dcbf4cbe'
  is: empty
  says: the first stored cosigner is an account with no code
  for:
  - notes
- id: appr-ok
  call: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  data: '0x3bf2b4cd'
  from: '0x764828809dffb7979eb700eede4fbd59dcbf4cbe'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - what
- id: disband-needs
  call: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  fn: disbandTo(address)
  args:
  - '0x5c8577983075cc11c8cf9f39c18b9f36b5be18f7'
  from: '0x5c8577983075cc11c8cf9f39c18b9f36b5be18f7'
  reverts: true
  says: the owner's disbandTo reverts while fewer than three cosigners have approved
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  is: '571997463893'
  says: the wallet holds 0.000000572 ETH
  for:
  - what
- id: opnum
  storage: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: no-tr2
  selector: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  absent: true
  says: this older code has no transfer2
  for:
  - what
- id: onecall
  bytecode: '0x4214efb1621d973f5d7cd49669ec859f25f41025'
  has: 60208160808360006001610bb8f1
  says: 'the single call to the precompile: 32-byte output, 128-byte input, address 1, 3,000 gas'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-4225d04e-fixed-gas-recovery
---

## What happens

This unverified Teambrella-style wallet pays out and changes cosigners only on cosigner signatures recovered with 3,000 gas. Under EIP-8151 every recovery fails, so both revert. Its 0.000000572 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [Bytecode](https://etherscan.io/address/0x4214efb1621d973f5d7cd49669ec859f25f41025#code) calls address 1 at a single site with a literal 3,000 gas (0x0bb8).
- [Bytecode](https://etherscan.io/address/0x4214efb1621d973f5d7cd49669ec859f25f41025#code) has transfer and changeAllCosigners, which take cosigner signatures, beside approveDisband and disbandTo, which take none.

## Reviewer notes

### Mechanism

The same runtime code as 0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0 (code hash 0x19dab6434822bfed23b96dc5a73150135f38d2c1fda28a98365f90f1da0f0203), whose card (contract-4225d04e-fixed-gas-recovery) gives the path through the code: the signed payout and cosigner-change functions recover every signature through one call to the precompile with a literal 3,000 gas, and approveDisband and disbandTo check callers, not signatures. With eight cosigners it asks three signatures for a payout and three approvals for a disband, as that card says.

### Checks

- Header facts: this address alone, at block 26,438,999; 180 addresses run this code.
- Read at this address: its code (the reviewed card's checks on the code, asked here), its counter, owner 0x5c85…18f7, cosigner count and disband approvals (storage slots 0, 2, 3 and 4), that the owner carries an EIP-7702 delegation, its ETH and priced tokens, and the two simulated calls of that card (a cosigner approves; the owner cannot disband yet).
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the same reasoning on every copy, the facts above read at this address and every check run here. No author or refuter read this address.

### Questions

- Whose is the 0.000000572 ETH: the team's pooled cover or one member's deposit? Which addresses sent ETH to 0x4214efb1621d973f5d7cd49669ec859f25f41025, and who is owner 0x5c8577983075cc11c8cf9f39c18b9f36b5be18f7 (Teambrella's service or the team member)?
- The owner 0x5c8577983075cc11c8cf9f39c18b9f36b5be18f7 carries an EIP-7702 delegation: who controls it?

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 180 addresses that run this code.
- 2026-12-07: written by script from the card of 0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0.
