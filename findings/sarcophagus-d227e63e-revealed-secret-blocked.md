---
id: sarcophagus-d227e63e-revealed-secret-blocked
format: 2
title: Whoever blocks an archaeologist's revealed key can take half its bond
status: confirmed
severity: LOW
justification: Blocking an on-time unwrap lets anyone clean up for half the bond; the owner can upgrade, and the contract is dormant.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd227e63e7d74ba0374e1d5b2479666b21ba7811c"
  name: "Sarcophagus"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd227e63e7d74ba0374e1d5b2479666b21ba7811c#code
  proxy_of: "0x6d7773494eeab3ff6437bcfec407772771098be8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x470260f12967c838cf32fe0d18d919d09fac57dc"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the key check in unwrapSarcophagus with one that does not use ecrecover, or stop new sarcophagi, before EIP-8151 activates.
evidence_level: source
checks:
- id: unwrap-public
  source: "0x6d7773494eeab3ff6437bcfec407772771098be8"
  file: Sarcophagus.sol
  lines: [2306, 2317]
  has: "function unwrapSarcophagus(bytes32 identifier, bytes32 privateKey)"
  says: anyone may send the archaeologist's private key to unwrap a sarcophagus
  for: [what, evidence-1]
- id: unwrap-checks-key
  source: "0x6d7773494eeab3ff6437bcfec407772771098be8"
  file: Sarcophagus.sol
  lines: [1552, 1563]
  has: "PrivateKeys.keyVerification("
  says: unwrapping needs, within the resurrection window, the key whose public key the sarcophagus stores
  for: [what, evidence-1]
- id: key-via-ecrecover
  source: "0x6d7773494eeab3ff6437bcfec407772771098be8"
  file: Sarcophagus.sol
  lines: [1063, 1078]
  has: "bytes32(mulmod(uint256(scalar), x1, m))"
  says: the key is checked with ecrecover as key times G, compared with the public key's address
  for: [what, evidence-1, justification]
- id: cleanup-anyone
  source: "0x6d7773494eeab3ff6437bcfec407772771098be8"
  file: Sarcophagus.sol
  lines: [1700, 1730]
  has: "splitSend(data, paymentAddress, sarc, sarcoToken);"
  says: after the window anyone may clean up a sarcophagus that was not unwrapped
  for: [what, evidence-2, justification]
- id: half-to-caller
  source: "0x6d7773494eeab3ff6437bcfec407772771098be8"
  file: Sarcophagus.sol
  lines: [1164, 1165]
  has: "sarcoToken.transfer(paymentAddress, halfToSender);"
  says: cleaning up pays half of the archaeologist's cursed bond to an address the caller names
  for: [what, evidence-2, justification]
- id: real-unwrap
  tx: "0x15ba3ef8ac9944ece14876061c21c979ce74e531c041162b439d54609160c3a3"
  to: "0xd227e63e7d74ba0374e1d5b2479666b21ba7811c"
  ok: true
  says: an archaeologist unwrapped a sarcophagus through this path in 2021
  for: [notes]
- id: sarco-held
  call: "0x7697b462a7c4ff5f8b55bdbc2f4076c2af9cf51a"
  fn: balanceOf(address)(uint256)
  args:
  - "0xd227e63e7d74ba0374e1d5b2479666b21ba7811c"
  is: "1311654104024000000000"
  says: the contract holds about 1,312 SARCO, archaeologists' bonds and embalmers' fees
  for: [whose, notes]
- id: sarcophagi
  call: "0xd227e63e7d74ba0374e1d5b2479666b21ba7811c"
  fn: sarcophagusCount()(uint256)
  is: 31
  says: 31 sarcophagi were created here
  for: [notes]
- id: admin-owner
  call: "0x470260f12967c838cf32fe0d18d919d09fac57dc"
  fn: owner()(address)
  is: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
  says: the proxy's admin contract belongs to 0xae9b1027, the account that also owns the Sarcophagus V2 diamond
  for: [admin, action, justification]
- id: admin-owner-live
  nonce: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
  min: 1
  says: that account has sent transactions
  for: [action, justification]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled by the re-run checks: the key check is ecrecover (Sarcophagus.sol 1063-1078) and cleanUpSarcophagus pays half the bond to the caller (1164-1165)"
  claims: "1fc5c0fd3e8dfefb6376d927a4a36443ca2709045aff8883047fcd6d98487b05"
related: []
---

## What happens

An archaeologist unwraps a sarcophagus here by sending its private key, checked with ecrecover. Under EIP-8151 with
EIP-7851, whoever sees that key first can give its address code: the unwrap then fails for good, and after the window
anyone can clean up and take half the archaeologist's bond.

## Evidence

- [The verified source](https://etherscan.io/address/0x6d7773494eeab3ff6437bcfec407772771098be8#code) checks an
  unwrap's key as `ecrecover(0, v, gx, key·gx)` against the address of the archaeologist's stored public key.
- [cleanUpSarcophagus](https://etherscan.io/address/0x6d7773494eeab3ff6437bcfec407772771098be8#code) is open to anyone
  after the window and pays half the cursed bond of a sarcophagus that was not unwrapped to the caller.

## Reviewer notes

### Mechanism

This is the first Sarcophagus (V1, before the diamond). `unwrapSarcophagus` is open to anyone and pays the
archaeologist's payment address; it requires the resurrection window (line 1553) and
`PrivateKeys.keyVerification(privateKey, sarc.archaeologistPublicKey)`, which computes
`ecrecover(0, 27 or 28, gx, key·gx mod n)` and compares it with the address of the stored public key (lines
1063-1078). The key in the transaction is the private key of that address. Under EIP-7851 whoever sees it gives the
address `0xef0101||delegate` (one 7702 authorization signed with the key, one call), and from then on EIP-8151's
`ecrecover` returns nothing and the unwrap reverts `!privateKey`. The key is public anyway once sent, so the payload
still opens off chain; on chain the sarcophagus stays open, and after the window `cleanUpSarcophagus` (any caller)
pays half the cursed bond to the caller's address and the other half, the bounty and the digging fee to the
embalmer (lines 1146-1177). So the blocker can collect half the bond itself.

### Checks

- Block 26,588,000: 31 sarcophagi, 23 still open, all past their windows (read with `sarcophagus(bytes32)`), so none
  can be unwrapped now; a new one can still be created. The proxy's admin belongs to the owner of the V2 diamond.
- Activity: no transaction in the 90 days to the block; the last sarcophagus was created on 2021-10-20 and the last
  call was in January 2023 (Blockscout). SARCO is not one of the priced tokens, so `value.usd` is 0.
- Found among the callers of `ecrecover` with hash 0 in the study's corpus (blocks 2.4M to 24.7M): 7 such calls.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)).
