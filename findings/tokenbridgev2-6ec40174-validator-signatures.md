---
id: tokenbridgev2-6ec40174-validator-signatures
format: 2
title: Tellor's token bridge pays TRB on validator keys a quantum computer can forge
status: confirmed
severity: MEDIUM
justification: "Forged Tellor Layer signatures release the bridge's TRB; the fix needs a new verifier and a Layer change."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  name: "TokenBridgeV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ec401744008f4b018ed9a36f76e6629799ee50e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1236
  last: 2026-12-08
impact: funds-loss
action: Move the bridge to a data bridge that checks post-quantum validator signatures; new ECDSA keys do not help.
evidence_level: source
checks:
- id: withdraw-verifies
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: TokenBridgeV2.sol
  line: 284
  has: "_verifyWithdraw(_attestData, _valset, _sigs, _withdrawId);"
  says: withdrawFromLayer first verifies the withdrawal attestation
  for: [what, evidence-1]
- id: data-bridge-call
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: TokenBridgeV2.sol
  line: 395
  has: "dataBridge.verifyOracleData(_attestData, _valset, _sigs);"
  says: the verification is the data bridge's check of validator signatures
  for: [what, evidence-1]
- id: pays
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: TokenBridgeV2.sol
  line: 307
  has: "require(token.transfer(_recipient, _amountConverted), \"TokenBridgeV2: transfer failed\");"
  says: a verified withdrawal is paid in TRB to the recipient in the attestation
  for: [what, evidence-1]
- id: data-bridge
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: dataBridge()(address)
  is: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  says: the data bridge the token bridge trusts at the block
  for: [what, evidence-2]
- id: ecdsa
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: TellorDataBridge.sol
  line: 559
  has: "(address _recovered, RecoverError error, ) = tryRecover(_digest, _sig.v, _sig.r, _sig.s);"
  says: each validator signature is recovered with ECDSA
  for: [what, evidence-2]
- id: power
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: TellorDataBridge.sol
  line: 522
  has: "if (_cumulativePower < _powerThreshold) {"
  says: the signers' power must reach the threshold
  for: [what, evidence-2]
- id: threshold
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: powerThreshold()(uint256)
  is: 51350
  says: the power threshold at the block
  for: [notes]
- id: trb
  call: "0x88df592f8eb5d7bd38bfef7deb0fbc02cf3778a0"
  fn: balanceOf(address)(uint256)
  args: ["0x6ec401744008f4b018ed9a36f76e6629799ee50e"]
  is: 98132692806538019785147
  says: the bridge holds 98,132.69 TRB
  for: [what, whose, evidence-3]
- id: limit
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: withdrawLimit()(uint256)
  is: 4910762225743567655924
  says: about 4,910 TRB can leave in the current period
  for: [notes, evidence-3]
- id: refreshed-limit
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: TokenBridgeV2.sol
  lines: [362, 369]
  has: "withdrawLimitRecord = _tokenBalance / WITHDRAW_LIMIT_DENOMINATOR;"
  says: each refreshed withdrawal allowance depends on the remaining balance
  for: [what, notes]
- id: unpaused
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: bridgeState()(uint8)
  is: 0
  says: the bridge is not paused at the block
  for: [what]
- id: update-role
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: TokenBridgeV2.sol
  line: 254
  has: "_roleRestricted(keccak256(\"UPDATE_DATA_BRIDGE\"));"
  says: one role can swap the data bridge, only while the bridge is paused
  for: [action, justification, notes]
- id: role-holder
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: roles(bytes32)(address)
  args: ["0x61c08974f3a485abfc299d4c7dcc59a1882e543488d02e2473a15673c23a2664"]
  is: "0xf1406561d1ef6dada0d3358f95316473c84dc493"
  says: the role's holder at the block
  for: [notes]
- id: withdraw-tx
  tx: "0x0b2c5eeab79ed8278a7e6aea6038c88bdc6858b0a6a00d51da4782db7ce2e07e"
  to: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  ok: true
  says: a withdrawal with validator signatures succeeded in the window, so their public keys are on chain
  for: [evidence-1, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source ties TRB withdrawals to threshold ECDSA attestations; pinned reads confirm the trusted verifier, holdings and unpaused bridge, and no duplicate is listed."
  claims: "1706148410c56e991b2f7d674b22163c1da593603f7c86f410f81e61fc054062"
related: []
---

## What happens

Tellor's token bridge pays TRB withdrawn from Tellor Layer when Layer validators holding enough power sign the
withdrawal with ECDSA keys. It holds 98,132 TRB. A quantum computer that recovers those keys signs false withdrawals
and drains it subject to limits based on its remaining balance.

## Evidence

- In the [verified source](https://etherscan.io/address/0x6ec401744008f4b018ed9a36f76e6629799ee50e#code), withdrawFromLayer verifies the attestation through the data bridge, then pays TRB; [withdrawals](https://etherscan.io/tx/0x0b2c5eeab79ed8278a7e6aea6038c88bdc6858b0a6a00d51da4782db7ce2e07e) carry the signatures.
- The [data bridge](https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code) recovers each validator signature with ECDSA and sums their power against a threshold.
- The [bridge](https://etherscan.io/address/0x6ec401744008f4b018ed9a36f76e6629799ee50e) holds 98,132.69 TRB at the block.

## Reviewer notes

### Mechanism

withdrawFromLayer (TokenBridgeV2.sol 275-310) runs _verifyWithdraw (284, 379-396): query id, age under 12 hours, then
dataBridge.verifyOracleData (395). TellorDataBridge checks the valset hash against its checkpoint, then
_checkValidatorSignatures (496-524) recovers each signature over sha256(digest) with ECDSA (_verifySig, 553-563) and
requires cumulative power to reach powerThreshold (522). The bridge then pays TRB (307), up to withdrawLimit per
period; the rest waits as claimable. The same signatures update the validator set, so forged keys can also install a
set of the attacker's. Fix: the UPDATE_DATA_BRIDGE role (0xf140...c493) can swap the data bridge, but only while the
bridge is paused (254-259), which takes a burned tribute and the sub guardian's approval; a post-quantum data bridge
also needs Tellor Layer validators to sign with a new scheme. Rated MEDIUM: funds-loss, fixed by a new deployment and
a chain change.

### Checks

- At block 26,588,000: dataBridge, bridgeState 0, withdrawLimit, TRB balance, the role holder, the power threshold.
- Value: TRB is not priced by the tool, so the header shows $0; the balance is in the card and its checks.
- Activity: calls to the bridge in XATU traces of the 90 days to the block (226 withdrawFromLayer).
- The data bridge also serves an unverified oracle consumer 0x5526...a8fe5; not read.

### History

- 2026-12-09: found on issue 324 (foreign validator signatures checked on Ethereum) and filed at block 26,588,000.
