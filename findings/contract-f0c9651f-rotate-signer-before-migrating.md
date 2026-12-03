---
id: contract-f0c9651f-rotate-signer-before-migrating
format: 2
title: LP account's autoReposition signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the factory's signer moves its account to real code; the factory owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  code: bytecode
  code_url: https://etherscan.io/address/0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d#code
  proxy_of: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  copies: 81
  family: 6df27152f43a873cc6872f7ff2a0b9e9
  upgradeable: 'no'
  admin: '0x7c2a515aaae250c98789bb5ddac6e466cec51181'
value:
  usd: 2319
  whose: users
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Replace the signer with updateSigners on the factory before the signer key's account takes real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  has: 73e68a2a755871baf146dee8d3bfc8dc05666df6165af4
  says: the clone delegates every call to 0xe68a2a755871baf146dee8d3bfc8dc05666df616
  for:
  - what
- id: factory
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  fn: delegatedAccountFactory()(address)
  is: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  says: the clone's factory is 0x5dc7d46e84e42822ed9b9c285213c7ee42014f43
  for:
  - what
- id: sel
  selector: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  fn: autoReposition(uint256,(address,uint256,address,uint256)[4],(address,uint256,bytes)[4],(int24,int24,uint256,uint256),uint256,uint256,(uint8,bytes32,bytes32)[])
  says: the implementation dispatches autoReposition
  for:
  - evidence-1
  - what
- id: caller
  bytecode: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  has: 60018060a01b03600654168033149081159161233a57
  says: autoReposition compares the caller with the executor stored in slot 6
  for:
  - what
- id: executor
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  fn: removeLiquidityExecutor()(address)
  is: '0x991464ccec17815ba4f496a03b568b8a138cdba7'
  says: the stored executor is 0x991464ccec17815ba4f496a03b568b8a138cdba7
  for:
  - evidence-2
  - what
- id: exec-ok
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  data: '0xacf918ee000000000000000000000000991464ccec17815ba4f496a03b568b8a138cdba7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the factory approves that executor
  for:
  - what
- id: nonce-sstore
  bytecode: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  has: 60095480840361230d576117d190614925565b600955
  says: autoReposition requires the given nonce to equal slot 9 and increments it
  for:
  - evidence-2
- id: rec
  bytecode: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  has: 60ff5f9560405194855216868401526040830152606082015282805260015afa
  says: each signature is recovered by a call to address 1 given no fixed gas amount
  for:
  - evidence-1
  - what
- id: issigner
  bytecode: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  has: 637df73e2760e01b
  says: each recovered address is checked with the factory's isSigner
  for:
  - evidence-1
  - what
- id: thr-call
  bytecode: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  has: 630859bc9d60e31b
  says: the number of signers needed is read from the factory's threshold
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xe68a2a755871baf146dee8d3bfc8dc05666df616'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: signers
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  fn: getSigners()(address[])
  is:
  - '0x588a5a0e456212377e21c61db8b6150c5bc50bf3'
  says: the factory has one signer, 0x588a5a0e456212377e21c61db8b6150c5bc50bf3
  for:
  - justification
  - what
- id: threshold
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  fn: threshold()(uint256)
  is: 1
  says: one signer signature is needed
  for:
  - justification
  - what
- id: is-signer
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  fn: isSigner(address)(bool)
  args:
  - '0x588a5a0e456212377e21c61db8b6150c5bc50bf3'
  is: true
  says: the factory reports 0x588a5a0e456212377e21c61db8b6150c5bc50bf3 as a signer
  for:
  - notes
- id: signer-code
  code: '0x588a5a0e456212377e21c61db8b6150c5bc50bf3'
  is: empty
  says: the signer's account has no code
  for:
  - justification
- id: signer-nonce
  nonce: '0x588a5a0e456212377e21c61db8b6150c5bc50bf3'
  is: 0
  says: the signer's account has nonce 0
  for:
  - notes
- id: upd-add
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  data: '0x036ded0f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0xacb4e10fe8c5f470f5b697f5ead3a8add97b8041'
  is: 0x
  says: the factory owner's updateSigners call adding a new signer succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upd-remove
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  data: '0x036ded0f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000588a5a0e456212377e21c61db8b6150c5bc50bf3'
  from: '0xacb4e10fe8c5f470f5b697f5ead3a8add97b8041'
  is: 0x
  says: the factory owner's updateSigners call removing the signer succeeds
  for:
  - action
  - evidence-3
  - justification
- id: upd-other
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  data: '0x036ded0f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: updateSigners from another account reverts OwnableUnauthorizedAccount
  for:
  - action
  - evidence-3
  - justification
- id: f-owner
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  fn: owner()(address)
  is: '0xacb4e10fe8c5f470f5b697f5ead3a8add97b8041'
  says: the factory's owner is 0xacb4e10fe8c5f470f5b697f5ead3a8add97b8041
  for:
  - action
  - evidence-3
  - justification
  - what
- id: f-owner-code
  code: '0xacb4e10fe8c5f470f5b697f5ead3a8add97b8041'
  is: empty
  says: the factory owner's account has no code
  for:
  - evidence-3
  - justification
- id: f-paused
  call: '0x5dc7d46e84e42822ed9b9c285213c7ee42014f43'
  fn: paused()(bool)
  is: false
  says: the factory is not paused at the block
  for:
  - notes
- id: nonce-before
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  fn: repositionNonce()(uint256)
  at: 26149945
  is: 12
  says: repositionNonce was 12 at block 26,149,945
  for:
  - evidence-2
  - what
- id: nonce-after
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  fn: repositionNonce()(uint256)
  at: 26149946
  is: 13
  says: repositionNonce was 13 at block 26,149,946
  for:
  - evidence-2
  - what
- id: nonce-now
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  fn: repositionNonce()(uint256)
  at: 26538999
  is: 13
  says: repositionNonce is still 13 at block 26,538,999
  for:
  - evidence-2
  - what
- id: last-tx
  tx: '0xb5ce3f304721ca0972e300c028606eda635078404d1b9c153514b1662052ae5c'
  to: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  ok: true
  says: an autoReposition call to this clone succeeded in block 26,149,946
  for:
  - evidence-2
  - what
- id: last-time
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  at: 26149946
  is: 1791489815
  says: block 26,149,946 has timestamp 1791489815, 2026-10-08 UTC
  for:
  - what
- id: wd-op
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  data: '0x9e281a98000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001'
  from: '0xda9a567cd5711eaf202b97aaabc11256a7293348'
  is: 0x
  says: withdrawToken succeeds from the operator
  for:
  - whose
- id: wd-own
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  data: '0x9e281a98000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7c2a515aaae250c98789bb5ddac6e466cec51181'
  is: 0x
  says: withdrawToken succeeds from the owner
  for:
  - whose
- id: wd-other
  call: '0xf0c9651fcb5ec9ff8eb405ba50a1c5840c9f917d'
  data: '0x9e281a98000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xa97ff08a'
  says: anyone else is refused
  for:
  - whose
- id: other-op
  call: '0xab3e90977c1b6c85a86f0a0eb61fb6e61ad99a4c'
  fn: operator()(address)
  is: '0xa1fe6ac4b7e3319d3d7ab364df7f7c039fb7733f'
  says: another clone has its own operator
  for:
  - whose
- id: other-own
  call: '0xab3e90977c1b6c85a86f0a0eb61fb6e61ad99a4c'
  fn: owner()(address)
  is: '0x5232da9b1f4c6631f01feaabf41f428515d4cc43'
  says: and its own owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f0c9651f, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: set value.whose to users (not ''not established''): withdrawToken (0x9e281a98) succeeds
    only from this clone''s owner 0x7c2a515a or operator 0xda9a567c (a stranger reverts 0xa97ff08a); both are accounts
    without code distinct from the factory owner and executor, and clone 0xab3e9097 has its own owner and operator,
    so the $2,319 is the LP account user''s. Back it with checks wd-op, wd-own, wd-other, other-op. (the card was
    edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified LP-account clone (81 addresses): autoReposition, callable only by the stored executor,
    needs the factory 0x5dc7...''s single signer 0x588a...(no code; threshold 1) by OpenZeppelin ECDSA; no ERC-1271;
    the factory owner can updateSigners. Last run 2026-10-08 (nonce slot unchanged to 26,538,999). $2,319 withdrawable
    only by this clone''s own owner/operator (users). LOW -> INFORMATIONAL PQ-17, liveness, candidate (unverified).
    Refuter objected only to whose; the reader set it to users with the refuter''s checks and resubmitted ACCEPTED.'
related: []
---

## What happens

autoReposition moves this account's position only when the stored executor calls it, signed by the factory's one signer, 0x588a5a0e456212377e21c61db8b6150c5bc50bf3. If that account takes real code, autoReposition stops until the factory owner replaces the key. The last one ran on 2026-10-08.

## Evidence

- [The implementation](https://etherscan.io/address/0xe68a2a755871baf146dee8d3bfc8dc05666df616#code) recovers autoReposition signatures with ecrecover and counts one only if the factory's isSigner returns true.
- [The last autoReposition](https://etherscan.io/tx/0xb5ce3f304721ca0972e300c028606eda635078404d1b9c153514b1662052ae5c), from the executor, raised repositionNonce to 13, still 13 at block 26,538,999.
- [The factory](https://etherscan.io/address/0x5dc7d46e84e42822ed9b9c285213c7ee42014f43#code) lets its owner, an account without code, add or remove signers with updateSigners.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. The address is a minimal clone of 0xe68a2a755871baf146dee8d3bfc8dc05666df616; its slot 0 holds the factory 0x5dc7d46e84e42822ed9b9c285213c7ee42014f43. autoReposition (0xad2abd43) requires the caller to be the stored removeLiquidityExecutor (slot 6, 0x991464ccec17815ba4f496a03b568b8a138cdba7) and the factory to approve it (0xacf918ee), checks the deadline and that the given nonce equals repositionNonce (slot 9), increments it, and hashes the request under this clone's EIP-712 domain. It then reads the factory's threshold() (1), recovers each (v, r, s) with a STATICCALL to address 1 given no fixed gas amount, requires ascending addresses, and counts a recovered address only if the factory's isSigner returns true; too few counted reverts. The factory's only signer is 0x588a5a0e456212377e21c61db8b6150c5bc50bf3, an account without code and with nonce 0. Under EIP-8151 a signer with real code recovers to nothing, so autoReposition reverts for every clone that trusts this factory until its owner (0xacb4e10fe8c5f470f5b697f5ead3a8add97b8041, no code, nonce 1) installs a new signer with updateSigners. repositionNonce went from 12 to 13 at block 26,149,946 and is 13 at blocks 26,438,999 and 26,538,999; only autoReposition writes it.

### Checks

- Header facts: this address alone, at block 26,438,999; 81 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given all but 1/64 of the remaining gas.
- Ruled out: a direct path for the signer: autoReposition first requires the stored executor as caller, so the signer cannot do the same act itself; the signature gates the executor's act.
- Ruled out: a path closed for good: the factory is not paused at the block, the executor is approved, and the owner of the factory can still change signers.
- Ruled out: the earlier filed card f0c9651f-rotate-signer-before-migrating rated this LOW; a key holder that must move its own account to code first makes it a migration notice, INFORMATIONAL.
- Ruled out: the other 80 clones of this implementation: not judged here; this card speaks of this address's state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
