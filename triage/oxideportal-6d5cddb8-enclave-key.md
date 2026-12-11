---
id: oxideportal-6d5cddb8-enclave-key
format: 2
title: Oxide DAI portal checks one enclave's ECDSA key beside a rollup proof
status: candidate
severity: MEDIUM
justification: A forged enclave key passes one of two checks; a payout also needs a proven rollup message or proof.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6d5cddb84644079f168e258d658eb5ddaf96bc7b"
  name: "OxidePortal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#code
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
action: Tell users not to deposit here, and deploy a portal that checks post-quantum enclave signatures.
evidence_level: source
checks:
- id: ecdsa-w
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 794
  - 795
  has: address signer = ECDSA.recover(finalDigest, _teeSignature); _assertTeeActive(signer);
  says: the withdrawal finalization signature is recovered with ECDSA and must be a registered enclave key
  for:
  - what
  - evidence-1
  - justification
- id: active
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 757
  has: require($teeBindings[_tee].pcr0Hash != bytes32(0), Errors.OxidePortal__UnregisteredTEE());
  says: a recovered address counts only if it has a stored enclave binding
  for:
  - what
  - evidence-1
- id: pay-w
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  lines:
  - 324
  - 334
  has: UNDERLYING.safeTransfer(_args.content.recipient, recipientAmount);
  says: withdraw checks the enclave signature, then pays the recipient
  for:
  - what
  - evidence-2
  - justification
- id: refund-dep
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 498
  has: address signer = ECDSA.recover(finalDigest, _args.teeSignature);
  says: the frozen-deposit refund recovers an enclave signature with ECDSA
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  is: 0
  says: the portal holds no DAI
  for:
  - what
  - evidence-2
- id: cached
  storage: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  slot: 1
  is: '50000000000000000000000'
  says: the cached allowance still equals the global limit set at deployment
  for:
  - notes
- id: deposit-from
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 283
  has: UNDERLYING.safeTransferFrom(msg.sender, address(this), _amount);
  says: the escrow is the depositors' own DAI
  for:
  - whose
  - evidence-2
- id: owner
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: ownership is renounced
  for:
  - evidence-3
  - justification
- id: approve
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 149
  has: function approveTeePcr0(bytes32 _pcr0Hash) external override(IOxidePortal) onlyOwner {
  says: only the owner approves an enclave image
  for:
  - evidence-3
- id: register
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/lib/TEERegistrationLib.sol
  line: 288
  has: require(_approvedPcr0[pcr0Hash], Errors.TEERegistration__UnapprovedTEEPcr0(pcr0Hash));
  says: a new key registers when its attestation shows an approved image
  for:
  - evidence-3
  - notes
- id: tee1
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: isTeeActive(address)(bool)
  args:
  - '0x4c7bf4ce5e1aa5b120ce212ff1727bb367af9979'
  is: true
  says: the first enclave key is active
  for:
  - what
  - evidence-1
- id: tee2
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: isTeeActive(address)(bool)
  args:
  - '0xa0068a6cd96e50c5ade1ee018eddc79a35a6757d'
  is: true
  says: the second enclave key is active
  for:
  - what
  - notes
- id: frozen
  call: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  fn: $frozen()(bool)
  is: false
  says: the portal is not frozen
  for:
  - notes
- id: outbox
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 326
  has: OUTBOX.consume(message, Epoch.wrap(_args.epochNumber), _args.numCheckpointsInEpoch, _args.leafIndex, _args.path);
  says: a withdrawal also consumes a rollup message from a proven epoch
  for:
  - what
  - evidence-2
  - justification
- id: refundproof
  source: '0x6d5cddb84644079f168e258d658eb5ddaf96bc7b'
  file: src/core/OxidePortal.sol
  line: 502
  has: FROZEN_DEPOSIT_REFUND_VERIFIER.verify(_args.proof, publicInputs),
  says: a refund also needs a proof the verifier accepts
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This portal escrows users' DAI and pays a withdrawal when a registered enclave key signs it with ECDSA and the rollup's outbox consumes a matching proven message. It holds no DAI and has never taken a deposit. A quantum attacker who derives an enclave key still needs that message or a refund proof.

## Evidence

- [_validateWithdrawalTeeSignature](https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#code) recovers the signature with ECDSA and accepts any registered enclave key.
- [withdraw](https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#code) also consumes a proven rollup message, then pays DAI; deposits are users' DAI, and it holds none today.
- [Ownership](https://etherscan.io/address/0x6d5cddb84644079f168e258d658eb5ddaf96bc7b#readContract) is renounced and the portal has no upgrade, so the check cannot change.

## Reviewer notes

### Mechanism

withdraw (301) checks a proven checkpoint (321), then _validateWithdrawalTeeSignature recovers the finalization digest with OpenZeppelin ECDSA and requires a stored enclave binding (757), then requires OUTBOX.consume of the L2-to-L1 message for a proven epoch (326) before it pays DAI to the recipient. The refund paths, open once frozen, recover the same way (498, 586) and each also requires a proof verifier to accept (448, 502, 553). So the enclave key is a second factor: forging it alone pays nothing. Two keys are registered; registerTee adds keys for an approved image, and approveTeePcr0 is onlyOwner with ownership renounced. The portal is initialized and not frozen, holds no DAI, and its cached allowance equals the global limit, so it has never taken a deposit. Filed as MEDIUM (step 3: nothing can change the check; the fix is a new portal). The second reader found that nothing can be taken through the enclave check alone, which points to LOW or to no PQ-4 card; see Questions.

### Checks

- eth_getCode at block 26,600,000: 20,286 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x6d5cddb84644079f168e258d658eb5ddaf96bc7b: verified, name OxidePortal
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: second reader (task #1578): every payout also needs the outbox or a refund proof; text corrected, kept a candidate with the rating question.

### Questions

- Every payout needs the enclave signature and either the rollup outbox consuming a proven message (withdraw) or a refund proof (each refund path), so nothing can be taken through the enclave check alone. Is this LOW (nothing can be taken through the check), or should the PQ-4 entry be removed and the exposure judged on the rollup's own proof and outbox instead?
