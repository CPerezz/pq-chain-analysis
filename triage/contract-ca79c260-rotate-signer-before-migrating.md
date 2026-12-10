---
id: contract-ca79c260-rotate-signer-before-migrating
format: 2
title: Heartbeat contract stops if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can upgrade the contract first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xca79c2600079f555d7b02808b14a341f14714454"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xca79c2600079f555d7b02808b14a341f14714454#code
  proxy_of: "0x5e461f1045e9023871abda40c8243631a1ef6f6b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade to logic that trusts another heartbeat signer before the current signer's account takes real code.
evidence_level: trace
checks:
- id: impl-slot
  storage: '0xca79c2600079f555d7b02808b14a341f14714454'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005e461f1045e9023871abda40c8243631a1ef6f6b'
  says: the contract's EIP-1967 slot names the logic 0x5e461f10
  for:
  - what
- id: signer
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  data: '0xe9e974b8'
  is: '0x0000000000000000000000001d77d1461c642829ddb058747848e840f275d2bf'
  says: the contract stores one heartbeat signer, 0x1d77...d2bf
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x1d77d1461c642829ddb058747848e840f275d2bf'
  is: empty
  says: the signer is a plain account today
  for:
  - justification
- id: beat-tx
  tx: '0xbdaaf2d20b97b75e345b2443a405402b38a0bafdb9eb75f44086a896797d7d75'
  to: '0xca79c2600079f555d7b02808b14a341f14714454'
  ok: true
  says: a heartbeat through 0xb1d7d0f1 succeeded; its trace recovers 0x1d77...d2bf with ecrecover
  for:
  - what
  - evidence-1
- id: last-beat
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  fn: lastHeartbeatBlock()(uint64)
  is: 26589507
  says: the last heartbeat landed 493 blocks before the block
  for:
  - what
  - notes
- id: upgrade-owner
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x5e461f1045e9023871abda40c8243631a1ef6f6b'
  - 0x
  from: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
  is: []
  says: the owner can upgrade the logic
  for:
  - justification
  - action
  - evidence-2
- id: owner
  call: '0xca79c2600079f555d7b02808b14a341f14714454'
  fn: owner()(address)
  is: '0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28'
  says: the owner is 0x6a9c...ff28
  for:
  - evidence-2
- id: list-impl-1-no-ref
  bytecode: '0x2270a342162a2c1a186eb6e5e67d6a67d1500c35'
  has: ca79c2600079f555d7b02808b14a341f14714454
  absent: true
  says: the first registered address's implementation never embeds the heartbeat contract's address
  for:
  - notes
- id: list-impl-2-no-ref
  bytecode: '0x950032a28cc5d62be16d1b114dcd791b0f100055'
  has: ca79c2600079f555d7b02808b14a341f14714454
  absent: true
  says: the second registered address's implementation never embeds the heartbeat contract's address
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract records a heartbeat that one stored signer key signs with ECDSA and a keeper submits. If the signer's
account takes real code, heartbeats stop until the owner upgrades the contract. An EIP-7702 delegation keeps
working.

## Evidence

- A [heartbeat](https://etherscan.io/tx/0xbdaaf2d20b97b75e345b2443a405402b38a0bafdb9eb75f44086a896797d7d75) recovers the stored signer 0x1d77...d2bf with ecrecover.
- The owner 0x6a9c...ff28 can upgrade the [contract](https://etherscan.io/address/0xca79c2600079f555d7b02808b14a341f14714454#code).

## Reviewer notes

### Mechanism

The address is a UUPS proxy for unverified logic 0x5e461f10. Selector 0xb1d7d0f1 (block number, timestamp,
signature) recovers a signer with ecrecover, compares it with the signer behind getter 0xe9e974b8 and writes
lastHeartbeatBlock. The owner manages a list of two addresses (0x617838de adds, 0x3542f65a removes) and can
upgrade. No setter for the heartbeat signer was found. Under EIP-8151 a signer whose account has real code is not
recovered.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x5e461f1045e9023871abda40c8243631a1ef6f6b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28
- Sourcify/Blockscout for 0xca79c2600079f555d7b02808b14a341f14714454: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5e461f1045e9023871abda40c8243631a1ef6f6b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing; signer has no code; keeper 0x7dc4...f468 (nonce 49) sent six heartbeats in the last 20,000 blocks.
- Read from the callTracer trace of 0xbdaaf2d2 and the decompiled logic; the decompiled code is not added under code/.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and a trace (task #558, row 108).
- 2026-12-10: read the registered list (getter 0xd049bb53) and both implementations; no static reader of the heartbeat; question narrowed. parithosh:01a25b36-9d47 (Zhipu (GLM)).

### Questions

- What reads lastHeartbeatBlock, and what happens when heartbeats stop? The two registered addresses are proxies; neither their proxy code nor their implementations embed the heartbeat contract's address or its getter, so no static reader was found. Whether a reader passes the address in dynamically is unread.
