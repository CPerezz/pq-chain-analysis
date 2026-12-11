---
id: managedvalidator-58d384e2-sender-gas-limits
format: 2
title: Withdrawal requests checked by this validator can run out of gas after EIP-8151
status: candidate
severity: LOW
justification: A real request left 11,507 gas spare; EIP-8151 adds up to 3,100 per recovery. The sender sets the
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0x58d384e2b43779b85c70b4c15a36b7051384149e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of withdrawal requests under EIP-8151 wherever it is set; this code fixes no gas
  amount.
evidence_level: source
checks:
- id: cmp
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered and compared with the named validator
  for:
  - evidence-1
  - evidence-2
  - what
- id: ecdsa
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: quorum
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: the signatures needed are the validator count less a third of the count minus one
  for:
  - notes
- id: count
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: getValidatorCount()(uint256)
  is: 12
  says: this validator stores 12 validators at the block, so 9 valid signatures are needed
  for:
  - notes
- id: bridge-validator
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: validator()(address)
  is: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  says: the bridge proxy 0xb1632e7d names this address as its validator
  for:
  - evidence-3
  - what
- id: impl
  storage: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  says: the bridge proxy runs the implementation 0xf4cffc5c
  for:
  - evidence-3
  - what
- id: bridge-name
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/ChromiaTokenBridge.sol
  line: 29
  has: contract ChromiaTokenBridge is TokenBridge {
  says: the bridge's verified implementation is ChromiaTokenBridge
  for:
  - what
- id: entry
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  lines:
  - 226
  - 235
  has: ) external whenNotPaused nonReentrant { (uint height, bytes32 blockRid) = _withdrawRequest(eventProof, blockHeader,
    sigs, signers, extraProof);
  says: withdrawRequest, open to any caller while not paused, runs the signature check before it records the request
  for:
  - evidence-3
- id: bridge-call
  source: '0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5'
  file: contracts/TokenBridge.sol
  line: 254
  has: 'if (!validator.isValidSignatures(blockRid, sigs, signers)) revert("TokenBridge: block signature is invalid");'
  says: a withdrawal request has the validator check the block signatures, a plain call with no gas amount
  for:
  - action
  - evidence-3
  - what
- id: notpaused
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: noexit
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: isMassExit()(bool)
  is: false
  says: no mass exit is set at the block, so no height limit applies to requests
  for:
  - notes
- id: rid
  storage: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  slot: '0x9'
  is: '0x15c0ca99bee60a3b23829968771c50e491bd00d2e3ae448580cd48a8d71e7bba'
  says: the bridge's blockchain RID is set, the one in the cited transaction's block header
  for:
  - notes
- id: token
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: _allowedToken(address)(bool)
  args:
  - '0x8a2279d4a90b6fe1c4b30fa660cc9f926797baa2'
  is: true
  says: the token of the cited request is allowed at the block
  for:
  - notes
- id: tx
  tx: '0x1ab9e2871e42b72672855f672c1f92826e71e3b55276b36c22219dea04a8173d'
  to: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  ok: true
  says: a real withdrawRequest to the bridge with 11 signatures and limit 410,093 used 398,586 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  code: '0x918f7ada716367fef8a38968d76549cdbda9dc24'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: that transaction's sender, the request's beneficiary, is a user account (an EIP-7702 delegation at the block)
  for:
  - action
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-58d384e2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2, evidence-1, justification: the cited request''s 11 signatures are over the raw block
    RID, so BaseManagedValidator.sol line 111 recovers each twice (prefixed hash first, giving an unrelated untouched
    address, then the raw hash); EIP-8151 adds 3,100 per recovery, 6,200 per signature, about 68,200 for this request,
    not 34,100. The card should say ''adds 3,100 per recovery, and each of its 11 signatures is recovered twice''.
    That it runs out still holds. (the card was edited after this answer)'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ManagedValidator used by the ChromiaTokenBridge proxy 0xb1632e7d: it recovers each block signature
    with all remaining gas; the bridge is not paused at the block. A real withdrawal request (0x1ab9e287, 11 signatures)
    used 398,586 of its 410,093 gas, 11,507 to spare. PQ-18 LOW, a candidate: the row''s dossier lists no replay,
    and the card asks for the runs and whether the bridge the transaction calls should have a row. Fix: senders
    re-estimate their gas limit. Correction by the reader: the refuter showed that each signature of that request
    is recovered twice (prefixed hash, then plain hash), so the card''s figure of 3,100 per untouched signer understated
    the cost; the card now says up to 3,100 per recovery, and the notes give 11 to 22 recoveries. The refuter held
    every other part.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x1ab9e287 used 398,586 of 410,093 gas with 11 signatures, 11,507 spare; the validator recovers with all gas, up to 3,100 more per recovery; bridge stated not paused; candidate"
  claims: "72d1cb615ee3fd255146ebdc857765edbf2b5119d0225a195b92b0b4d7bed18a"
related: []
---

## What happens

This validator checks block signatures for the ChromiaTokenBridge 0xb1632e7d, recovering each signer with all remaining gas. A real withdrawal request with 11 signatures used 398,586 of its 410,093 gas; EIP-8151 adds up to 3,100 per recovery, so it runs out. The bridge is not paused at the block.

## Evidence

- A [real withdrawal request](https://etherscan.io/tx/0x1ab9e2871e42b72672855f672c1f92826e71e3b55276b36c22219dea04a8173d) succeeded with 11,507 gas spare; EIP-8151 adds up to 3,100 for each recovery of its 11 signatures.
- [ManagedValidator](https://etherscan.io/address/0x58d384e2b43779b85c70b4c15a36b7051384149e#code) recovers each signature with all remaining gas; its code sets no gas amount for the recovery.
- [The bridge's withdrawRequest](https://etherscan.io/address/0xf4cffc5c815f6890ecac5d6f62bbb6e11f5791b5#code) asks this validator to check the block signatures before it records a request.

## Reviewer notes

### Mechanism

The proxy 0xb1632e7d (implementation 0xf4cffc5c, ChromiaTokenBridge) returns this address from validator(). Its withdrawRequest (TokenBridge.sol lines 226-236, whenNotPaused) calls validator.isValidSignatures at line 254. Here isValidSignatures (BaseManagedValidator.sol lines 82-101) requires each signer to be in the stored set (12 at the block, so 9 valid signatures) and _isValidSignature (line 111) recovers the prefixed hash and, if that does not match, the plain hash, through Solidity's ecrecover (ECDSA.sol line 60): a STATICCALL to address 1 with all remaining gas. Tx 0x1ab9e287 (block 26,351,994, selector 0xe7547ae2, empty access list) was sent to the bridge by the request's own beneficiary 0x918f7ada with a limit of 410,093 and used 398,586, leaving 11,507. Its calldata carries 11 signatures and 11 distinct signers, none the sender or the target, so each is recovered cold, on the prefixed hash and then the plain one: 11 to 22 recoveries, 34,100 to about 68,200 more, above the margin. No gas amount is fixed here, so the sender's limit decides. At the block: not paused, RID set, no mass exit, the token allowed: the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in code: the recovery's STATICCALL to address 1 passes GAS, so this is not a fixed-gas card.
- Ruled out: Unused code: the bridge proxy 0xb1632e7d returns this address from validator() at the block and it stores 12 validators.
- Ruled out: A closed or dormant path: paused() and isMassExit() are false (a validator can pause, the owner unpauses), the RID is set, the cited token is allowed; the cited request is 87,005 blocks before the review block.
- Ruled out: Another signed step in tx 0x1ab9e287: it is a direct withdrawRequest call with no other signature check than the validators'. Its sender holds an EIP-7702 delegation at the review block and is not one of the signers.
- Ruled out: The validators' migration notice (a validator that takes real code stops counting): a separate issue, not folded in here.
- Ruled out: updateValidators checks signatures through the directory chain validator; it is not the cited path.
- Ruled out: The copy 0xd4228481 serves another contract; nothing of its state is used here.

### Questions

- No replay is in this row's dossier. The row it was added from lists the study's replay of tx 0x1ab9e287 (today succeeds, eip8151 reverts) but no eip8151_more_gas run. That it fails as sent rests on 11,507 spare against at least 34,100 more; that more gas fixes it rests on the code forwarding all gas. Please add the today, eip8151 and eip8151_more_gas runs.
- The cited transaction is sent to the bridge proxy 0xb1632e7d, whose senders set the limit; this card sits on the validator that does the recoveries. Should the bridge have a row of its own?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
