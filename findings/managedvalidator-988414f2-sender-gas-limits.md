---
id: managedvalidator-988414f2-sender-gas-limits
format: 2
title: Anchoring calls checked by this validator can run out of gas after EIP-8151
status: candidate
severity: LOW
justification: A real call left 42,161 gas; EIP-8151 adds up to 3,100 to each of its up to 18 recoveries. The sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of anchorBlock transactions under EIP-8151 before it activates; their senders
  set it, no code fixes it.
evidence_level: onchain
checks:
- id: cmp
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered on the prefixed hash and, if that is not the named signer, on the plain hash
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover
  for:
  - evidence-2
  - what
- id: quorum
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: the check needs total - (total-1)/3 valid validator signatures, nine of twelve
  for:
  - what
- id: ecgas
  bytecode: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: count
  call: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the validator set has twelve members at the block
  for:
  - what
- id: anchor-validator
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: validator()(address)
  is: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  says: the Anchoring contract 0xeb6915f7 names this address as its validator
  for:
  - evidence-3
  - what
- id: anchor-call
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  line: 27
  has: 'if (!validator.isValidSignatures(blockHeaderData.blockRid, signatures, signers)) revert("Anchoring: block
    signature is invalid");'
  says: anchorBlock has the validator check the block's signatures in a plain external call, with no gas amount
  for:
  - action
  - evidence-3
  - what
- id: anchor-open
  source: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  file: contracts/anchoring/Anchoring.sol
  line: 22
  has: function anchorBlock(bytes memory blockHeaderRawData, bytes[] memory signatures, address[] memory signers)
    public {
  says: anchorBlock is open to any caller
  for:
  - evidence-3
- id: tx
  tx: '0x2bc53321429ccf4d60e7a4bce0934aaa68de860d45a9dd6cd2f119f365179c7f'
  to: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  ok: true
  says: a real anchorBlock transaction to 0xeb6915f7 with nine signatures and limit 236,701 used 194,540 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0xff92fcd841206f074e94fe550fdfbdcc1428063e'
  is: empty
  says: that transaction's sender is a plain account that sets its own gas limit
  for:
  - action
  - evidence-3
  - justification
- id: rec-prefixed
  call: '0x0000000000000000000000000000000000000001'
  data: '0x92827063f3008bfee248157b3c4557ba0113b29f1a7adde3d763f2f8cfe2fb63000000000000000000000000000000000000000000000000000000000000001b7ff08070a6e2f717e18ecdc5f8934ed53ee54773befae032ef65261195533a691cacb56e02b86b34fb66dd719955d05546e99c584b78fa0d1bd7b3d44bb9b599'
  is: '0x000000000000000000000000c5aa534560c85717a8e5fd7ae53a625d6adead00'
  says: the transaction's first signature on the prefixed block RID recovers 0xc5aa…ad00, not its signer 0x1871…9593
  for:
  - notes
- id: rec-plain
  call: '0x0000000000000000000000000000000000000001'
  data: '0xea50294ed5d5f6886f72a2138f52cee3d184ebcab281f329c751573740c1cd67000000000000000000000000000000000000000000000000000000000000001b7ff08070a6e2f717e18ecdc5f8934ed53ee54773befae032ef65261195533a691cacb56e02b86b34fb66dd719955d05546e99c584b78fa0d1bd7b3d44bb9b599'
  is: '0x0000000000000000000000001871df77cd52f15493dd492c8cc0225700fc9593'
  says: the same signature on the plain block RID recovers its signer 0x1871…9593, a second recovery
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 3,100 more for an untouched account and 200 more for a touched one
  for:
  - evidence-1
  - justification
  - what
- id: height-then
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: lastAnchoredHeight()(uint256)
  is: 32203601
  at: 26408232
  says: the anchored height after the cited transaction's block, the height in its header
  for:
  - what
- id: height-now
  call: '0xeb6915f71bb18bcd8a6763187fcb004ff91e8695'
  fn: lastAnchoredHeight()(uint256)
  is: 32377150
  says: the anchored height at the review block is higher, so anchoring went on after that transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-988414f2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ManagedValidator used by the Anchoring contract 0xeb6915f7: it checks nine of twelve validators''
    block signatures, each with up to two recoveries and all remaining gas; anchoring is live at the block. A real
    anchorBlock call (0x2bc53321) used 194,540 of its 236,701 gas, less room than up to 18 recoveries add under
    EIP-8151. PQ-18 LOW, a candidate: the row''s dossier lists no replay, and the card asks for the runs and whether
    the card should sit on the Anchoring contract the transaction calls, which has no row. Fix: the senders re-estimate
    their gas limit. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x2bc53321 used 194,540 of 236,701 gas; the validator recovers each of nine signatures up to twice with all gas (line 111); anchoring stated live; candidate, replay and placement asked"
  claims: "f8a296271adead58d73574a72eaaee20b2f3a0e890965e862f70573295f655a7"
related: []
---

## What happens

Anchoring contract 0xeb69…8695 has this validator check nine of twelve validators' block signatures. Each takes up to two recoveries with all remaining gas. A real call used 194,540 of its 236,701 gas; EIP-8151 adds up to 3,100 per recovery, so a tight limit runs out. Anchoring is live.

## Evidence

- A [real anchoring transaction](https://etherscan.io/tx/0x2bc53321429ccf4d60e7a4bce0934aaa68de860d45a9dd6cd2f119f365179c7f) with nine signatures used 194,540 of its 236,701 gas limit; EIP-8151 adds up to 3,100 per recovery.
- [ManagedValidator](https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code) recovers each signature on the prefixed hash, then on the plain one, with all remaining gas; no gas amount is fixed.
- [Anchoring](https://etherscan.io/address/0xeb6915f71bb18bcd8a6763187fcb004ff91e8695#code) passes anchorBlock's signatures to this validator in a plain call; the transaction's sender sets the gas limit.

## Reviewer notes

### Mechanism

Anchoring 0xeb6915f7 (verified, no proxy) names this address as validator. anchorBlock (Anchoring.sol lines 22-32, public, no pause or owner) requires the anchoring chain's RID, a rising height and validator.isValidSignatures (line 27), a plain call. isValidSignatures (BaseManagedValidator.sol lines 82-101) requires each signer in the stored set (12 at the block: 9 valid signatures) and, per signature, recovers the prefixed hash and, if that is not the signer, the plain hash (line 111) with Solidity's ecrecover (ECDSA.sol line 60): a STATICCALL to address 1 with all remaining gas. Tx 0x2bc53321 (block 26,408,232), from the plain account 0xff92fcd8, its ninth signer, had a limit of 236,701 and used 194,540: 42,161 left. Recomputed locally from its input (recover_local.py in the row's folder), each of its nine signatures recovers another address on the prefixed hash and its signer on the plain one (the first is checked on the precompile): 18 recoveries. The access list is empty; 17 recovered accounts are untouched and one is the sender, so by EIP-8151's prices the call needs 17 x 3,100 + 200 = 52,900 more: an estimate, not a replay. lastAnchoredHeight was 32,203,601 after this transaction and is 32,377,150 at the block: the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in code: the recovery's STATICCALL passes GAS and Anchoring calls the validator plainly (line 27).
- Ruled out: A closed, dormant or unused path: anchorBlock has no pause, owner or window; its guards are a RID fixed at construction, a rising height and this validator's check, and the height rose after the cited transaction.
- Ruled out: Another signed step in the transaction: it is a direct anchorBlock call from an account with no code.
- Ruled out: The 'signer' 0xc5aa…ad00 in the study's record of this transaction is no validator key: the first signature recovers it on the prefixed hash.
- Ruled out: The validators' migration notice (a validator that takes real code stops counting) is a separate issue; this address has no row for it. Copies 0xd4228481 (a card) and 0x58d384e2 (a row) are not cited.

### Questions

- This row's dossier lists no replay. The study's record in the row this one was added from has tx 0x2bc53321 succeeding today with 194,540 gas and reverting under EIP-8151 alone at 234,276, with no more-gas run. Please add its today, eip8151 and eip8151_more_gas runs so the card can cite them and the extra gas used.
- The transaction calls Anchoring 0xeb6915f71bb18bcd8a6763187fcb004ff91e8695, whose senders set the gas limit; it has no row. Should the card sit there instead of on the validator the call runs through?
- Which team runs the anchoring senders is not shown by source or chain; project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
