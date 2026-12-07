---
id: teambrellawallet-6ea5f6ba-fixed-gas-recovery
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
  address: '0x6ea5f6ba3660764c3932156548203af170fef393'
  name: TeambrellaWallet
  code: verified
  code_url: https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code
  copies: 400
  family: 1b2c32515b31c3ed06bd9188714e765e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out with transfer before EIP-8151; afterwards only a disband (three cosigners approve, the owner calls
  disbandTo) moves the ETH.
evidence_level: source
checks:
- id: gasbytes
  bytecode: '0x6ea5f6ba3660764c3932156548203af170fef393'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - notes
- id: s-change
  selector: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - notes
- id: s-approve
  selector: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - notes
- id: s-disband
  selector: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - notes
- id: no-upgrade
  selector: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x2'
  is: '0x0000000000000000000000002d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  says: the wallet's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  is: 55
  says: the owner has sent 55 transactions
  for:
  - notes
- id: ncos
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: cos0
  code: '0x7012f254dab736527858069968171b644ff03be2'
  is: empty
  says: the first stored cosigner is an account with no code
  for:
  - notes
- id: appr-ok
  call: '0x6ea5f6ba3660764c3932156548203af170fef393'
  data: '0x3bf2b4cd'
  from: '0x7012f254dab736527858069968171b644ff03be2'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - evidence-3
  - what
- id: disband-needs
  call: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: disbandTo(address)
  args:
  - '0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  from: '0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a'
  reverts: true
  says: the owner's disbandTo reverts while fewer than three cosigners have approved
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6ea5f6ba3660764c3932156548203af170fef393'
  is: '7878897486519'
  says: the wallet holds 0.00000788 ETH
  for:
  - what
- id: opnum
  storage: '0x6ea5f6ba3660764c3932156548203af170fef393'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000028'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: gas
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 44
  for:
  - evidence-1
  - justification
  - what
- id: ecv
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: return ret == true && addr == signer;
  says: a failed recovery call counts as a wrong signature
  line: 83
  for:
  - evidence-1
  - what
- id: tr
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require (checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: transfer needs cosigner signatures
  line: 215
  for:
  - action
  - evidence-2
  - what
- id: tr2
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: transfer2 needs cosigner and owner signatures
  lines:
  - 232
  - 233
  for:
  - evidence-2
  - what
- id: chg
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: changeAllCosigners needs cosigner signatures
  lines:
  - 170
  - 170
  for:
  - evidence-2
  - what
- id: chg2
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: changeAllCosigners2 needs cosigner and owner signatures
  lines:
  - 186
  - 187
  for:
  - evidence-2
  - what
- id: thr
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: signed = signed && ecverify(hash, sigCosigner2, m_cosigners[cosignersPos[2]]);
  says: with more than six cosigners, three must sign
  lines:
  - 99
  - 100
  for:
  - notes
- id: appr
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: m_cosignersApprovedDisband.push(msg.sender);
  says: a cosigner approves a disband by calling it directly
  lines:
  - 252
  - 254
  for:
  - action
  - evidence-3
  - what
- id: disb
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: to.transfer(this.balance);
  says: the owner sends the whole balance anywhere once enough cosigners approved
  lines:
  - 259
  - 271
  for:
  - action
  - evidence-3
  - what
- id: disbthr
  source: '0x6ea5f6ba3660764c3932156548203af170fef393'
  file: TeambrellaWallet.sol
  has: require(approved > 2);
  says: with more than six cosigners, three approvals are needed
  lines:
  - 263
  - 264
  for:
  - action
  - evidence-3
  - what
- id: s-tr2
  selector: '0x6ea5f6ba3660764c3932156548203af170fef393'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  says: the wallet also has transfer2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- teambrellawallet-da3c13ea-fixed-gas-recovery
---

## What happens

This Teambrella wallet pays out and changes cosigners only on cosigner signatures recovered with a fixed 3,000 gas. Under EIP-8151 every recovery fails, so those functions revert. Its 0.00000788 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code) calls the precompile with a fixed 3,000 gas; ecverify treats a failed call as a wrong signature.
- [transfer and changeAllCosigners](https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code) and their variants all require those signatures.
- [approveDisband and disbandTo](https://etherscan.io/address/0x6ea5f6ba3660764c3932156548203af170fef393#code) need no signature: three cosigners approve, then the owner sends the balance.

## Reviewer notes

### Mechanism

The same runtime code as 0xda3c13eaa3d19d27e25553a1fc67b751398b2840 (code hash 0xbe178c1b145b093e07c7c65f5af72d93a91e871fa2d222ee7c2a80c66a905ff6), whose card (teambrellawallet-da3c13ea-fixed-gas-recovery) gives the path through the code: the signed payout and cosigner-change functions recover every signature through one call to the precompile with a literal 3,000 gas, and approveDisband and disbandTo check callers, not signatures. With eight cosigners it asks three signatures for a payout and three approvals for a disband, as that card says.

### Checks

- Header facts: this address alone, at block 26,438,999; 400 addresses run this code.
- Read at this address: its code (the reviewed card's checks on the code, asked here), its counter, owner 0x2d8e…7d9a, cosigner count and disband approvals (storage slots 0, 2, 3 and 4), that the owner has no code, its ETH and priced tokens, and the two simulated calls of that card (a cosigner approves; the owner cannot disband yet).
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the same reasoning on every copy, the facts above read at this address and every check run here. No author or refuter read this address.

### Questions

- Whose is the 0.00000788 ETH: the team's pooled cover or one member's deposit? Which addresses sent ETH to 0x6ea5f6ba3660764c3932156548203af170fef393, and who is owner 0x2d8e0f7c6560aff5f16a6df6ff7675055e2b7d9a (Teambrella's service or the team member)?

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 400 addresses that run this code.
- 2026-12-07: written by script from the card of 0xda3c13eaa3d19d27e25553a1fc67b751398b2840.
