---
id: gravity-b564ac22-validator-signatures
format: 2
title: 'Umee''s Gravity bridge pays out on validator keys a quantum computer could forge'
status: candidate
severity: MEDIUM
justification: Forged validator keys release every locked token; the fix is a new contract the validators move funds to.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c"
  name: "Gravity"
  project: umee
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c#code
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
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum validator signatures and have the validators move the tokens to it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  line: 1299
  has: return _signer == ECDSA.recover(messageDigest, _sig.v, _sig.r, _sig.s);
  says: each validator signature is checked with ECDSA against the validator's address
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  line: 1368
  has: if (cumulativePower > _powerThreshold) {
  says: the signing validators' power must pass the threshold
  for:
  - what
  - evidence-1
- id: threshold
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  line: 1209
  has: uint256 constant constant_powerThreshold = 2863311530;
  says: the threshold is a constant, two thirds of the total power 2^32
  for:
  - what
- id: payout
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  line: 1565
  has: IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);
  says: submitBatch transfers the signed amounts to the signed destinations
  for:
  - what
  - evidence-1
  - justification
  - whose
- id: logic
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  lines:
  - 1667
  - 1668
  has: _args.logicContractAddress,
  says: a signed logic call transfers the listed amounts of held tokens to the contract the validators name
  for:
  - action
  - justification
  - evidence-2
- id: rotate
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  line: 1455
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset installs the next validator set signed by the current one
  for:
  - evidence-2
  - notes
- id: cosmos
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  line: 1479
  has: It is approved by the current Cosmos validator set.
  says: the signers are the validators of a Cosmos chain
  for:
  - what
  - action
- id: gravityid
  call: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  fn: state_gravityId()(bytes32)
  is: '0x756d65652d310000000000000000000000000000000000000000000000000000'
  says: the contract's id is the text umee-1, which names the chain
  for:
  - project
- id: deposit
  source: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  file: Gravity.sol
  line: 1693
  has: function sendToCosmos(
  says: users lock tokens here to bridge them to Cosmos
  for:
  - whose
- id: batchtx
  tx: '0xdb44daa67c0d8664ebcca341760e4d979865b3c3ddc765f0332729ffa2ff4ff1'
  to: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  ok: true
  says: the last updateValset, at block 17,478,703, carried validator signatures
  for:
  - evidence-3
  - notes
- id: lastevent
  call: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  fn: state_lastEventNonce()(uint256)
  is: '1673'
  says: no deposit, batch, valset update or logic call since block 17,478,703
  for:
  - notes
- id: lasteventprev
  call: '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  fn: state_lastEventNonce()(uint256)
  at: 17478702
  is: '1672'
  says: the last event is the one at block 17,478,703
  for:
  - notes
- id: gbumee
  call: '0xc0a4df35568f116c370e6a6a6022ceb908eeddac'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c'
  is: '115792089237316195423570985008687907853269984665640564039457583818932924204993'
  says: the bridge holds the whole pre-minted GB-UMEE supply but the 188,980,205.434942 UMEE in circulation
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, quorum, threshold and payout show batches pay on ECDSA signatures of two thirds of power; logic backs the fix; no other card"
  claims: "9d1e9740c2dd63f392bc7b18ca6e66ef9972ef5df9188864f68d4fbd1f5b7f6f"
related:
- gravity-a4108aa1-validator-signatures
---

## What happens

This Gravity bridge for the Umee chain pays out locked tokens, or installs a new validator set, when Umee validators holding over two thirds of the power sign with ECDSA keys. It holds nothing priced today; whatever reaches it can be taken by forging those keys.

## Evidence

- [checkValidatorSignatures](https://etherscan.io/address/0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c#code) recovers each signature with ECDSA and needs two thirds of the power before a batch pays out.
- The [contract](https://etherscan.io/address/0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c#code) has no owner or upgrade; only a validator-signed logic call can move the tokens to a new contract.
- Validators signed [valset updates](https://etherscan.io/tx/0xdb44daa67c0d8664ebcca341760e4d979865b3c3ddc765f0332729ffa2ff4ff1) here until 2023, so their public keys are on chain.

## Reviewer notes

### Mechanism

submitBatch checks the supplied valset against state_lastValsetCheckpoint, then checkValidatorSignatures over the batch hash (gravityId, "transactionBatch", amounts, destinations, fees, nonce, token, timeout) and safeTransfers the amounts to the destinations (line 1565). checkValidatorSignatures sums power over signatures that verifySig accepts (plain ECDSA on the eth_sign digest, line 1299) until it passes constant_powerThreshold (2,863,311,530, two thirds of 2^32). updateValset uses the same check to install a new checkpoint (line 1455), so a forged quorum can take the bridge over for good. submitLogicCall (from line 1590) sends any held token to a logic contract the validators sign for, which is also how the validators could move the funds to a post-quantum contract. The contract has no owner, pause or upgrade path. It is a copy of Gravity Bridge's contract deployed for Umee (gravityId umee-1).

### Checks

- eth_getCode at block 26,598,000: 13,549 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0xb564ac229e9d6040a9f1298b7211b9e79ee05a2c: verified, name Gravity
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source (Gravity.sol) in full for owner, pause and upgrade functions: none.
- Ruled out: a non-ECDSA signer path: verifySig is ECDSA only.
- Not in use: no successful transaction to it after block 17,478,703 (XATU, to_address); 845 deposits, 200 batches and 618 valset updates before that. Filed because an address that holds nothing is filed like any other.
- Value: the header's $0 covers ETH and priced tokens; unpriced tokens were not read.
- Rated MEDIUM, not CRITICAL: the verification is immutable, but the validators can move the funds with a signed logic call, so a fix is a new deployment plus action by the Umee chain (several parties).
- No other card or review row on this address.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: reviewed for #1273: a retired copy unless its unburned GB-UMEE supply counts as use; left a candidate with that question.
- 2026-12-10: read again for #1403 from verified source: source checks pass; left a candidate with two narrower questions.

### Questions

- In use or retired (a ruling): the bridge has had no event since block 17,478,703, but it still holds all of the GB-UMEE supply (0xc0a4df35) except the 188,980,205 tokens in circulation, which are redeemable only through it. Does that make it an address in use?
- If it is kept, who can fix it: the code is immutable and only a logic call signed by the validator set stored in 2023 moves the tokens. Whether that set can still sign is not established; if not, step 4 of the rubric rates it above MEDIUM, which needs a reader of another model family.
