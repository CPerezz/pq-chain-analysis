---
id: nttmanager-2e65520f-guardian-signatures
format: 2
title: AVAIL NTT manager releases locked tokens on forgeable Wormhole guardian keys
status: candidate
severity: MEDIUM
justification: Forged guardian signatures release the locked tokens; the owner can add a verifier once a post-quantum one exists.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x2e65520ff593b583a2e5895174ef7f40f78a90bd"
  name: "NttManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e65520ff593b583a2e5895174ef7f40f78a90bd#code
  proxy_of: "0x787d5f8da961e4911f39e3a67b22271be32adf00"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0x7f2f87b0efc66fea0b7c30c61654e53c37993666"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add a post-quantum transceiver and raise the threshold, once one exists, or move Wormhole to post-quantum guardian keys.
evidence_level: source
checks:
- id: mode
  call: '0x2e65520ff593b583a2e5895174ef7f40f78a90bd'
  fn: getMode()(uint8)
  is: 0
  says: 'the manager runs in locking mode: it pays out tokens it holds'
  for:
  - what
  - evidence-1
- id: token
  call: '0x2e65520ff593b583a2e5895174ef7f40f78a90bd'
  fn: token()(address)
  is: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  says: the manager's token is AVAIL
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  fn: symbol()(string)
  is: AVAIL
  says: the token is AVAIL
  for:
  - evidence-3
- id: balance
  call: '0xeeb4d8400aeefafc1b2953e0094134a887c76bd8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e65520ff593b583a2e5895174ef7f40f78a90bd'
  is: 363786381890243680000000000
  says: the manager holds about 363.79 million AVAIL
  for:
  - what
  - whose
  - evidence-3
- id: threshold
  call: '0x2e65520ff593b583a2e5895174ef7f40f78a90bd'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's attestation approves a message
  for:
  - what
  - evidence-1
  - justification
- id: transceivers
  call: '0x2e65520ff593b583a2e5895174ef7f40f78a90bd'
  fn: getTransceivers()(address[])
  is:
  - '0xfad96a1b1dad4a4391eeab773df739032526f389'
  says: its only transceiver is the Wormhole transceiver
  for:
  - what
  - evidence-1
- id: approved
  source: '0x787d5f8da961e4911f39e3a67b22271be32adf00'
  file: ManagerBase.sol
  line: 156
  has: if (!isMessageApproved(digest)) {
  says: a transfer runs only once the message is approved by enough transceivers
  for:
  - what
  - evidence-1
- id: unlock
  source: '0x787d5f8da961e4911f39e3a67b22271be32adf00'
  file: NttManager.sol
  line: 527
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: in locking mode the manager transfers the token it holds to the recipient
  for:
  - what
  - evidence-1
  - justification
- id: upgrade
  source: '0x787d5f8da961e4911f39e3a67b22271be32adf00'
  file: ManagerBase.sol
  lines:
  - 306
  - 308
  has: function upgrade(address newImplementation) external onlyOwner { _upgrade(newImplementation); }
  says: the owner can upgrade the manager
  for:
  - upgradeable
  - notes
- id: owner
  call: '0x2e65520ff593b583a2e5895174ef7f40f78a90bd'
  fn: owner()(address)
  is: '0x7f2f87b0efc66fea0b7c30c61654e53c37993666'
  says: the manager's owner is 0x7f2f87b0, who can upgrade and reconfigure it
  for:
  - admin
  - notes
- id: t-core
  call: '0xfad96a1b1dad4a4391eeab773df739032526f389'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-2
- id: t-mgr
  call: '0xfad96a1b1dad4a4391eeab773df739032526f389'
  fn: nttManager()(address)
  is: '0x2e65520ff593b583a2e5895174ef7f40f78a90bd'
  says: the transceiver delivers to this manager
  for:
  - notes
- id: queued
  source: '0x787d5f8da961e4911f39e3a67b22271be32adf00'
  file: NttManager.sol
  line: 260
  has: _mintOrUnlockToRecipient(digest, queuedTransfer.recipient, queuedTransfer.amount, false);
  says: a transfer queued by the inbound rate limit is paid out later
  for:
  - notes
- id: t-verify
  source: '0x1fdc6cc8d2fcf1113e5a8df3a4671a0523367323'
  file: WormholeTransceiver.sol
  line: 250
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-2
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - notes
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

This Wormhole NTT manager holds about 363.79 million AVAIL locked for transfers to other chains and pays them out on a transfer message from its one Wormhole transceiver. Wormhole accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys can release them.

## Evidence

- The [manager](https://etherscan.io/address/0x787d5f8da961e4911f39e3a67b22271be32adf00#code) runs in locking mode and pays a recipient once one transceiver approves the transfer message.
- Its [transceiver](https://etherscan.io/address/0x1fdc6cc8d2fcf1113e5a8df3a4671a0523367323#code) accepts a message only after the [Wormhole core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers 13 of 19 guardian signatures with ECDSA.
- It holds about 363.79 million [AVAIL](https://etherscan.io/token/0xeeb4d8400aeefafc1b2953e0094134a887c76bd8?a=0x2e65520ff593b583a2e5895174ef7f40f78a90bd).

## Reviewer notes

### Mechanism

The transceiver's receiveMessage calls wormhole.parseAndVerifyVM and delivers the payload to the manager, which records the attestation. getThreshold() is 1 and getTransceivers() lists only this transceiver, so one Wormhole message approves a transfer. executeMsg then calls _mintOrUnlockToRecipient, which in locking mode (getMode() 0) transfers the token from the manager's balance to the recipient in the message. Transfers above the inbound rate limit are queued and can be completed after the limit's duration, so the limit delays a drain but does not stop it. The core bridge accepts a message when signatures from 13 of the 19 current guardians recover with ecrecover; it is upgraded only by guardian messages (see its card). The manager's owner can upgrade it or add transceivers and raise the threshold, which is the fix once a post-quantum verifier exists.

### Checks

- eth_getCode at block 26,600,000: 209 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x787d5f8da961e4911f39e3a67b22271be32adf00
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0x2e65520ff593b583a2e5895174ef7f40f78a90bd: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x787d5f8da961e4911f39e3a67b22271be32adf00: verified, name NttManager
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found as an emitter of Wormhole messages on Ethereum in six 1,000-block windows of the core bridge's logs, between blocks 26,149,001 and 26,600,000; its transceiver's nttManager() names this address.
- The verifier itself is carded (wormhole-98f3c9e6); this entry covers a contract holding money behind it.
- Rated MEDIUM like the LayerZero lockbox adapters: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
