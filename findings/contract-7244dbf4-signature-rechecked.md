---
id: contract-7244dbf4-signature-rechecked
format: 2
title: Connext channel wallet's co-signed exit dies once either owner takes real code
status: candidate
severity: HIGH
justification: 'No update path: once either co-signer''s account takes real code, no co-signed transfer executes
  and the funds lock.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  project: connext
  code: bytecode
  code_url: https://etherscan.io/address/0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f#code
  copies: 19
  family: 001223f7dc4e14cb79a27516ba117da9
value:
  usd: 1482
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have both owners co-sign a withdrawal of the 0.76 ETH and token out of this wallet before either account
  takes real code.
evidence_level: bytecode
checks:
- id: proxy
  code: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  is: contract
  bytes: 120
  says: the address runs a 120-byte proxy
  for:
  - notes
- id: impl
  storage: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  slot: '0x0'
  is: '0x00000000000000000000000053d3676ce54e00f3760fef931afb1ad8ef61781a'
  says: slot 0 holds the implementation 0x53d3…781a
  for:
  - notes
- id: dispatch
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 60806040526004361061004e5760003560e01c8063300c661f1461005a57806358cb5e5a146100975780637eeee88e146100c0578063a0e67e2b146100fd578063bd5b853b1461012857610055565b
  says: 'the dispatcher lists exactly five selectors: getTransactionHash, execTransaction, totalAmountWithdrawn,
    getOwners, setup'
  for:
  - evidence-1
  - justification
  - what
- id: indra
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 496e647261205369676e6564204d6573736167653a
  says: the implementation signs with the prefix 'Indra Signed Message:', Connext's channel-signing prefix
  for:
  - evidence-1
  - what
- id: setuponce
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 436f6e747261637420686173206265656e20736574207570206265666f7265
  says: setup reverts 'Contract has been set up before' on a second call
  for:
  - evidence-2
  - what
- id: txexecuted
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 5472616e7361636174696f6e2068617320616c7265616479206265656e2065
  says: execTransaction reverts 'Transacation has already been ex[ecuted]' on a repeat
  for:
  - evidence-1
  - what
- id: invalidsig
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 496e76616c6964207369676e6174757265
  says: a signature that does not recover the stored owner reverts 'Invalid signature'
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 600080600083516020850186600019f4
  says: the operation branch runs a DELEGATECALL, which can rewrite this proxy's own storage
  for:
  - evidence-2
  - what
- id: delegate-sigs
  bytecode: '0x53d3676ce54e00f3760fef931afb1ad8ef61781a'
  has: 6578656375746544656c656761746543616c6c206661696c6564
  says: the DELEGATECALL branch reverts 'executeDelegateCall failed' and runs only after the same owner-signature
    check as any other call
  for:
  - what
- id: owners
  call: '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  fn: getOwners()(address[])
  is:
  - '0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7'
  - '0x685be413f8b2334e0769b073582fb94bc800528a'
  says: the two owners at the block
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7'
  is: empty
  says: owner 1 has no code
  for:
  - action
- id: c2
  code: '0x685be413f8b2334e0769b073582fb94bc800528a'
  is: empty
  says: owner 2 has no code
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7244dbf4461daa2a51d1c2424bc296e0e60d8f5f'
  is: '759902080000000000'
  says: the wallet holds 0.76 ETH
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7244dbf4-2, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: HIGH funds-locked, not CRITICAL funds-loss. A migrating owner gains nothing via this
    multisig or the ChallengeRegistry its commitments read; every payout needs both recoveries, so all funds simply
    lock (as channelmastercopy-f83e14ab); justification: should say co-signed commitments stop executing and nothing
    else moves the funds, not that the other party loses; whose: the two channel parties'' balance, not ''not established''
    (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 'moved: Connext Indra MinimumViableMultisig proxy (0.76 ETH and a token): every execTransaction, plain or
    delegatecall (the conditional-transaction target that reads the ChallengeRegistry included), needs both owners''
    ECDSA signatures; no setter, no cancel path. A co-signed withdrawal both parties hold is re-checked on chain
    and voided once either owner takes real code. Moved to signature-rechecked, PQ-15, HIGH funds-locked: the migrating
    owner gains nothing, as the Vector channel f83e14ab. The second refuter objected to the author''s CRITICAL;
    the reader re-rated it and the card passed again. Candidate: which owner is the node, and whose the money is,
    stays a question.'
related: []
---

## What happens

This Connext channel wallet pays out only transfers both of its fixed owners signed, off chain and in advance; nothing else moves funds. Once either owner's account takes real code, its signature stops recovering, so a signed payout the other holds can never execute.

## Evidence

- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): the five functions and revert strings match Connext's MinimumViableMultisig exactly.
- [Bytecode](https://etherscan.io/address/0x53d3676ce54e00f3760fef931afb1ad8ef61781a#code): the same owner-signature check gates a plain call or a delegatecall; none is a setter, so no function replaces a migrated owner.

## Reviewer notes

### Mechanism

The proxy at 0x7244dbf4 (EIP-1167-style delegatecall, slot 0) runs 0x53d3676c…781a, whose five selectors and 'Indra Signed Message:' prefix match Connext's MinimumViableMultisig byte for byte: setup(address[]) (once only), execTransaction, getTransactionHash, getOwners and the totalAmountWithdrawn view. execTransaction rejects a transaction already run, then requires every stored owner's ECDSA recovery to equal that owner ('Invalid signature') before it CALLs or DELEGATECALLs out. No owner-setter, no dispute window, no timeout: funds move only by a transaction both owners sign, and an owner is replaced only by a DELEGATECALL that both sign. Once one owner's account takes real code (not an EIP-7702 delegation), execTransaction reverts for everyone, including a withdrawal both already signed over a settled balance. The delegatecall to Connext's conditional-transaction target, which reads the ChallengeRegistry's outcome, runs behind the same check, so the migrating owner gains nothing either: the funds lock for both parties (HIGH, funds-locked).

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: a cancel or dispute path for a signed exit: the dispatcher has no adjudicator or challenge function, only setup, execTransaction, getTransactionHash, getOwners and the totalAmountWithdrawn view.
- Ruled out: an owner-rotation fix: the only path that touches storage is the DELEGATECALL in execTransaction, which itself needs every owner (including the one that would migrate) to sign first.
- Ruled out: a migration notice: the loss falls on whichever owner already relied on a signed exit instead of disputing it, the moment the other owner's account takes real code; nobody has to act for that to start.

### Questions

- Which of the two owners, 0x9a5a06ac25d6b8ca1f68f87238796a0ffbdc14b7 (nonce 106) or 0x685be413f8b2334e0769b073582fb94bc800528a (nonce 4), is the Connext node and which is the channel user? That decides whose 0.76 ETH and token this is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
