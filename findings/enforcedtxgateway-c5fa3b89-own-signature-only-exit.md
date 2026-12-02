---
id: enforcedtxgateway-c5fa3b89-own-signature-only-exit
format: 2
title: Morph users whose L1 accounts take real code lose forced L2 transactions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its own account to real code; forcing a transaction first, or exiting,
  avoids it.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5fa3b8968c7fabeea2b530a20b88d0c2ed8abb7'
  name: EnforcedTxGateway
  code: verified
  code_url: https://etherscan.io/address/0xcb13746fc891fc2e7d824870d00a26f43fe6123e#code
  proxy_of: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x31110622d6ca24c9ff307d6ae1715f16e47f16a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have users that rely on forced inclusion exit or force their L2 transactions before moving their L1 account
  to real code.
evidence_level: source
checks:
- id: eoa
  source: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  file: contracts/l1/gateways/EnforcedTxGateway.sol
  has: require(msg.sender == tx.origin, "Only EOA senders are allowed to send enforced transaction");
  says: the direct path is for EOAs only
  lines:
  - 96
  - 99
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  file: contracts/l1/gateways/EnforcedTxGateway.sol
  has: require(_signer == _sender, "Incorrect signature");
  says: the signed path needs the sender's ECDSA signature
  lines:
  - 134
  - 137
  for:
  - action
  - evidence-1
  - justification
  - what
- id: send
  source: '0xcb13746fc891fc2e7d824870d00a26f43fe6123e'
  file: contracts/l1/gateways/EnforcedTxGateway.sol
  has: IL1MessageQueue(_messageQueue).appendEnforcedTransaction(_sender, _target, _value, _gasLimit, _data);
  says: both paths enqueue a forced L2 transaction from the sender
  line: 198
  for:
  - what
- id: paused
  call: '0xc5fa3b8968c7fabeea2b530a20b88d0c2ed8abb7'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5fa3b89, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Morph users whose L1 accounts take real code lose forced L2 transactions. Morph''s gateway lets
    a user force an L2 transaction from its own address, either by sending it from an EOA or by an ECDSA signature
    anyone relays. An account with real code can do neither: it cannot send transactions and its signature stops
    recovering. An EIP-7702 delegation keeps both. Have users that rely on forced inclusion exit or force their
    L2 transactions before moving their L1 account INFORMATIONAL PQ-16 (confirmed), moved from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

Morph's gateway lets a user force an L2 transaction from its own address, either by sending it from an EOA or by an ECDSA signature anyone relays. An account with real code can do neither: it cannot send transactions and its signature stops recovering. An EIP-7702 delegation keeps both.

## Evidence

- [sendTransaction](https://etherscan.io/address/0xcb13746fc891fc2e7d824870d00a26f43fe6123e#code) requires msg.sender == tx.origin, or a signature that ECDSA-recovers to the sender.

## Reviewer notes

### Mechanism

sendTransaction(target, value, gasLimit, data) (EnforcedTxGateway.sol lines 90-100) requires msg.sender == tx.origin and enqueues an enforced transaction from msg.sender. The signed overload (lines 112-140) recovers an EIP-712 signature with ECDSAUpgradeable.recover and requires it to equal _sender. An account with real code is not tx.origin of any transaction, and under EIP-8151 its signature does not recover, so it cannot force a transaction from its address through this gateway. The gateway is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a sender with code: the signed overload uses ECDSA recovery only (line 134).
- Ruled out: a direct path for a contract: the direct overload refuses any caller that is not tx.origin (line 97).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
