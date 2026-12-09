---
id: contract-ee2707b0-unidentified-ee2707b0-blob-kzg
format: 2
title: 'Forged KZG blob openings add nothing: this validium''s operator can skip blobs'
status: candidate
severity: LOW
justification: Only the operator posts batches, and it can already post one without blobs, so a forged opening adds
  nothing.
category: classical-exposure
pattern: PQ-8
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  code: decompiled
  code_url: code/0x523eda304c4352d23ed2d2c49fb5be60c36149aa5ce801e92c60917949931c10.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Post batches without blob openings once the KZG setup can be forged; postBatch already accepts them.
evidence_level: bytecode
checks:
- id: code
  code: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  is: contract
  bytes: 19511
  says: the address holds contract code
  for:
  - notes
- id: sel-post
  selector: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: postBatch((uint64,uint32,uint64,uint64,uint32,bytes32,bytes32,uint256,bytes),(uint64,uint64,uint32,uint64,uint64,uint32,bytes32,bytes32,uint256,bytes32))
  says: postBatch is in the code
  for:
  - evidence-1
  - evidence-2
- id: kzg
  bytecode: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  has: 5f80600a6001600160a01b0316
  says: the code staticcalls the point-evaluation precompile (0x0a)
  for:
  - evidence-1
  - justification
  - what
- id: mod
  bytecode: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  has: 7f73eda753299d7d483339d80809a1d80553bda402fffe5bfeffffffff00000001
  says: the code compares the precompile's answer with the BLS12-381 modulus
  for:
  - evidence-1
  - what
- id: blob
  bytecode: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  has: 804980613b9a57
  says: the opening loop reads each blob's versioned hash and reverts when it is missing
  for:
  - evidence-1
  - what
- id: branch
  bytecode: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  has: 5f8061220f610100860186614914565b905011156122305761222d612228610100860186614914565b613ab456
  says: postBatch jumps to the opening check only when the openings field is not empty, and skips it otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  data: '0x75630730000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: postBatch reverts Unauthorized for a caller that is not the operator
  for:
  - evidence-1
  - justification
  - what
- id: gate-op
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  data: '0x75630730000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd5c648ba92b758220333f8cb5438f408efa86638'
  reverts_with: '0x1ba86117'
  says: from the operator the same call passes that gate and fails a later check
  for:
  - action
  - justification
  - what
- id: operator
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: operator()(address)
  is: '0xd5c648ba92b758220333f8cb5438f408efa86638'
  says: the operator is 0xd5c648ba
  for:
  - action
  - evidence-1
- id: op-nonce
  nonce: '0xd5c648ba92b758220333f8cb5438f408efa86638'
  is: 267
  says: the operator account has sent 267 transactions
  for:
  - action
- id: op-code
  code: '0xd5c648ba92b758220333f8cb5438f408efa86638'
  is: delegation
  target: '0x868f2d39449bdc83c9aa92620b182a8affc049f1'
  says: the operator account holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: sv-gate
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: swapVerifier(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: swapVerifier reverts for a caller that is not the operator
  for:
  - notes
- id: sv-op
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  data: '0x9eac9d22000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd5c648ba92b758220333f8cb5438f408efa86638'
  is: 0x
  says: the operator can call swapVerifier
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  is: 1000000
  says: the contract holds 1 USDT
  for:
  - evidence-3
  - what
  - whose
- id: nuser
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: nextUserId()(uint32)
  is: 3
  says: user ids below 3 have been handed out
  for:
  - evidence-3
  - what
  - whose
- id: user1
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: addrOf(uint32)(address)
  args:
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: user 1 is no address
  for:
  - evidence-3
  - what
  - whose
- id: user2
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: addrOf(uint32)(address)
  args:
  - 2
  is: '0xd5c648ba92b758220333f8cb5438f408efa86638'
  says: user 2 is the operator
  for:
  - evidence-3
  - what
  - whose
- id: posted
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: nPosted()(uint64)
  is: 1
  says: one batch has been posted
  for:
  - what
- id: proven
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: nProven()(uint64)
  is: 0
  says: no batch has been proven
  for:
  - notes
- id: last
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: lastPostTime()(uint256)
  is: 1772698163
  says: the last batch was posted on 5 March 2026
  for:
  - what
- id: frozen
  call: '0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42'
  fn: frozen()(bool)
  is: false
  says: the contract is not frozen
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review17 (bytecode selectors and state reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-ee2707b0, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified validium-style contract (one operator): postBatch runs its KZG opening check only
    when a batch carries openings, and the operator (the only poster) can already post without them and swap the
    batch and exit verifiers at will, none of which checks a KZG opening; force exits skip KZG too. A forged opening
    gains nobody anything: re-rated HIGH to LOW, PQ-8 (quantum-exposure: nothing can be taken through the check).
    Candidate: the deposit''s receiver needs the DepositMade log. Refuter agreed with no objection.'
related: []
---

## What happens

This validium, whose one batch was posted on 5 March 2026, holds 1 USDT deposited for its operator, its only registered user. Only the operator posts batches, and blob openings are checked only when a batch carries them, so a quantum-forged opening gains it nothing it lacks today.

## Evidence

- [postBatch](https://etherscan.io/address/0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42#code) calls the point-evaluation precompile per blob and requires the BLS modulus back; it reverts for any caller but the operator.
- [postBatch](https://etherscan.io/address/0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42#code) runs that opening check only when the batch's openings field is not empty.
- [addrOf](https://etherscan.io/address/0xee2707b08f7fc89dad3a78fcaf98294e2d5acf42#code) maps the only registered user to the operator, and the contract holds 1 USDT.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. postBatch (selector 0x75630730) first requires the caller to be the stored operator (Unauthorized 0x82b42900 otherwise). It then loads the length of the header's openings bytes; when it is zero it skips the opening routine (internal entry 0x3ab4) and records a zero blob commitment; otherwise the routine requires a length that is a non-zero multiple of 160, at most six openings, and for each one reads BLOBHASH(i), staticcalls the point-evaluation precompile 0x0a with that versioned hash and the 160-byte opening, and requires the BLS12-381 modulus in the answer; it then requires no further blob in the transaction. The routine has no other caller. So a forged opening could only come from the operator, which can already post a batch with no blob data, and can also replace the batch verifier (swapVerifier, operator-only). State at the block: one batch posted (5 March 2026), none proven, not frozen; nextUserId is 3 and the only user id with an address is the operator's; deposit and depositToken reject the zero address as receiver, so the single deposit (1 USDT) is the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an outsider posting a batch: an eth_call of postBatch from 0x…dead reverts Unauthorized; from the operator it passes that gate.
- Ruled out: a second route into the opening routine: its only jump reference (0x3ab4) is inside postBatch.
- Ruled out: a closed path: the contract is not frozen and the operator account is live (nonce 267, an EIP-7702 delegation).
- Ruled out: the pairing-based SNARK verifiers behind proving and exits: a separate exposure, not rated on this card.
- Ruled out: 0xf49c2c07 runs the same code with its own state and 0x6666db78 an earlier build with the same opening check; each has its own card.

### Questions

- Logs: read this address's DepositMade logs (topic0 0x8b7274099d59266f82a4c8026f13140ddc3b9b5b7492e883799dee384738ec1b) to confirm that the single deposit's receiver is 0xd5c648ba92b758220333f8cb5438f408efa86638.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
