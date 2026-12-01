---
id: contract-5f003f5e-wallets-fixed-signers
format: 2
title: Ownbit 2-of-2 wallet locks once either fixed owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Every spend needs both owners' ECDSA signatures; nothing replaces one, so it locks once either takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  code: decompiled
  code_url: code/0xe8fc4134ccff2dec74205fa75641075bccf416a20dbd02055d1d20ff1c4a4c12.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Have both owners move any future deposit to a wallet with replaceable owners before either account takes
  real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  has: 80631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd14610329575b
  says: the dispatcher lists six functions; none writes the owner mapping or owner count
  for:
  - action
  - justification
  - what
- id: reqc
  bytecode: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  has: 6001805490508751111515156108af57600080fd5b6002548751101515156108c157600080fd5b
  says: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  has: 90808403906000865af11580156109cd573d6000
  says: each signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has two owners
  for:
  - action
  - evidence-2
  - what
- id: req
  call: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - what
- id: isowner1
  storage: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  slot: '0x8cadd419363facf21d9e51462c063b82d7e55a443dc7694543a2d892559ca076'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2 is flagged as an owner (owner mapping, slot 0)
  for:
  - evidence-2
  - justification
  - what
- id: isowner2
  storage: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  slot: '0x5864f60902030fbde48eb2421cf3ed3996fddeb6e62aa9a6df2388dd8bdc9662'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xa8a0802224769a61d950ee70419fad07cba27ecd is flagged as an owner (owner mapping, slot 0)
  for:
  - evidence-2
  - justification
  - what
- id: c1
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: owner 1 has no code
  for:
  - what
- id: c2
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: owner 2 has no code
  for:
  - what
- id: no1271a
  selector: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f003f5e57fa3fd73ccba385ad44b804e1e96600'
  is: 0
  says: the wallet holds no USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-5f003f5e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit 2-of-2 wallet: no caller gate; every value-moving function needs both owners''
    distinct signatures; the only SSTORE is the spend nonce. Locks once either owner takes real code. Re-rated HIGH
    to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
related: []
---

## What happens

This wallet spends only when both of its two fixed owners sign with ECDSA; it holds no ETH or tokens at the block. It locks as soon as either owner's account takes real code, since both signatures are always required and nothing replaces an owner. An EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x5f003f5e57fa3fd73ccba385ad44b804e1e96600#code) requires the signature count to be between its owner count and threshold, both 2, and recovers each one.
- [getOwners](https://etherscan.io/address/0x5f003f5e57fa3fd73ccba385ad44b804e1e96600) returns the same two owner addresses stored on-chain.

## Reviewer notes

### Mechanism

Unverified code in the older Ownbit multisig layout (owner flags in a mapping at slot 0, owner count at slot 1, required threshold at slot 2, a spend nonce at slot 3). The spend entry point (selector 0x98ad68a7) requires the number of signatures given to be at most the owner count and at least the threshold (both read as 2 from storage), then for each signature builds the message/v/r/s words and recovers the signer with a low-level call forwarding all remaining gas, requiring the recovered address to carry a nonzero flag in the owner mapping. The dispatcher (0x1398a5f6 getRequired, 0x98ad68a7 spend, 0xa0e67e2b getOwners, 0xc6a2a9f1, 0xd0590bad generateMessageToSign, 0xd74f8edd) has no function that writes slot 0 or slot 1, and no delegatecall. getOwners() returns the same two addresses the owner-mapping slots confirm, both empty EOAs with nonce 0 at the block. Because the required count equals the owner count, every spend already needs both owners' ECDSA signatures; once either owner's account takes real code, its signature stops recovering and no pair of valid signatures remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replaceable owner set: the owner mapping and owner count are never written outside the constructor; the dispatcher has no setter.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS opcode immediately before the call).
- Ruled out: owners already with code: both owner accounts are empty at the block.
- Ruled out: this address holding funds today: it holds 0 ETH and 0 tokens at the block; the finding covers what happens once it is funded and used again, as it was 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
