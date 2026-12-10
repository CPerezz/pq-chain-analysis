---
id: channelhub-1a2f7501-signature-rechecked
format: 2
title: ChannelHub users lose node-signed channel states if the node takes real code
status: confirmed
severity: CRITICAL
justification: Users rely on node-signed states off chain; the fixed node's signature is checked only when they
  submit one.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  name: ChannelHub
  project: nitrolite
  code: verified
  code_url: https://etherscan.io/address/0x1a2f750170474d4c54f8d318d9d4343588b4c4d1#code
  copies: 1
value:
  usd: 200
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: funds-loss
action: Keep NODE 0xbffaa37e free of real code until its channels close and users move to a hub that can ask the
  node another way.
evidence_level: source
checks:
- id: node-sig
  source: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  file: src/ChannelHub.sol
  line: 1019
  has: _validateSignature(channelId, state, nodeSigData, NODE, nodeValidator);
  says: every submitted state needs the node's signature, checked against NODE
  for:
  - evidence-1
  - justification
  - what
- id: node-fixed
  source: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  file: src/ChannelHub.sol
  line: 191
  has: address public immutable NODE;
  says: NODE is an immutable
  for:
  - action
  - evidence-1
  - justification
- id: checkpoint
  source: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  file: src/ChannelHub.sol
  lines:
  - 620
  - 624
  has: _validateSignatures(channelId, candidate, def.user, def.approvedSignatureValidators);
  says: checkpointChannel needs both signatures
  for:
  - what
- id: challenge-stored
  source: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  file: src/ChannelHub.sol
  lines:
  - 654
  - 680
  has: _validateChallengerSignature(channelId, candidate, sigData, validator, user, challengerIdx);
  says: a challenge at the stored version needs only the challenger's signature
  for:
  - what
  - whose
- id: close-timeout
  source: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  file: src/ChannelHub.sol
  lines:
  - 698
  - 703
  has: _nonRevertingPushFunds(user, prevState.homeLedger.token, prevState.homeLedger.userAllocation);
  says: after the challenge timeout the channel closes on the stored state
  for:
  - what
  - whose
- id: default-ecdsa
  call: '0x98de11a97fdc08d057fc9ab310864655c49bbf8e'
  data: '0x600109bb01fd5d2556bcfb980d5ecda793708511519897637a79722e12650a81210ed10a000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000bffaa37e34fb9aa11b23eb6cc939abbb45d6ccb6000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a78f800ddb7b1248529b068454958403af07b231efcc644dcbb90fa8cd0708400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415340f88e07f2b77cb48c1abdd24de38caf85225460ea26b24df550195ef1cf23232fbd386e51befff953ca6ebd4c6eee504b8148ec35b13f82b39efd418e78d81c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the default validator accepts the node's stored signature for NODE, an account without code
  for:
  - evidence-2
  - justification
  - what
- id: node-eoa
  code: '0xbffaa37e34fb9aa11b23eb6cc939abbb45d6ccb6'
  is: empty
  says: NODE has no code at the block
  for:
  - action
  - evidence-2
- id: node-set
  call: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  fn: NODE()(address)
  is: '0xbffaa37e34fb9aa11b23eb6cc939abbb45d6ccb6'
  says: the node address
  for:
  - action
- id: open
  call: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  fn: getOpenChannels(address)(bytes32[])
  args:
  - '0x318cf14cee1bd37a036d6ef07c51ca8a1ff3728b'
  is:
  - '0x0175e17ea0b8eb750820f75894bbe6530ac77855eafc5912a9edd1696e0e9a9a'
  - '0x01fd5d2556bcfb980d5ecda793708511519897637a79722e12650a81210ed10a'
  - '0x018f4ee4941d1f1e3bbc2a799f356441fd96bd1a7ef5e7d9b0555f9ba28905e6'
  says: three channels of one user are open
  for:
  - what
- id: hub-passes-node
  source: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  file: src/ChannelHub.sol
  lines:
  - 1017
  - 1019
  has: _validateSignature(channelId, state, nodeSigData, NODE, nodeValidator);
  says: the hub asks any validator to check the node's signature against NODE
  for:
  - evidence-2
- id: v1-ecrecover
  bytecode: '0x8c00e739b9d22103774cb32b21a203f6de31a2cc'
  has: 60015afa
  says: validator 1 calls the ecrecover precompile (PUSH1 0x01 GAS STATICCALL)
  for:
  - evidence-2
- id: v1-no-1271
  bytecode: '0x8c00e739b9d22103774cb32b21a203f6de31a2cc'
  has: 1626ba7e
  absent: true
  says: validator 1 has no ERC-1271 selector
  for:
  - evidence-2
- id: team
  source: '0x1a2f750170474d4c54f8d318d9d4343588b4c4d1'
  file: src/ChannelHub.sol
  line: 31
  has: 'Main contract implementing the Nitrolite state channel protocol'
  says: the source names the Nitrolite state channel protocol
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: ChannelHub: users hold channel states co-signed by the immutable NODE and submit them to deposit,
    withdraw, checkpoint or close; the hub asks the state''s validator to check the node''s signature against NODE.
    If NODE takes real code those states stop verifying and a user can only close on the stored state. PQ-15, CRITICAL:
    no update path (a new node validator needs NODE''s own signature). Refuter was unsure because all three open
    channels also approve validator 1 (0x8c00e739, unverified). Reader read its 2,438-byte runtime: one STATICCALL,
    to the ecrecover precompile, no SLOAD, no other CALL, no ERC-1271 selector; stateless and asked to check against
    NODE, it can accept a node signature only by recovering NODE. Evidence-2 now covers both validators, with checks
    hub-passes-node, v1-ecrecover and v1-no-1271.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project nitrolite: src/ChannelHub.sol line 31 names the Nitrolite state channel protocol it implements; all other checks pass."
  claims: "f1cc415ddf93d1f668564e1a068b70a595a82768f513346929ecf0f3dc950d34"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: nitrolite: ChannelHub.sol:31 reads \"Main contract implementing the Nitrolite state channel protocol\"; all 13 checks and the header facts hold on the node"
  claims: "f14a1f03d875613c5e3a28c290f3e73d0053fb8602fdef4377f4377a6689796a"
related: []
---

## What happens

Users of this hub hold channel states co-signed by its node and submit them on chain to deposit, withdraw, checkpoint or close. If the node account takes real code, those states stop verifying; a user can only challenge with the stored state and close on it. Three channels are open at the block.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x1a2f750170474d4c54f8d318d9d4343588b4c4d1#code) checks the node's signature on every submitted state against the immutable NODE.
- Both [validators](https://etherscan.io/address/0x8c00e739b9d22103774cb32b21a203f6de31a2cc#code) the open channels approve accept a node signature only by ECDSA recovery: no state, no ERC-1271.

## Reviewer notes

### Mechanism

_validateSignatures (ChannelHub.sol 1008-1020) checks the user's and then the node's signature on each submitted state through the validator named by the signature's first byte; the node's is matched against NODE, an immutable set in the constructor (lines 191, 238-243). The default validator (0x98de11a9, unverified) returns success for the node's stored signature on channel 0x01fd5d25 with participant NODE, which has no code, so it recovers the node's address by ECDSA; once NODE has real code it no longer can. createChannel, depositToChannel, withdrawFromChannel, checkpointChannel, closeChannel's cooperative path and challengeChannel with a newer version all call _validateSignatures. A user is left with challengeChannel at the stored version (only the challenger's signature, line 680) and closeChannel after the timeout (lines 698-703), which pays the stored allocation; newer node-signed states are lost. At the block user 0x318cf14c has three open channels (USDT, USDC and a third token) whose stored states give the user the whole locked amount.

### Checks

- Team: line 31 of src/ChannelHub.sol in the verified source reads "Main contract implementing the Nitrolite state channel protocol".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the final ERC-1271 selector 0x1626ba7e is absent from the default validator's bytecode, and the hub never asks NODE itself.
- Ruled out: a new validator for the node: registerNodeValidator needs NODE's ECDSA signature, and each channel's approved validators are fixed in its definition.
- Ruled out: the node taking back without migrating: a node challenge with an older state is answered by the user with the newer co-signed one before the timeout.
- Ruled out: the reverse direction: a user moving to real code voids user signatures the node holds; that puts the node's own money at stake.
- Ruled out: Validator 1 (0x8c00e739, approved by all three open channels, unverified): its 2,438-byte runtime has one STATICCALL, to the ecrecover precompile, no SLOAD, no other CALL and no ERC-1271 selector. Stateless and asked by the hub to check the node's signature against NODE, it can accept one only by recovering NODE's address (reader's disassembly).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
