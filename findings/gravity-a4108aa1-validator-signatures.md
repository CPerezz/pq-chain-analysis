---
id: gravity-a4108aa1-validator-signatures
format: 2
title: Gravity Bridge pays out on validator keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged validator keys release every locked token; the fix is a new contract the validators move funds to.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906"
  name: "Gravity"
  project: gravity-bridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 9515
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
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  line: 161
  has: return _signer == ECDSA.recover(messageDigest, _sig.v, _sig.r, _sig.s);
  says: each validator signature is checked with ECDSA against the validator's address
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  line: 230
  has: if (cumulativePower > _powerThreshold) {
  says: the signing validators' power must pass the threshold
  for:
  - what
  - evidence-1
- id: threshold
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  line: 71
  has: uint256 constant constant_powerThreshold = 2863311530;
  says: the threshold is a constant, two thirds of the total power 2^32
  for:
  - what
- id: payout
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  line: 427
  has: IERC20(_tokenContract).safeTransfer(_destinations[i], _amounts[i]);
  says: submitBatch transfers the signed amounts to the signed destinations
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: logic
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  lines:
  - 529
  - 530
  has: _args.logicContractAddress,
  says: a signed logic call sends any amount of held tokens to a contract the validators name
  for:
  - action
  - justification
  - evidence-2
- id: rotate
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  line: 317
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: updateValset installs the next validator set signed by the current one
  for:
  - evidence-2
  - notes
- id: cosmos
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  line: 341
  has: It is approved by the current Cosmos validator set.
  says: the signers are the validators of a Cosmos chain
  for:
  - what
  - action
- id: gravityid
  call: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  fn: state_gravityId()(bytes32)
  is: '0x677261766974792d6272696467652d6d61696e6e657400000000000000000000'
  says: the contract's id is the text gravity-bridge-mainnet, which names the team
  for:
  - project
- id: deposit
  source: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  file: Gravity.sol
  line: 555
  has: function sendToCosmos(
  says: users lock tokens here to bridge them to Cosmos
  for:
  - whose
- id: batchtx
  tx: '0x424958f477656064f4cfb14adb2a623714699e5d82920d4e7e3fa74ee607f370'
  to: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  ok: true
  says: a submitBatch carrying validator signatures succeeds days before the block
  for:
  - evidence-3
  - notes
- id: valsetnonce
  call: '0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906'
  fn: state_lastValsetNonce()(uint256)
  is: '3094'
  says: the validator set is still being rotated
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
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, quorum, threshold and payout show batches pay on ECDSA signatures of two thirds of power; logic backs the fix; other cards are other patterns"
  claims: "218a33bf59a4a5cd7a5b8a32184492c6f6448ea59cb5be328e3f5331888e8086"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig is ECDSA only (Gravity.sol:161); submitBatch, updateValset and submitLogicCall need over constant_powerThreshold (line 71) of valset power; no owner, pause or upgrade"
  claims: "8c740c3319a412f54f5d8b65403f626466e6dc2636fd9a88a944742498f3c224"
related:
- gravity-a4108aa1-rotate-signer-before-migrating
- gravity-a4108aa1-sender-gas-limits
---

## What happens

Gravity Bridge pays out locked tokens, or installs a new validator set, when validators of the Gravity Bridge chain holding over two thirds of the power sign with ECDSA keys. A quantum attacker who derives enough of those keys can sign a batch that pays out everything the bridge holds.

## Evidence

- [checkValidatorSignatures](https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code) recovers each signature with ECDSA and needs two thirds of the power before a batch pays out.
- The [contract](https://etherscan.io/address/0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906#code) has no owner, pause or upgrade; only validator-signed batches and logic calls move tokens out, which is also how they could move to a new contract.
- Validators still sign [batches](https://etherscan.io/tx/0x424958f477656064f4cfb14adb2a623714699e5d82920d4e7e3fa74ee607f370) here, so their public keys are on chain.

## Reviewer notes

### Mechanism

submitBatch checks the supplied valset against state_lastValsetCheckpoint, then checkValidatorSignatures over the batch hash (gravityId, "transactionBatch", amounts, destinations, fees, nonce, token, timeout) and safeTransfers the amounts to the destinations (line 427). checkValidatorSignatures sums power over signatures that verifySig accepts (plain ECDSA on the eth_sign digest, line 161) until it passes constant_powerThreshold (2,863,311,530, two thirds of 2^32). updateValset uses the same check to install a new checkpoint (line 317), so a forged quorum can take the bridge over for good. submitLogicCall (from line 452) sends any held token to a logic contract the validators sign for, which is also how the validators could move the funds to a post-quantum contract. The contract has no owner, pause or upgrade path.

### Checks

- eth_getCode at block 26,598,000: 13,549 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0xa4108aa1ec4967f8b52220a4f7e94a8201f2d906: verified, name Gravity
- value at block 26,598,000: 0.00 ETH + 20 priced tokens = $9,515
- Read the verified source (Gravity.sol) in full for owner, pause and upgrade functions: none.
- Ruled out: a non-ECDSA signer path: verifySig is ECDSA only.
- In use: 250 successful transactions to it in the 90 days to the block (XATU, to_address), the last a submitBatch at block 26,593,935; state_lastValsetNonce is 3,094. Not in the header: activity counts calls of any kind, which I did not count.
- Value: the header's $9,515 covers priced tokens only; the bridge holds 20 priced tokens and may hold unpriced ones.
- Rated MEDIUM, not CRITICAL: the verification is immutable, but the validators can move the funds with a signed logic call, so a fix is a new deployment plus action by the Gravity Bridge chain (several parties).
- Separate issues on this contract: the PQ-17 card (validators must replace keys before migrating) and the PQ-18 card (relayer gas limits).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: reviewed for #1273: MEDIUM kept at step 2 (the Gravity Bridge chain is live and acts by governance, proposal 263 of 2026-09-22; no user exit skips the validators); evidence corrected.
