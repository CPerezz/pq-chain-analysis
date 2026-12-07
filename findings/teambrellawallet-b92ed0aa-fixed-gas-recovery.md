---
id: teambrellawallet-b92ed0aa-fixed-gas-recovery
format: 2
title: TeambrellaWallet's fixed 3,000-gas recovery stops signed payouts after EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in the code, and the wallet has no proxy
  or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb92ed0aa273f0389269060815fed74528607dbef'
  name: TeambrellaWallet
  code: verified
  code_url: https://etherscan.io/address/0xb92ed0aa273f0389269060815fed74528607dbef#code
  copies: 182
  family: 283a98576d905e97411165cc1068d256
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Leave this wallet unassigned and give new teams a wallet whose signature check forwards all gas; this code
  has no upgrade path.
evidence_level: source
checks:
- id: gasbytes
  bytecode: '0xb92ed0aa273f0389269060815fed74528607dbef'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - notes
- id: s-change
  selector: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - notes
- id: s-approve
  selector: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - notes
- id: s-disband
  selector: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - notes
- id: no-upgrade
  selector: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xb92ed0aa273f0389269060815fed74528607dbef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0xb92ed0aa273f0389269060815fed74528607dbef'
  slot: '0x2'
  is: '0x0000000000000000000000005933158c533938d9438a50b884934dd5a22fb694'
  says: the wallet's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x5933158c533938d9438a50b884934dd5a22fb694'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ncos
  storage: '0xb92ed0aa273f0389269060815fed74528607dbef'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the wallet stores no cosigner
  for:
  - action
  - what
- id: nappr
  storage: '0xb92ed0aa273f0389269060815fed74528607dbef'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: disband-needs
  call: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: disbandTo(address)
  args:
  - '0x5933158c533938d9438a50b884934dd5a22fb694'
  from: '0x5933158c533938d9438a50b884934dd5a22fb694'
  reverts: true
  says: the owner's disbandTo reverts while no cosigner has approved
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb92ed0aa273f0389269060815fed74528607dbef'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: opnum
  storage: '0xb92ed0aa273f0389269060815fed74528607dbef'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x5933158c533938d9438a50b884934dd5a22fb694'
  is: 774
  says: the owner has sent 774 transactions
  for:
  - notes
- id: s-tr2
  selector: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  says: the wallet also has transfer2
  for:
  - notes
- id: gas
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 50
  for:
  - evidence-1
  - justification
  - what
- id: ecv
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: return ret == true && addr == signer;
  says: a failed recovery call counts as a wrong signature
  line: 89
  for:
  - evidence-1
  - what
- id: tr
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: require (checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: transfer needs cosigner signatures
  line: 222
  for:
  - action
  - evidence-2
  - what
- id: tr2
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: transfer2 needs cosigner and owner signatures
  lines:
  - 239
  - 240
  for:
  - evidence-2
  - what
- id: chg
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: require(checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: changeAllCosigners needs cosigner signatures
  line: 177
  for:
  - evidence-2
  - what
- id: chg2
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: changeAllCosigners2 needs cosigner and owner signatures
  lines:
  - 193
  - 194
  for:
  - evidence-2
  - what
- id: thr
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: signed = signed && ecverify(hash, sigCosigner2, m_cosigners[cosignersPos[2]]);
  says: with more than six cosigners, three must sign
  lines:
  - 105
  - 106
  for:
  - notes
- id: appr
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: m_cosignersApprovedDisband.push(msg.sender);
  says: a cosigner approves a disband by calling it directly
  lines:
  - 252
  - 264
  for:
  - action
  - what
- id: disb
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: to.transfer(address(this).balance);
  says: the owner sends the whole balance anywhere once enough cosigners approved
  lines:
  - 266
  - 279
  for:
  - action
  - what
- id: disbthr
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: require(approved > 2);
  says: with more than six cosigners, three approvals are needed
  lines:
  - 270
  - 271
  for:
  - action
  - what
- id: resc
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: require(rescuer.canRescue(msg.sender));
  says: rescue lets the owner move the balance only if the rescuer contract approves it
  lines:
  - 281
  - 289
  for:
  - action
  - what
- id: rescuer
  storage: '0xb92ed0aa273f0389269060815fed74528607dbef'
  slot: '0x5'
  is: '0x000000000000000000000000127c4605cfe96c4649a58ff6db7b216440c9efa2'
  says: the rescuer contract at the block
  for:
  - action
  - what
- id: resc-setter
  bytecode: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  has: 600054600160a060020a0316331461012d
  says: the rescuer's 0xa5a45785 setter checks caller == stored owner
  for:
  - action
  - what
- id: resc-owner
  storage: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  slot: '0x0'
  is: '0x000000000000000000000000004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  says: rescuer owner
  for:
  - action
  - what
- id: resc-owner-eoa
  code: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: empty
  says: rescuer owner has no code
  for:
  - action
  - what
- id: resc-owner-nonce
  nonce: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: 73
  says: rescuer owner has sent 73 transactions
  for:
  - action
  - what
- id: resc-set-ok
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a457850000000000000000000000005933158c533938d9438a50b884934dd5a22fb6940000000000000000000000000000000000000000000000000000000000000001'
  from: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: 0x
  says: the rescuer owner can enable rescue for the wallet owner
  for:
  - action
  - what
- id: resc-set-others-revert
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a457850000000000000000000000005933158c533938d9438a50b884934dd5a22fb6940000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5933158c533938d9438a50b884934dd5a22fb694'
  reverts: true
  says: only the rescuer owner can
  for:
  - action
  - what
- id: assign
  source: '0xb92ed0aa273f0389269060815fed74528607dbef'
  file: TeambrellaWallet.sol
  has: if (m_cosigners.length == 0)
  line: 159
  says: assignOwner sets the cosigners only while none is stored
  for:
  - evidence-3
  - what
  - action
- id: assign-ok
  call: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: assignOwner(address[],uint256,address)()
  args:
  - - '0x5933158c533938d9438a50b884934dd5a22fb694'
  - 1
  - '0x5933158c533938d9438a50b884934dd5a22fb694'
  from: '0x5933158c533938d9438a50b884934dd5a22fb694'
  is: ''
  says: a simulated assignOwner from the owner succeeds
  for:
  - evidence-3
  - what
  - action
- id: assign-x
  call: '0xb92ed0aa273f0389269060815fed74528607dbef'
  fn: assignOwner(address[],uint256,address)()
  args:
  - - '0x5933158c533938d9438a50b884934dd5a22fb694'
  - 1
  - '0x5933158c533938d9438a50b884934dd5a22fb694'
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
- teambrellawallet-4fe25c67-fixed-gas-recovery
---

## What happens

This Teambrella wallet has no cosigners and holds no ETH; its owner can still assign them. From then on payouts need cosigner signatures recovered with a fixed 3,000 gas, which fail under EIP-8151; ETH would leave only by a disband or by rescue, once the rescuer's owner enables it.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xb92ed0aa273f0389269060815fed74528607dbef#code) calls the precompile with a fixed 3,000 gas; ecverify treats a failed call as a wrong signature.
- [transfer and changeAllCosigners](https://etherscan.io/address/0xb92ed0aa273f0389269060815fed74528607dbef#code) and their variants all require those signatures.
- [assignOwner](https://etherscan.io/address/0xb92ed0aa273f0389269060815fed74528607dbef#code) lets the owner set the cosigners while none is stored; approveDisband and disbandTo need no signature.

## Reviewer notes

### Mechanism

The same runtime code as 0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2 (code hash 0x2d7ef7cc17c03c3925281d86a07c8f37166e3c1019d46c84cc9f99fc16d2af71), whose card (teambrellawallet-4fe25c67-fixed-gas-recovery) gives the path through the code: the signed payout and cosigner-change functions recover every signature through one call to the precompile with a literal 3,000 gas, and approveDisband and disbandTo check callers, not signatures. No cosigner is stored: its owner alone can assign them (assignOwner), and nothing can be paid out or disbanded before.

### Checks

- Header facts: this address alone, at block 26,438,999; 182 addresses run this code.
- Read at this address: its code (the reviewed card's checks on the code, asked here), its counter, owner 0x5933…b694, cosigner count and disband approvals (storage slots 0, 2, 3 and 4), that the owner has no code, its ETH and priced tokens, and a simulated assignOwner from the owner and from another address.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the same reasoning on every copy, the facts above read at this address and every check run here. No author or refuter read this address.

### Questions

- Will this wallet ever be assigned to a team? Who is owner 0x5933158c533938d9438a50b884934dd5a22fb694, which keeps it unassigned?

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 182 addresses that run this code.
- 2026-12-07: written by script from the card of 0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2.
