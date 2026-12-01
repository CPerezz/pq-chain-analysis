---
id: contract-c71d3638-signature-rechecked
format: 2
title: Plasma exits fail when the signer of the exited transaction takes real code
status: candidate
severity: LOW
justification: A live owner can install a module once that changes exits; until then exits re-check another party's
  signature.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  code: bytecode
  code_url: https://etherscan.io/address/0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6#code
  copies: 2
  family: 78965b68b81ae1b1c1fd83c6c8d1dc63
  admin: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
value:
  usd: 1917
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before the fork, the owner installs a module with 0xcb78f233 that lets recipients exit without the re-checked
  signature; users exit first.
evidence_level: bytecode
checks:
- id: exitcaller
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 3373ffffffffffffffffffffffffffffffffffffffff16836000015173ffffffffffffffffffffffffffffffffffffffff1614151561
  says: startExit requires the caller to be the recipient of the chosen output
  for:
  - justification
  - what
- id: recstore
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 602060405103518b6080019073ffffffffffffffffffffffffffffffffffffffff16
  says: the transaction parser stores the address recovered from the transaction's signature
  for:
  - justification
  - what
- id: zerochk
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168b6080015173ffffffffffffffffffffffffffffffffffffffff16141561
  says: a zero recovered address makes the parser return an empty transaction
  for:
  - justification
  - what
- id: bondsel
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: startExit(uint32,uint8,bytes,bytes)
  says: startExit
  for:
  - notes
- id: fallback
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: '60066000905490610100'
  says: unknown selectors go to the fixed delegate in slot 6
  for:
  - notes
- id: slot7
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x7'
  is: '0x0000000000000000000000000ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: bsop
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 600080600160008473ffffffffffffffffffffffffffffffffffffffff16
  says: block submission looks up the recovered signer in the operator mapping
  for:
  - notes
- id: bsprefix
  bytecode: '0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7'
  has: 19457468657265756d205369676e6564204d6573736167653a0a
  says: block headers are signed as Ethereum signed messages
  for:
  - notes
- id: setop
  selector: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: setOperator(address,uint256)
  says: the owner sets operators
  for:
  - notes
- id: blocks
  call: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: lastBlockNumber()(uint256)
  is: 14
  says: 14 blocks submitted
  for:
  - what
- id: deps
  call: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  fn: depositCounter()(uint256)
  is: 4
  says: 4 deposits
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  is: '1062500000000000000'
  says: ETH held
  for:
  - what
  - whose
- id: tx
  tx: '0x6edc6a1ce21805b7865521d6caad4c89a95bbe7bcfe9c1584327f8d709d29476'
  to: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  ok: true
  says: a startExit that recovered a signature succeeded
  for:
  - evidence-1
- id: slot5
  storage: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the slot-5 module is not set at the block
  for:
  - action
  - justification
- id: setter5
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 63cb78f233
  says: the plasma dispatches 0xcb78f233, the slot-5 setter
  for:
  - action
  - justification
- id: guard5
  bytecode: '0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6'
  has: 6000600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614151561354857600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415151561358457600080fd5b600073ffffffffffffffffffffffffffffffffffffffff16600560
  says: 0xcb78f233 requires the caller to be the owner in slot 7, a non-zero address, and compares slot 5 with zero
    (set once)
  for:
  - action
  - justification
- id: chain6
  bytecode: '0xbde06754f9184f79227832d1621f57abed594a53'
  has: 600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff169050604051
  says: the slot-6 delegate's fallback loads slot 4 to forward the call
  for:
  - justification
- id: chain4
  bytecode: '0x06b23cce779a797feab2a2adad6840649a137728'
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff169050604051
  says: the slot-4 delegate's fallback loads slot 5 to forward the call
  for:
  - justification
- id: ownernonce
  nonce: '0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9'
  is: 27
  says: the owner is a live account
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c71d3638-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: Unverified plasma contract: startExit checks only that the caller is the recipient and recovers
    again the signer of the plasma transaction that paid it, so once that payer''s account takes real code the recipient
    cannot exit. The old upgrade-only claim was wrong (slot 6 is set once). The live owner can set the unused slot-5
    module once (0xcb78f233), through which unrecognised calls run on the plasma''s funds: an update path, so LOW.
    Moved to signature-rechecked, PQ-15, LOW. Candidate: the operator, and whether the payer can cancel an exit
    (judged from a decompile), stay questions. Three refuter rounds; the last agreed.'
related: []
---

## What happens

This plasma contract holds 1.06 ETH from 4 deposits; 14 blocks were submitted. To exit, a recipient re-submits the signed plasma transaction that paid it; the contract recovers that signer again. If the signer's account has real code, recovery returns nothing and the exit cannot start.

## Evidence

- [A startExit](https://etherscan.io/tx/0x6edc6a1ce21805b7865521d6caad4c89a95bbe7bcfe9c1584327f8d709d29476), sent by its own signer, shows the exit path recovers the transaction's signer.

## Reviewer notes

### Mechanism

startExit (0x50790907, 0.05 ETH bond) parses the submitted plasma transaction: the parser recovers the signer of its signature with the ecrecover precompile and stores it; a zero result makes it return an empty transaction, so indexing the output fails. It then checks only that msg.sender is the recipient of the chosen output, so a recipient exits on a signature the payer gave. Update path: unknown selectors go to the delegate in slot 6 (0xbde06754), whose fallback delegates to slot 4 (0x06b23cce), whose fallback delegates to slot 5. Slot 5 is empty; 0xcb78f233 lets the owner (slot 7, a plain account with 27 transactions) set it once, so the owner can add code that runs in the plasma's storage, such as an exit without the re-checked signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim of a key replaceable only by upgrade: the recovered address is a transaction signer, not a stored key.
- Ruled out: the operator key: a stored key the owner replaces with setOperator, a migration notice beside this finding.

### Questions

- Event logs: who is the operator in block storage 0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7 (setOperator from deploy to 26,438,999)?
- Do the challenge functions and the slot-6 delegate also recover the exiter's signature (a challenge voided the same way)?
- Can the payer of a plasma transaction cancel or challenge a recipient's exit without migrating (which would make this a migration notice)? Not settled from the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
